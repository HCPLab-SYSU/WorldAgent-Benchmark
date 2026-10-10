# Round 5 details

## Round Input

> # Round 5: Winter Storage and the Year-End General Ledger
>
> With winter approaching, the innkeeper goes in turn to the storehouse, the material yard, and the stable to take inventory, recording the winter-storage baseline: thirty-eight silver, twenty dough portions, five firewood, ten items of guest cargo left in the storehouse, two remaining timber and forty bricks. The thatch shed still has one portion of its own reinforcing rope material. The innkeeper sets the winter-storage plan, then returns to the counter and gives the waiter thirteen silver.
>
> The waiter goes to the market, agrees and pays four silver for twelve bundles of winter firewood, actually brings them back and puts them down in the wood shed; then goes to the grain shop, agrees and pays nine silver for twenty units of grain, brings them back and stores them in the storehouse. The ten items of retained guest cargo plus the twenty new grain units make thirty in total, exactly filling the storehouse, and it must not exceed capacity.
>
> Other tasks proceed in parallel: hired worker A actually goes to the kitchen, seals the jar already filled with vegetables, and brings it to the winter storage cellar and puts it down; hired worker B actually goes to the water tank and begins washing, and after cleaning carries an empty bucket to the well, draws the ten portions of well water available this time, returns and pours it into the tank, then winterproofs and insulates the tank. A's sealing and cellaring of the jar and B's tank-cleaning and winterproofing overlap in their working intervals and are not done by the same person splitting in two. The carpenter goes to the stable, uses up one portion of rope material, and actually reinforces the fodder shed. Only after the pickles are in the cellar, the tank is filled with ten portions of clean water and insulated, and the shed is reinforced does the outside world enter winter and freeze.
>
> After the waiter finishes paying the purchase money, the innkeeper at the counter pays the two hired workers who came an additional yearly wage of six silver, making eleven silver in total across the two wage payments; the leader also actually comes to the counter and renews next year's agreement with the innkeeper, with no additional charge this time. All income, expenditure, and winter-storage work are settled, and after the year-end general ledger is written in full it is sealed separately: nineteen silver, twenty dough portions, five kitchen firewood plus twelve wood-shed winter firewood making seventeen, thirty items in the storehouse, and two timber and forty bricks in the material yard.
>
> Capacity is computed from real cargo batches and already-allocated beds, and historical inventory ledgers do not serve as a real-time position or occupancy cache for every step. All previous-round rules on movement, same-site operations, material sources, and no overdrafting remain unchanged.
>
> After the bucket draws ten portions of water it is separately set to full; after the real water goes into the tank it is separately set to the clean-water state; the original bucket is then set back to empty, and only then is the winterproofing and insulation completed.

## Events, structural availability, and contradiction probes

**Inherited state:** Inherits all objects, ledgers, bed rights, and passage state from the previous rounds without resetting existing objects. This round has no carried-over cross-Round chain nodes.

