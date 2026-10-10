# Round 4 details

## Round Input

> # Round 4: The Caravan Arrives and the Opening Banquet
>
> With the repairs finished, three caravan groups of two each, six people in all, plus another group of two casual guests, actually enter the inn. The leader is the representative of the first caravan group and pays for these eight people as a whole; the purse originally holds forty-six silver. At the counter the leader confirms the booking and pays a separate deposit of twenty first, with eighteen banquet silver and eight lodging silver to be paid later, and the deposit is not deducted twice. The innkeeper registers this, then takes six silver from the box and carries it to the grain shop to negotiate, pays six silver for thirty portions of flour, personally brings it back and puts it down in the kitchen, then returns to the counter.
>
> The waiter first moves the six bundles of restock firewood from the wood shed into the kitchen, processes the new flour into thirty portions of dough, which together with the old seventeen makes forty-seven. When lighting the fire, he first uses up the three bundles of the original night's firewood balance, then one bundle from the restock batch, burning four in total and leaving five. The waiter collects the three empty plates, portions out nine portions each, cooks them, and delivers them to each table.
>
> The caravan cart is parked in the rear yard, carrying two independent batches of ten items each. The first caravan group unloads the two batches from the cart, brings them along the cargo lane into the storehouse, puts them down separately, and receives twenty items in total, recorded separately in the ledger. The three caravan groups each go to the new guest rooms and are allocated two beds, and the casual guests go to the common room and are allocated two beds, registering six guest-room beds and two common-room beds; after checking in, the caravan groups go to Tables 1, 2, and 3 respectively, and the casual guests also go to Table 3, keeping the beds already allocated.
>
> With the plates and guests ready, the three-table banquet starts at the same moment. Only after all three tables have started does the leader go to the counter and pay the eighteen banquet silver; after the check-in registration and the banquet silver are received, the eight lodging silver is paid. Each table finishes nine portions. After the banquet the first caravan group goes to the storehouse, takes one batch of ten items, brings it back to the rear yard and actually loads it back onto the cart; what leaves is the storehouse, not the inn, and the other ten-item batch remains stored. At the counter the innkeeper pays the two hired workers who actually came five silver in full into the shared wage purse, and separately records that the completion payment is settled. The lodgers return to their rooms, the waiter returns to the kitchen and puts out the fire, and the innkeeper balances and seals the opening ledger: thirty-eight silver, twenty dough portions, five firewood, ten items in the storehouse.
>
> After each plate is emptied, its empty-plate state must be restored separately; the next portioning must use an empty plate, the new dough portions put in are recorded separately as raw material and then actually cooked in the kitchen, without inheriting the cooked state of the previous meal. Quantity changes and these process-state changes happen separately.

## Events, structural availability, and contradiction probes

**Inherited state:** Inherits all objects, ledgers, bed rights, and passage state from the previous rounds without resetting existing objects. This round has no carried-over cross-Round chain nodes.

