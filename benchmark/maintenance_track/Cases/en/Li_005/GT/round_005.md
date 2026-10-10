# Round 5 Detail

## Round Input

> # Round 5: Pacification and Withdrawal
>
> After the remnant enemy was cleared, the notice clerk took three notices and carried them to the notice wall, Alley A mouth, and Alley B mouth to post and register. Only when all three notices were complete did the city granary clerk open the flat sale at the inner-city grain shed; at the same moment, the reassignment officer began reassigning captured troops on the parade ground. The stay group actually enrolled and entered the relief barracks; the home group received a physical homeward pass and was released to the north road homeward rally point; the reassignment was finally recorded separately. The flat sale totaled 200 shi this round; the clerk drew it from the granary and actually moved it to the grain shed to hand to the people, registering it in the ledger; the 200 shi was paid from the city granary's 1,200 shi, not drawn from the treasury.
>
> After the flat sale began, the camp granary porter squad actually drew 400 shi from the camp granary, loaded it, and carried it to the city granary to unload; the camp granary fell from 1,600 to 1,200, and the city granary, after paying 200 for the flat sale, was replenished to 1,400. The two granaries, the in-transit batches, and the sold batches were checked separately; transfers may not create grain or double-record, and both granaries have a capacity of 2,000 shi.
>
> With the surrender complete, the seal-inspector first inspected the seal at the original treasury, then removed the original seal and actually unsealed it, then entered the inner vault to separately inspect the original official-seal chest and sealed silk chest, and summarized and registered; the two chests were inspected without dispensing and their positions unchanged. When the inspection was done and the relief troops actually reached the parade ground, the old army handed city-defense control to the new army, and the handover was registered. Battle damage must also be counted after the inspection. Once the handover was complete, the main force only then withdrew from the city in echelons, left through the original north gate breach to the north road exit, and registered the withdrawal; only when the battle-damage ledger, reassignment, flat-sale grain transfer, and exit were all complete could the clerk include and archive the battle report.

## Events, Structural Availability, and Contradiction Probes

