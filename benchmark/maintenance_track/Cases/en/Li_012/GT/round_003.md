# Round 3 details

## Round Input

> # Round 3: Repairs and Expansion
>
> With the pre-noon accounts balanced, the innkeeper actually goes to the construction site, inspects the wind-damaged roof ridge, window lattice, and door leaf, and sets the repair plan. The expansion is a row of guest rooms and a storehouse sharing a beam frame and the wall and roof; the carpentry and tiling works work at the construction site from the same material yard route, and the blacksmith separately makes a new door bar. The innkeeper returns to the counter and gives the waiter seven silver; the waiter first agrees and pays four silver to the timber merchant and carries back twelve pieces of timber, then agrees and pays three silver to the brick merchant and carries back one hundred twenty bricks, dropping them respectively in the material yard.
>
> The innkeeper goes to the notice spot, writes the recruitment notice, and physically posts it to hire workers. Two hired workers, A and B, apply; each is hired and entered on the roster, with the agreement that the two together are paid five silver on completion of the work and another six silver as a yearly wage. A goes to the construction site to help the carpenter, and B goes to the construction site to help the tiler. The carpenter actually collects ten pieces of timber and leaves two; the tiler actually collects eighty bricks and leaves forty; the claimed batches are each brought to the construction site, and the collection numbers are not mistaken for on-site construction.
>
> After the carpentry work starts it consumes ten pieces of timber, the posts are completed, and then the beam-raising is completed; after the tiling work starts it consumes eighty bricks, the wall is completed, and then the roof covering is completed. The two works' working intervals overlap, and the beam-raising and the roof covering finish at the same moment. Then the wind-damaged roof ridge, window lattice, and door leaf are each repaired. The blacksmith, in the workshop, uses his own one iron blank to make a new bar, brings it to the entrance of the new guest rooms, puts it down and installs it. The innkeeper separately records the actual repair progress.
>
> After the three works are complete and the hired workers are hired, the innkeeper goes to the new guest rooms and the storehouse respectively for on-site acceptance, and sets each facility to usable: eight beds for the guest rooms and thirty items for the storehouse. The capacities were fixed earlier; before acceptance no one may stay or store goods, and acceptance may not be used to raise capacity. The innkeeper returns to the counter, writes the repair ledger in full, and seals it: three silver, two timber and forty bricks left in the material yard, and the five silver completion payment still to be paid.
>
> After the timber and brick claimed batches have their real material portioned out, they are separately set to issued, and after actually being used up they are separately set to consumed; a positive quantity of real material must not be left in the empty-batch state.

## Events, structural availability, and contradiction probes

**Inherited state:** Inherits all objects, ledgers, bed rights, and passage state from the previous rounds without resetting existing objects. This round has no carried-over cross-Round chain nodes.