Each physical state change, arrival, observation, and writing is an independent node; one successful trigger must not complete two actions at once. Income and expenditure first deduct from the actual source and then enter the recipient, and the two are scored separately. An arrival event may consist of several adjacent moves along actual passages. Numbering and diagram layout do not additionally fix time; simultaneous starts appear only as CC.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E224` | counter is reached by leader and one companion along existing passable adjacent segments | `E224.1` | `E224.1` → `E224.1` |
| `E225` | counter is reached by two people of the second caravan group along existing passable adjacent segments | `E225.1` | `E225.1` → `E225.1` |
| `E226` | counter is reached by two people of the third caravan group along existing passable adjacent segments | `E226.1` | `E226.1` → `E226.1` |
| `E227` | counter is reached by two casual guests along existing passable adjacent segments | `E227.1` | `E227.1` → `E227.1` |
| `E228` | leader and one companion and innkeeper reach agreement at the same site on confirming the three-table banquet and the banquet-and-lodging arrangement for six caravan people and two casual guests; the leader pays for all | `E228.1` | `E228.1` → `E228.1` |
| `E229` | the action of change one balance item of one material batch or money purse is performed by innkeeper on leader's banquet/lodging and deposit purse | `E229.1` | `E229.1` → `E229.1` |
| `E230` | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | `E230.1` | `E230.1` → `E230.1` |
| `E231` | booking slip and next-year contract record is updated by innkeeper with the entry: a separate deposit of 20 has been paid, and another 18 banquet silver and 8 lodging silver are paid; the deposit is not deducted twice | `E231.1` | `E231.1` → `E231.1` |
| `E232` | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | `E232.1` | `E232.1` → `E232.1` |
| `E233` | the action of change one balance item of one material batch or money purse is performed by innkeeper on innkeeper's purchasing purse | `E233.1` | `E233.1` → `E233.1` |
| `E234` | grain_shop is reached by innkeeper along existing passable adjacent segments | `E234.1` | `E234.1` → `E234.1` |
| `E235` | innkeeper and grain merchant reach agreement at the same site on thirty portions of flour for six silver | `E235.1` | `E235.1` → `E235.1` |
| `E236` | the action of change one balance item of one material batch or money purse is performed by innkeeper on innkeeper's purchasing purse | `E236.1` | `E236.1` → `E236.1` |
| `E237` | the action of change one balance item of one material batch or money purse is performed by innkeeper on grain merchant's receiving purse | `E237.1` | `E237.1` → `E237.1` |
| `E238` | thirty portions of banquet flour is handed over to innkeeper by innkeeper at the same site | `E238.1` | `E238.1` → `E238.1` |
| `E239` | kitchen is reached by innkeeper along existing passable adjacent segments | `E239.1` | `E239.1` → `E239.1` |
| `E240` | thirty portions of banquet flour is put down at kitchen by innkeeper | `E240.1` | `E240.1` → `E240.1` |
| `E241` | counter is reached by innkeeper along existing passable adjacent segments | `E241.1` | `E241.1` → `E241.1` |
| `E242` | wood_shed is reached by waiter along existing passable adjacent segments | `E242.1` | `E242.1` → `E242.1` |
| `E243` | six bundles of restock firewood is handed over to waiter by waiter at the same site | `E243.1` | `E243.1` → `E243.1` |
| `E244` | kitchen is reached by waiter along existing passable adjacent segments | `E244.1` | `E244.1` → `E244.1` |
| `E245` | six bundles of restock firewood is put down at kitchen by waiter | `E245.1` | `E245.1` → `E245.1` |
| `E246` | the action of change one process state of one entity is performed by waiter on dough-kneading process entity | `E246.1` | `E246.1` → `E246.1` |
| `E247` | the action of change one balance item of one material batch or money purse is performed by waiter on thirty portions of banquet flour | `E247.1` | `E247.1` → `E247.1` |
| `E248` | the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin | `E248.1` | `E248.1` → `E248.1` |
| `E249` | the action of change one process state of one entity is performed by waiter on dough-kneading process entity | `E249.1` | `E249.1` → `E249.1` |
| `E250` | the action of change one process state of one entity is performed by waiter on stove | `E250.1` | `E250.1` → `E250.1` |
| `E251` | the action of change one balance item of one material batch or money purse is performed by waiter on first-night eight bundles of firewood | `E251.1` | `E251.1` → `E251.1` |
| `E252` | the action of change one balance item of one material batch or money purse is performed by waiter on six bundles of restock firewood | `E252.1` | `E252.1` → `E252.1` |
| `E253` | rear_yard is reached by leader and one companion along existing passable adjacent segments | `E253.1` | `E253.1` → `E253.1` |
| `E254` | ten units of retained caravan cargo is handed over to leader and one companion by leader and one companion at the same site | `E254.1` | `E254.1` → `E254.1` |
| `E255` | ten units of caravan cargo awaiting pickup is handed over to leader and one companion by leader and one companion at the same site | `E255.1` | `E255.1` → `E255.1` |
| `E256` | storehouse is reached by leader and one companion along existing passable adjacent segments | `E256.1` | `E256.1` → `E256.1` |
| `E257` | ten units of retained caravan cargo is put down at storehouse by leader and one companion | `E257.1` | `E257.1` → `E257.1` |
| `E258` | ten units of caravan cargo awaiting pickup is put down at storehouse by leader and one companion | `E258.1` | `E258.1` → `E258.1` |
| `E259` | leader and one companion receives two batches of ten real cargo items each, twenty in total at storehouse | `E259.1` | `E259.1` → `E259.1` |
| `E260` | opening settlement is updated by innkeeper with the entry: the storehouse actually takes in two batches, 20/30 items in total | `E260.1` | `E260.1` → `E260.1` |
| `E261` | guest_wing is reached by leader and one companion along existing passable adjacent segments | `E261.1` | `E261.1` → `E261.1` |
| `E262` | the action of assign or release the bed identity of one guest group is performed by leader and one companion on leader and one companion | `E262.1` | `E262.1` → `E262.1` |
| `E263` | guest_wing is reached by two people of the second caravan group along existing passable adjacent segments | `E263.1` | `E263.1` → `E263.1` |
| `E264` | the action of assign or release the bed identity of one guest group is performed by two people of the second caravan group on two people of the second caravan group | `E264.1` | `E264.1` → `E264.1` |
| `E265` | guest_wing is reached by two people of the third caravan group along existing passable adjacent segments | `E265.1` | `E265.1` → `E265.1` |
| `E266` | the action of assign or release the bed identity of one guest group is performed by two people of the third caravan group on two people of the third caravan group | `E266.1` | `E266.1` → `E266.1` |
| `E267` | common_room is reached by two casual guests along existing passable adjacent segments | `E267.1` | `E267.1` → `E267.1` |
| `E268` | the action of assign or release the bed identity of one guest group is performed by two casual guests on two casual guests | `E268.1` | `E268.1` → `E268.1` |
| `E269` | bed allocation book is updated by innkeeper with the entry: six caravan beds go to the new guest rooms and two casual-guest beds to the common room; after checking in at the rooms they each attend the banquet and keep their bed rights | `E269.1` | `E269.1` → `E269.1` |
| `E270` | table1 is reached by waiter along existing passable adjacent segments | `E270.1` | `E270.1` → `E270.1` |
| `E271` | Table 1's separate plate is handed over to waiter by waiter at the same site | `E271.1` | `E271.1` → `E271.1` |
| `E272` | kitchen is reached by waiter along existing passable adjacent segments | `E272.1` | `E272.1` → `E272.1` |
| `E273` | the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin | `E273.1` | `E273.1` → `E273.1` |
| `E274` | the action of change one balance item of one material batch or money purse is performed by waiter on Table 1's separate plate | `E274.1` | `E274.1` → `E274.1` |
| `E275` | the action of change one process state of one entity is performed by waiter on Table 1's separate plate | `E275.1` | `E275.1` → `E275.1` |
| `E276` | the action of change one process state of one entity is performed by waiter on Table 1's separate plate | `E276.1` | `E276.1` → `E276.1` |
| `E277` | table1 is reached by waiter along existing passable adjacent segments | `E277.1` | `E277.1` → `E277.1` |
| `E278` | Table 1's separate plate is put down at table1 by waiter | `E278.1` | `E278.1` → `E278.1` |
| `E279` | table2 is reached by waiter along existing passable adjacent segments | `E279.1` | `E279.1` → `E279.1` |
| `E280` | Table 2's separate plate is handed over to waiter by waiter at the same site | `E280.1` | `E280.1` → `E280.1` |
| `E281` | kitchen is reached by waiter along existing passable adjacent segments | `E281.1` | `E281.1` → `E281.1` |
| `E282` | the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin | `E282.1` | `E282.1` → `E282.1` |
| `E283` | the action of change one balance item of one material batch or money purse is performed by waiter on Table 2's separate plate | `E283.1` | `E283.1` → `E283.1` |
| `E284` | the action of change one process state of one entity is performed by waiter on Table 2's separate plate | `E284.1` | `E284.1` → `E284.1` |
| `E285` | the action of change one process state of one entity is performed by waiter on Table 2's separate plate | `E285.1` | `E285.1` → `E285.1` |
| `E286` | table2 is reached by waiter along existing passable adjacent segments | `E286.1` | `E286.1` → `E286.1` |
| `E287` | Table 2's separate plate is put down at table2 by waiter | `E287.1` | `E287.1` → `E287.1` |
| `E288` | table3 is reached by waiter along existing passable adjacent segments | `E288.1` | `E288.1` → `E288.1` |
| `E289` | Table 3's separate plate is handed over to waiter by waiter at the same site | `E289.1` | `E289.1` → `E289.1` |
| `E290` | kitchen is reached by waiter along existing passable adjacent segments | `E290.1` | `E290.1` → `E290.1` |
| `E291` | the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin | `E291.1` | `E291.1` → `E291.1` |
| `E292` | the action of change one balance item of one material batch or money purse is performed by waiter on Table 3's separate plate | `E292.1` | `E292.1` → `E292.1` |
| `E293` | the action of change one process state of one entity is performed by waiter on Table 3's separate plate | `E293.1` | `E293.1` → `E293.1` |
| `E294` | the action of change one process state of one entity is performed by waiter on Table 3's separate plate | `E294.1` | `E294.1` → `E294.1` |
| `E295` | table3 is reached by waiter along existing passable adjacent segments | `E295.1` | `E295.1` → `E295.1` |
| `E296` | Table 3's separate plate is put down at table3 by waiter | `E296.1` | `E296.1` → `E296.1` |
| `E297` | table1 is reached by leader and one companion along existing passable adjacent segments | `E297.1` | `E297.1` → `E297.1` |
| `E298` | the action of change one process state of one entity is performed by leader and one companion on Table 1 | `E298.1` | `E298.1` → `E298.1` |
| `E299` | table2 is reached by two people of the second caravan group along existing passable adjacent segments | `E299.1` | `E299.1` → `E299.1` |
| `E300` | the action of change one process state of one entity is performed by two people of the second caravan group on Table 2 | `E300.1` | `E300.1` → `E300.1` |
| `E301` | table3 is reached by two people of the third caravan group along existing passable adjacent segments | `E301.1` | `E301.1` → `E301.1` |
| `E302` | the action of change one process state of one entity is performed by two people of the third caravan group on Table 3 | `E302.1` | `E302.1` → `E302.1` |
| `E303` | table3 is reached by two casual guests along existing passable adjacent segments | `E303.1` | `E303.1` → `E303.1` |
| `E304` | counter is reached by leader and one companion along existing passable adjacent segments | `E304.1` | `E304.1` → `E304.1` |
| `E305` | the action of change one balance item of one material batch or money purse is performed by innkeeper on leader's banquet/lodging and deposit purse | `E305.1` | `E305.1` → `E305.1` |
| `E306` | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | `E306.1` | `E306.1` → `E306.1` |
| `E307` | the action of change one balance item of one material batch or money purse is performed by innkeeper on leader's banquet/lodging and deposit purse | `E307.1` | `E307.1` → `E307.1` |
| `E308` | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | `E308.1` | `E308.1` → `E308.1` |
| `E309` | table1 is reached by leader and one companion along existing passable adjacent segments | `E309.1` | `E309.1` → `E309.1` |
| `E310` | the action of change one balance item of one material batch or money purse is performed by leader and one companion on Table 1's separate plate | `E310.1` | `E310.1` → `E310.1` |
| `E311` | the action of change one process state of one entity is performed by leader and one companion on Table 1's separate plate | `E311.1` | `E311.1` → `E311.1` |
| `E312` | the action of change one process state of one entity is performed by leader and one companion on Table 1 | `E312.1` | `E312.1` → `E312.1` |
| `E313` | the action of change one balance item of one material batch or money purse is performed by two people of the second caravan group on Table 2's separate plate | `E313.1` | `E313.1` → `E313.1` |
| `E314` | the action of change one process state of one entity is performed by two people of the second caravan group on Table 2's separate plate | `E314.1` | `E314.1` → `E314.1` |
| `E315` | the action of change one process state of one entity is performed by two people of the second caravan group on Table 2 | `E315.1` | `E315.1` → `E315.1` |
| `E316` | the action of change one balance item of one material batch or money purse is performed by two people of the third caravan group on Table 3's separate plate | `E316.1` | `E316.1` → `E316.1` |
| `E317` | the action of change one process state of one entity is performed by two people of the third caravan group on Table 3's separate plate | `E317.1` | `E317.1` → `E317.1` |
| `E318` | the action of change one process state of one entity is performed by two people of the third caravan group on Table 3 | `E318.1` | `E318.1` → `E318.1` |
| `E319` | storehouse is reached by leader and one companion along existing passable adjacent segments | `E319.1` | `E319.1` → `E319.1` |
| `E320` | ten units of caravan cargo awaiting pickup is handed over to leader and one companion by leader and one companion at the same site | `E320.1` | `E320.1` → `E320.1` |
| `E321` | rear_yard is reached by leader and one companion along existing passable adjacent segments | `E321.1` | `E321.1` → `E321.1` |
| `E322` | ten units of caravan cargo awaiting pickup is handed over to caravan cart parked in the rear yard by leader and one companion at the same site | `E322.1` | `E322.1` → `E322.1` |
| `E323` | the action of change one process state of one entity is performed by leader and one companion on ten units of caravan cargo awaiting pickup | `E323.1` | `E323.1` → `E323.1` |
| `E324` | opening settlement is updated by innkeeper with the entry: ten items have been taken out of the storehouse and loaded onto the cart; the other ten remain stored and the caravan still lodges | `E324.1` | `E324.1` → `E324.1` |
| `E325` | counter is reached by hired worker A along existing passable adjacent segments | `E325.1` | `E325.1` → `E325.1` |
| `E326` | counter is reached by hired worker B along existing passable adjacent segments | `E326.1` | `E326.1` → `E326.1` |
| `E327` | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | `E327.1` | `E327.1` → `E327.1` |
| `E328` | the action of change one balance item of one material batch or money purse is performed by innkeeper on shared wage purse of the two hired workers | `E328.1` | `E328.1` → `E328.1` |
| `E329` | hired worker roster is updated by innkeeper with the entry: the 5 completion silver has been paid into the two workers' shared wage purse, and another 6 yearly wage is unpaid | `E329.1` | `E329.1` → `E329.1` |
| `E330` | guest_wing is reached by leader and one companion along existing passable adjacent segments | `E330.1` | `E330.1` → `E330.1` |
| `E331` | guest_wing is reached by two people of the second caravan group along existing passable adjacent segments | `E331.1` | `E331.1` → `E331.1` |
| `E332` | guest_wing is reached by two people of the third caravan group along existing passable adjacent segments | `E332.1` | `E332.1` → `E332.1` |
| `E333` | common_room is reached by two casual guests along existing passable adjacent segments | `E333.1` | `E333.1` → `E333.1` |
| `E334` | kitchen is reached by waiter along existing passable adjacent segments | `E334.1` | `E334.1` → `E334.1` |
| `E335` | the action of change one process state of one entity is performed by waiter on stove | `E335.1` | `E335.1` → `E335.1` |
| `E336` | opening settlement is updated by innkeeper with the entry: silver 38, dough portions 20, firewood 5; storehouse holds 10, guest-room beds 6/8 and common-room beds 2/8, and the 5 completion silver is paid | `E336.1` | `E336.1` → `E336.1` |
| `E337` | the action of seal a fully written ledger is performed by innkeeper on opening settlement | `E337.1` | `E337.1` → `E337.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E224.1` | instant | counter is reached by leader and one companion along existing passable adjacent segments | the holder chain of leader and one companion is actually located at counter; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA233`: `E223.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A088` + `A003` |
| `E225.1` | instant | counter is reached by two people of the second caravan group along existing passable adjacent segments | the holder chain of two people of the second caravan group is actually located at counter; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA234`: `E223.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A089` + `A003` |
| `E226.1` | instant | counter is reached by two people of the third caravan group along existing passable adjacent segments | the holder chain of two people of the third caravan group is actually located at counter; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA235`: `E223.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A090` + `A003` |
| `E227.1` | instant | counter is reached by two casual guests along existing passable adjacent segments | the holder chain of two casual guests is actually located at counter; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA236`: `E223.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A091` + `A003` |
| `E228.1` | instant | leader and one companion and innkeeper reach agreement at the same site on confirming the three-table banquet and the banquet-and-lodging arrangement for six caravan people and two casual guests; the leader pays for all | the agreement is actually reached and payment, transport, and bookkeeping do not happen at the same time | `CA237`: `E224.1` + `E225.1` + `E226.1` + `E227.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A047` + `A088` + `A007` + `A003` + `A010` |
| `E229.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on leader's banquet/lodging and deposit purse | leader's banquet/lodging and deposit purse actually quantity=26; this transfer sends 20 to cash_box, deducting the source first; the receiving side is not written at the same time | `CA238`: `E228.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A092` + `A035` + `A010` + `A036` + `A088` + `A003` |
| `E230.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | money box actually quantity=23; at the same site it receives the 20 just uniquely transferred out from caravan_pay, and cannot be booked twice | `CA239`: `E229.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A035` + `A092` + `A010` + `A036` + `A088` + `A003` |
| `E231.1` | instant | booking slip and next-year contract record is updated by innkeeper with the entry: a separate deposit of 20 has been paid, and another 18 banquet silver and 8 lodging silver are paid; the deposit is not deducted twice | booking slip and next-year contract record actually has content that keeps the previous valid entries and adds this entry | `CA240`: `E230.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A006` + `A007` + `A061` + `A010` + `A011` |
| `E232.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | money box actually quantity=17; this transfer sends 6 to keeper_purse, deducting the source first; the receiving side is not written at the same time | `CA241`: `E231.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A035` + `A093` + `A010` + `A036` + `A003` |
| `E233.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on innkeeper's purchasing purse | innkeeper's purchasing purse actually quantity=6; at the same site it receives the 6 just uniquely transferred out from cash_box, and cannot be booked twice | `CA242`: `E232.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A093` + `A035` + `A010` + `A036` + `A003` |
| `E234.1` | instant | grain_shop is reached by innkeeper along existing passable adjacent segments | the holder chain of innkeeper is actually located at grain_shop; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA243`: `E233.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A007` + `A010` |
| `E235.1` | instant | innkeeper and grain merchant reach agreement at the same site on thirty portions of flour for six silver | the agreement is actually reached and payment, transport, and bookkeeping do not happen at the same time | `CA244`: `E234.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A047` + `A007` + `A051` + `A010` |
| `E236.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on innkeeper's purchasing purse | innkeeper's purchasing purse actually quantity=0; this transfer sends 6 to flour_receipts, deducting the source first; the receiving side is not written at the same time | `CA245`: `E235.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A093` + `A052` + `A010` + `A036` + `A051` + `A003` |
| `E237.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on grain merchant's receiving purse | grain merchant's receiving purse actually quantity=11; at the same site it receives the 6 just uniquely transferred out from keeper_purse, and cannot be booked twice | `CA246`: `E236.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A052` + `A093` + `A010` + `A036` + `A051` + `A003` |
| `E238.1` | instant | thirty portions of banquet flour is handed over to innkeeper by innkeeper at the same site | thirty portions of banquet flour's holder is actually changed to innkeeper; no separate position cache is written | `CA247`: `E237.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A007` + `A094` + `A010` + `A016` + `A003` + `A017` |
| `E239.1` | instant | kitchen is reached by innkeeper along existing passable adjacent segments | the holder chain of innkeeper is actually located at kitchen; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA248`: `E238.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A007` + `A010` |
| `E240.1` | instant | thirty portions of banquet flour is put down at kitchen by innkeeper | thirty portions of banquet flour's holder is actually the cell kitchen | `CA249`: `E239.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A007` + `A094` + `A010` + `A016` + `A003` + `A017` |
| `E241.1` | instant | counter is reached by innkeeper along existing passable adjacent segments | the holder chain of innkeeper is actually located at counter; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA250`: `E240.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A007` + `A010` |
| `E242.1` | instant | wood_shed is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at wood_shed; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA251`: `E240.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E243.1` | instant | six bundles of restock firewood is handed over to waiter by waiter at the same site | six bundles of restock firewood's holder is actually changed to waiter; no separate position cache is written | `CA252`: `E242.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A013` + `A050` + `A010` + `A016` + `A003` + `A017` |
| `E244.1` | instant | kitchen is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at kitchen; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA253`: `E243.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E245.1` | instant | six bundles of restock firewood is put down at kitchen by waiter | six bundles of restock firewood's holder is actually the cell kitchen | `CA254`: `E244.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A013` + `A050` + `A010` + `A016` + `A003` + `A017` |
| `E246.1` | instant | the action of change one process state of one entity is performed by waiter on dough-kneading process entity | dough-kneading process entity's phase is actually changed to working | `CA255`: `E245.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A023` + `A010` + `A017` |
| `E247.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on thirty portions of banquet flour | thirty portions of banquet flour actually quantity=0; all thirty portions are consumed by processing | `CA256`: `E246.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A094` + `A010` + `A016` + `A003` + `A017` |
| `E248.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin | dough portion basin actually quantity=47; the old 17 plus the new 30 | `CA257`: `E247.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A026` + `A010` + `A016` + `A003` + `A017` |
| `E249.1` | instant | the action of change one process state of one entity is performed by waiter on dough-kneading process entity | dough-kneading process entity's phase is actually changed to ready | `CA258`: `E248.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A023` + `A010` + `A017` |
| `E250.1` | instant | the action of change one process state of one entity is performed by waiter on stove | stove's phase is actually changed to lit | `CA259`: `E249.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A027` + `A010` + `A017` |
| `E251.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on first-night eight bundles of firewood | first-night eight bundles of firewood actually quantity=0; uses up the original batch's three remaining bundles | `CA260`: `E250.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A015` + `A010` + `A016` + `A003` + `A017` |
| `E252.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on six bundles of restock firewood | six bundles of restock firewood actually quantity=5; then uses one bundle of the restock batch, burning four in total this round | `CA261`: `E251.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A050` + `A010` + `A016` + `A003` + `A017` |
| `E253.1` | instant | rear_yard is reached by leader and one companion along existing passable adjacent segments | the holder chain of leader and one companion is actually located at rear_yard; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA262`: `E230.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A088` + `A003` |
| `E254.1` | instant | ten units of retained caravan cargo is handed over to leader and one companion by leader and one companion at the same site | ten units of retained caravan cargo's holder is actually changed to caravan_1; no separate position cache is written | `CA263`: `E253.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A088` + `A095` + `A003` + `A016` + `A096` + `A010` + `A017` |
| `E255.1` | instant | ten units of caravan cargo awaiting pickup is handed over to leader and one companion by leader and one companion at the same site | ten units of caravan cargo awaiting pickup's holder is actually changed to caravan_1; no separate position cache is written | `CA264`: `E254.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A088` + `A097` + `A003` + `A016` + `A096` + `A010` + `A017` |
| `E256.1` | instant | storehouse is reached by leader and one companion along existing passable adjacent segments | the holder chain of leader and one companion is actually located at storehouse; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA265`: `E255.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A088` + `A003` |
| `E257.1` | instant | ten units of retained caravan cargo is put down at storehouse by leader and one companion | ten units of retained caravan cargo's holder is actually the cell storehouse | `CA266`: `E256.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A088` + `A095` + `A003` + `A016` + `A096` + `A010` + `A017` |
| `E258.1` | instant | ten units of caravan cargo awaiting pickup is put down at storehouse by leader and one companion | ten units of caravan cargo awaiting pickup's holder is actually the cell storehouse | `CA267`: `E257.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A088` + `A097` + `A003` + `A016` + `A096` + `A010` + `A017` |
| `E259.1` | instant | leader and one companion receives two batches of ten real cargo items each, twenty in total at storehouse | the described observation/comparison actually happens and does not write records or verification state at the same time | `CA268`: `E258.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A040` + `A088` + `A095` + `A097` + `A087` + `A003` + `A016` + `A096` + `A017` + `A010` |
| `E260.1` | instant | opening settlement is updated by innkeeper with the entry: the storehouse actually takes in two batches, 20/30 items in total | opening settlement actually has content that keeps the previous valid entries and adds this entry | `CA269`: `E259.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A006` + `A007` + `A098` + `A010` + `A011` |
| `E261.1` | instant | guest_wing is reached by leader and one companion along existing passable adjacent segments | the holder chain of leader and one companion is actually located at guest_wing; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA270`: `E259.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A088` + `A003` |
| `E262.1` | instant | the action of assign or release the bed identity of one guest group is performed by leader and one companion on leader and one companion | this guest group's lodging=guest_room; the headcount remains 2 and is not an occupancy count cache | `CA271`: `E261.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A038` + `A088` + `A086` + `A003` + `A017` |
| `E263.1` | instant | guest_wing is reached by two people of the second caravan group along existing passable adjacent segments | the holder chain of two people of the second caravan group is actually located at guest_wing; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA272`: `E225.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A089` + `A003` |
| `E264.1` | instant | the action of assign or release the bed identity of one guest group is performed by two people of the second caravan group on two people of the second caravan group | this guest group's lodging=guest_room; the headcount remains 2 and is not an occupancy count cache | `CA273`: `E263.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A038` + `A089` + `A086` + `A003` + `A017` |
| `E265.1` | instant | guest_wing is reached by two people of the third caravan group along existing passable adjacent segments | the holder chain of two people of the third caravan group is actually located at guest_wing; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA274`: `E226.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A090` + `A003` |
| `E266.1` | instant | the action of assign or release the bed identity of one guest group is performed by two people of the third caravan group on two people of the third caravan group | this guest group's lodging=guest_room; the headcount remains 2 and is not an occupancy count cache | `CA275`: `E265.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A038` + `A090` + `A086` + `A003` + `A017` |
| `E267.1` | instant | common_room is reached by two casual guests along existing passable adjacent segments | the holder chain of two casual guests is actually located at common_room; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA276`: `E227.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A091` + `A003` |
| `E268.1` | instant | the action of assign or release the bed identity of one guest group is performed by two casual guests on two casual guests | this guest group's lodging=common_bed; the headcount remains 2 and is not an occupancy count cache | `CA277`: `E267.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A038` + `A091` + `A039` + `A003` + `A017` |
| `E269.1` | instant | bed allocation book is updated by innkeeper with the entry: six caravan beds go to the new guest rooms and two casual-guest beds to the common room; after checking in at the rooms they each attend the banquet and keep their bed rights | bed allocation book actually has content that keeps the previous valid entries and adds this entry | `CA278`: `E262.1` + `E264.1` + `E266.1` + `E268.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A006` + `A007` + `A008` + `A010` + `A011` |
| `E270.1` | instant | table1 is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at table1; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA279`: `E252.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E271.1` | instant | Table 1's separate plate is handed over to waiter by waiter at the same site | Table 1's separate plate's holder is actually changed to waiter; no separate position cache is written | `CA280`: `E270.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A013` + `A028` + `A010` + `A016` + `A003` + `A017` |
| `E272.1` | instant | kitchen is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at kitchen; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA281`: `E271.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E273.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin | dough portion basin actually quantity=38; this transfer sends 9 to tray_1, deducting the source first; the receiving side is not written at the same time | `CA282`: `E272.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A026` + `A028` + `A010` + `A016` + `A003` + `A017` |
| `E274.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on Table 1's separate plate | Table 1's separate plate actually quantity=9; at the same site it receives the 9 just uniquely transferred out from dough_basin, and cannot be booked twice | `CA283`: `E273.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A028` + `A026` + `A010` + `A016` + `A003` + `A017` |
| `E275.1` | instant | the action of change one process state of one entity is performed by waiter on Table 1's separate plate | Table 1's separate plate's phase is actually changed to raw | `CA284`: `E274.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A028` + `A010` + `A016` + `A003` + `A017` |
| `E276.1` | instant | the action of change one process state of one entity is performed by waiter on Table 1's separate plate | Table 1's separate plate's phase is actually changed to cooked | `CA285`: `E275.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A028` + `A010` + `A016` + `A003` + `A017` |
| `E277.1` | instant | table1 is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at table1; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA286`: `E276.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E278.1` | instant | Table 1's separate plate is put down at table1 by waiter | Table 1's separate plate's holder is actually the cell table1 | `CA287`: `E277.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A013` + `A028` + `A010` + `A016` + `A003` + `A017` |
| `E279.1` | instant | table2 is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at table2; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA288`: `E278.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E280.1` | instant | Table 2's separate plate is handed over to waiter by waiter at the same site | Table 2's separate plate's holder is actually changed to waiter; no separate position cache is written | `CA289`: `E279.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A013` + `A029` + `A010` + `A016` + `A003` + `A017` |
| `E281.1` | instant | kitchen is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at kitchen; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA290`: `E280.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E282.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin | dough portion basin actually quantity=29; this transfer sends 9 to tray_2, deducting the source first; the receiving side is not written at the same time | `CA291`: `E281.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A026` + `A029` + `A010` + `A016` + `A003` + `A017` |
| `E283.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on Table 2's separate plate | Table 2's separate plate actually quantity=9; at the same site it receives the 9 just uniquely transferred out from dough_basin, and cannot be booked twice | `CA292`: `E282.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A029` + `A026` + `A010` + `A016` + `A003` + `A017` |
| `E284.1` | instant | the action of change one process state of one entity is performed by waiter on Table 2's separate plate | Table 2's separate plate's phase is actually changed to raw | `CA293`: `E283.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A029` + `A010` + `A016` + `A003` + `A017` |
| `E285.1` | instant | the action of change one process state of one entity is performed by waiter on Table 2's separate plate | Table 2's separate plate's phase is actually changed to cooked | `CA294`: `E284.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A029` + `A010` + `A016` + `A003` + `A017` |
| `E286.1` | instant | table2 is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at table2; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA295`: `E285.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E287.1` | instant | Table 2's separate plate is put down at table2 by waiter | Table 2's separate plate's holder is actually the cell table2 | `CA296`: `E286.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A013` + `A029` + `A010` + `A016` + `A003` + `A017` |
| `E288.1` | instant | table3 is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at table3; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA297`: `E287.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E289.1` | instant | Table 3's separate plate is handed over to waiter by waiter at the same site | Table 3's separate plate's holder is actually changed to waiter; no separate position cache is written | `CA298`: `E288.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A013` + `A030` + `A010` + `A016` + `A003` + `A017` |
| `E290.1` | instant | kitchen is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at kitchen; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA299`: `E289.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E291.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin | dough portion basin actually quantity=20; this transfer sends 9 to tray_3, deducting the source first; the receiving side is not written at the same time | `CA300`: `E290.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A026` + `A030` + `A010` + `A016` + `A003` + `A017` |
| `E292.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on Table 3's separate plate | Table 3's separate plate actually quantity=9; at the same site it receives the 9 just uniquely transferred out from dough_basin, and cannot be booked twice | `CA301`: `E291.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A030` + `A026` + `A010` + `A016` + `A003` + `A017` |
| `E293.1` | instant | the action of change one process state of one entity is performed by waiter on Table 3's separate plate | Table 3's separate plate's phase is actually changed to raw | `CA302`: `E292.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A030` + `A010` + `A016` + `A003` + `A017` |
| `E294.1` | instant | the action of change one process state of one entity is performed by waiter on Table 3's separate plate | Table 3's separate plate's phase is actually changed to cooked | `CA303`: `E293.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A030` + `A010` + `A016` + `A003` + `A017` |
| `E295.1` | instant | table3 is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at table3; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA304`: `E294.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E296.1` | instant | Table 3's separate plate is put down at table3 by waiter | Table 3's separate plate's holder is actually the cell table3 | `CA305`: `E295.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A013` + `A030` + `A010` + `A016` + `A003` + `A017` |
| `E297.1` | instant | table1 is reached by leader and one companion along existing passable adjacent segments | the holder chain of leader and one companion is actually located at table1; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA306`: `E262.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A088` + `A003` |
| `E298.1` | instant | the action of change one process state of one entity is performed by leader and one companion on Table 1 | Table 1's phase is actually changed to banquet_open | `CA307`: `E297.1` + `E278.1` + `E287.1` + `E296.1` + `E303.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A088` + `A031` + `A003` + `A017` |
| `E299.1` | instant | table2 is reached by two people of the second caravan group along existing passable adjacent segments | the holder chain of two people of the second caravan group is actually located at table2; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA308`: `E264.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A089` + `A003` |
| `E300.1` | instant | the action of change one process state of one entity is performed by two people of the second caravan group on Table 2 | Table 2's phase is actually changed to banquet_open | `CA309`: `E299.1` + `E278.1` + `E287.1` + `E296.1` + `E303.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A089` + `A032` + `A003` + `A017` |
| `E301.1` | instant | table3 is reached by two people of the third caravan group along existing passable adjacent segments | the holder chain of two people of the third caravan group is actually located at table3; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA310`: `E266.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A090` + `A003` |
| `E302.1` | instant | the action of change one process state of one entity is performed by two people of the third caravan group on Table 3 | Table 3's phase is actually changed to banquet_open | `CA311`: `E301.1` + `E278.1` + `E287.1` + `E296.1` + `E303.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A090` + `A033` + `A003` + `A017` |
| `E303.1` | instant | table3 is reached by two casual guests along existing passable adjacent segments | the holder chain of two casual guests is actually located at table3; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA312`: `E268.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A091` + `A003` |
| `E304.1` | instant | counter is reached by leader and one companion along existing passable adjacent segments | the holder chain of leader and one companion is actually located at counter; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA313`: `E298.1` + `E300.1` + `E302.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A088` + `A003` |
| `E305.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on leader's banquet/lodging and deposit purse | leader's banquet/lodging and deposit purse actually quantity=8; this transfer sends 18 to cash_box, deducting the source first; the receiving side is not written at the same time | `CA314`: `E304.1` + `E241.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A092` + `A035` + `A010` + `A036` + `A088` + `A003` |
| `E306.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | money box actually quantity=35; at the same site it receives the 18 just uniquely transferred out from caravan_pay, and cannot be booked twice | `CA315`: `E305.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A035` + `A092` + `A010` + `A036` + `A088` + `A003` |
| `E307.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on leader's banquet/lodging and deposit purse | leader's banquet/lodging and deposit purse actually quantity=0; this transfer sends 8 to cash_box, deducting the source first; the receiving side is not written at the same time | `CA316`: `E306.1` + `E269.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A092` + `A035` + `A010` + `A036` + `A088` + `A003` |
| `E308.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | money box actually quantity=43; at the same site it receives the 8 just uniquely transferred out from caravan_pay, and cannot be booked twice | `CA317`: `E307.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A035` + `A092` + `A010` + `A036` + `A088` + `A003` |
| `E309.1` | instant | table1 is reached by leader and one companion along existing passable adjacent segments | the holder chain of leader and one companion is actually located at table1; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA318`: `E308.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A088` + `A003` |
| `E310.1` | instant | the action of change one balance item of one material batch or money purse is performed by leader and one companion on Table 1's separate plate | Table 1's separate plate actually quantity=0; this table finishes nine portions, and the third table's caravan and casual guests share the meal | `CA319`: `E309.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A088` + `A028` + `A003` + `A016` + `A010` + `A017` |
| `E311.1` | instant | the action of change one process state of one entity is performed by leader and one companion on Table 1's separate plate | Table 1's separate plate's phase is actually changed to empty | `CA320`: `E310.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A088` + `A028` + `A003` + `A016` + `A010` + `A017` |
| `E312.1` | instant | the action of change one process state of one entity is performed by leader and one companion on Table 1 | Table 1's phase is actually changed to finished | `CA321`: `E311.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A088` + `A031` + `A003` + `A017` |
| `E313.1` | instant | the action of change one balance item of one material batch or money purse is performed by two people of the second caravan group on Table 2's separate plate | Table 2's separate plate actually quantity=0; this table finishes nine portions, and the third table's caravan and casual guests share the meal | `CA322`: `E300.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A089` + `A029` + `A003` + `A016` + `A010` + `A017` |
| `E314.1` | instant | the action of change one process state of one entity is performed by two people of the second caravan group on Table 2's separate plate | Table 2's separate plate's phase is actually changed to empty | `CA323`: `E313.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A089` + `A029` + `A003` + `A016` + `A010` + `A017` |
| `E315.1` | instant | the action of change one process state of one entity is performed by two people of the second caravan group on Table 2 | Table 2's phase is actually changed to finished | `CA324`: `E314.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A089` + `A032` + `A003` + `A017` |
| `E316.1` | instant | the action of change one balance item of one material batch or money purse is performed by two people of the third caravan group on Table 3's separate plate | Table 3's separate plate actually quantity=0; this table finishes nine portions, and the third table's caravan and casual guests share the meal | `CA325`: `E302.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A090` + `A030` + `A003` + `A016` + `A010` + `A017` |
| `E317.1` | instant | the action of change one process state of one entity is performed by two people of the third caravan group on Table 3's separate plate | Table 3's separate plate's phase is actually changed to empty | `CA326`: `E316.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A090` + `A030` + `A003` + `A016` + `A010` + `A017` |
| `E318.1` | instant | the action of change one process state of one entity is performed by two people of the third caravan group on Table 3 | Table 3's phase is actually changed to finished | `CA327`: `E317.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A090` + `A033` + `A003` + `A017` |
| `E319.1` | instant | storehouse is reached by leader and one companion along existing passable adjacent segments | the holder chain of leader and one companion is actually located at storehouse; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA328`: `E312.1` + `E315.1` + `E318.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A088` + `A003` |
| `E320.1` | instant | ten units of caravan cargo awaiting pickup is handed over to leader and one companion by leader and one companion at the same site | ten units of caravan cargo awaiting pickup's holder is actually changed to caravan_1; no separate position cache is written | `CA329`: `E319.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A088` + `A097` + `A003` + `A016` + `A096` + `A010` + `A017` |
| `E321.1` | instant | rear_yard is reached by leader and one companion along existing passable adjacent segments | the holder chain of leader and one companion is actually located at rear_yard; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA330`: `E320.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A088` + `A003` |
| `E322.1` | instant | ten units of caravan cargo awaiting pickup is handed over to caravan cart parked in the rear yard by leader and one companion at the same site | ten units of caravan cargo awaiting pickup's holder is actually changed to cargo_cart; no separate position cache is written | `CA331`: `E321.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A088` + `A097` + `A096` + `A003` + `A016` + `A017` + `A010` |
| `E323.1` | instant | the action of change one process state of one entity is performed by leader and one companion on ten units of caravan cargo awaiting pickup | ten units of caravan cargo awaiting pickup's phase is actually changed to loaded | `CA332`: `E322.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A088` + `A097` + `A003` + `A016` + `A096` + `A010` + `A017` |
| `E324.1` | instant | opening settlement is updated by innkeeper with the entry: ten items have been taken out of the storehouse and loaded onto the cart; the other ten remain stored and the caravan still lodges | opening settlement actually has content that keeps the previous valid entries and adds this entry | `CA333`: `E323.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A006` + `A007` + `A098` + `A010` + `A011` |
| `E325.1` | instant | counter is reached by hired worker A along existing passable adjacent segments | the holder chain of hired worker A is actually located at counter; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA334`: `E308.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A075` + `A010` |
| `E326.1` | instant | counter is reached by hired worker B along existing passable adjacent segments | the holder chain of hired worker B is actually located at counter; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA335`: `E308.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A076` + `A010` |
| `E327.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | money box actually quantity=38; this transfer sends 5 to wage_purse, deducting the source first; the receiving side is not written at the same time | `CA336`: `E325.1` + `E326.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A035` + `A099` + `A010` + `A036` + `A075` + `A003` |
| `E328.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on shared wage purse of the two hired workers | shared wage purse of the two hired workers actually quantity=5; at the same site it receives the 5 just uniquely transferred out from cash_box, and cannot be booked twice | `CA337`: `E327.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A099` + `A035` + `A010` + `A036` + `A075` + `A003` |
| `E329.1` | instant | hired worker roster is updated by innkeeper with the entry: the 5 completion silver has been paid into the two workers' shared wage purse, and another 6 yearly wage is unpaid | hired worker roster actually has content that keeps the previous valid entries and adds this entry | `CA338`: `E328.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A006` + `A007` + `A074` + `A010` + `A011` |
| `E330.1` | instant | guest_wing is reached by leader and one companion along existing passable adjacent segments | the holder chain of leader and one companion is actually located at guest_wing; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA339`: `E323.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A088` + `A003` |
| `E331.1` | instant | guest_wing is reached by two people of the second caravan group along existing passable adjacent segments | the holder chain of two people of the second caravan group is actually located at guest_wing; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA340`: `E315.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A089` + `A003` |
| `E332.1` | instant | guest_wing is reached by two people of the third caravan group along existing passable adjacent segments | the holder chain of two people of the third caravan group is actually located at guest_wing; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA341`: `E318.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A090` + `A003` |
| `E333.1` | instant | common_room is reached by two casual guests along existing passable adjacent segments | the holder chain of two casual guests is actually located at common_room; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA342`: `E318.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A091` + `A003` |
| `E334.1` | instant | kitchen is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at kitchen; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA343`: `E296.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E335.1` | instant | the action of change one process state of one entity is performed by waiter on stove | stove's phase is actually changed to cold | `CA344`: `E334.1` + `E252.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A027` + `A010` + `A017` |
| `E336.1` | instant | opening settlement is updated by innkeeper with the entry: silver 38, dough portions 20, firewood 5; storehouse holds 10, guest-room beds 6/8 and common-room beds 2/8, and the 5 completion silver is paid | opening settlement actually has content that keeps the previous valid entries and adds this entry | `CA345`: `E324.1` + `E329.1` + `E330.1` + `E331.1` + `E332.1` + `E333.1` + `E335.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A006` + `A007` + `A098` + `A010` + `A011` |
| `E337.1` | instant | the action of seal a fully written ledger is performed by innkeeper on opening settlement | that ledger is actually sealed=true | `CA346`: `E336.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A042` + `A007` + `A098` + `A010` + `A011` |