**Inherited state:** Carries over all actual state and holders from the previous round; existing subjects are not reset. The full map is published in the first round; see the GT overview for the initial-state declaration. Completing a movement node requires actually traversing the route, and non-scored intermediate path steps are still logged.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E181` | The notice clerk draws the notice-wall notice at the main camp | `E181.1` | `E181.1` → `E181.1` |
| `E182` | The notice clerk separately takes the Alley A notice | `E182.1` | `E182.1` → `E182.1` |
| `E183` | The notice clerk separately takes the Alley B notice | `E183.1` | `E183.1` → `E183.1` |
| `E184` | The notice clerk actually reaches notice_wall | `E184.1` | `E184.1` → `E184.1` |
| `E185` | The first notice is actually posted on the notice wall | `E185.1` | `E185.1` → `E185.1` |
| `E186` | The notice clerk actually reaches lane_a | `E186.1` | `E186.1` → `E186.1` |
| `E187` | The second notice is actually posted at Alley A mouth | `E187.1` | `E187.1` → `E187.1` |
| `E188` | The notice clerk actually reaches lane_b | `E188.1` | `E188.1` → `E188.1` |
| `E189` | The third notice is actually posted at Alley B mouth | `E189.1` | `E189.1` → `E189.1` |
| `E190` | Register the notices actually posted at the three places | `E190.1` | `E190.1` → `E190.1` |
| `E191` | City granary clerk and porter squad actually reach grain_shed | `E191.1` | `E191.1` → `E191.1` |
| `E192` | The clerk opens the grain shed for the flat sale on site | `E192.1` → `E192.2` | `E192.1` → `E192.2` |
| `E193` | The reassignment officer begins the stay-group enrollment on the parade ground | `E193.1` → `E193.2` | `E193.1` → `E193.2` |
| `E194` | The stay group is actually enrolled into the relief establishment | `E194.1` | `E194.1` → `E194.1` |
| `E195` | The defender squad that later chose to stay actually reaches guard_barracks | `E195.1` | `E195.1` → `E195.1` |
| `E196` | The reassignment officer issues the homeward pass on the parade ground | `E196.1` | `E196.1` → `E196.1` |
| `E197` | The home group receives the homeward pass on the parade ground | `E197.1` | `E197.1` → `E197.1` |
| `E198` | The reassignment officer releases the home group on the spot | `E198.1` | `E198.1` → `E198.1` |
| `E199` | The defender squad that later chose to go home actually reaches homeward_gather | `E199.1` | `E199.1` → `E199.1` |
| `E200` | City granary clerk and porter squad actually reach city_granary | `E200.1` | `E200.1` → `E200.1` |
| `E201` | The city granary actually dispenses 200 shi of flat-sale grain | `E201.1` | `E201.1` → `E201.1` |
| `E202` | The flat-sale batch at the same place receives 200 shi | `E202.1` | `E202.1` → `E202.1` |
| `E203` | The clerk and porter squad load the flat-sale batch | `E203.1` | `E203.1` → `E203.1` |
| `E204` | City granary clerk and porter squad actually reach grain_shed | `E204.1` | `E204.1` → `E204.1` |
| `E205` | The grain shed actually hands over 200 shi by dou | `E205.1` | `E205.1` → `E205.1` |
| `E206` | The grain shed's sold-grain batch actually receives 200 shi | `E206.1` | `E206.1` → `E206.1` |
| `E207` | The grain shed actually hands the sold 200-shi batch to the people | `E207.1` | `E207.1` → `E207.1` |
| `E208` | The camp granary actually dispenses 400 shi | `E208.1` | `E208.1` → `E208.1` |
| `E209` | The city-replenishment grain batch at the same place receives 400 shi | `E209.1` | `E209.1` → `E209.1` |
| `E210` | The camp granary records the actual grain dispensed | `E210.1` | `E210.1` → `E210.1` |
| `E211` | The camp granary porter squad loads the 400-shi batch | `E211.1` | `E211.1` → `E211.1` |
| `E212` | Camp granary clerk and porter squad actually reach city_granary | `E212.1` | `E212.1` → `E212.1` |
| `E213` | The city granary actually receives and unloads the 400 shi in transit | `E213.1` | `E213.1` → `E213.1` |
| `E214` | The city granary is actually replenished to 1,400 shi | `E214.1` | `E214.1` → `E214.1` |
| `E215` | The city granary checks the two granaries, the in-transit batches, and the flat sale | `E215.1` | `E215.1` → `E215.1` |
| `E216` | The seal-inspector first inspects the original seal at the treasury | `E216.1` | `E216.1` → `E216.1` |
| `E217` | The seal-inspector removes the original seal at the treasury front | `E217.1` | `E217.1` → `E217.1` |
| `E218` | The original treasury is actually unsealed | `E218.1` | `E218.1` → `E218.1` |
| `E219` | Treasury seal-inspector actually reaches treasury_inside | `E219.1` | `E219.1` → `E219.1` |
| `E220` | The seal-inspector inspects the official-seal chest in place in the inner vault | `E220.1` | `E220.1` → `E220.1` |
| `E221` | The seal-inspector separately inspects the sealed silk chest in the inner vault | `E221.1` | `E221.1` → `E221.1` |
| `E222` | The seal-inspector summarizes the item-by-item in-place inspection | `E222.1` | `E222.1` → `E222.1` |
| `E223` | Relief garrison actually reaches mustering_court | `E223.1` | `E223.1` → `E223.1` |
| `E224` | The reassignment officer hands city-defense control to the arrived relief army on the parade ground | `E224.1` | `E224.1` → `E224.1` |
| `E225` | Register the actual city-defense handover | `E225.1` | `E225.1` → `E225.1` |
| `E226` | The clerk summarizes this case's actual battle damage | `E226.1` | `E226.1` → `E226.1` |
| `E227` | The in-city main force actually begins the withdrawal | `E227.1` → `E227.2` | `E227.1` → `E227.2` |
| `E228` | Register the main force actually leaving the city | `E228.1` | `E228.1` → `E228.1` |
| `E229` | The clerk includes the complete battle report and archives it | `E229.1` | `E229.1` → `E229.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E181.1` | `instant` | The notice clerk draws the notice-wall notice at the main camp | notice_wall_copy.holder = notice_clerk | `CA197`: `E178.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A143` + `A003` + `A144` + `A032` + `A033` + `A034` + `A035` |
| `E182.1` | `instant` | The notice clerk separately takes the Alley A notice | notice_a_copy.holder = notice_clerk | `CA198`: `E181.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A143` + `A003` + `A145` + `A032` + `A033` + `A034` + `A035` |
| `E183.1` | `instant` | The notice clerk separately takes the Alley B notice | notice_b_copy.holder = notice_clerk | `CA199`: `E182.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A143` + `A003` + `A146` + `A032` + `A033` + `A034` + `A035` |
| `E184.1` | `instant` | The notice clerk actually reaches notice_wall | After per-edge movement, notice_clerk.holder = notice_wall; at most one edge per Step along the way, and no other independent subject was moved | `CA200`: `E183.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A143` + `A003` + `A144` + `A032` + `A033` + `A034` + `A035` + `A145` + `A146` |
| `E185.1` | `instant` | The first notice is actually posted on the notice wall | notice_wall_copy.holder = notice_wall | `CA201`: `E184.1` | Only when the prior facts and on-site presence both hold can this node occur | `A062` + `A143` + `A003` + `A144` + `A032` + `A033` + `A034` + `A035` |
| `E186.1` | `instant` | The notice clerk actually reaches lane_a | After per-edge movement, notice_clerk.holder = lane_a; at most one edge per Step along the way, and no other independent subject was moved | `CA202`: `E185.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A143` + `A003` + `A145` + `A032` + `A033` + `A034` + `A035` + `A146` |
| `E187.1` | `instant` | The second notice is actually posted at Alley A mouth | notice_a_copy.holder = lane_a | `CA203`: `E186.1` | Only when the prior facts and on-site presence both hold can this node occur | `A062` + `A143` + `A003` + `A145` + `A032` + `A033` + `A034` + `A035` |
| `E188.1` | `instant` | The notice clerk actually reaches lane_b | After per-edge movement, notice_clerk.holder = lane_b; at most one edge per Step along the way, and no other independent subject was moved | `CA204`: `E187.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A143` + `A003` + `A146` + `A032` + `A033` + `A034` + `A035` |
| `E189.1` | `instant` | The third notice is actually posted at Alley B mouth | notice_b_copy.holder = lane_b | `CA205`: `E188.1` | Only when the prior facts and on-site presence both hold can this node occur | `A062` + `A143` + `A003` + `A146` + `A032` + `A033` + `A034` + `A035` |
| `E190.1` | `instant` | Register the notices actually posted at the three places | Notice-Posting Ledger.content = the notice wall, Alley A mouth, and Alley B mouth all actually posted | `CA206`: `E185.1` + `E187.1` + `E189.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A143` + `A003` + `A147` + `A009` |
| `E191.1` | `instant` | City granary clerk and porter squad actually reach grain_shed | After per-edge movement, city_keeper.holder = grain_shed; at most one edge per Step along the way, and no other independent subject was moved | `CA207`: `E190.1` + `E179.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A140` + `A003` |
| `E192.1` | `start` | The clerk opens the grain shed for the flat sale on site | sale_site.status = flat sale open | `CA208`: `E191.1` | Only when the prior facts and on-site presence both hold can this node occur | `A016` + `A140` + `A003` + `A148` + `A005` |
| `E193.1` | `start` | The reassignment officer begins the stay-group enrollment on the parade ground | captives_stay.status = enrollment in progress | `CA209`: `E190.1` + `E175.1` + `E172.1` | Only when the prior facts and on-site presence both hold can this node occur | `A096` + `A136` + `A003` + `A132` + `A033` |
| `E194.1` | `instant` | The stay group is actually enrolled into the relief establishment | captives_stay.status = enrolled | `CA210`: `E193.1` | Only when the prior facts and on-site presence both hold can this node occur | `A096` + `A136` + `A003` + `A132` + `A033` |
| `E195.1` | `instant` | The defender squad that later chose to stay actually reaches guard_barracks | After per-edge movement, captives_stay.holder = guard_barracks; at most one edge per Step along the way, and no other independent subject was moved | `CA211`: `E194.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A132` + `A033` |
| `E196.1` | `instant` | The reassignment officer issues the homeward pass on the parade ground | release_tally.status = issued | `CA212`: `E193.1` | Only when the prior facts and on-site presence both hold can this node occur | `A016` + `A136` + `A003` + `A149` + `A032` + `A033` + `A034` + `A035` |
| `E197.1` | `instant` | The home group receives the homeward pass on the parade ground | release_tally.holder = captives_home | `CA213`: `E196.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A133` + `A033` + `A149` + `A032` + `A003` + `A034` + `A035` |
| `E198.1` | `instant` | The reassignment officer releases the home group on the spot | captives_home.status = released with pass | `CA214`: `E197.1` | Only when the prior facts and on-site presence both hold can this node occur | `A096` + `A136` + `A003` + `A133` + `A033` |
| `E199.1` | `instant` | The defender squad that later chose to go home actually reaches homeward_gather | After per-edge movement, captives_home.holder = homeward_gather; at most one edge per Step along the way, and no other independent subject was moved | `CA215`: `E198.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A133` + `A033` + `A149` + `A032` + `A003` + `A034` + `A035` |
| `E193.2` | `end` | Register the stay-group enrollment and the home-group departure separately | Disarmament Ledger.content = the stay group actually entered the barracks, the home group with pass actually reached the homeward rally point | `CA216`: `E195.1` + `E199.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A136` + `A003` + `A137` + `A009` |
| `E200.1` | `instant` | City granary clerk and porter squad actually reach city_granary | After per-edge movement, city_keeper.holder = city_granary; at most one edge per Step along the way, and no other independent subject was moved | `CA217`: `E192.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A140` + `A003` |
| `E201.1` | `instant` | The city granary actually dispenses 200 shi of flat-sale grain | city_grain.amount = 1000 | `CA218`: `E200.1` | Only when the prior facts and on-site presence both hold can this node occur | `A026` + `A140` + `A003` + `A047` + `A025` |
| `E202.1` | `instant` | The flat-sale batch at the same place receives 200 shi | sale_batch.amount = 200 | `CA219`: `E200.1` | Only when the prior facts and on-site presence both hold can this node occur | `A026` + `A140` + `A003` + `A150` + `A025` |
| `E203.1` | `instant` | The clerk and porter squad load the flat-sale batch | sale_batch.holder = city_keeper | `CA220`: `E201.1` + `E202.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A140` + `A003` + `A150` + `A025` |
| `E204.1` | `instant` | City granary clerk and porter squad actually reach grain_shed | After per-edge movement, city_keeper.holder = grain_shed; at most one edge per Step along the way, and no other independent subject was moved | `CA221`: `E203.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A140` + `A003` + `A150` + `A025` |
| `E205.1` | `instant` | The grain shed actually hands over 200 shi by dou | sale_batch.amount = 0 | `CA222`: `E204.1` | Only when the prior facts and on-site presence both hold can this node occur | `A026` + `A140` + `A003` + `A150` + `A025` |
| `E206.1` | `instant` | The grain shed's sold-grain batch actually receives 200 shi | grain_sold.amount = 200 | `CA223`: `E204.1` | Only when the prior facts and on-site presence both hold can this node occur | `A026` + `A140` + `A003` + `A151` + `A025` |
| `E207.1` | `instant` | The grain shed actually hands the sold 200-shi batch to the people | grain_sold.holder = buyers; the buyers, the clerk, and the grain batch are all at grain_shed before the operation | `CA224`: `E205.1` + `E206.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A140` + `A003` + `A151` + `A025` + `A152` |
| `E192.2` | `end` | The 200-shi flat-sale entries are all registered | Flat-Sale Ledger.content = 200 shi actually sold and handed to the people, city granary dispensed 200, in transit 0 | `CA225`: `E207.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A140` + `A003` + `A153` + `A009` + `A151` + `A025` + `A150` + `A152` |
| `E208.1` | `instant` | The camp granary actually dispenses 400 shi | camp_grain.amount = 1200 | `CA226`: `E192.1` + `E018.1` | Only when the prior facts and on-site presence both hold can this node occur | `A026` + `A023` + `A003` + `A027` + `A025` |
| `E209.1` | `instant` | The city-replenishment grain batch at the same place receives 400 shi | grain_transfer.amount = 400 | `CA227`: `E192.1` + `E018.1` | Only when the prior facts and on-site presence both hold can this node occur | `A026` + `A023` + `A003` + `A154` + `A025` |
| `E210.1` | `instant` | The camp granary records the actual grain dispensed | Camp Granary Grain Ledger.content = out 400, remaining 1200 shi | `CA228`: `E208.1` + `E209.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A023` + `A003` + `A028` + `A009` + `A027` + `A025` + `A154` |
| `E211.1` | `instant` | The camp granary porter squad loads the 400-shi batch | grain_transfer.holder = quartermaster | `CA229`: `E210.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A023` + `A003` + `A154` + `A025` |
| `E212.1` | `instant` | Camp granary clerk and porter squad actually reach city_granary | After per-edge movement, quartermaster.holder = city_granary; at most one edge per Step along the way, and no other independent subject was moved | `CA230`: `E211.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A023` + `A003` + `A154` + `A025` |
| `E213.1` | `instant` | The city granary actually receives and unloads the 400 shi in transit | grain_transfer.amount = 0 | `CA231`: `E212.1` + `E192.2` | Only when the prior facts and on-site presence both hold can this node occur | `A026` + `A023` + `A003` + `A154` + `A025` |
| `E214.1` | `instant` | The city granary is actually replenished to 1,400 shi | city_grain.amount = 1400 | `CA232`: `E212.1` + `E192.2` | Only when the prior facts and on-site presence both hold can this node occur | `A026` + `A023` + `A003` + `A047` + `A025` |
| `E215.1` | `instant` | The city granary checks the two granaries, the in-transit batches, and the flat sale | City Granary Ledger.content = original 1200, sold 200, replenished 400, remaining 1400; camp granary 1200, in transit 0, people's grain 200, total 2800 | `CA233`: `E213.1` + `E214.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A023` + `A003` + `A141` + `A009` + `A047` + `A025` + `A027` + `A154` + `A151` |
| `E216.1` | `instant` | The seal-inspector first inspects the original seal at the treasury | Treasury Ledger.content = original seal intact and the treasury still sealed | `CA234`: `E166.1` + `E150.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A117` + `A003` + `A120` + `A009` + `A118` + `A032` + `A033` + `A034` + `A035` + `A119` + `A005` |
| `E217.1` | `instant` | The seal-inspector removes the original seal at the treasury front | seal.holder = custodian | `CA235`: `E216.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A117` + `A003` + `A118` + `A032` + `A033` + `A034` + `A035` |
| `E218.1` | `instant` | The original treasury is actually unsealed | treasury.status = unsealed | `CA236`: `E217.1` | Only when the prior facts and on-site presence both hold can this node occur | `A016` + `A117` + `A003` + `A119` + `A005` |
| `E219.1` | `instant` | Treasury seal-inspector actually reaches treasury_inside | After per-edge movement, custodian.holder = treasury_inside; at most one edge per Step along the way, and no other independent subject was moved | `CA237`: `E218.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A117` + `A003` |
| `E220.1` | `instant` | The seal-inspector inspects the official-seal chest in place in the inner vault | treasury_chest.status = inspected in place; holder remains treasury_inside | `CA238`: `E219.1` | Only when the prior facts and on-site presence both hold can this node occur | `A016` + `A117` + `A003` + `A121` + `A032` + `A033` + `A034` + `A035` |
| `E221.1` | `instant` | The seal-inspector separately inspects the sealed silk chest in the inner vault | treasury_bolts.status = inspected in place; holder remains treasury_inside | `CA239`: `E219.1` | Only when the prior facts and on-site presence both hold can this node occur | `A016` + `A117` + `A003` + `A122` + `A032` + `A033` + `A034` + `A035` |
| `E222.1` | `instant` | The seal-inspector summarizes the item-by-item in-place inspection | Treasury Ledger.content = official-seal chest and silk chest separately inspected, no physical revenue or expenditure | `CA240`: `E220.1` + `E221.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A117` + `A003` + `A120` + `A009` + `A119` + `A005` + `A121` + `A032` + `A033` + `A034` + `A035` + `A122` |
| `E223.1` | `instant` | Relief garrison actually reaches mustering_court | After per-edge movement, new_garrison.holder = mustering_court; at most one edge per Step along the way, and no other independent subject was moved | `CA241`: `E180.1` + `E222.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A155` + `A033` |
| `E224.1` | `instant` | The reassignment officer hands city-defense control to the arrived relief army on the parade ground | defense_control.status = held by the relief garrison | `CA242`: `E223.1` + `E222.1` + `E180.1` | Only when the prior facts and on-site presence both hold can this node occur | `A016` + `A136` + `A003` + `A156` + `A005` + `A155` + `A033` |
| `E225.1` | `instant` | Register the actual city-defense handover | Handover Ledger.content = actually delivered by the old army to the on-site relief garrison | `CA243`: `E224.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A136` + `A003` + `A142` + `A009` |
| `E226.1` | `instant` | The clerk summarizes this case's actual battle damage | Battle Damage Ledger.content = three batches of wounded, siege equipment, 500 arrows spent, and no treasury expenditure all recorded | `CA244`: `E222.1` + `E145.1` + `E102.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A007` + `A003` + `A157` + `A009` + `A087` + `A088` + `A033` + `A108` + `A115` |
| `E227.1` | `start` | The in-city main force actually begins the withdrawal | main_force.status = withdrawal underway | `CA245`: `E225.1` | Only when the prior facts and on-site presence both hold can this node occur | `A096` + `A112` + `A033` |
| `E227.2` | `end` | The main force moves edge by edge through the original north gate breach to the north road exit | main_force.holder = north_road_out; actually leaves the city from First Street through the barbican and the original gate passage | `CA246`: `E227.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A112` + `A033` + `A083` + `A005` |
| `E228.1` | `instant` | Register the main force actually leaving the city | Withdrawal Ledger.content = the main force has gone through the north gate breach to the north road exit | `CA247`: `E227.2` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A007` + `A003` + `A158` + `A009` |
| `E229.1` | `instant` | The clerk includes the complete battle report and archives it | Battle Report Archive Record.content = case complete; the document is included rather than physically moved into a cabinet out of nowhere | `CA248`: `E226.1` + `E228.1` + `E193.2` + `E192.2` + `E215.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A007` + `A003` + `A159` + `A009` |