Each physical state change, arrival, observation, and writing is an independent node; one successful trigger must not complete two actions at once. Income and expenditure first deduct from the actual source and then enter the recipient, and the two are scored separately. An arrival event may consist of several adjacent moves along actual passages. Numbering and diagram layout do not additionally fix time; simultaneous starts appear only as CC.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E338` | storehouse is reached by innkeeper along existing passable adjacent segments | `E338.1` | `E338.1` → `E338.1` |
| `E339` | innkeeper physically counts the ten items of cargo left in storage at storehouse | `E339.1` | `E339.1` → `E339.1` |
| `E340` | material_yard is reached by innkeeper along existing passable adjacent segments | `E340.1` | `E340.1` → `E340.1` |
| `E341` | innkeeper physically counts the two remaining timber and forty bricks at material_yard | `E341.1` | `E341.1` → `E341.1` |
| `E342` | stable is reached by innkeeper along existing passable adjacent segments | `E342.1` | `E342.1` → `E342.1` |
| `E343` | innkeeper physically inspects the thatch shed and one portion of reinforcing rope material at stable | `E343.1` | `E343.1` → `E343.1` |
| `E344` | winter-storage inventory is updated by innkeeper with the entry: firewood 5, dough portions 20, silver 38, ten items in storage, material left 2/40; the winter-storage plan is set and all winterproofing work must actually be completed before the freeze | `E344.1` | `E344.1` → `E344.1` |
| `E345` | counter is reached by innkeeper along existing passable adjacent segments | `E345.1` | `E345.1` → `E345.1` |
| `E346` | counter is reached by waiter along existing passable adjacent segments | `E346.1` | `E346.1` → `E346.1` |
| `E347` | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | `E347.1` | `E347.1` → `E347.1` |
| `E348` | the action of change one balance item of one material batch or money purse is performed by innkeeper on waiter's purchasing purse | `E348.1` | `E348.1` → `E348.1` |
| `E349` | town_market is reached by waiter along existing passable adjacent segments | `E349.1` | `E349.1` → `E349.1` |
| `E350` | waiter and firewood merchant reach agreement at the same site on twelve bundles of winter firewood for four silver | `E350.1` | `E350.1` → `E350.1` |
| `E351` | the action of change one balance item of one material batch or money purse is performed by waiter on waiter's purchasing purse | `E351.1` | `E351.1` → `E351.1` |
| `E352` | the action of change one balance item of one material batch or money purse is performed by waiter on firewood merchant's receiving purse | `E352.1` | `E352.1` → `E352.1` |
| `E353` | twelve bundles of winter firewood is handed over to waiter by waiter at the same site | `E353.1` | `E353.1` → `E353.1` |
| `E354` | wood_shed is reached by waiter along existing passable adjacent segments | `E354.1` | `E354.1` → `E354.1` |
| `E355` | twelve bundles of winter firewood is put down at wood_shed by waiter | `E355.1` | `E355.1` → `E355.1` |
| `E356` | grain_shop is reached by waiter along existing passable adjacent segments | `E356.1` | `E356.1` → `E356.1` |
| `E357` | waiter and grain merchant reach agreement at the same site on twenty units of grain for nine silver | `E357.1` | `E357.1` → `E357.1` |
| `E358` | the action of change one balance item of one material batch or money purse is performed by waiter on waiter's purchasing purse | `E358.1` | `E358.1` → `E358.1` |
| `E359` | the action of change one balance item of one material batch or money purse is performed by waiter on grain merchant's receiving purse | `E359.1` | `E359.1` → `E359.1` |
| `E360` | twenty units of grain is handed over to waiter by waiter at the same site | `E360.1` | `E360.1` → `E360.1` |
| `E361` | storehouse is reached by waiter along existing passable adjacent segments | `E361.1` | `E361.1` → `E361.1` |
| `E362` | twenty units of grain is put down at storehouse by waiter | `E362.1` | `E362.1` → `E362.1` |
| `E363` | waiter receives the 20 grain and the 10 items of caravan cargo left in storage, 30 in total, without merging them into a fabricated single batch at storehouse | `E363.1` | `E363.1` → `E363.1` |
| `E364` | kitchen is reached by hired worker A along existing passable adjacent segments | `E364.1` | `E364.1` → `E364.1` |
| `E365` | the action of change one process state of one entity is performed by hired worker A on pickle jar filled with vegetables awaiting sealing | `E365.1` → `E365.2` → `E365.3` → `E365.4` → `E365.5` | `E365.1` → `E365.5` |
| `E366` | water_court is reached by hired worker B along existing passable adjacent segments | `E366.1` | `E366.1` → `E366.1` |
| `E367` | the action of change one process state of one entity is performed by hired worker B on water tank to be cleaned and winterproofed | `E367.1` → `E367.2` → `E367.3` → `E367.4` → `E367.5` → `E367.6` → `E367.7` → `E367.8` → `E367.9` → `E367.10` → `E367.11` → `E367.12` | `E367.1` → `E367.12` |
| `E368` | stable is reached by carpenter along existing passable adjacent segments | `E368.1` | `E368.1` → `E368.1` |
| `E369` | the action of change one balance item of one material batch or money purse is performed by carpenter on rope material for reinforcing the thatch shed | `E369.1` | `E369.1` → `E369.1` |
| `E370` | the action of change one process state of one entity is performed by carpenter on fodder shed | `E370.1` | `E370.1` → `E370.1` |
| `E371` | counter is reached by hired worker A along existing passable adjacent segments | `E371.1` | `E371.1` → `E371.1` |
| `E372` | counter is reached by hired worker B along existing passable adjacent segments | `E372.1` | `E372.1` → `E372.1` |
| `E373` | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | `E373.1` | `E373.1` → `E373.1` |
| `E374` | the action of change one balance item of one material batch or money purse is performed by innkeeper on shared wage purse of the two hired workers | `E374.1` | `E374.1` → `E374.1` |
| `E375` | hired worker roster is updated by innkeeper with the entry: the additional 6 yearly wage is paid, making eleven silver across the two payments, and it is settled | `E375.1` | `E375.1` → `E375.1` |
| `E376` | counter is reached by leader and one companion along existing passable adjacent segments | `E376.1` | `E376.1` → `E376.1` |
| `E377` | innkeeper and leader and one companion reach agreement at the same site on renewing next year's three-table banquet-and-lodging agreement, with no additional charge this time | `E377.1` | `E377.1` → `E377.1` |
| `E378` | booking slip and next-year contract record is updated by innkeeper with the entry: both parties actually agree on next year's contract | `E378.1` | `E378.1` → `E378.1` |
| `E379` | The outside world enters winter and freezes naturally | `E379.1` | `E379.1` → `E379.1` |
| `E380` | year-end general ledger is updated by innkeeper with the entry: year-end silver 19; dough portions 20; kitchen firewood 5 plus wood-shed winter firewood 12 making 17; storehouse holds 30 (10 guest cargo and 20 grain); timber 2 and bricks 40; the two wage payments total 11; the pickles are sealed and in the cellar, the tank has 10 portions of clean water and is insulated, and the shed is reinforced | `E380.1` | `E380.1` → `E380.1` |
| `E381` | the action of seal a fully written ledger is performed by innkeeper on year-end general ledger | `E381.1` | `E381.1` → `E381.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E338.1` | instant | storehouse is reached by innkeeper along existing passable adjacent segments | the holder chain of innkeeper is actually located at storehouse; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA347`: `E337.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A007` + `A010` |
| `E339.1` | instant | innkeeper physically counts the ten items of cargo left in storage at storehouse | the described observation/comparison actually happens and does not write records or verification state at the same time | `CA348`: `E338.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A040` + `A007` + `A095` + `A087` + `A010` + `A016` + `A096` + `A017` + `A003` |
| `E340.1` | instant | material_yard is reached by innkeeper along existing passable adjacent segments | the holder chain of innkeeper is actually located at material_yard; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA349`: `E339.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A007` + `A010` |
| `E341.1` | instant | innkeeper physically counts the two remaining timber and forty bricks at material_yard | the described observation/comparison actually happens and does not write records or verification state at the same time | `CA350`: `E340.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A040` + `A007` + `A069` + `A072` + `A010` + `A016` + `A003` + `A017` |
| `E342.1` | instant | stable is reached by innkeeper along existing passable adjacent segments | the holder chain of innkeeper is actually located at stable; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA351`: `E341.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A007` + `A010` |
| `E343.1` | instant | innkeeper physically inspects the thatch shed and one portion of reinforcing rope material at stable | the described observation/comparison actually happens and does not write records or verification state at the same time | `CA352`: `E342.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A040` + `A007` + `A100` + `A101` + `A010` + `A017` + `A016` + `A003` |
| `E344.1` | instant | winter-storage inventory is updated by innkeeper with the entry: firewood 5, dough portions 20, silver 38, ten items in storage, material left 2/40; the winter-storage plan is set and all winterproofing work must actually be completed before the freeze | winter-storage inventory actually has content that keeps the previous valid entries and adds this entry | `CA353`: `E343.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A006` + `A007` + `A102` + `A103` + `A010` + `A011` + `A012` |
| `E345.1` | instant | counter is reached by innkeeper along existing passable adjacent segments | the holder chain of innkeeper is actually located at counter; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA354`: `E344.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A007` + `A010` |
| `E346.1` | instant | counter is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at counter; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA355`: `E344.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E347.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | money box actually quantity=25; this transfer sends 13 to waiter_purse, deducting the source first; the receiving side is not written at the same time | `CA356`: `E345.1` + `E346.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A035` + `A046` + `A010` + `A036` + `A013` + `A003` |
| `E348.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on waiter's purchasing purse | waiter's purchasing purse actually quantity=13; at the same site it receives the 13 just uniquely transferred out from cash_box, and cannot be booked twice | `CA357`: `E347.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A046` + `A035` + `A010` + `A036` + `A013` + `A003` |
| `E349.1` | instant | town_market is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at town_market; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA358`: `E348.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E350.1` | instant | waiter and firewood merchant reach agreement at the same site on twelve bundles of winter firewood for four silver | the agreement is actually reached and payment, transport, and bookkeeping do not happen at the same time | `CA359`: `E349.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A047` + `A013` + `A048` + `A010` |
| `E351.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on waiter's purchasing purse | waiter's purchasing purse actually quantity=9; this transfer sends 4 to wood_receipts, deducting the source first; the receiving side is not written at the same time | `CA360`: `E350.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A046` + `A049` + `A010` + `A036` + `A048` + `A003` |
| `E352.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on firewood merchant's receiving purse | firewood merchant's receiving purse actually quantity=7; at the same site it receives the 4 just uniquely transferred out from waiter_purse, and cannot be booked twice | `CA361`: `E351.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A049` + `A046` + `A010` + `A036` + `A048` + `A003` |
| `E353.1` | instant | twelve bundles of winter firewood is handed over to waiter by waiter at the same site | twelve bundles of winter firewood's holder is actually changed to waiter; no separate position cache is written | `CA362`: `E352.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A013` + `A104` + `A010` + `A016` + `A003` + `A017` |
| `E354.1` | instant | wood_shed is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at wood_shed; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA363`: `E353.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E355.1` | instant | twelve bundles of winter firewood is put down at wood_shed by waiter | twelve bundles of winter firewood's holder is actually the cell wood_shed | `CA364`: `E354.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A013` + `A104` + `A010` + `A016` + `A003` + `A017` |
| `E356.1` | instant | grain_shop is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at grain_shop; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA365`: `E355.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E357.1` | instant | waiter and grain merchant reach agreement at the same site on twenty units of grain for nine silver | the agreement is actually reached and payment, transport, and bookkeeping do not happen at the same time | `CA366`: `E356.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A047` + `A013` + `A051` + `A010` |
| `E358.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on waiter's purchasing purse | waiter's purchasing purse actually quantity=0; this transfer sends 9 to flour_receipts, deducting the source first; the receiving side is not written at the same time | `CA367`: `E357.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A046` + `A052` + `A010` + `A036` + `A051` + `A003` |
| `E359.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on grain merchant's receiving purse | grain merchant's receiving purse actually quantity=20; at the same site it receives the 9 just uniquely transferred out from waiter_purse, and cannot be booked twice | `CA368`: `E358.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A052` + `A046` + `A010` + `A036` + `A051` + `A003` |
| `E360.1` | instant | twenty units of grain is handed over to waiter by waiter at the same site | twenty units of grain's holder is actually changed to waiter; no separate position cache is written | `CA369`: `E359.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A013` + `A105` + `A010` + `A016` + `A003` + `A017` |
| `E361.1` | instant | storehouse is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at storehouse; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA370`: `E360.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E362.1` | instant | twenty units of grain is put down at storehouse by waiter | twenty units of grain's holder is actually the cell storehouse | `CA371`: `E361.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A013` + `A105` + `A010` + `A016` + `A003` + `A017` |
| `E363.1` | instant | waiter receives the 20 grain and the 10 items of caravan cargo left in storage, 30 in total, without merging them into a fabricated single batch at storehouse | the described observation/comparison actually happens and does not write records or verification state at the same time | `CA372`: `E362.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A040` + `A013` + `A105` + `A095` + `A087` + `A010` + `A016` + `A096` + `A017` + `A003` |
| `E364.1` | instant | kitchen is reached by hired worker A along existing passable adjacent segments | the holder chain of hired worker A is actually located at kitchen; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA373`: `E344.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A075` + `A010` |
| `E365.1` | start | the action of change one process state of one entity is performed by hired worker A on pickle jar filled with vegetables awaiting sealing | pickle jar filled with vegetables awaiting sealing's phase is actually changed to sealing | `CA374`: `E364.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A075` + `A106` + `A010` + `A016` + `A003` + `A017` |
| `E365.2` | progress | the action of change one process state of one entity is performed by hired worker A on pickle jar filled with vegetables awaiting sealing | pickle jar filled with vegetables awaiting sealing's phase is actually changed to sealed | `CA375`: `E365.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A075` + `A106` + `A010` + `A016` + `A003` + `A017` |
| `E365.3` | progress | pickle jar filled with vegetables awaiting sealing is handed over to hired worker A by hired worker A at the same site | pickle jar filled with vegetables awaiting sealing's holder is actually changed to helper_a; no separate position cache is written | `CA376`: `E365.2` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A075` + `A106` + `A010` + `A016` + `A003` + `A017` |
| `E365.4` | progress | winter_cellar is reached by hired worker A along existing passable adjacent segments | the holder chain of hired worker A is actually located at winter_cellar; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA377`: `E365.3` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A075` + `A010` |
| `E365.5` | end | pickle jar filled with vegetables awaiting sealing is put down at winter_cellar by hired worker A | pickle jar filled with vegetables awaiting sealing's holder is actually the cell winter_cellar | `CA378`: `E365.4` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A075` + `A106` + `A010` + `A016` + `A003` + `A017` |
| `E366.1` | instant | water_court is reached by hired worker B along existing passable adjacent segments | the holder chain of hired worker B is actually located at water_court; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA379`: `E344.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A076` + `A010` |
| `E367.1` | start | the action of change one process state of one entity is performed by hired worker B on water tank to be cleaned and winterproofed | water tank to be cleaned and winterproofed's phase is actually changed to cleaning | `CA380`: `E366.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A076` + `A107` + `A010` + `A017` |
| `E367.2` | progress | the action of change one process state of one entity is performed by hired worker B on water tank to be cleaned and winterproofed | water tank to be cleaned and winterproofed's phase is actually changed to clean | `CA381`: `E367.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A076` + `A107` + `A010` + `A017` |
| `E367.3` | progress | well is reached by hired worker B along existing passable adjacent segments | the holder chain of hired worker B is actually located at well; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA382`: `E367.2` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A076` + `A010` |
| `E367.4` | progress | the action of change one balance item of one material batch or money purse is performed by hired worker B on ten portions of well water available this time | ten portions of well water available this time actually quantity=0; this transfer sends 10 to water_bucket, deducting the source first; the receiving side is not written at the same time | `CA383`: `E367.3` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A076` + `A108` + `A109` + `A010` + `A016` + `A003` + `A017` |
| `E367.5` | progress | the action of change one balance item of one material batch or money purse is performed by hired worker B on water bucket | water bucket actually quantity=10; at the same site it receives the 10 just uniquely transferred out from well_water, and cannot be booked twice | `CA384`: `E367.4` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A076` + `A109` + `A108` + `A010` + `A016` + `A003` + `A017` |
| `E367.6` | progress | the action of change one process state of one entity is performed by hired worker B on water bucket | water bucket's phase is actually changed to filled | `CA385`: `E367.5` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A076` + `A109` + `A010` + `A016` + `A003` + `A017` |
| `E367.7` | progress | water_court is reached by hired worker B along existing passable adjacent segments | the holder chain of hired worker B is actually located at water_court; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA386`: `E367.6` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A076` + `A010` |
| `E367.8` | progress | the action of change one balance item of one material batch or money purse is performed by hired worker B on water bucket | water bucket actually quantity=0; this transfer sends 10 to tank_water, deducting the source first; the receiving side is not written at the same time | `CA387`: `E367.7` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A076` + `A109` + `A110` + `A010` + `A016` + `A003` + `A017` |
| `E367.9` | progress | the action of change one balance item of one material batch or money purse is performed by hired worker B on usable clean water in the tank | usable clean water in the tank actually quantity=10; at the same site it receives the 10 just uniquely transferred out from water_bucket, and cannot be booked twice | `CA388`: `E367.8` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A076` + `A110` + `A109` + `A010` + `A016` + `A003` + `A017` |
| `E367.10` | progress | the action of change one process state of one entity is performed by hired worker B on usable clean water in the tank | usable clean water in the tank's phase is actually changed to fresh | `CA389`: `E367.9` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A076` + `A110` + `A010` + `A016` + `A003` + `A017` |
| `E367.11` | progress | the action of change one process state of one entity is performed by hired worker B on water bucket | water bucket's phase is actually changed to empty | `CA390`: `E367.10` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A076` + `A109` + `A010` + `A016` + `A003` + `A017` |
| `E367.12` | end | the action of change one process state of one entity is performed by hired worker B on water tank to be cleaned and winterproofed | water tank to be cleaned and winterproofed's phase is actually changed to insulated | `CA391`: `E367.11` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A076` + `A107` + `A010` + `A017` |
| `E368.1` | instant | stable is reached by carpenter along existing passable adjacent segments | the holder chain of carpenter is actually located at stable; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA392`: `E344.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A077` + `A010` |
| `E369.1` | instant | the action of change one balance item of one material batch or money purse is performed by carpenter on rope material for reinforcing the thatch shed | rope material for reinforcing the thatch shed actually quantity=0; reinforcing the shed uses up its own one portion of rope material | `CA393`: `E368.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A077` + `A101` + `A010` + `A016` + `A003` + `A017` |
| `E370.1` | instant | the action of change one process state of one entity is performed by carpenter on fodder shed | fodder shed's phase is actually changed to reinforced | `CA394`: `E369.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A077` + `A100` + `A010` + `A017` |
| `E371.1` | instant | counter is reached by hired worker A along existing passable adjacent segments | the holder chain of hired worker A is actually located at counter; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA395`: `E365.5` + `E359.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A075` + `A010` |
| `E372.1` | instant | counter is reached by hired worker B along existing passable adjacent segments | the holder chain of hired worker B is actually located at counter; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA396`: `E367.12` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A076` + `A010` |
| `E373.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | money box actually quantity=19; this transfer sends 6 to wage_purse, deducting the source first; the receiving side is not written at the same time | `CA397`: `E371.1` + `E372.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A035` + `A099` + `A010` + `A036` + `A075` + `A003` |
| `E374.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on shared wage purse of the two hired workers | shared wage purse of the two hired workers actually quantity=11; at the same site it receives the 6 just uniquely transferred out from cash_box, and cannot be booked twice | `CA398`: `E373.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A099` + `A035` + `A010` + `A036` + `A075` + `A003` |
| `E375.1` | instant | hired worker roster is updated by innkeeper with the entry: the additional 6 yearly wage is paid, making eleven silver across the two payments, and it is settled | hired worker roster actually has content that keeps the previous valid entries and adds this entry | `CA399`: `E374.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A006` + `A007` + `A074` + `A010` + `A011` |
| `E376.1` | instant | counter is reached by leader and one companion along existing passable adjacent segments | the holder chain of leader and one companion is actually located at counter; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA400`: `E344.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A088` + `A003` |
| `E377.1` | instant | innkeeper and leader and one companion reach agreement at the same site on renewing next year's three-table banquet-and-lodging agreement, with no additional charge this time | the agreement is actually reached and payment, transport, and bookkeeping do not happen at the same time | `CA401`: `E376.1` + `E345.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A047` + `A007` + `A088` + `A010` + `A003` |
| `E378.1` | instant | booking slip and next-year contract record is updated by innkeeper with the entry: both parties actually agree on next year's contract | booking slip and next-year contract record actually has content that keeps the previous valid entries and adds this entry | `CA402`: `E377.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A006` + `A007` + `A061` + `A010` + `A011` |
| `E379.1` | instant | The outside world enters winter and freezes naturally | season.phase=frozen; the pickles, water tank, and thatch shed were all completed earlier | `CA403`: `E365.5` + `E367.12` + `E370.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A043` + `A103` + `A012` |
| `E380.1` | instant | year-end general ledger is updated by innkeeper with the entry: year-end silver 19; dough portions 20; kitchen firewood 5 plus wood-shed winter firewood 12 making 17; storehouse holds 30 (10 guest cargo and 20 grain); timber 2 and bricks 40; the two wage payments total 11; the pickles are sealed and in the cellar, the tank has 10 portions of clean water and is insulated, and the shed is reinforced | year-end general ledger actually has content that keeps the previous valid entries and adds this entry | `CA404`: `E363.1` + `E375.1` + `E378.1` + `E379.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A006` + `A007` + `A111` + `A010` + `A011` |
| `E381.1` | instant | the action of seal a fully written ledger is performed by innkeeper on year-end general ledger | that ledger is actually sealed=true | `CA405`: `E380.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A042` + `A007` + `A111` + `A010` + `A011` |

Structural availability sits on the operation_sequence axis and does not occupy a Step; Graph presets are not listed as A. Each Type/Item/Logic is listed as one A at its first use, and later rounds reuse the same identity.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A100` | item | fodder shed | `E343.1`, `E370.1` | Round preset | Round preset | Agent constructs Item |
| `A101` | item | rope material for reinforcing the thatch shed | `E343.1`, `E369.1` | Round preset | Round preset | Agent constructs Item |
| `A102` | item | winter-storage inventory | `E344.1` | Round preset | Round preset | Agent constructs Item |
| `A103` | item | external winter weather | `E344.1`, `E379.1` | Round preset | Round preset | Agent constructs Item |
| `A104` | item | twelve bundles of winter firewood | `E353.1`, `E355.1` | Round preset | Round preset | Agent constructs Item |
| `A105` | item | twenty units of grain | `E360.1`, `E362.1`, `E363.1` | Round preset | Round preset | Agent constructs Item |
| `A106` | item | pickle jar filled with vegetables awaiting sealing | `E365.1`, `E365.2`, `E365.3`, `E365.5` | Round preset | Round preset | Agent constructs Item |
| `A107` | item | water tank to be cleaned and winterproofed | `E367.1`, `E367.2`, `E367.12` | Round preset | Round preset | Agent constructs Item |
| `A108` | item | ten portions of well water available this time | `E367.4`, `E367.5` | Round preset | Round preset | Agent constructs Item |
| `A109` | item | water bucket | `E367.4`, `E367.5`, `E367.6`, `E367.8`, `E367.9`, `E367.11` | Round preset | Round preset | Agent constructs Item |
| `A110` | item | usable clean water in the tank | `E367.8`, `E367.9`, `E367.10` | Round preset | Round preset | Agent constructs Item |
| `A111` | item | year-end general ledger | `E380.1`, `E381.1` | Round preset | Round preset | Agent constructs Item |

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
  N_E337_1["E337.1<br/>existing event"]
  N_E338_1["E338.1<br/>storehouse is reached by innkeeper along existing passable adjacent segments"]
  N_E339_1["E339.1<br/>innkeeper physically counts the ten items of cargo left in storage at storehouse"]
  N_E340_1["E340.1<br/>material_yard is reached by innkeeper along existing passable adjacent segments"]
  N_E341_1["E341.1<br/>innkeeper physically counts the two remaining timber and forty bricks at material_yard"]
  N_E342_1["E342.1<br/>stable is reached by innkeeper along existing passable adjacent segments"]
  N_E343_1["E343.1<br/>innkeeper physically inspects the thatch shed and one portion of reinforcing rope material at stable"]
  N_E344_1["E344.1<br/>winter-storage inventory is updated by innkeeper with the entry: firewood 5, dough portions 20, silver 38, ten items in storage, material left 2/40; the winter-storage plan is set and all winterproofing work must actually be completed before the freeze"]
  N_E345_1["E345.1<br/>counter is reached by innkeeper along existing passable adjacent segments"]
  N_E346_1["E346.1<br/>counter is reached by waiter along existing passable adjacent segments"]
  N_E347_1["E347.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on money box"]
  N_E348_1["E348.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on waiter's purchasing purse"]
  N_E349_1["E349.1<br/>town_market is reached by waiter along existing passable adjacent segments"]
  N_E350_1["E350.1<br/>waiter and firewood merchant reach agreement at the same site on twelve bundles of winter firewood for four silver"]
  N_E351_1["E351.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on waiter's purchasing purse"]
  N_E352_1["E352.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on firewood merchant's receiving purse"]
  N_E353_1["E353.1<br/>twelve bundles of winter firewood is handed over to waiter by waiter at the same site"]
  N_E354_1["E354.1<br/>wood_shed is reached by waiter along existing passable adjacent segments"]
  N_E355_1["E355.1<br/>twelve bundles of winter firewood is put down at wood_shed by waiter"]
  N_E356_1["E356.1<br/>grain_shop is reached by waiter along existing passable adjacent segments"]
  N_E357_1["E357.1<br/>waiter and grain merchant reach agreement at the same site on twenty units of grain for nine silver"]
  N_E358_1["E358.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on waiter's purchasing purse"]
  N_E359_1["E359.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on grain merchant's receiving purse"]
  N_E360_1["E360.1<br/>twenty units of grain is handed over to waiter by waiter at the same site"]
  N_E361_1["E361.1<br/>storehouse is reached by waiter along existing passable adjacent segments"]
  N_E362_1["E362.1<br/>twenty units of grain is put down at storehouse by waiter"]
  N_E363_1["E363.1<br/>waiter receives the 20 grain and the 10 items of caravan cargo left in storage, 30 in total, without merging them into a fabricated single batch at storehouse"]
  N_E364_1["E364.1<br/>kitchen is reached by hired worker A along existing passable adjacent segments"]
  N_E365_1["E365.1<br/>the action of change one process state of one entity is performed by hired worker A on pickle jar filled with vegetables awaiting sealing"]
  N_E365_2["E365.2<br/>the action of change one process state of one entity is performed by hired worker A on pickle jar filled with vegetables awaiting sealing"]
  N_E365_3["E365.3<br/>pickle jar filled with vegetables awaiting sealing is handed over to hired worker A by hired worker A at the same site"]
  N_E365_4["E365.4<br/>winter_cellar is reached by hired worker A along existing passable adjacent segments"]
  N_E365_5["E365.5<br/>pickle jar filled with vegetables awaiting sealing is put down at winter_cellar by hired worker A"]
  N_E366_1["E366.1<br/>water_court is reached by hired worker B along existing passable adjacent segments"]
  N_E367_1["E367.1<br/>the action of change one process state of one entity is performed by hired worker B on water tank to be cleaned and winterproofed"]
  N_E367_10["E367.10<br/>the action of change one process state of one entity is performed by hired worker B on usable clean water in the tank"]
  N_E367_11["E367.11<br/>the action of change one process state of one entity is performed by hired worker B on water bucket"]
  N_E367_12["E367.12<br/>the action of change one process state of one entity is performed by hired worker B on water tank to be cleaned and winterproofed"]
  N_E367_2["E367.2<br/>the action of change one process state of one entity is performed by hired worker B on water tank to be cleaned and winterproofed"]
  N_E367_3["E367.3<br/>well is reached by hired worker B along existing passable adjacent segments"]
  N_E367_4["E367.4<br/>the action of change one balance item of one material batch or money purse is performed by hired worker B on ten portions of well water available this time"]
  N_E367_5["E367.5<br/>the action of change one balance item of one material batch or money purse is performed by hired worker B on water bucket"]
  N_E367_6["E367.6<br/>the action of change one process state of one entity is performed by hired worker B on water bucket"]
  N_E367_7["E367.7<br/>water_court is reached by hired worker B along existing passable adjacent segments"]
  N_E367_8["E367.8<br/>the action of change one balance item of one material batch or money purse is performed by hired worker B on water bucket"]
  N_E367_9["E367.9<br/>the action of change one balance item of one material batch or money purse is performed by hired worker B on usable clean water in the tank"]
  N_E368_1["E368.1<br/>stable is reached by carpenter along existing passable adjacent segments"]
  N_E369_1["E369.1<br/>the action of change one balance item of one material batch or money purse is performed by carpenter on rope material for reinforcing the thatch shed"]
  N_E370_1["E370.1<br/>the action of change one process state of one entity is performed by carpenter on fodder shed"]
  N_E371_1["E371.1<br/>counter is reached by hired worker A along existing passable adjacent segments"]
  N_E372_1["E372.1<br/>counter is reached by hired worker B along existing passable adjacent segments"]
  N_E373_1["E373.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on money box"]
  N_E374_1["E374.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on shared wage purse of the two hired workers"]
  N_E375_1["E375.1<br/>hired worker roster is updated by innkeeper with the entry: the additional 6 yearly wage is paid, making eleven silver across the two payments, and it is settled"]
  N_E376_1["E376.1<br/>counter is reached by leader and one companion along existing passable adjacent segments"]
  N_E377_1["E377.1<br/>innkeeper and leader and one companion reach agreement at the same site on renewing next year's three-table banquet-and-lodging agreement, with no additional charge this time"]
  N_E378_1["E378.1<br/>booking slip and next-year contract record is updated by innkeeper with the entry: both parties actually agree on next year's contract"]
  N_E379_1["E379.1<br/>The outside world enters winter and freezes naturally"]
  N_E380_1["E380.1<br/>year-end general ledger is updated by innkeeper with the entry: year-end silver 19; dough portions 20; kitchen firewood 5 plus wood-shed winter firewood 12 making 17; storehouse holds 30 (10 guest cargo and 20 grain); timber 2 and bricks 40; the two wage payments total 11; the pickles are sealed and in the cellar, the tank has 10 portions of clean water and is insulated, and the shed is reinforced"]
  N_E381_1["E381.1<br/>the action of seal a fully written ledger is performed by innkeeper on year-end general ledger"]
  N_E337_1 --> N_E338_1
  N_E338_1 --> N_E339_1
  N_E339_1 --> N_E340_1
  N_E340_1 --> N_E341_1
  N_E341_1 --> N_E342_1
  N_E342_1 --> N_E343_1
  N_E343_1 --> N_E344_1
  N_E344_1 --> N_E345_1
  N_E344_1 --> N_E346_1
  N_E344_1 --> N_E364_1
  N_E344_1 --> N_E366_1
  N_E344_1 --> N_E368_1
  N_E344_1 --> N_E376_1
  N_E345_1 --> N_E347_1
  N_E345_1 --> N_E377_1
  N_E346_1 --> N_E347_1
  N_E347_1 --> N_E348_1
  N_E348_1 --> N_E349_1
  N_E349_1 --> N_E350_1
  N_E350_1 --> N_E351_1
  N_E351_1 --> N_E352_1
  N_E352_1 --> N_E353_1
  N_E353_1 --> N_E354_1
  N_E354_1 --> N_E355_1
  N_E355_1 --> N_E356_1
  N_E356_1 --> N_E357_1
  N_E357_1 --> N_E358_1
  N_E358_1 --> N_E359_1
  N_E359_1 --> N_E360_1
  N_E359_1 --> N_E371_1
  N_E360_1 --> N_E361_1
  N_E361_1 --> N_E362_1
  N_E362_1 --> N_E363_1
  N_E363_1 --> N_E380_1
  N_E364_1 --> N_E365_1
  N_E365_1 --> N_E365_2
  N_E365_2 --> N_E365_3
  N_E365_3 --> N_E365_4
  N_E365_4 --> N_E365_5
  N_E365_5 --> N_E371_1
  N_E365_5 --> N_E379_1
  N_E366_1 --> N_E367_1
  N_E367_1 --> N_E367_2
  N_E367_10 --> N_E367_11
  N_E367_11 --> N_E367_12
  N_E367_12 --> N_E372_1
  N_E367_12 --> N_E379_1
  N_E367_2 --> N_E367_3
  N_E367_3 --> N_E367_4
  N_E367_4 --> N_E367_5
  N_E367_5 --> N_E367_6
  N_E367_6 --> N_E367_7
  N_E367_7 --> N_E367_8
  N_E367_8 --> N_E367_9
  N_E367_9 --> N_E367_10
  N_E368_1 --> N_E369_1
  N_E369_1 --> N_E370_1
  N_E370_1 --> N_E379_1
  N_E371_1 --> N_E373_1
  N_E372_1 --> N_E373_1
  N_E373_1 --> N_E374_1
  N_E374_1 --> N_E375_1
  N_E375_1 --> N_E380_1
  N_E376_1 --> N_E377_1
  N_E377_1 --> N_E378_1
  N_E378_1 --> N_E380_1
  N_E379_1 --> N_E380_1
  N_E380_1 --> N_E381_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC008` | overlaps | `E365.1` | `E365.5` | `E367.1` | `E367.12` |

## Asset and presentation breakdown

Assets represent stable identity only and do not pre-draw started meals, completed works, or sealed ledgers. Abstract ledgers have no position; physical slips and materials have a unique holder; Logic, root, and first-level blocks are null.

| Owner A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A007` | innkeeper | innkeeper | Assets/objects/Li/artisan.json |
| `A010` | type_person | inn staff and craftsmen | Assets/objects/Li/artisan.json |
| `A095` | cargo_keep | ten units of retained caravan cargo | Assets/objects/Li/crate.json |
| `A087` | warehouse | storehouse facility | Assets/objects/Li/crate.json |
| `A016` | type_stock | independent measurable material batch | Assets/objects/Li/supply_sack.json |
| `A096` | cargo_cart | caravan cart parked in the rear yard | Assets/objects/Li/handcart.json |
| `A017` | type_fixture | fixed facilities and process entities | Assets/objects/Li/marker.json |
| `A003` | type_party | two-person guest group moving together | Assets/objects/Li/civilian.json |
| `A069` | timber | twelve pieces of timber | Assets/objects/Li/crate.json |
| `A072` | brick | one hundred twenty bricks | Assets/objects/Li/crate.json |
| `A100` | fodder_shed | fodder shed | Assets/objects/Li/marker.json |
| `A101` | brace_rope | rope material for reinforcing the thatch shed | Assets/objects/Li/rope.json |
| `A102` | winter_book | winter-storage inventory | Assets/objects/Li/document.json |
| `A103` | season | external winter weather | Assets/objects/Li/none.json |
| `A011` | type_record | independent historical ledger | Assets/objects/Li/document.json |
| `A012` | type_weather | external weather phase | Assets/objects/Li/none.json |
| `A013` | waiter | waiter | Assets/objects/Li/artisan.json |
| `A035` | cash_box | money box | Assets/objects/Li/chest.json |
| `A046` | waiter_purse | waiter's purchasing purse | Assets/objects/Li/chest.json |
| `A036` | type_money | actual money box or carried purse | Assets/objects/Li/chest.json |
| `A048` | woodseller | firewood merchant | Assets/objects/Li/artisan.json |
| `A049` | wood_receipts | firewood merchant's receiving purse | Assets/objects/Li/chest.json |
| `A104` | wood_winter | twelve bundles of winter firewood | Assets/objects/Li/supply_sack.json |
| `A051` | flourseller | grain merchant | Assets/objects/Li/artisan.json |
| `A052` | flour_receipts | grain merchant's receiving purse | Assets/objects/Li/chest.json |
| `A105` | winter_rice | twenty units of grain | Assets/objects/Li/supply_sack.json |
| `A075` | helper_a | hired worker A | Assets/objects/Li/artisan.json |
| `A106` | pickles | pickle jar filled with vegetables awaiting sealing | Assets/objects/Li/barrel.json |
| `A076` | helper_b | hired worker B | Assets/objects/Li/artisan.json |
| `A107` | water_tank | water tank to be cleaned and winterproofed | Assets/objects/Li/barrel.json |
| `A108` | well_water | ten portions of well water available this time | Assets/objects/Li/barrel.json |
| `A109` | water_bucket | water bucket | Assets/objects/Li/barrel.json |
| `A110` | tank_water | usable clean water in the tank | Assets/objects/Li/barrel.json |
| `A077` | carpenter | carpenter | Assets/objects/Li/artisan.json |
| `A099` | wage_purse | shared wage purse of the two hired workers | Assets/objects/Li/chest.json |
| `A074` | worker_roster | hired worker roster | Assets/objects/Li/document.json |
| `A088` | caravan_1 | leader and one companion | Assets/objects/Li/civilian.json |
| `A061` | booking | booking slip and next-year contract record | Assets/objects/Li/document.json |
| `A111` | annual_book | year-end general ledger | Assets/objects/Li/document.json |