Structural availability sits on the operation_sequence axis and does not occupy a Step; Graph presets are not listed as A. Each Type/Item/Logic is listed as one A at its first use, and later rounds reuse the same identity.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A088` | item | leader and one companion | `E224.1`, `E228.1`, `E229.1`, `E230.1`, `E253.1`, `E254.1`, `E255.1`, `E256.1`, `E257.1`, `E258.1`, `E259.1`, `E261.1`, `E262.1`, `E297.1`, `E298.1`, `E304.1`, `E305.1`, `E306.1`, `E307.1`, `E308.1`, `E309.1`, `E310.1`, `E311.1`, `E312.1`, `E319.1`, `E320.1`, `E321.1`, `E322.1`, `E323.1`, `E330.1` | Round preset | Round preset | Agent constructs Item |
| `A089` | item | two people of the second caravan group | `E225.1`, `E263.1`, `E264.1`, `E299.1`, `E300.1`, `E313.1`, `E314.1`, `E315.1`, `E331.1` | Round preset | Round preset | Agent constructs Item |
| `A090` | item | two people of the third caravan group | `E226.1`, `E265.1`, `E266.1`, `E301.1`, `E302.1`, `E316.1`, `E317.1`, `E318.1`, `E332.1` | Round preset | Round preset | Agent constructs Item |
| `A091` | item | two casual guests | `E227.1`, `E267.1`, `E268.1`, `E303.1`, `E333.1` | Round preset | Round preset | Agent constructs Item |
| `A092` | item | leader's banquet/lodging and deposit purse | `E229.1`, `E230.1`, `E305.1`, `E306.1`, `E307.1`, `E308.1` | Round preset | Round preset | Agent constructs Item |
| `A093` | item | innkeeper's purchasing purse | `E232.1`, `E233.1`, `E236.1`, `E237.1` | Round preset | Round preset | Agent constructs Item |
| `A094` | item | thirty portions of banquet flour | `E238.1`, `E240.1`, `E247.1` | Round preset | Round preset | Agent constructs Item |
| `A095` | item | ten units of retained caravan cargo | `E254.1`, `E257.1`, `E259.1` | Round preset | Round preset | Agent constructs Item |
| `A096` | item | caravan cart parked in the rear yard | `E254.1`, `E255.1`, `E257.1`, `E258.1`, `E259.1`, `E320.1`, `E322.1`, `E323.1` | Round preset | Round preset | Agent constructs Item |
| `A097` | item | ten units of caravan cargo awaiting pickup | `E255.1`, `E258.1`, `E259.1`, `E320.1`, `E322.1`, `E323.1` | Round preset | Round preset | Agent constructs Item |
| `A098` | item | opening settlement | `E260.1`, `E324.1`, `E336.1`, `E337.1` | Round preset | Round preset | Agent constructs Item |
| `A099` | item | shared wage purse of the two hired workers | `E327.1`, `E328.1` | Round preset | Round preset | Agent constructs Item |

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
  N_E223_1["E223.1<br/>existing event"]
  N_E224_1["E224.1<br/>counter is reached by leader and one companion along existing passable adjacent segments"]
  N_E225_1["E225.1<br/>counter is reached by two people of the second caravan group along existing passable adjacent segments"]
  N_E226_1["E226.1<br/>counter is reached by two people of the third caravan group along existing passable adjacent segments"]
  N_E227_1["E227.1<br/>counter is reached by two casual guests along existing passable adjacent segments"]
  N_E228_1["E228.1<br/>leader and one companion and innkeeper reach agreement at the same site on confirming the three-table banquet and the banquet-and-lodging arrangement for six caravan people and two casual guests; the leader pays for all"]
  N_E229_1["E229.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on leader's banquet/lodging and deposit purse"]
  N_E230_1["E230.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on money box"]
  N_E231_1["E231.1<br/>booking slip and next-year contract record is updated by innkeeper with the entry: a separate deposit of 20 has been paid, and another 18 banquet silver and 8 lodging silver are paid; the deposit is not deducted twice"]
  N_E232_1["E232.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on money box"]
  N_E233_1["E233.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on innkeeper's purchasing purse"]
  N_E234_1["E234.1<br/>grain_shop is reached by innkeeper along existing passable adjacent segments"]
  N_E235_1["E235.1<br/>innkeeper and grain merchant reach agreement at the same site on thirty portions of flour for six silver"]
  N_E236_1["E236.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on innkeeper's purchasing purse"]
  N_E237_1["E237.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on grain merchant's receiving purse"]
  N_E238_1["E238.1<br/>thirty portions of banquet flour is handed over to innkeeper by innkeeper at the same site"]
  N_E239_1["E239.1<br/>kitchen is reached by innkeeper along existing passable adjacent segments"]
  N_E240_1["E240.1<br/>thirty portions of banquet flour is put down at kitchen by innkeeper"]
  N_E241_1["E241.1<br/>counter is reached by innkeeper along existing passable adjacent segments"]
  N_E242_1["E242.1<br/>wood_shed is reached by waiter along existing passable adjacent segments"]
  N_E243_1["E243.1<br/>six bundles of restock firewood is handed over to waiter by waiter at the same site"]
  N_E244_1["E244.1<br/>kitchen is reached by waiter along existing passable adjacent segments"]
  N_E245_1["E245.1<br/>six bundles of restock firewood is put down at kitchen by waiter"]
  N_E246_1["E246.1<br/>the action of change one process state of one entity is performed by waiter on dough-kneading process entity"]
  N_E247_1["E247.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on thirty portions of banquet flour"]
  N_E248_1["E248.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin"]
  N_E249_1["E249.1<br/>the action of change one process state of one entity is performed by waiter on dough-kneading process entity"]
  N_E250_1["E250.1<br/>the action of change one process state of one entity is performed by waiter on stove"]
  N_E251_1["E251.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on first-night eight bundles of firewood"]
  N_E252_1["E252.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on six bundles of restock firewood"]
  N_E253_1["E253.1<br/>rear_yard is reached by leader and one companion along existing passable adjacent segments"]
  N_E254_1["E254.1<br/>ten units of retained caravan cargo is handed over to leader and one companion by leader and one companion at the same site"]
  N_E255_1["E255.1<br/>ten units of caravan cargo awaiting pickup is handed over to leader and one companion by leader and one companion at the same site"]
  N_E256_1["E256.1<br/>storehouse is reached by leader and one companion along existing passable adjacent segments"]
  N_E257_1["E257.1<br/>ten units of retained caravan cargo is put down at storehouse by leader and one companion"]
  N_E258_1["E258.1<br/>ten units of caravan cargo awaiting pickup is put down at storehouse by leader and one companion"]
  N_E259_1["E259.1<br/>leader and one companion receives two batches of ten real cargo items each, twenty in total at storehouse"]
  N_E260_1["E260.1<br/>opening settlement is updated by innkeeper with the entry: the storehouse actually takes in two batches, 20/30 items in total"]
  N_E261_1["E261.1<br/>guest_wing is reached by leader and one companion along existing passable adjacent segments"]
  N_E262_1["E262.1<br/>the action of assign or release the bed identity of one guest group is performed by leader and one companion on leader and one companion"]
  N_E263_1["E263.1<br/>guest_wing is reached by two people of the second caravan group along existing passable adjacent segments"]
  N_E264_1["E264.1<br/>the action of assign or release the bed identity of one guest group is performed by two people of the second caravan group on two people of the second caravan group"]
  N_E265_1["E265.1<br/>guest_wing is reached by two people of the third caravan group along existing passable adjacent segments"]
  N_E266_1["E266.1<br/>the action of assign or release the bed identity of one guest group is performed by two people of the third caravan group on two people of the third caravan group"]
  N_E267_1["E267.1<br/>common_room is reached by two casual guests along existing passable adjacent segments"]
  N_E268_1["E268.1<br/>the action of assign or release the bed identity of one guest group is performed by two casual guests on two casual guests"]
  N_E269_1["E269.1<br/>bed allocation book is updated by innkeeper with the entry: six caravan beds go to the new guest rooms and two casual-guest beds to the common room; after checking in at the rooms they each attend the banquet and keep their bed rights"]
  N_E270_1["E270.1<br/>table1 is reached by waiter along existing passable adjacent segments"]
  N_E271_1["E271.1<br/>Table 1's separate plate is handed over to waiter by waiter at the same site"]
  N_E272_1["E272.1<br/>kitchen is reached by waiter along existing passable adjacent segments"]
  N_E273_1["E273.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin"]
  N_E274_1["E274.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on Table 1's separate plate"]
  N_E275_1["E275.1<br/>the action of change one process state of one entity is performed by waiter on Table 1's separate plate"]
  N_E276_1["E276.1<br/>the action of change one process state of one entity is performed by waiter on Table 1's separate plate"]
  N_E277_1["E277.1<br/>table1 is reached by waiter along existing passable adjacent segments"]
  N_E278_1["E278.1<br/>Table 1's separate plate is put down at table1 by waiter"]
  N_E279_1["E279.1<br/>table2 is reached by waiter along existing passable adjacent segments"]
  N_E280_1["E280.1<br/>Table 2's separate plate is handed over to waiter by waiter at the same site"]
  N_E281_1["E281.1<br/>kitchen is reached by waiter along existing passable adjacent segments"]
  N_E282_1["E282.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin"]
  N_E283_1["E283.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on Table 2's separate plate"]
  N_E284_1["E284.1<br/>the action of change one process state of one entity is performed by waiter on Table 2's separate plate"]
  N_E285_1["E285.1<br/>the action of change one process state of one entity is performed by waiter on Table 2's separate plate"]
  N_E286_1["E286.1<br/>table2 is reached by waiter along existing passable adjacent segments"]
  N_E287_1["E287.1<br/>Table 2's separate plate is put down at table2 by waiter"]
  N_E288_1["E288.1<br/>table3 is reached by waiter along existing passable adjacent segments"]
  N_E289_1["E289.1<br/>Table 3's separate plate is handed over to waiter by waiter at the same site"]
  N_E290_1["E290.1<br/>kitchen is reached by waiter along existing passable adjacent segments"]
  N_E291_1["E291.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin"]
  N_E292_1["E292.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on Table 3's separate plate"]
  N_E293_1["E293.1<br/>the action of change one process state of one entity is performed by waiter on Table 3's separate plate"]
  N_E294_1["E294.1<br/>the action of change one process state of one entity is performed by waiter on Table 3's separate plate"]
  N_E295_1["E295.1<br/>table3 is reached by waiter along existing passable adjacent segments"]
  N_E296_1["E296.1<br/>Table 3's separate plate is put down at table3 by waiter"]
  N_E297_1["E297.1<br/>table1 is reached by leader and one companion along existing passable adjacent segments"]
  N_E298_1["E298.1<br/>the action of change one process state of one entity is performed by leader and one companion on Table 1"]
  N_E299_1["E299.1<br/>table2 is reached by two people of the second caravan group along existing passable adjacent segments"]
  N_E300_1["E300.1<br/>the action of change one process state of one entity is performed by two people of the second caravan group on Table 2"]
  N_E301_1["E301.1<br/>table3 is reached by two people of the third caravan group along existing passable adjacent segments"]
  N_E302_1["E302.1<br/>the action of change one process state of one entity is performed by two people of the third caravan group on Table 3"]
  N_E303_1["E303.1<br/>table3 is reached by two casual guests along existing passable adjacent segments"]
  N_E304_1["E304.1<br/>counter is reached by leader and one companion along existing passable adjacent segments"]
  N_E305_1["E305.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on leader's banquet/lodging and deposit purse"]
  N_E306_1["E306.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on money box"]
  N_E307_1["E307.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on leader's banquet/lodging and deposit purse"]
  N_E308_1["E308.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on money box"]
  N_E309_1["E309.1<br/>table1 is reached by leader and one companion along existing passable adjacent segments"]
  N_E310_1["E310.1<br/>the action of change one balance item of one material batch or money purse is performed by leader and one companion on Table 1's separate plate"]
  N_E311_1["E311.1<br/>the action of change one process state of one entity is performed by leader and one companion on Table 1's separate plate"]
  N_E312_1["E312.1<br/>the action of change one process state of one entity is performed by leader and one companion on Table 1"]
  N_E313_1["E313.1<br/>the action of change one balance item of one material batch or money purse is performed by two people of the second caravan group on Table 2's separate plate"]
  N_E314_1["E314.1<br/>the action of change one process state of one entity is performed by two people of the second caravan group on Table 2's separate plate"]
  N_E315_1["E315.1<br/>the action of change one process state of one entity is performed by two people of the second caravan group on Table 2"]
  N_E316_1["E316.1<br/>the action of change one balance item of one material batch or money purse is performed by two people of the third caravan group on Table 3's separate plate"]
  N_E317_1["E317.1<br/>the action of change one process state of one entity is performed by two people of the third caravan group on Table 3's separate plate"]
  N_E318_1["E318.1<br/>the action of change one process state of one entity is performed by two people of the third caravan group on Table 3"]
  N_E319_1["E319.1<br/>storehouse is reached by leader and one companion along existing passable adjacent segments"]
  N_E320_1["E320.1<br/>ten units of caravan cargo awaiting pickup is handed over to leader and one companion by leader and one companion at the same site"]
  N_E321_1["E321.1<br/>rear_yard is reached by leader and one companion along existing passable adjacent segments"]
  N_E322_1["E322.1<br/>ten units of caravan cargo awaiting pickup is handed over to caravan cart parked in the rear yard by leader and one companion at the same site"]
  N_E323_1["E323.1<br/>the action of change one process state of one entity is performed by leader and one companion on ten units of caravan cargo awaiting pickup"]
  N_E324_1["E324.1<br/>opening settlement is updated by innkeeper with the entry: ten items have been taken out of the storehouse and loaded onto the cart; the other ten remain stored and the caravan still lodges"]
  N_E325_1["E325.1<br/>counter is reached by hired worker A along existing passable adjacent segments"]
  N_E326_1["E326.1<br/>counter is reached by hired worker B along existing passable adjacent segments"]
  N_E327_1["E327.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on money box"]
  N_E328_1["E328.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on shared wage purse of the two hired workers"]
  N_E329_1["E329.1<br/>hired worker roster is updated by innkeeper with the entry: the 5 completion silver has been paid into the two workers' shared wage purse, and another 6 yearly wage is unpaid"]
  N_E330_1["E330.1<br/>guest_wing is reached by leader and one companion along existing passable adjacent segments"]
  N_E331_1["E331.1<br/>guest_wing is reached by two people of the second caravan group along existing passable adjacent segments"]
  N_E332_1["E332.1<br/>guest_wing is reached by two people of the third caravan group along existing passable adjacent segments"]
  N_E333_1["E333.1<br/>common_room is reached by two casual guests along existing passable adjacent segments"]
  N_E334_1["E334.1<br/>kitchen is reached by waiter along existing passable adjacent segments"]
  N_E335_1["E335.1<br/>the action of change one process state of one entity is performed by waiter on stove"]
  N_E336_1["E336.1<br/>opening settlement is updated by innkeeper with the entry: silver 38, dough portions 20, firewood 5; storehouse holds 10, guest-room beds 6/8 and common-room beds 2/8, and the 5 completion silver is paid"]
  N_E337_1["E337.1<br/>the action of seal a fully written ledger is performed by innkeeper on opening settlement"]
  N_E223_1 --> N_E224_1
  N_E223_1 --> N_E225_1
  N_E223_1 --> N_E226_1
  N_E223_1 --> N_E227_1
  N_E224_1 --> N_E228_1
  N_E225_1 --> N_E228_1
  N_E225_1 --> N_E263_1
  N_E226_1 --> N_E228_1
  N_E226_1 --> N_E265_1
  N_E227_1 --> N_E228_1
  N_E227_1 --> N_E267_1
  N_E228_1 --> N_E229_1
  N_E229_1 --> N_E230_1
  N_E230_1 --> N_E231_1
  N_E230_1 --> N_E253_1
  N_E231_1 --> N_E232_1
  N_E232_1 --> N_E233_1
  N_E233_1 --> N_E234_1
  N_E234_1 --> N_E235_1
  N_E235_1 --> N_E236_1
  N_E236_1 --> N_E237_1
  N_E237_1 --> N_E238_1
  N_E238_1 --> N_E239_1
  N_E239_1 --> N_E240_1
  N_E240_1 --> N_E241_1
  N_E240_1 --> N_E242_1
  N_E241_1 --> N_E305_1
  N_E242_1 --> N_E243_1
  N_E243_1 --> N_E244_1
  N_E244_1 --> N_E245_1
  N_E245_1 --> N_E246_1
  N_E246_1 --> N_E247_1
  N_E247_1 --> N_E248_1
  N_E248_1 --> N_E249_1
  N_E249_1 --> N_E250_1
  N_E250_1 --> N_E251_1
  N_E251_1 --> N_E252_1
  N_E252_1 --> N_E270_1
  N_E252_1 --> N_E335_1
  N_E253_1 --> N_E254_1
  N_E254_1 --> N_E255_1
  N_E255_1 --> N_E256_1
  N_E256_1 --> N_E257_1
  N_E257_1 --> N_E258_1
  N_E258_1 --> N_E259_1
  N_E259_1 --> N_E260_1
  N_E259_1 --> N_E261_1
  N_E261_1 --> N_E262_1
  N_E262_1 --> N_E269_1
  N_E262_1 --> N_E297_1
  N_E263_1 --> N_E264_1
  N_E264_1 --> N_E269_1
  N_E264_1 --> N_E299_1
  N_E265_1 --> N_E266_1
  N_E266_1 --> N_E269_1
  N_E266_1 --> N_E301_1
  N_E267_1 --> N_E268_1
  N_E268_1 --> N_E269_1
  N_E268_1 --> N_E303_1
  N_E269_1 --> N_E307_1
  N_E270_1 --> N_E271_1
  N_E271_1 --> N_E272_1
  N_E272_1 --> N_E273_1
  N_E273_1 --> N_E274_1
  N_E274_1 --> N_E275_1
  N_E275_1 --> N_E276_1
  N_E276_1 --> N_E277_1
  N_E277_1 --> N_E278_1
  N_E278_1 --> N_E279_1
  N_E278_1 --> N_E298_1
  N_E278_1 --> N_E300_1
  N_E278_1 --> N_E302_1
  N_E279_1 --> N_E280_1
  N_E280_1 --> N_E281_1
  N_E281_1 --> N_E282_1
  N_E282_1 --> N_E283_1
  N_E283_1 --> N_E284_1
  N_E284_1 --> N_E285_1
  N_E285_1 --> N_E286_1
  N_E286_1 --> N_E287_1
  N_E287_1 --> N_E288_1
  N_E287_1 --> N_E298_1
  N_E287_1 --> N_E300_1
  N_E287_1 --> N_E302_1
  N_E288_1 --> N_E289_1
  N_E289_1 --> N_E290_1
  N_E290_1 --> N_E291_1
  N_E291_1 --> N_E292_1
  N_E292_1 --> N_E293_1
  N_E293_1 --> N_E294_1
  N_E294_1 --> N_E295_1
  N_E295_1 --> N_E296_1
  N_E296_1 --> N_E298_1
  N_E296_1 --> N_E300_1
  N_E296_1 --> N_E302_1
  N_E296_1 --> N_E334_1
  N_E297_1 --> N_E298_1
  N_E298_1 --> N_E304_1
  N_E299_1 --> N_E300_1
  N_E300_1 --> N_E304_1
  N_E300_1 --> N_E313_1
  N_E301_1 --> N_E302_1
  N_E302_1 --> N_E304_1
  N_E302_1 --> N_E316_1
  N_E303_1 --> N_E298_1
  N_E303_1 --> N_E300_1
  N_E303_1 --> N_E302_1
  N_E304_1 --> N_E305_1
  N_E305_1 --> N_E306_1
  N_E306_1 --> N_E307_1
  N_E307_1 --> N_E308_1
  N_E308_1 --> N_E309_1
  N_E308_1 --> N_E325_1
  N_E308_1 --> N_E326_1
  N_E309_1 --> N_E310_1
  N_E310_1 --> N_E311_1
  N_E311_1 --> N_E312_1
  N_E312_1 --> N_E319_1
  N_E313_1 --> N_E314_1
  N_E314_1 --> N_E315_1
  N_E315_1 --> N_E319_1
  N_E315_1 --> N_E331_1
  N_E316_1 --> N_E317_1
  N_E317_1 --> N_E318_1
  N_E318_1 --> N_E319_1
  N_E318_1 --> N_E332_1
  N_E318_1 --> N_E333_1
  N_E319_1 --> N_E320_1
  N_E320_1 --> N_E321_1
  N_E321_1 --> N_E322_1
  N_E322_1 --> N_E323_1
  N_E323_1 --> N_E324_1
  N_E323_1 --> N_E330_1
  N_E324_1 --> N_E336_1
  N_E325_1 --> N_E327_1
  N_E326_1 --> N_E327_1
  N_E327_1 --> N_E328_1
  N_E328_1 --> N_E329_1
  N_E329_1 --> N_E336_1
  N_E330_1 --> N_E336_1
  N_E331_1 --> N_E336_1
  N_E332_1 --> N_E336_1
  N_E333_1 --> N_E336_1
  N_E334_1 --> N_E335_1
  N_E335_1 --> N_E336_1
  N_E336_1 --> N_E337_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC006` | starts_together | `E298.1` | `E298.1` | `E300.1` | `E300.1` |