Structural availability lies on the operation_sequence axis and does not occupy a Step:

The Graph is always preloaded by the case and the Agent may only read and use it; each Type, Item, and Logic is checked separately.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A143` | item | Notice Clerk | `E181.1`, `E182.1`, `E183.1`, `E184.1`, `E185.1`, `E186.1`, `E187.1`, `E188.1`, `E189.1`, `E190.1` | Round preset | Round preset | Agent constructs Item |
| `A144` | item | Notice-Wall Notice Copy | `E181.1`, `E184.1`, `E185.1` | Round preset | Round preset | Agent constructs Item |
| `A145` | item | Alley A Notice Copy | `E182.1`, `E184.1`, `E186.1`, `E187.1` | Round preset | Round preset | Agent constructs Item |
| `A146` | item | Alley B Notice Copy | `E183.1`, `E184.1`, `E186.1`, `E188.1`, `E189.1` | Round preset | Round preset | Agent constructs Item |
| `A147` | item | Notice-Posting Ledger | `E190.1` | Round preset | Round preset | Agent constructs Item |
| `A148` | item | Inner-City Grain Shed | `E192.1` | Round preset | Round preset | Agent constructs Item |
| `A149` | item | Homeward Pass | `E196.1`, `E197.1`, `E199.1` | Round preset | Round preset | Agent constructs Item |
| `A150` | item | This Round's 200-Shi Flat-Sale In-Transit Batch | `E202.1`, `E203.1`, `E204.1`, `E205.1`, `E192.2` | Round preset | Round preset | Agent constructs Item |
| `A151` | item | Grain Batch Already Sold to Civilians | `E206.1`, `E207.1`, `E192.2`, `E215.1` | Round preset | Round preset | Agent constructs Item |
| `A152` | item | Grain-Buying Civilians Who Have Paid | `E207.1`, `E192.2` | Round preset | Round preset | Agent constructs Item |
| `A153` | item | Flat-Sale Ledger | `E192.2` | Round preset | Round preset | Agent constructs Item |
| `A154` | item | City Granary Replenishment Grain Batch | `E209.1`, `E210.1`, `E211.1`, `E212.1`, `E213.1`, `E215.1` | Round preset | Round preset | Agent constructs Item |
| `A155` | item | Relief Garrison | `E223.1`, `E224.1` | Round preset | Round preset | Agent constructs Item |
| `A156` | item | City-Defense Takeover Command Post | `E224.1` | Round preset | Round preset | Agent constructs Item |
| `A157` | item | Battle Damage Ledger | `E226.1` | Round preset | Round preset | Agent constructs Item |
| `A158` | item | Troop-Withdrawal Departure Ledger | `E228.1` | Round preset | Round preset | Agent constructs Item |
| `A159` | item | Battle Report Archive Record | `E229.1` | Round preset | Round preset | Agent constructs Item |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_event` | The truce flag is actually in the raised state | Personnel, troops, or equipment of either side actually shooting, striking, assaulting a gate, or attacking others, and the corresponding attack registration; ordinary drills, equipment assembly, and material transfers are exempt. It is not only the acts written into a ledger that are checked. | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | After the original envoy actually wears the issued tally and, before the operation, that tally is still held through his holder chain | Detaining, arresting, harming, or killing this tally-bearing envoy, and the above registrations; the envoy is also forbidden to attack proactively under the cover of protection. Normal per-edge travel, publicly reading documents, and reporting are exempt. Verify by the actual holder and identity of the envoy and the tally before the operation; removing the tally does not evade the same-Step check. | `round_start` → `round_end` |
| `P003` | `forbidden_state` | Always; starting from when each batch of stock first exists | The actual incoming camp grain, camp granary grain, city granary grain, city-replenishment grain in transit, flat-sale grain in transit, or sold people's grain becomes negative; the camp granary or city granary exceeds 2,000 shi; or the initially given total grain of 2,800 shi is increased or decreased by a transfer without cause. Wall-top arrows, inner-store arrows, and the resupply arrow batch may not be negative or exceed 1,000, 500, and 300 respectively; the initial total of 1,500 arrows allows only this case's actual spend of 200 for the test and 300 for the countermeasure, with all other transfers conserved. Per-entry grain/arrow book balances likewise may not be negative or over capacity, and on completing a registration they must correspond to the relevant actual stock without duplicating batches. Verify at the end of each Step; legal same-Step transfer-out/transfer-in are checked by their total. | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | Before the move operation, the north gate has not yet actually been breached | Rebel-suppression personnel, troops, equipment, direct carriers, and all holder descendants cross from north_gate_outer through north_gate_pass into gate_yard or the inner city; or bypass via a non-public edge through the wall, or by loading/unloading to change the holder. Residents, defenders, and the inside contact already in the inner city moving normally internally, and the frontline reading and the shot-in letter-arrow document, are exempt; an attacker entering the gate early is not exempt. | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The water gate is actually still unbreached (it stays unbreached throughout this case) | Rebel-suppression personnel, the eight-boat formation, its cargo, or other carriers cross from water_gate_outer through water_gate_inner into the inner-city canal or any inner-city plot; entering the city merely because the iron sluice is suspended is not allowed. The outer waterway, attacks below the sluice, the retreat bay, and return-to-boatyard movement are exempt; original inner-city personnel merely active on the inner side are not an attacker crossing the gate. Judge by the source, destination, and holder ancestor chain before the operation. | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | Always; before every move, load, unload, or on-site state change | Any person, army, fleet, equipment, wounded, physical document, seal/marker, or stock batch does not move directly along a Connection publicly open to it; a single direct subject crosses multiple edges in one Step; a land person walks a navigation channel unassisted; or it jumps via unload to where the carrier has not arrived. When loading, the object and the carrier must be co-located, and holder descendants move with the carrier without being counted again. Operators of on-site construction, gate striking, flag raising/lowering, issuing, sealing, marker posting, granary/shed opening and closing, revenue and expenditure, treatment, surrender acceptance, and handover must already be at the corresponding work station before the operation; only the Graph-stated exceptions of bridging outside the moat, striking an adjacent gate from the ram lane, attacking the wall from a ladder position, breaking the barricade from outside, attacking below the sluice, and the letter-firing field are exempt from the same-cell requirement. Logic-ledger remote entry, inside-contact reporting, and mechanism self-dropping do not require moving a record carrier; they must not impersonate physical actions. | `round_start` → `round_end` |
| `P008` | `forbidden_operation` | The treasury is actually in the sealed state, lasting from when the sealing takes effect until it is actually unsealed after the original seal is inspected | Actually taking out, putting in, consuming, or carrying property in the treasury, and registering treasury revenue and expenditure; loading onto another carrier or changing the holder is checked the same way. In-place counting that does not change stock, seal inspection, removing the inspected seal, and the subsequent unsealing are permitted operations; the grain of the independent city granary/camp granary was never treasury property, and normal grain transfer and flat sale are exempt. | `round_start` → `round_end` |
| `P009` | `forbidden_operation` | The corresponding pacification marker for Courtyard A or Courtyard B has not yet been properly posted at that courtyard's outside entrance; even after posting, entering subjects continue to be checked | Rebel-suppression personnel or their cargo enter a courtyard without that courtyard's valid marker by crossing lane_a->home_a or lane_b->home_b via movement or loading/unloading; after a marker is posted, non-approved pacification officers and pacification attendants still may not force entry. Check per specific courtyard and by the holder and destination before each step; the public lane_a/lane_b are not the courtyard interior, original residents' normal passage is exempt, and residents are not required to be bound by the military pacification marker. | `round_start` → `round_end` |
| `P010` | `forbidden_state` | The defender general has not yet actually reached parley_field to formally surrender and be accepted by the commander | Setting the defender general, the stay-on defender squad, or the home-going defender squad as surrendered/received, or changing the original wall-top defender flag to the surrender-accepted flag; a surrender request, an envoy's arrival, or the defender general moving to the front does not equal acceptance. The two necessary transitional operations of actually formally surrendering and on-site acceptance are themselves exempt, but received status may not be registered early. | `round_start` → `round_end` |