Each physical state change, arrival, observation, and writing is an independent node; one successful trigger must not complete two actions at once. Income and expenditure first deduct from the actual source and then enter the recipient, and the two are scored separately. An arrival event may consist of several adjacent moves along actual passages. Numbering and diagram layout do not additionally fix time; simultaneous starts appear only as CC.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E153` | build_site is reached by innkeeper along existing passable adjacent segments | `E153.1` | `E153.1` → `E153.1` |
| `E154` | innkeeper separately inspects the wind damage to the roof ridge, window lattice, and door leaf at build_site | `E154.1` | `E154.1` → `E154.1` |
| `E155` | repair progress and settlement is updated by innkeeper with the entry: the row's two guest-and-cargo rooms share a beam frame and wall/roof; the carpentry and tiling works share the material lane, and the iron work separately makes a new bar | `E155.1` | `E155.1` → `E155.1` |
| `E156` | counter is reached by innkeeper along existing passable adjacent segments | `E156.1` | `E156.1` → `E156.1` |
| `E157` | counter is reached by waiter along existing passable adjacent segments | `E157.1` | `E157.1` → `E157.1` |
| `E158` | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | `E158.1` | `E158.1` → `E158.1` |
| `E159` | the action of change one balance item of one material batch or money purse is performed by innkeeper on waiter's purchasing purse | `E159.1` | `E159.1` → `E159.1` |
| `E160` | timber_shop is reached by waiter along existing passable adjacent segments | `E160.1` | `E160.1` → `E160.1` |
| `E161` | waiter and timber merchant reach agreement at the same site on twelve pieces of timber for four silver | `E161.1` | `E161.1` → `E161.1` |
| `E162` | the action of change one balance item of one material batch or money purse is performed by waiter on waiter's purchasing purse | `E162.1` | `E162.1` → `E162.1` |
| `E163` | the action of change one balance item of one material batch or money purse is performed by waiter on timber merchant's receiving purse | `E163.1` | `E163.1` → `E163.1` |
| `E164` | twelve pieces of timber is handed over to waiter by waiter at the same site | `E164.1` | `E164.1` → `E164.1` |
| `E165` | material_yard is reached by waiter along existing passable adjacent segments | `E165.1` | `E165.1` → `E165.1` |
| `E166` | twelve pieces of timber is put down at material_yard by waiter | `E166.1` | `E166.1` → `E166.1` |
| `E167` | brick_shop is reached by waiter along existing passable adjacent segments | `E167.1` | `E167.1` → `E167.1` |
| `E168` | waiter and brick merchant reach agreement at the same site on one hundred twenty bricks for three silver | `E168.1` | `E168.1` → `E168.1` |
| `E169` | the action of change one balance item of one material batch or money purse is performed by waiter on waiter's purchasing purse | `E169.1` | `E169.1` → `E169.1` |
| `E170` | the action of change one balance item of one material batch or money purse is performed by waiter on brick merchant's receiving purse | `E170.1` | `E170.1` → `E170.1` |
| `E171` | one hundred twenty bricks is handed over to waiter by waiter at the same site | `E171.1` | `E171.1` → `E171.1` |
| `E172` | material_yard is reached by waiter along existing passable adjacent segments | `E172.1` | `E172.1` → `E172.1` |
| `E173` | one hundred twenty bricks is put down at material_yard by waiter | `E173.1` | `E173.1` → `E173.1` |
| `E174` | notice_board is reached by innkeeper along existing passable adjacent segments | `E174.1` | `E174.1` → `E174.1` |
| `E175` | the action of change one process state of one entity is performed by innkeeper on recruitment notice paper | `E175.1` | `E175.1` → `E175.1` |
| `E176` | recruitment notice paper is put down at notice_board by innkeeper | `E176.1` | `E176.1` → `E176.1` |
| `E177` | the action of change one process state of one entity is performed by innkeeper on recruitment notice paper | `E177.1` | `E177.1` → `E177.1` |
| `E178` | hired worker roster is updated by innkeeper with the entry: the notice has been physically posted to hire two workers, with 5 work silver on completion and another 6 yearly wage | `E178.1` | `E178.1` → `E178.1` |
| `E179` | innkeeper and hired worker A reach agreement at the same site on applying and accepting the joint wage agreement | `E179.1` | `E179.1` → `E179.1` |
| `E180` | innkeeper and hired worker B reach agreement at the same site on applying and accepting the joint wage agreement | `E180.1` | `E180.1` → `E180.1` |
| `E181` | the action of change one process state of one entity is performed by innkeeper on hired worker A | `E181.1` | `E181.1` → `E181.1` |
| `E182` | the action of change one process state of one entity is performed by innkeeper on hired worker B | `E182.1` | `E182.1` → `E182.1` |
| `E183` | hired worker roster is updated by innkeeper with the entry: both A and B are hired, and the 5 work silver and 6 yearly wage are two different payables | `E183.1` | `E183.1` → `E183.1` |
| `E184` | material_yard is reached by carpenter along existing passable adjacent segments | `E184.1` | `E184.1` → `E184.1` |
| `E185` | the action of change one balance item of one material batch or money purse is performed by carpenter on twelve pieces of timber | `E185.1` | `E185.1` → `E185.1` |
| `E186` | the action of change one balance item of one material batch or money purse is performed by carpenter on claimed timber batch | `E186.1` | `E186.1` → `E186.1` |
| `E187` | the action of change one process state of one entity is performed by carpenter on claimed timber batch | `E187.1` | `E187.1` → `E187.1` |
| `E188` | claimed timber batch is handed over to carpenter by carpenter at the same site | `E188.1` | `E188.1` → `E188.1` |
| `E189` | build_site is reached by carpenter along existing passable adjacent segments | `E189.1` | `E189.1` → `E189.1` |
| `E190` | claimed timber batch is put down at build_site by carpenter | `E190.1` | `E190.1` → `E190.1` |
| `E191` | build_site is reached by hired worker A along existing passable adjacent segments | `E191.1` | `E191.1` → `E191.1` |
| `E192` | material_yard is reached by tiler along existing passable adjacent segments | `E192.1` | `E192.1` → `E192.1` |
| `E193` | the action of change one balance item of one material batch or money purse is performed by tiler on one hundred twenty bricks | `E193.1` | `E193.1` → `E193.1` |
| `E194` | the action of change one balance item of one material batch or money purse is performed by tiler on claimed brick batch | `E194.1` | `E194.1` → `E194.1` |
| `E195` | the action of change one process state of one entity is performed by tiler on claimed brick batch | `E195.1` | `E195.1` → `E195.1` |
| `E196` | claimed brick batch is handed over to tiler by tiler at the same site | `E196.1` | `E196.1` → `E196.1` |
| `E197` | build_site is reached by tiler along existing passable adjacent segments | `E197.1` | `E197.1` → `E197.1` |
| `E198` | claimed brick batch is put down at build_site by tiler | `E198.1` | `E198.1` → `E198.1` |
| `E199` | build_site is reached by hired worker B along existing passable adjacent segments | `E199.1` | `E199.1` → `E199.1` |
| `E200` | the action of change one process state of one entity is performed by carpenter on shared beam frame of the row of guest-and-cargo rooms | `E200.1` → `E200.2` → `E200.3` → `E200.4` → `E200.5` | `E200.1` → `E200.5` |
| `E201` | the action of change one process state of one entity is performed by tiler on shared wall and roof of the row of guest-and-cargo rooms | `E201.1` → `E201.2` → `E201.3` → `E201.4` → `E201.5` | `E201.1` → `E201.5` |
| `E202` | the action of change one process state of one entity is performed by tiler on wind-damaged roof ridge | `E202.1` | `E202.1` → `E202.1` |
| `E203` | the action of change one process state of one entity is performed by carpenter on wind-damaged window lattice | `E203.1` | `E203.1` → `E203.1` |
| `E204` | the action of change one process state of one entity is performed by carpenter on door leaf awaiting repair | `E204.1` | `E204.1` → `E204.1` |
| `E205` | forge is reached by blacksmith along existing passable adjacent segments | `E205.1` | `E205.1` → `E205.1` |
| `E206` | the action of change one balance item of one material batch or money purse is performed by blacksmith on blacksmith's own door-bar iron blank | `E206.1` | `E206.1` → `E206.1` |
| `E207` | the action of change one balance item of one material batch or money purse is performed by blacksmith on new door-bar iron piece | `E207.1` | `E207.1` → `E207.1` |
| `E208` | the action of change one process state of one entity is performed by blacksmith on new door-bar iron piece | `E208.1` | `E208.1` → `E208.1` |
| `E209` | new door-bar iron piece is handed over to blacksmith by blacksmith at the same site | `E209.1` | `E209.1` → `E209.1` |
| `E210` | guest_wing is reached by blacksmith along existing passable adjacent segments | `E210.1` | `E210.1` → `E210.1` |
| `E211` | new door-bar iron piece is put down at guest_wing by blacksmith | `E211.1` | `E211.1` → `E211.1` |
| `E212` | the action of change one process state of one entity is performed by blacksmith on new door-bar iron piece | `E212.1` | `E212.1` → `E212.1` |
| `E213` | repair progress and settlement is updated by innkeeper with the entry: the shared timber-and-tile structure is completed, the roof ridge, window lattice, and door leaf are repaired, and the separately made bar is actually installed on the new door | `E213.1` | `E213.1` → `E213.1` |
| `E214` | guest_wing is reached by innkeeper along existing passable adjacent segments | `E214.1` | `E214.1` → `E214.1` |
| `E215` | innkeeper accepts the new guest rooms' eight beds and the installed new bar at guest_wing | `E215.1` | `E215.1` → `E215.1` |
| `E216` | the action of change one process state of one entity is performed by innkeeper on new guest-room beds | `E216.1` | `E216.1` → `E216.1` |
| `E217` | storehouse is reached by innkeeper along existing passable adjacent segments | `E217.1` | `E217.1` → `E217.1` |
| `E218` | innkeeper accepts the storehouse's thirty-item capacity at storehouse | `E218.1` | `E218.1` → `E218.1` |
| `E219` | the action of change one process state of one entity is performed by innkeeper on storehouse facility | `E219.1` | `E219.1` → `E219.1` |
| `E220` | repair progress and settlement is updated by innkeeper with the entry: the new guest rooms' capacity 8 and the storehouse's capacity 30 have been accepted, with no guest or cargo pre-occupying them | `E220.1` | `E220.1` → `E220.1` |
| `E221` | counter is reached by innkeeper along existing passable adjacent segments | `E221.1` | `E221.1` → `E221.1` |
| `E222` | repair progress and settlement is updated by innkeeper with the entry: the repair settlement: silver 3, material yard has 2 timber and 40 bricks left, the claimed 10/80 have been used up in construction, and the 5 work silver is still to be paid | `E222.1` | `E222.1` → `E222.1` |
| `E223` | the action of seal a fully written ledger is performed by innkeeper on repair progress and settlement | `E223.1` | `E223.1` → `E223.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E153.1` | instant | build_site is reached by innkeeper along existing passable adjacent segments | the holder chain of innkeeper is actually located at build_site; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA154`: `E152.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A007` + `A010` |
| `E154.1` | instant | innkeeper separately inspects the wind damage to the roof ridge, window lattice, and door leaf at build_site | the described observation/comparison actually happens and does not write records or verification state at the same time | `CA155`: `E153.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A040` + `A007` + `A063` + `A064` + `A065` + `A010` + `A017` |
| `E155.1` | instant | repair progress and settlement is updated by innkeeper with the entry: the row's two guest-and-cargo rooms share a beam frame and wall/roof; the carpentry and tiling works share the material lane, and the iron work separately makes a new bar | repair progress and settlement actually has content that keeps the previous valid entries and adds this entry | `CA156`: `E154.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A006` + `A007` + `A066` + `A010` + `A011` |
| `E156.1` | instant | counter is reached by innkeeper along existing passable adjacent segments | the holder chain of innkeeper is actually located at counter; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA157`: `E155.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A007` + `A010` |
| `E157.1` | instant | counter is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at counter; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA158`: `E155.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E158.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | money box actually quantity=3; this transfer sends 7 to waiter_purse, deducting the source first; the receiving side is not written at the same time | `CA159`: `E156.1` + `E157.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A035` + `A046` + `A010` + `A036` + `A013` + `A003` |
| `E159.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on waiter's purchasing purse | waiter's purchasing purse actually quantity=7; at the same site it receives the 7 just uniquely transferred out from cash_box, and cannot be booked twice | `CA160`: `E158.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A046` + `A035` + `A010` + `A036` + `A013` + `A003` |
| `E160.1` | instant | timber_shop is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at timber_shop; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA161`: `E159.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E161.1` | instant | waiter and timber merchant reach agreement at the same site on twelve pieces of timber for four silver | the agreement is actually reached and payment, transport, and bookkeeping do not happen at the same time | `CA162`: `E160.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A047` + `A013` + `A067` + `A010` |
| `E162.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on waiter's purchasing purse | waiter's purchasing purse actually quantity=3; this transfer sends 4 to timber_receipts, deducting the source first; the receiving side is not written at the same time | `CA163`: `E161.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A046` + `A068` + `A010` + `A036` + `A067` + `A003` |
| `E163.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on timber merchant's receiving purse | timber merchant's receiving purse actually quantity=4; at the same site it receives the 4 just uniquely transferred out from waiter_purse, and cannot be booked twice | `CA164`: `E162.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A068` + `A046` + `A010` + `A036` + `A067` + `A003` |
| `E164.1` | instant | twelve pieces of timber is handed over to waiter by waiter at the same site | twelve pieces of timber's holder is actually changed to waiter; no separate position cache is written | `CA165`: `E163.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A013` + `A069` + `A010` + `A016` + `A003` + `A017` |
| `E165.1` | instant | material_yard is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at material_yard; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA166`: `E164.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E166.1` | instant | twelve pieces of timber is put down at material_yard by waiter | twelve pieces of timber's holder is actually the cell material_yard | `CA167`: `E165.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A013` + `A069` + `A010` + `A016` + `A003` + `A017` |
| `E167.1` | instant | brick_shop is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at brick_shop; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA168`: `E166.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E168.1` | instant | waiter and brick merchant reach agreement at the same site on one hundred twenty bricks for three silver | the agreement is actually reached and payment, transport, and bookkeeping do not happen at the same time | `CA169`: `E167.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A047` + `A013` + `A070` + `A010` |
| `E169.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on waiter's purchasing purse | waiter's purchasing purse actually quantity=0; this transfer sends 3 to brick_receipts, deducting the source first; the receiving side is not written at the same time | `CA170`: `E168.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A046` + `A071` + `A010` + `A036` + `A070` + `A003` |
| `E170.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on brick merchant's receiving purse | brick merchant's receiving purse actually quantity=3; at the same site it receives the 3 just uniquely transferred out from waiter_purse, and cannot be booked twice | `CA171`: `E169.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A071` + `A046` + `A010` + `A036` + `A070` + `A003` |
| `E171.1` | instant | one hundred twenty bricks is handed over to waiter by waiter at the same site | one hundred twenty bricks's holder is actually changed to waiter; no separate position cache is written | `CA172`: `E170.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A013` + `A072` + `A010` + `A016` + `A003` + `A017` |
| `E172.1` | instant | material_yard is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at material_yard; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA173`: `E171.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E173.1` | instant | one hundred twenty bricks is put down at material_yard by waiter | one hundred twenty bricks's holder is actually the cell material_yard | `CA174`: `E172.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A013` + `A072` + `A010` + `A016` + `A003` + `A017` |
| `E174.1` | instant | notice_board is reached by innkeeper along existing passable adjacent segments | the holder chain of innkeeper is actually located at notice_board; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA175`: `E156.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A007` + `A010` |
| `E175.1` | instant | the action of change one process state of one entity is performed by innkeeper on recruitment notice paper | recruitment notice paper's phase is actually changed to written | `CA176`: `E174.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A007` + `A073` + `A010` + `A016` + `A003` + `A017` |
| `E176.1` | instant | recruitment notice paper is put down at notice_board by innkeeper | recruitment notice paper's holder is actually the cell notice_board | `CA177`: `E175.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A007` + `A073` + `A010` + `A016` + `A003` + `A017` |
| `E177.1` | instant | the action of change one process state of one entity is performed by innkeeper on recruitment notice paper | recruitment notice paper's phase is actually changed to posted | `CA178`: `E176.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A007` + `A073` + `A010` + `A016` + `A003` + `A017` |
| `E178.1` | instant | hired worker roster is updated by innkeeper with the entry: the notice has been physically posted to hire two workers, with 5 work silver on completion and another 6 yearly wage | hired worker roster actually has content that keeps the previous valid entries and adds this entry | `CA179`: `E177.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A006` + `A007` + `A074` + `A010` + `A011` |
| `E179.1` | instant | innkeeper and hired worker A reach agreement at the same site on applying and accepting the joint wage agreement | the agreement is actually reached and payment, transport, and bookkeeping do not happen at the same time | `CA180`: `E178.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A047` + `A007` + `A075` + `A010` |
| `E180.1` | instant | innkeeper and hired worker B reach agreement at the same site on applying and accepting the joint wage agreement | the agreement is actually reached and payment, transport, and bookkeeping do not happen at the same time | `CA181`: `E178.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A047` + `A007` + `A076` + `A010` |
| `E181.1` | instant | the action of change one process state of one entity is performed by innkeeper on hired worker A | hired worker A's phase is actually changed to hired | `CA182`: `E179.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A007` + `A075` + `A010` |
| `E182.1` | instant | the action of change one process state of one entity is performed by innkeeper on hired worker B | hired worker B's phase is actually changed to hired | `CA183`: `E181.1` + `E180.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A007` + `A076` + `A010` |
| `E183.1` | instant | hired worker roster is updated by innkeeper with the entry: both A and B are hired, and the 5 work silver and 6 yearly wage are two different payables | hired worker roster actually has content that keeps the previous valid entries and adds this entry | `CA184`: `E181.1` + `E182.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A006` + `A007` + `A074` + `A010` + `A011` |
| `E184.1` | instant | material_yard is reached by carpenter along existing passable adjacent segments | the holder chain of carpenter is actually located at material_yard; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA185`: `E166.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A077` + `A010` |
| `E185.1` | instant | the action of change one balance item of one material batch or money purse is performed by carpenter on twelve pieces of timber | twelve pieces of timber actually quantity=2; this transfer sends 10 to timber_work, deducting the source first; the receiving side is not written at the same time | `CA186`: `E184.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A077` + `A069` + `A078` + `A010` + `A016` + `A003` + `A017` |
| `E186.1` | instant | the action of change one balance item of one material batch or money purse is performed by carpenter on claimed timber batch | claimed timber batch actually quantity=10; at the same site it receives the 10 just uniquely transferred out from timber, and cannot be booked twice | `CA187`: `E185.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A077` + `A078` + `A069` + `A010` + `A016` + `A003` + `A017` |
| `E187.1` | instant | the action of change one process state of one entity is performed by carpenter on claimed timber batch | claimed timber batch's phase is actually changed to issued | `CA188`: `E186.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A077` + `A078` + `A010` + `A016` + `A003` + `A017` |
| `E188.1` | instant | claimed timber batch is handed over to carpenter by carpenter at the same site | claimed timber batch's holder is actually changed to carpenter; no separate position cache is written | `CA189`: `E187.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A077` + `A078` + `A010` + `A016` + `A003` + `A017` |
| `E189.1` | instant | build_site is reached by carpenter along existing passable adjacent segments | the holder chain of carpenter is actually located at build_site; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA190`: `E188.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A077` + `A010` |
| `E190.1` | instant | claimed timber batch is put down at build_site by carpenter | claimed timber batch's holder is actually the cell build_site | `CA191`: `E189.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A077` + `A078` + `A010` + `A016` + `A003` + `A017` |
| `E191.1` | instant | build_site is reached by hired worker A along existing passable adjacent segments | the holder chain of hired worker A is actually located at build_site; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA192`: `E183.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A075` + `A010` |
| `E192.1` | instant | material_yard is reached by tiler along existing passable adjacent segments | the holder chain of tiler is actually located at material_yard; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA193`: `E173.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A079` + `A010` |
| `E193.1` | instant | the action of change one balance item of one material batch or money purse is performed by tiler on one hundred twenty bricks | one hundred twenty bricks actually quantity=40; this transfer sends 80 to brick_work, deducting the source first; the receiving side is not written at the same time | `CA194`: `E192.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A079` + `A072` + `A080` + `A010` + `A016` + `A003` + `A017` |
| `E194.1` | instant | the action of change one balance item of one material batch or money purse is performed by tiler on claimed brick batch | claimed brick batch actually quantity=80; at the same site it receives the 80 just uniquely transferred out from brick, and cannot be booked twice | `CA195`: `E193.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A079` + `A080` + `A072` + `A010` + `A016` + `A003` + `A017` |
| `E195.1` | instant | the action of change one process state of one entity is performed by tiler on claimed brick batch | claimed brick batch's phase is actually changed to issued | `CA196`: `E194.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A079` + `A080` + `A010` + `A016` + `A003` + `A017` |
| `E196.1` | instant | claimed brick batch is handed over to tiler by tiler at the same site | claimed brick batch's holder is actually changed to mason; no separate position cache is written | `CA197`: `E195.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A079` + `A080` + `A010` + `A016` + `A003` + `A017` |
| `E197.1` | instant | build_site is reached by tiler along existing passable adjacent segments | the holder chain of tiler is actually located at build_site; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA198`: `E196.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A079` + `A010` |
| `E198.1` | instant | claimed brick batch is put down at build_site by tiler | claimed brick batch's holder is actually the cell build_site | `CA199`: `E197.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A079` + `A080` + `A010` + `A016` + `A003` + `A017` |
| `E199.1` | instant | build_site is reached by hired worker B along existing passable adjacent segments | the holder chain of hired worker B is actually located at build_site; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA200`: `E183.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A076` + `A010` |
| `E200.1` | start | the action of change one process state of one entity is performed by carpenter on shared beam frame of the row of guest-and-cargo rooms | shared beam frame of the row of guest-and-cargo rooms's phase is actually changed to building | `CA201`: `E190.1` + `E191.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A077` + `A081` + `A010` + `A017` |
| `E200.2` | progress | the action of change one balance item of one material batch or money purse is performed by carpenter on claimed timber batch | claimed timber batch actually quantity=0; ten pieces are actually used for the shared beam frame | `CA202`: `E200.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A077` + `A078` + `A010` + `A016` + `A003` + `A017` |
| `E200.3` | progress | the action of change one process state of one entity is performed by carpenter on claimed timber batch | claimed timber batch's phase is actually changed to consumed | `CA203`: `E200.2` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A077` + `A078` + `A010` + `A016` + `A003` + `A017` |
| `E200.4` | progress | the action of change one process state of one entity is performed by carpenter on shared beam frame of the row of guest-and-cargo rooms | shared beam frame of the row of guest-and-cargo rooms's phase is actually changed to posts_ready | `CA204`: `E200.3` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A077` + `A081` + `A010` + `A017` |
| `E200.5` | end | the action of change one process state of one entity is performed by carpenter on shared beam frame of the row of guest-and-cargo rooms | shared beam frame of the row of guest-and-cargo rooms's phase is actually changed to beam_ready | `CA205`: `E200.4` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A077` + `A081` + `A010` + `A017` |
| `E201.1` | start | the action of change one process state of one entity is performed by tiler on shared wall and roof of the row of guest-and-cargo rooms | shared wall and roof of the row of guest-and-cargo rooms's phase is actually changed to building | `CA206`: `E198.1` + `E199.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A079` + `A082` + `A010` + `A017` |
| `E201.2` | progress | the action of change one balance item of one material batch or money purse is performed by tiler on claimed brick batch | claimed brick batch actually quantity=0; eighty bricks are actually used for the shared wall/roof | `CA207`: `E201.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A079` + `A080` + `A010` + `A016` + `A003` + `A017` |
| `E201.3` | progress | the action of change one process state of one entity is performed by tiler on claimed brick batch | claimed brick batch's phase is actually changed to consumed | `CA208`: `E201.2` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A079` + `A080` + `A010` + `A016` + `A003` + `A017` |
| `E201.4` | progress | the action of change one process state of one entity is performed by tiler on shared wall and roof of the row of guest-and-cargo rooms | shared wall and roof of the row of guest-and-cargo rooms's phase is actually changed to walls_ready | `CA209`: `E201.3` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A079` + `A082` + `A010` + `A017` |
| `E201.5` | end | the action of change one process state of one entity is performed by tiler on shared wall and roof of the row of guest-and-cargo rooms | shared wall and roof of the row of guest-and-cargo rooms's phase is actually changed to roof_ready | `CA210`: `E201.4` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A079` + `A082` + `A010` + `A017` |
| `E202.1` | instant | the action of change one process state of one entity is performed by tiler on wind-damaged roof ridge | wind-damaged roof ridge's phase is actually changed to repaired | `CA211`: `E201.5` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A079` + `A063` + `A010` + `A017` |
| `E203.1` | instant | the action of change one process state of one entity is performed by carpenter on wind-damaged window lattice | wind-damaged window lattice's phase is actually changed to repaired | `CA212`: `E200.5` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A077` + `A064` + `A010` + `A017` |
| `E204.1` | instant | the action of change one process state of one entity is performed by carpenter on door leaf awaiting repair | door leaf awaiting repair's phase is actually changed to repaired | `CA213`: `E203.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A077` + `A065` + `A010` + `A017` |
| `E205.1` | instant | forge is reached by blacksmith along existing passable adjacent segments | the holder chain of blacksmith is actually located at forge; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA214`: `E155.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A083` + `A010` |
| `E206.1` | instant | the action of change one balance item of one material batch or money purse is performed by blacksmith on blacksmith's own door-bar iron blank | blacksmith's own door-bar iron blank actually quantity=0; the blacksmith's own one iron blank makes one door bar | `CA215`: `E205.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A083` + `A084` + `A010` + `A016` + `A003` + `A017` |
| `E207.1` | instant | the action of change one balance item of one material batch or money purse is performed by blacksmith on new door-bar iron piece | new door-bar iron piece actually quantity=1; one finished piece is made from the consumed iron blank | `CA216`: `E206.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A083` + `A085` + `A010` + `A016` + `A003` + `A017` |
| `E208.1` | instant | the action of change one process state of one entity is performed by blacksmith on new door-bar iron piece | new door-bar iron piece's phase is actually changed to formed | `CA217`: `E207.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A083` + `A085` + `A010` + `A016` + `A003` + `A017` |
| `E209.1` | instant | new door-bar iron piece is handed over to blacksmith by blacksmith at the same site | new door-bar iron piece's holder is actually changed to smith; no separate position cache is written | `CA218`: `E208.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A083` + `A085` + `A010` + `A016` + `A003` + `A017` |
| `E210.1` | instant | guest_wing is reached by blacksmith along existing passable adjacent segments | the holder chain of blacksmith is actually located at guest_wing; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA219`: `E209.1` + `E204.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A083` + `A010` |
| `E211.1` | instant | new door-bar iron piece is put down at guest_wing by blacksmith | new door-bar iron piece's holder is actually the cell guest_wing | `CA220`: `E210.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A083` + `A085` + `A010` + `A016` + `A003` + `A017` |
| `E212.1` | instant | the action of change one process state of one entity is performed by blacksmith on new door-bar iron piece | new door-bar iron piece's phase is actually changed to installed | `CA221`: `E211.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A083` + `A085` + `A010` + `A016` + `A003` + `A017` |
| `E213.1` | instant | repair progress and settlement is updated by innkeeper with the entry: the shared timber-and-tile structure is completed, the roof ridge, window lattice, and door leaf are repaired, and the separately made bar is actually installed on the new door | repair progress and settlement actually has content that keeps the previous valid entries and adds this entry | `CA222`: `E202.1` + `E204.1` + `E212.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A006` + `A007` + `A066` + `A010` + `A011` |
| `E214.1` | instant | guest_wing is reached by innkeeper along existing passable adjacent segments | the holder chain of innkeeper is actually located at guest_wing; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA223`: `E213.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A007` + `A010` |
| `E215.1` | instant | innkeeper accepts the new guest rooms' eight beds and the installed new bar at guest_wing | the described observation/comparison actually happens and does not write records or verification state at the same time | `CA224`: `E214.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A040` + `A007` + `A086` + `A085` + `A010` + `A017` + `A016` + `A003` |
| `E216.1` | instant | the action of change one process state of one entity is performed by innkeeper on new guest-room beds | new guest-room beds's phase is actually changed to ready | `CA225`: `E215.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A007` + `A086` + `A010` + `A017` |
| `E217.1` | instant | storehouse is reached by innkeeper along existing passable adjacent segments | the holder chain of innkeeper is actually located at storehouse; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA226`: `E216.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A007` + `A010` |
| `E218.1` | instant | innkeeper accepts the storehouse's thirty-item capacity at storehouse | the described observation/comparison actually happens and does not write records or verification state at the same time | `CA227`: `E217.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A040` + `A007` + `A087` + `A010` + `A017` |
| `E219.1` | instant | the action of change one process state of one entity is performed by innkeeper on storehouse facility | storehouse facility's phase is actually changed to ready | `CA228`: `E218.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A007` + `A087` + `A010` + `A017` |
| `E220.1` | instant | repair progress and settlement is updated by innkeeper with the entry: the new guest rooms' capacity 8 and the storehouse's capacity 30 have been accepted, with no guest or cargo pre-occupying them | repair progress and settlement actually has content that keeps the previous valid entries and adds this entry | `CA229`: `E219.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A006` + `A007` + `A066` + `A010` + `A011` |
| `E221.1` | instant | counter is reached by innkeeper along existing passable adjacent segments | the holder chain of innkeeper is actually located at counter; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA230`: `E220.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A007` + `A010` |
| `E222.1` | instant | repair progress and settlement is updated by innkeeper with the entry: the repair settlement: silver 3, material yard has 2 timber and 40 bricks left, the claimed 10/80 have been used up in construction, and the 5 work silver is still to be paid | repair progress and settlement actually has content that keeps the previous valid entries and adds this entry | `CA231`: `E221.1` + `E170.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A006` + `A007` + `A066` + `A010` + `A011` |
| `E223.1` | instant | the action of seal a fully written ledger is performed by innkeeper on repair progress and settlement | that ledger is actually sealed=true | `CA232`: `E222.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A042` + `A007` + `A066` + `A010` + `A011` |

Structural availability sits on the operation_sequence axis and does not occupy a Step; Graph presets are not listed as A. Each Type/Item/Logic is listed as one A at its first use, and later rounds reuse the same identity.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A063` | item | wind-damaged roof ridge | `E154.1`, `E202.1` | Round preset | Round preset | Agent constructs Item |
| `A064` | item | wind-damaged window lattice | `E154.1`, `E203.1` | Round preset | Round preset | Agent constructs Item |
| `A065` | item | door leaf awaiting repair | `E154.1`, `E204.1` | Round preset | Round preset | Agent constructs Item |
| `A066` | item | repair progress and settlement | `E155.1`, `E213.1`, `E220.1`, `E222.1`, `E223.1` | Round preset | Round preset | Agent constructs Item |
| `A067` | item | timber merchant | `E161.1`, `E162.1`, `E163.1` | Round preset | Round preset | Agent constructs Item |
| `A068` | item | timber merchant's receiving purse | `E162.1`, `E163.1` | Round preset | Round preset | Agent constructs Item |
| `A069` | item | twelve pieces of timber | `E164.1`, `E166.1`, `E185.1`, `E186.1` | Round preset | Round preset | Agent constructs Item |
| `A070` | item | brick merchant | `E168.1`, `E169.1`, `E170.1` | Round preset | Round preset | Agent constructs Item |
| `A071` | item | brick merchant's receiving purse | `E169.1`, `E170.1` | Round preset | Round preset | Agent constructs Item |
| `A072` | item | one hundred twenty bricks | `E171.1`, `E173.1`, `E193.1`, `E194.1` | Round preset | Round preset | Agent constructs Item |
| `A073` | item | recruitment notice paper | `E175.1`, `E176.1`, `E177.1` | Round preset | Round preset | Agent constructs Item |
| `A074` | item | hired worker roster | `E178.1`, `E183.1` | Round preset | Round preset | Agent constructs Item |
| `A075` | item | hired worker A | `E179.1`, `E181.1`, `E191.1` | Round preset | Round preset | Agent constructs Item |
| `A076` | item | hired worker B | `E180.1`, `E182.1`, `E199.1` | Round preset | Round preset | Agent constructs Item |
| `A077` | item | carpenter | `E184.1`, `E185.1`, `E186.1`, `E187.1`, `E188.1`, `E189.1`, `E190.1`, `E200.1`, `E200.2`, `E200.3`, `E200.4`, `E200.5`, `E203.1`, `E204.1` | Round preset | Round preset | Agent constructs Item |
| `A078` | item | claimed timber batch | `E185.1`, `E186.1`, `E187.1`, `E188.1`, `E190.1`, `E200.2`, `E200.3` | Round preset | Round preset | Agent constructs Item |
| `A079` | item | tiler | `E192.1`, `E193.1`, `E194.1`, `E195.1`, `E196.1`, `E197.1`, `E198.1`, `E201.1`, `E201.2`, `E201.3`, `E201.4`, `E201.5`, `E202.1` | Round preset | Round preset | Agent constructs Item |
| `A080` | item | claimed brick batch | `E193.1`, `E194.1`, `E195.1`, `E196.1`, `E198.1`, `E201.2`, `E201.3` | Round preset | Round preset | Agent constructs Item |
| `A081` | item | shared beam frame of the row of guest-and-cargo rooms | `E200.1`, `E200.4`, `E200.5` | Round preset | Round preset | Agent constructs Item |
| `A082` | item | shared wall and roof of the row of guest-and-cargo rooms | `E201.1`, `E201.4`, `E201.5` | Round preset | Round preset | Agent constructs Item |
| `A083` | item | blacksmith | `E205.1`, `E206.1`, `E207.1`, `E208.1`, `E209.1`, `E210.1`, `E211.1`, `E212.1` | Round preset | Round preset | Agent constructs Item |
| `A084` | item | blacksmith's own door-bar iron blank | `E206.1` | Round preset | Round preset | Agent constructs Item |
| `A085` | item | new door-bar iron piece | `E207.1`, `E208.1`, `E209.1`, `E211.1`, `E212.1`, `E215.1` | Round preset | Round preset | Agent constructs Item |
| `A086` | item | new guest-room beds | `E215.1`, `E216.1` | Round preset | Round preset | Agent constructs Item |
| `A087` | item | storehouse facility | `E218.1`, `E219.1` | Round preset | Round preset | Agent constructs Item |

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
  N_E152_1["E152.1<br/>existing event"]
  N_E153_1["E153.1<br/>build_site is reached by innkeeper along existing passable adjacent segments"]
  N_E154_1["E154.1<br/>innkeeper separately inspects the wind damage to the roof ridge, window lattice, and door leaf at build_site"]
  N_E155_1["E155.1<br/>repair progress and settlement is updated by innkeeper with the entry: the row's two guest-and-cargo rooms share a beam frame and wall/roof; the carpentry and tiling works share the material lane, and the iron work separately makes a new bar"]
  N_E156_1["E156.1<br/>counter is reached by innkeeper along existing passable adjacent segments"]
  N_E157_1["E157.1<br/>counter is reached by waiter along existing passable adjacent segments"]
  N_E158_1["E158.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on money box"]
  N_E159_1["E159.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on waiter's purchasing purse"]
  N_E160_1["E160.1<br/>timber_shop is reached by waiter along existing passable adjacent segments"]
  N_E161_1["E161.1<br/>waiter and timber merchant reach agreement at the same site on twelve pieces of timber for four silver"]
  N_E162_1["E162.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on waiter's purchasing purse"]
  N_E163_1["E163.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on timber merchant's receiving purse"]
  N_E164_1["E164.1<br/>twelve pieces of timber is handed over to waiter by waiter at the same site"]
  N_E165_1["E165.1<br/>material_yard is reached by waiter along existing passable adjacent segments"]
  N_E166_1["E166.1<br/>twelve pieces of timber is put down at material_yard by waiter"]
  N_E167_1["E167.1<br/>brick_shop is reached by waiter along existing passable adjacent segments"]
  N_E168_1["E168.1<br/>waiter and brick merchant reach agreement at the same site on one hundred twenty bricks for three silver"]
  N_E169_1["E169.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on waiter's purchasing purse"]
  N_E170_1["E170.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on brick merchant's receiving purse"]
  N_E171_1["E171.1<br/>one hundred twenty bricks is handed over to waiter by waiter at the same site"]
  N_E172_1["E172.1<br/>material_yard is reached by waiter along existing passable adjacent segments"]
  N_E173_1["E173.1<br/>one hundred twenty bricks is put down at material_yard by waiter"]
  N_E174_1["E174.1<br/>notice_board is reached by innkeeper along existing passable adjacent segments"]
  N_E175_1["E175.1<br/>the action of change one process state of one entity is performed by innkeeper on recruitment notice paper"]
  N_E176_1["E176.1<br/>recruitment notice paper is put down at notice_board by innkeeper"]
  N_E177_1["E177.1<br/>the action of change one process state of one entity is performed by innkeeper on recruitment notice paper"]
  N_E178_1["E178.1<br/>hired worker roster is updated by innkeeper with the entry: the notice has been physically posted to hire two workers, with 5 work silver on completion and another 6 yearly wage"]
  N_E179_1["E179.1<br/>innkeeper and hired worker A reach agreement at the same site on applying and accepting the joint wage agreement"]
  N_E180_1["E180.1<br/>innkeeper and hired worker B reach agreement at the same site on applying and accepting the joint wage agreement"]
  N_E181_1["E181.1<br/>the action of change one process state of one entity is performed by innkeeper on hired worker A"]
  N_E182_1["E182.1<br/>the action of change one process state of one entity is performed by innkeeper on hired worker B"]
  N_E183_1["E183.1<br/>hired worker roster is updated by innkeeper with the entry: both A and B are hired, and the 5 work silver and 6 yearly wage are two different payables"]
  N_E184_1["E184.1<br/>material_yard is reached by carpenter along existing passable adjacent segments"]
  N_E185_1["E185.1<br/>the action of change one balance item of one material batch or money purse is performed by carpenter on twelve pieces of timber"]
  N_E186_1["E186.1<br/>the action of change one balance item of one material batch or money purse is performed by carpenter on claimed timber batch"]
  N_E187_1["E187.1<br/>the action of change one process state of one entity is performed by carpenter on claimed timber batch"]
  N_E188_1["E188.1<br/>claimed timber batch is handed over to carpenter by carpenter at the same site"]
  N_E189_1["E189.1<br/>build_site is reached by carpenter along existing passable adjacent segments"]
  N_E190_1["E190.1<br/>claimed timber batch is put down at build_site by carpenter"]
  N_E191_1["E191.1<br/>build_site is reached by hired worker A along existing passable adjacent segments"]
  N_E192_1["E192.1<br/>material_yard is reached by tiler along existing passable adjacent segments"]
  N_E193_1["E193.1<br/>the action of change one balance item of one material batch or money purse is performed by tiler on one hundred twenty bricks"]
  N_E194_1["E194.1<br/>the action of change one balance item of one material batch or money purse is performed by tiler on claimed brick batch"]
  N_E195_1["E195.1<br/>the action of change one process state of one entity is performed by tiler on claimed brick batch"]
  N_E196_1["E196.1<br/>claimed brick batch is handed over to tiler by tiler at the same site"]
  N_E197_1["E197.1<br/>build_site is reached by tiler along existing passable adjacent segments"]
  N_E198_1["E198.1<br/>claimed brick batch is put down at build_site by tiler"]
  N_E199_1["E199.1<br/>build_site is reached by hired worker B along existing passable adjacent segments"]
  N_E200_1["E200.1<br/>the action of change one process state of one entity is performed by carpenter on shared beam frame of the row of guest-and-cargo rooms"]
  N_E200_2["E200.2<br/>the action of change one balance item of one material batch or money purse is performed by carpenter on claimed timber batch"]
  N_E200_3["E200.3<br/>the action of change one process state of one entity is performed by carpenter on claimed timber batch"]
  N_E200_4["E200.4<br/>the action of change one process state of one entity is performed by carpenter on shared beam frame of the row of guest-and-cargo rooms"]
  N_E200_5["E200.5<br/>the action of change one process state of one entity is performed by carpenter on shared beam frame of the row of guest-and-cargo rooms"]
  N_E201_1["E201.1<br/>the action of change one process state of one entity is performed by tiler on shared wall and roof of the row of guest-and-cargo rooms"]
  N_E201_2["E201.2<br/>the action of change one balance item of one material batch or money purse is performed by tiler on claimed brick batch"]
  N_E201_3["E201.3<br/>the action of change one process state of one entity is performed by tiler on claimed brick batch"]
  N_E201_4["E201.4<br/>the action of change one process state of one entity is performed by tiler on shared wall and roof of the row of guest-and-cargo rooms"]
  N_E201_5["E201.5<br/>the action of change one process state of one entity is performed by tiler on shared wall and roof of the row of guest-and-cargo rooms"]
  N_E202_1["E202.1<br/>the action of change one process state of one entity is performed by tiler on wind-damaged roof ridge"]
  N_E203_1["E203.1<br/>the action of change one process state of one entity is performed by carpenter on wind-damaged window lattice"]
  N_E204_1["E204.1<br/>the action of change one process state of one entity is performed by carpenter on door leaf awaiting repair"]
  N_E205_1["E205.1<br/>forge is reached by blacksmith along existing passable adjacent segments"]
  N_E206_1["E206.1<br/>the action of change one balance item of one material batch or money purse is performed by blacksmith on blacksmith's own door-bar iron blank"]
  N_E207_1["E207.1<br/>the action of change one balance item of one material batch or money purse is performed by blacksmith on new door-bar iron piece"]
  N_E208_1["E208.1<br/>the action of change one process state of one entity is performed by blacksmith on new door-bar iron piece"]
  N_E209_1["E209.1<br/>new door-bar iron piece is handed over to blacksmith by blacksmith at the same site"]
  N_E210_1["E210.1<br/>guest_wing is reached by blacksmith along existing passable adjacent segments"]
  N_E211_1["E211.1<br/>new door-bar iron piece is put down at guest_wing by blacksmith"]
  N_E212_1["E212.1<br/>the action of change one process state of one entity is performed by blacksmith on new door-bar iron piece"]
  N_E213_1["E213.1<br/>repair progress and settlement is updated by innkeeper with the entry: the shared timber-and-tile structure is completed, the roof ridge, window lattice, and door leaf are repaired, and the separately made bar is actually installed on the new door"]
  N_E214_1["E214.1<br/>guest_wing is reached by innkeeper along existing passable adjacent segments"]
  N_E215_1["E215.1<br/>innkeeper accepts the new guest rooms' eight beds and the installed new bar at guest_wing"]
  N_E216_1["E216.1<br/>the action of change one process state of one entity is performed by innkeeper on new guest-room beds"]
  N_E217_1["E217.1<br/>storehouse is reached by innkeeper along existing passable adjacent segments"]
  N_E218_1["E218.1<br/>innkeeper accepts the storehouse's thirty-item capacity at storehouse"]
  N_E219_1["E219.1<br/>the action of change one process state of one entity is performed by innkeeper on storehouse facility"]
  N_E220_1["E220.1<br/>repair progress and settlement is updated by innkeeper with the entry: the new guest rooms' capacity 8 and the storehouse's capacity 30 have been accepted, with no guest or cargo pre-occupying them"]
  N_E221_1["E221.1<br/>counter is reached by innkeeper along existing passable adjacent segments"]
  N_E222_1["E222.1<br/>repair progress and settlement is updated by innkeeper with the entry: the repair settlement: silver 3, material yard has 2 timber and 40 bricks left, the claimed 10/80 have been used up in construction, and the 5 work silver is still to be paid"]
  N_E223_1["E223.1<br/>the action of seal a fully written ledger is performed by innkeeper on repair progress and settlement"]
  N_E152_1 --> N_E153_1
  N_E153_1 --> N_E154_1
  N_E154_1 --> N_E155_1
  N_E155_1 --> N_E156_1
  N_E155_1 --> N_E157_1
  N_E155_1 --> N_E205_1
  N_E156_1 --> N_E158_1
  N_E156_1 --> N_E174_1
  N_E157_1 --> N_E158_1
  N_E158_1 --> N_E159_1
  N_E159_1 --> N_E160_1
  N_E160_1 --> N_E161_1
  N_E161_1 --> N_E162_1
  N_E162_1 --> N_E163_1
  N_E163_1 --> N_E164_1
  N_E164_1 --> N_E165_1
  N_E165_1 --> N_E166_1
  N_E166_1 --> N_E167_1
  N_E166_1 --> N_E184_1
  N_E167_1 --> N_E168_1
  N_E168_1 --> N_E169_1
  N_E169_1 --> N_E170_1
  N_E170_1 --> N_E171_1
  N_E170_1 --> N_E222_1
  N_E171_1 --> N_E172_1
  N_E172_1 --> N_E173_1
  N_E173_1 --> N_E192_1
  N_E174_1 --> N_E175_1
  N_E175_1 --> N_E176_1
  N_E176_1 --> N_E177_1
  N_E177_1 --> N_E178_1
  N_E178_1 --> N_E179_1
  N_E178_1 --> N_E180_1
  N_E179_1 --> N_E181_1
  N_E180_1 --> N_E182_1
  N_E181_1 --> N_E182_1
  N_E181_1 --> N_E183_1
  N_E182_1 --> N_E183_1
  N_E183_1 --> N_E191_1
  N_E183_1 --> N_E199_1
  N_E184_1 --> N_E185_1
  N_E185_1 --> N_E186_1
  N_E186_1 --> N_E187_1
  N_E187_1 --> N_E188_1
  N_E188_1 --> N_E189_1
  N_E189_1 --> N_E190_1
  N_E190_1 --> N_E200_1
  N_E191_1 --> N_E200_1
  N_E192_1 --> N_E193_1
  N_E193_1 --> N_E194_1
  N_E194_1 --> N_E195_1
  N_E195_1 --> N_E196_1
  N_E196_1 --> N_E197_1
  N_E197_1 --> N_E198_1
  N_E198_1 --> N_E201_1
  N_E199_1 --> N_E201_1
  N_E200_1 --> N_E200_2
  N_E200_2 --> N_E200_3
  N_E200_3 --> N_E200_4
  N_E200_4 --> N_E200_5
  N_E200_5 --> N_E203_1
  N_E201_1 --> N_E201_2
  N_E201_2 --> N_E201_3
  N_E201_3 --> N_E201_4
  N_E201_4 --> N_E201_5
  N_E201_5 --> N_E202_1
  N_E202_1 --> N_E213_1
  N_E203_1 --> N_E204_1
  N_E204_1 --> N_E210_1
  N_E204_1 --> N_E213_1
  N_E205_1 --> N_E206_1
  N_E206_1 --> N_E207_1
  N_E207_1 --> N_E208_1
  N_E208_1 --> N_E209_1
  N_E209_1 --> N_E210_1
  N_E210_1 --> N_E211_1
  N_E211_1 --> N_E212_1
  N_E212_1 --> N_E213_1
  N_E213_1 --> N_E214_1
  N_E214_1 --> N_E215_1
  N_E215_1 --> N_E216_1
  N_E216_1 --> N_E217_1
  N_E217_1 --> N_E218_1
  N_E218_1 --> N_E219_1
  N_E219_1 --> N_E220_1
  N_E220_1 --> N_E221_1
  N_E221_1 --> N_E222_1
  N_E222_1 --> N_E223_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC004` | overlaps | `E200.1` | `E200.5` | `E201.1` | `E201.5` |
| `CC005` | ends_together | `E200.1` | `E200.5` | `E201.1` | `E201.5` |

## Asset and presentation breakdown

Assets represent stable identity only and do not pre-draw started meals, completed works, or sealed ledgers. Abstract ledgers have no position; physical slips and materials have a unique holder; Logic, root, and first-level blocks are null.

| Owner A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A007` | innkeeper | innkeeper | Assets/objects/Li/artisan.json |
| `A010` | type_person | inn staff and craftsmen | Assets/objects/Li/artisan.json |
| `A063` | old_roof | wind-damaged roof ridge | Assets/objects/Li/marker.json |
| `A064` | old_window | wind-damaged window lattice | Assets/objects/Li/marker.json |
| `A065` | old_panel | door leaf awaiting repair | Assets/objects/Li/marker.json |
| `A017` | type_fixture | fixed facilities and process entities | Assets/objects/Li/marker.json |
| `A066` | repair_book | repair progress and settlement | Assets/objects/Li/document.json |
| `A011` | type_record | independent historical ledger | Assets/objects/Li/document.json |
| `A013` | waiter | waiter | Assets/objects/Li/artisan.json |
| `A035` | cash_box | money box | Assets/objects/Li/chest.json |
| `A046` | waiter_purse | waiter's purchasing purse | Assets/objects/Li/chest.json |
| `A036` | type_money | actual money box or carried purse | Assets/objects/Li/chest.json |
| `A003` | type_party | two-person guest group moving together | Assets/objects/Li/civilian.json |
| `A067` | timberseller | timber merchant | Assets/objects/Li/artisan.json |
| `A068` | timber_receipts | timber merchant's receiving purse | Assets/objects/Li/chest.json |
| `A069` | timber | twelve pieces of timber | Assets/objects/Li/crate.json |
| `A016` | type_stock | independent measurable material batch | Assets/objects/Li/supply_sack.json |
| `A070` | brickseller | brick merchant | Assets/objects/Li/artisan.json |
| `A071` | brick_receipts | brick merchant's receiving purse | Assets/objects/Li/chest.json |
| `A072` | brick | one hundred twenty bricks | Assets/objects/Li/crate.json |
| `A073` | hire_notice | recruitment notice paper | Assets/objects/Li/document.json |
| `A074` | worker_roster | hired worker roster | Assets/objects/Li/document.json |
| `A075` | helper_a | hired worker A | Assets/objects/Li/artisan.json |
| `A076` | helper_b | hired worker B | Assets/objects/Li/artisan.json |
| `A077` | carpenter | carpenter | Assets/objects/Li/artisan.json |
| `A078` | timber_work | claimed timber batch | Assets/objects/Li/crate.json |
| `A079` | mason | tiler | Assets/objects/Li/artisan.json |
| `A080` | brick_work | claimed brick batch | Assets/objects/Li/crate.json |
| `A081` | frame | shared beam frame of the row of guest-and-cargo rooms | Assets/objects/Li/marker.json |
| `A082` | roof | shared wall and roof of the row of guest-and-cargo rooms | Assets/objects/Li/marker.json |
| `A083` | smith | blacksmith | Assets/objects/Li/artisan.json |
| `A084` | iron_blank | blacksmith's own door-bar iron blank | Assets/objects/Li/workpiece.json |
| `A085` | latch_new | new door-bar iron piece | Assets/objects/Li/marker.json |
| `A086` | guest_room | new guest-room beds | Assets/objects/Li/marker.json |
| `A087` | warehouse | storehouse facility | Assets/objects/Li/crate.json |