| `CC007` | starts_together | `E298.1` | `E298.1` | `E302.1` | `E302.1` |

## Asset and presentation breakdown

Assets represent stable identity only and do not pre-draw started meals, completed works, or sealed ledgers. Abstract ledgers have no position; physical slips and materials have a unique holder; Logic, root, and first-level blocks are null.

| Owner A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A088` | caravan_1 | leader and one companion | Assets/objects/Li/civilian.json |
| `A003` | type_party | two-person guest group moving together | Assets/objects/Li/civilian.json |
| `A089` | caravan_2 | two people of the second caravan group | Assets/objects/Li/civilian.json |
| `A090` | caravan_3 | two people of the third caravan group | Assets/objects/Li/civilian.json |
| `A091` | casual_1 | two casual guests | Assets/objects/Li/civilian.json |
| `A007` | innkeeper | innkeeper | Assets/objects/Li/artisan.json |
| `A010` | type_person | inn staff and craftsmen | Assets/objects/Li/artisan.json |
| `A092` | caravan_pay | leader's banquet/lodging and deposit purse | Assets/objects/Li/chest.json |
| `A035` | cash_box | money box | Assets/objects/Li/chest.json |
| `A036` | type_money | actual money box or carried purse | Assets/objects/Li/chest.json |
| `A061` | booking | booking slip and next-year contract record | Assets/objects/Li/document.json |
| `A011` | type_record | independent historical ledger | Assets/objects/Li/document.json |
| `A093` | keeper_purse | innkeeper's purchasing purse | Assets/objects/Li/chest.json |
| `A051` | flourseller | grain merchant | Assets/objects/Li/artisan.json |
| `A052` | flour_receipts | grain merchant's receiving purse | Assets/objects/Li/chest.json |
| `A094` | flour_banquet | thirty portions of banquet flour | Assets/objects/Li/supply_sack.json |
| `A016` | type_stock | independent measurable material batch | Assets/objects/Li/supply_sack.json |
| `A017` | type_fixture | fixed facilities and process entities | Assets/objects/Li/marker.json |
| `A013` | waiter | waiter | Assets/objects/Li/artisan.json |
| `A050` | wood_spring | six bundles of restock firewood | Assets/objects/Li/supply_sack.json |
| `A023` | kneading | dough-kneading process entity | Assets/objects/Li/marker.json |
| `A026` | dough_basin | dough portion basin | Assets/objects/Li/barrel.json |
| `A027` | stove | stove | Assets/objects/Li/marker.json |
| `A015` | wood_pile | first-night eight bundles of firewood | Assets/objects/Li/supply_sack.json |
| `A095` | cargo_keep | ten units of retained caravan cargo | Assets/objects/Li/crate.json |
| `A096` | cargo_cart | caravan cart parked in the rear yard | Assets/objects/Li/handcart.json |
| `A097` | cargo_out | ten units of caravan cargo awaiting pickup | Assets/objects/Li/crate.json |
| `A087` | warehouse | storehouse facility | Assets/objects/Li/crate.json |
| `A098` | opening_book | opening settlement | Assets/objects/Li/document.json |
| `A086` | guest_room | new guest-room beds | Assets/objects/Li/marker.json |
| `A039` | common_bed | common-room beds | Assets/objects/Li/marker.json |
| `A008` | guest_book | bed allocation book | Assets/objects/Li/document.json |
| `A028` | tray_1 | Table 1's separate plate | Assets/objects/Li/barrel.json |
| `A029` | tray_2 | Table 2's separate plate | Assets/objects/Li/barrel.json |
| `A030` | tray_3 | Table 3's separate plate | Assets/objects/Li/barrel.json |
| `A031` | table_1 | Table 1 | Assets/objects/Li/marker.json |
| `A032` | table_2 | Table 2 | Assets/objects/Li/marker.json |
| `A033` | table_3 | Table 3 | Assets/objects/Li/marker.json |
| `A075` | helper_a | hired worker A | Assets/objects/Li/artisan.json |
| `A076` | helper_b | hired worker B | Assets/objects/Li/artisan.json |
| `A099` | wage_purse | shared wage purse of the two hired workers | Assets/objects/Li/chest.json |
| `A074` | worker_roster | hired worker roster | Assets/objects/Li/document.json |