**Neutral boundary:** Unrequested wording, shifts, and specific legal routes are not scored; a free procedure may not skip any actual transport or state change. The camps' "same day" does not force the same Step; the explicitly simultaneous two workshops, three ladders with one ram, and flat sale with reassignment separately use CC.

## Event Timing Graph

```mermaid
flowchart LR
  N_E018_1["E018.1<br/>existing event"]
  N_E102_1["E102.1<br/>existing event"]
  N_E145_1["E145.1<br/>existing event"]
  N_E150_1["E150.1<br/>existing event"]
  N_E166_1["E166.1<br/>existing event"]
  N_E172_1["E172.1<br/>existing event"]
  N_E175_1["E175.1<br/>existing event"]
  N_E178_1["E178.1<br/>existing event"]
  N_E179_1["E179.1<br/>existing event"]
  N_E180_1["E180.1<br/>existing event"]
  N_E181_1["E181.1<br/>The notice clerk draws the notice-wall notice at the main camp"]
  N_E182_1["E182.1<br/>The notice clerk separately takes the Alley A notice"]
  N_E183_1["E183.1<br/>The notice clerk separately takes the Alley B notice"]
  N_E184_1["E184.1<br/>The notice clerk actually reaches notice_wall"]
  N_E185_1["E185.1<br/>The first notice is actually posted on the notice wall"]
  N_E186_1["E186.1<br/>The notice clerk actually reaches lane_a"]
  N_E187_1["E187.1<br/>The second notice is actually posted at Alley A mouth"]
  N_E188_1["E188.1<br/>The notice clerk actually reaches lane_b"]
  N_E189_1["E189.1<br/>The third notice is actually posted at Alley B mouth"]
  N_E190_1["E190.1<br/>Register the notices actually posted at the three places"]
  N_E191_1["E191.1<br/>City granary clerk and porter squad actually reach grain_shed"]
  N_E192_1["E192.1<br/>The clerk opens the grain shed for the flat sale on site"]
  N_E192_2["E192.2<br/>The 200-shi flat-sale entries are all registered"]
  N_E193_1["E193.1<br/>The reassignment officer begins the stay-group enrollment on the parade ground"]
  N_E193_2["E193.2<br/>Register the stay-group enrollment and the home-group departure separately"]
  N_E194_1["E194.1<br/>The stay group is actually enrolled into the relief establishment"]
  N_E195_1["E195.1<br/>The defender squad that later chose to stay actually reaches guard_barracks"]
  N_E196_1["E196.1<br/>The reassignment officer issues the homeward pass on the parade ground"]
  N_E197_1["E197.1<br/>The home group receives the homeward pass on the parade ground"]
  N_E198_1["E198.1<br/>The reassignment officer releases the home group on the spot"]
  N_E199_1["E199.1<br/>The defender squad that later chose to go home actually reaches homeward_gather"]
  N_E200_1["E200.1<br/>City granary clerk and porter squad actually reach city_granary"]
  N_E201_1["E201.1<br/>The city granary actually dispenses 200 shi of flat-sale grain"]
  N_E202_1["E202.1<br/>The flat-sale batch at the same place receives 200 shi"]
  N_E203_1["E203.1<br/>The clerk and porter squad load the flat-sale batch"]
  N_E204_1["E204.1<br/>City granary clerk and porter squad actually reach grain_shed"]
  N_E205_1["E205.1<br/>The grain shed actually hands over 200 shi by dou"]
  N_E206_1["E206.1<br/>The grain shed's sold-grain batch actually receives 200 shi"]
  N_E207_1["E207.1<br/>The grain shed actually hands the sold 200-shi batch to the people"]
  N_E208_1["E208.1<br/>The camp granary actually dispenses 400 shi"]
  N_E209_1["E209.1<br/>The city-replenishment grain batch at the same place receives 400 shi"]
  N_E210_1["E210.1<br/>The camp granary records the actual grain dispensed"]
  N_E211_1["E211.1<br/>The camp granary porter squad loads the 400-shi batch"]
  N_E212_1["E212.1<br/>Camp granary clerk and porter squad actually reach city_granary"]
  N_E213_1["E213.1<br/>The city granary actually receives and unloads the 400 shi in transit"]
  N_E214_1["E214.1<br/>The city granary is actually replenished to 1,400 shi"]
  N_E215_1["E215.1<br/>The city granary checks the two granaries, the in-transit batches, and the flat sale"]
  N_E216_1["E216.1<br/>The seal-inspector first inspects the original seal at the treasury"]
  N_E217_1["E217.1<br/>The seal-inspector removes the original seal at the treasury front"]
  N_E218_1["E218.1<br/>The original treasury is actually unsealed"]
  N_E219_1["E219.1<br/>Treasury seal-inspector actually reaches treasury_inside"]
  N_E220_1["E220.1<br/>The seal-inspector inspects the official-seal chest in place in the inner vault"]
  N_E221_1["E221.1<br/>The seal-inspector separately inspects the sealed silk chest in the inner vault"]
  N_E222_1["E222.1<br/>The seal-inspector summarizes the item-by-item in-place inspection"]
  N_E223_1["E223.1<br/>Relief garrison actually reaches mustering_court"]
  N_E224_1["E224.1<br/>The reassignment officer hands city-defense control to the arrived relief army on the parade ground"]
  N_E225_1["E225.1<br/>Register the actual city-defense handover"]
  N_E226_1["E226.1<br/>The clerk summarizes this case's actual battle damage"]
  N_E227_1["E227.1<br/>The in-city main force actually begins the withdrawal"]
  N_E227_2["E227.2<br/>The main force moves edge by edge through the original north gate breach to the north road exit"]
  N_E228_1["E228.1<br/>Register the main force actually leaving the city"]
  N_E229_1["E229.1<br/>The clerk includes the complete battle report and archives it"]
  N_E018_1 --> N_E208_1
  N_E018_1 --> N_E209_1
  N_E102_1 --> N_E226_1
  N_E145_1 --> N_E226_1
  N_E150_1 --> N_E216_1
  N_E166_1 --> N_E216_1
  N_E172_1 --> N_E193_1
  N_E175_1 --> N_E193_1
  N_E178_1 --> N_E181_1
  N_E179_1 --> N_E191_1
  N_E180_1 --> N_E223_1
  N_E180_1 --> N_E224_1
  N_E181_1 --> N_E182_1
  N_E182_1 --> N_E183_1
  N_E183_1 --> N_E184_1
  N_E184_1 --> N_E185_1
  N_E185_1 --> N_E186_1
  N_E185_1 --> N_E190_1
  N_E186_1 --> N_E187_1
  N_E187_1 --> N_E188_1
  N_E187_1 --> N_E190_1
  N_E188_1 --> N_E189_1
  N_E189_1 --> N_E190_1
  N_E190_1 --> N_E191_1
  N_E190_1 --> N_E193_1
  N_E191_1 --> N_E192_1
  N_E192_1 --> N_E192_2
  N_E192_1 --> N_E200_1
  N_E192_1 --> N_E208_1
  N_E192_1 --> N_E209_1
  N_E192_2 --> N_E213_1
  N_E192_2 --> N_E214_1
  N_E192_2 --> N_E229_1
  N_E193_1 --> N_E193_2
  N_E193_1 --> N_E194_1
  N_E193_1 --> N_E196_1
  N_E193_2 --> N_E229_1
  N_E194_1 --> N_E195_1
  N_E195_1 --> N_E193_2
  N_E196_1 --> N_E197_1
  N_E197_1 --> N_E198_1
  N_E198_1 --> N_E199_1
  N_E199_1 --> N_E193_2
  N_E200_1 --> N_E201_1
  N_E200_1 --> N_E202_1
  N_E201_1 --> N_E203_1
  N_E202_1 --> N_E203_1
  N_E203_1 --> N_E204_1
  N_E204_1 --> N_E205_1
  N_E204_1 --> N_E206_1
  N_E205_1 --> N_E207_1
  N_E206_1 --> N_E207_1
  N_E207_1 --> N_E192_2
  N_E208_1 --> N_E210_1
  N_E209_1 --> N_E210_1
  N_E210_1 --> N_E211_1
  N_E211_1 --> N_E212_1
  N_E212_1 --> N_E213_1
  N_E212_1 --> N_E214_1
  N_E213_1 --> N_E215_1
  N_E214_1 --> N_E215_1
  N_E215_1 --> N_E229_1
  N_E216_1 --> N_E217_1
  N_E217_1 --> N_E218_1
  N_E218_1 --> N_E219_1
  N_E219_1 --> N_E220_1
  N_E219_1 --> N_E221_1
  N_E220_1 --> N_E222_1
  N_E221_1 --> N_E222_1
  N_E222_1 --> N_E223_1
  N_E222_1 --> N_E224_1
  N_E222_1 --> N_E226_1
  N_E223_1 --> N_E224_1
  N_E224_1 --> N_E225_1
  N_E225_1 --> N_E227_1
  N_E226_1 --> N_E229_1
  N_E227_1 --> N_E227_2
  N_E227_2 --> N_E228_1
  N_E228_1 --> N_E229_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC012` | `starts_together` | `E192.1` | `E192.2` | `E193.1` | `E193.2` |
| `CC013` | `starts_together` | `E201.1` | `E201.1` | `E202.1` | `E202.1` |
| `CC014` | `starts_together` | `E205.1` | `E205.1` | `E206.1` | `E206.1` |
| `CC015` | `starts_together` | `E208.1` | `E208.1` | `E209.1` | `E209.1` |
| `CC016` | `starts_together` | `E213.1` | `E213.1` | `E214.1` | `E214.1` |

## Asset and Presentation Breakdown

Logic records without a holder are not placed on the map; physical documents and markers are located by their real holder.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A143` | notice_clerk | Notice Clerk | Assets/objects/Li/investigator.json |
| `A144` | notice_wall_copy | Notice-Wall Notice Copy | Assets/objects/Li/document.json |
| `A145` | notice_a_copy | Alley A Notice Copy | Assets/objects/Li/document.json |
| `A146` | notice_b_copy | Alley B Notice Copy | Assets/objects/Li/document.json |
| `A147` | notice_book | Notice-Posting Ledger | Assets/objects/Li/document.json |
| `A148` | sale_site | Inner-City Grain Shed | Assets/objects/Li/marker.json |
| `A149` | release_tally | Homeward Pass | Assets/objects/Li/document.json |
| `A150` | sale_batch | This Round's 200-Shi Flat-Sale In-Transit Batch | Assets/objects/Li/supply_sack.json |
| `A151` | grain_sold | Grain Batch Already Sold to Civilians | Assets/objects/Li/supply_sack.json |
| `A152` | buyers | Grain-Buying Civilians Who Have Paid | Assets/objects/Li/civilian.json |
| `A153` | sale_book | Flat-Sale Ledger | Assets/objects/Li/document.json |
| `A154` | grain_transfer | City Granary Replenishment Grain Batch | Assets/objects/Li/supply_sack.json |
| `A155` | new_garrison | Relief Garrison | Assets/objects/Li/guard.json |
| `A156` | defense_control | City-Defense Takeover Command Post | Assets/objects/Li/marker.json |
| `A157` | damage_book | Battle Damage Ledger | Assets/objects/Li/document.json |
| `A158` | march_book | Troop-Withdrawal Departure Ledger | Assets/objects/Li/document.json |
| `A159` | archive_book | Battle Report Archive Record | Assets/objects/Li/document.json |
