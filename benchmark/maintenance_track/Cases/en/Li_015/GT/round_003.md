# Round 3 Details

## Round Input

> # Round 3: West Fork, Drip Pool and Crevasse
>
> In the morning Ayan takes the main torch back from the main-hall socket, folds and packs the camp and carries it again. The two go through the real passages to the west-fork entrance, where Ayan observes the drafty spot and maps it; they then go together along the west fork to the poolside safe bank, where Ayan looks back along the way, measures the bank and the boundary of the adjacent deep pool, and then maps them; the deep water itself cannot be walked into. Ache uses his own sample bottle to take a bottle of pool water and separately writes a water-sample record; the water sample is not treated as drinking water.
>
> The two reach the crevasse east bank, and Ache first hands the first piton back to Ayan. Ayan determines the width and the two end footholds on the east bank, confirms by distant view that a usable natural rock ring exists on the west bank, and maps it; this is only a distant view of the west-bank foothold and does not pretend he has been to the route ahead. In the very next successful action, Ayan pitches the first piton on the east bank and then fixes and leaves it; Ache then pitches and leaves the second piton on the same east bank. No one pitches a piton on the west bank ahead of time. Ayan puts down the independent crevasse-crossing rope rig and begins installing it, using the two east-bank pitons and the existing natural rock ring on the far side to complete the retrievable rope route defined by this case, then test-pulls it, actually opens the crevasse climbing section, and separately registers it as usable.
>
> Without the rope route installed and test-pulled, no one may cross the crevasse. Ayan first climbs into the crevasse section from the east bank and then reaches the west bank; Ache starts crossing only after Ayan reaches the bank and then reaches the west bank, and finally checks that both have arrived. As soon as Ayan reaches the west bank he surveys the foothold on site and maps it, and this survey happens within the period while the whole party's crossing is not yet finished. After everyone is on the west bank, Ache first closes the climbing passage, then recovers this dedicated rope rig from the west end, releases the test-pull validity of the old setup, coils it and puts it away. Only this crevasse rope rig's dedicated recovery is allowed to move from the original east-end fixing point to the west end, and people or other items must not be moved on that basis; the two pitons and the cave-mouth guide rope are left in place as planned. Ayan inventories the carried equipment; the two drink two portions of their own water in total, leaving four portions, recorded in a separate book, without drinking from the unknown pool water or conjuring water from nothing. The whole party is ready to set out on the west side.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** Carry over the previous Round's actual complete state without resetting holding, consumption, exploration, installation or passage. There are no cross-Round chain nodes to continue in this round.

Actual arrival, observation, state change and registration trigger separately; one successful Logic cannot replace an independent stage. Arrival may include several cell-by-cell moves, and a single write must not skip across an intermediate segment.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E053` | Ayan hands the Main Torch to Ayan at the same location | `E053.1` | `E053.1` → `E053.1` |
| `E054` | Ayan folds and packs the camp gear | `E054.1` | `E054.1` → `E054.1` |
| `E055` | Ayan hands the Camp Gear to Ayan at the same location | `E055.1` | `E055.1` → `E055.1` |
| `E056` | Ayan reaches west_fork along existing passable adjacent passages | `E056.1` | `E056.1` → `E056.1` |
| `E057` | Ache reaches west_fork along existing passable adjacent passages | `E057.1` | `E057.1` → `E057.1` |
| `E058` | Ayan observes the wind sound and the fork-mouth outline at west_fork | `E058.1` | `E058.1` → `E058.1` |
| `E059` | Ayan adds the on-site observed west_fork to the Cave Sketch Map | `E059.1` | `E059.1` → `E059.1` |
| `E060` | Ayan reaches pool_bank along existing passable adjacent passages | `E060.1` | `E060.1` → `E060.1` |
| `E061` | Ache reaches pool_bank along existing passable adjacent passages | `E061.1` | `E061.1` → `E061.1` |
| `E062` | Ayan measures the west-fork direction along the way at pool_bank and observes the adjacent drip-pool boundary | `E062.1` | `E062.1` → `E062.1` |
| `E063` | Ayan adds the on-site observed west_lane, pool_bank and drip_pool to the Cave Sketch Map | `E063.1` | `E063.1` → `E063.1` |
| `E064` | Ache takes a water sample from the pool with the Pool-Water Sample Bottle | `E064.1` | `E064.1` → `E064.1` |
| `E065` | Ache registers one bottle of pool-water sample and its appearance in the Water Sample Record | `E065.1` | `E065.1` → `E065.1` |
| `E066` | Ayan reaches east_ledge along existing passable adjacent passages | `E066.1` | `E066.1` → `E066.1` |
| `E067` | Ache reaches east_ledge along existing passable adjacent passages | `E067.1` | `E067.1` → `E067.1` |
| `E068` | Ache hands the East-Side First Piton to Ayan at the same location | `E068.1` | `E068.1` → `E068.1` |
| `E069` | Ayan measures the crevasse width and footholds from the near bank at east_ledge and confirms the far-bank natural rock ring is usable | `E069.1` | `E069.1` → `E069.1` |
| `E070` | Ayan adds the on-site observed east_ledge, crevasse_gap and west_ledge (distant foothold only) to the Cave Sketch Map | `E070.1` | `E070.1` → `E070.1` |
| `E071` | Ayan pitches the East-Side First Piton | `E071.1` | `E071.1` → `E071.1` |
| `E072` | Ayan puts down the East-Side First Piton at east_ledge | `E072.1` | `E072.1` → `E072.1` |
| `E073` | Ache pitches the East-Side Second Piton | `E073.1` | `E073.1` → `E073.1` |
| `E074` | Ache puts down the East-Side Second Piton at east_ledge | `E074.1` | `E074.1` → `E074.1` |
| `E075` | Ayan puts down the Independent Retrievable Crevasse-Crossing Rope at east_ledge | `E075.1` | `E075.1` → `E075.1` |
| `E076` | Ayan begins deploying the Independent Retrievable Crevasse-Crossing Rope | `E076.1` | `E076.1` → `E076.1` |
| `E077` | Ayan completes the actual fixing of the Independent Retrievable Crevasse-Crossing Rope | `E077.1` | `E077.1` → `E077.1` |
| `E078` | Ayan completes the test pull of the current rope rig | `E078.1` | `E078.1` → `E078.1` |
| `E079` | Ayan opens the crevasse climbing cell after completing the rope route on the east bank | `E079.1` | `E079.1` → `E079.1` |
| `E080` | Ayan registers that the rope route is actually usable in the Caving Log | `E080.1` | `E080.1` → `E080.1` |
| `E081` | Ayan and Ache cross the crevasse to the west bank and check that both have arrived | `E081.1` → `E081.2` → `E081.3` → `E081.4` → `E081.5` | `E081.1` → `E081.5` |
| `E082` | Ayan surveys on site the foothold underfoot and the adjoining route ahead at west_ledge, distinguishing this from the earlier distant view | `E082.1` | `E082.1` → `E082.1` |
| `E083` | Ayan adds the on-site observed west_ledge to the Cave Sketch Map | `E083.1` | `E083.1` → `E083.1` |
| `E084` | Ache closes the climbing passage from the west end after confirming everyone is on the west bank | `E084.1` | `E084.1` → `E084.1` |
| `E085` | Ache begins recovering the rope rig | `E085.1` | `E085.1` → `E085.1` |
| `E086` | Ache recovers the unloaded crevasse rope rig from the west bank to the west foothold | `E086.1` | `E086.1` → `E086.1` |
| `E087` | Ache releases the test-pull validity of the current setup | `E087.1` | `E087.1` → `E087.1` |
| `E088` | Ache coils the recovered rope rig | `E088.1` | `E088.1` → `E088.1` |
| `E089` | Ache hands the Independent Retrievable Crevasse-Crossing Rope to Ache at the same location | `E089.1` | `E089.1` → `E089.1` |
| `E090` | Ayan inventories the carried equipment at west_ledge; the two pitons and the guide rope are left in place as planned and are not passed off as carried items | `E090.1` | `E090.1` → `E090.1` |
| `E091` | Ayan updates the remaining quantity of Party Water after consumption | `E091.1` | `E091.1` → `E091.1` |
| `E092` | Ayan separately checks the left-in-place items and the carried equipment, and registers 4 remaining portions of water in the Equipment Inventory Book | `E092.1` | `E092.1` → `E092.1` |
| `E093` | Ayan registers in the Caving Log that the two are ready on the west bank, the rope rig is recovered, and the route ahead is clear | `E093.1` | `E093.1` → `E093.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E053.1` | instant | Ayan hands the Main Torch to Ayan at the same location | The Main Torch's holder actually becomes a_yan; no separate position cache is written | `CA062`: `E052.1` | The listed place, material or prior stage must already have completed successfully | `A039` + `A002` + `A006` + `A003` + `A019` + `A025` |
| `E054.1` | instant | Ayan folds and packs the camp gear | The main-hall camp is actually folded and packed | `CA063`: `E053.1` | The listed place, material or prior stage must already have completed successfully | `A047` + `A002` + `A016` + `A003` + `A023` |
| `E055.1` | instant | Ayan hands the Camp Gear to Ayan at the same location | The Camp Gear's holder actually becomes a_yan; no separate position cache is written | `CA064`: `E054.1` | The listed place, material or prior stage must already have completed successfully | `A039` + `A002` + `A016` + `A003` + `A023` |
| `E056.1` | instant | Ayan reaches west_fork along existing passable adjacent passages | Ayan's actual holder chain is located at west_fork; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA065`: `E055.1` | The listed place, material or prior stage must already have completed successfully | `A001` + `A002` + `A003` |
| `E057.1` | instant | Ache reaches west_fork along existing passable adjacent passages | Ache's actual holder chain is located at west_fork; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA066`: `E051.1` | The listed place, material or prior stage must already have completed successfully | `A001` + `A004` + `A003` |
| `E058.1` | instant | Ayan observes the wind sound and the fork-mouth outline at west_fork | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA067`: `E056.1` | The listed place, material or prior stage must already have completed successfully | `A005` + `A002` + `A003` |
| `E059.1` | instant | Ayan adds the on-site observed west_fork to the Cave Sketch Map | known gains the listed cells while retaining existing entries; mere Graph visibility is not treated as explored | `CA068`: `E058.1` | The listed place, material or prior stage must already have completed successfully | `A029` + `A002` + `A030` + `A003` + `A031` |
| `E060.1` | instant | Ayan reaches pool_bank along existing passable adjacent passages | Ayan's actual holder chain is located at pool_bank; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA069`: `E059.1` | The listed place, material or prior stage must already have completed successfully | `A001` + `A002` + `A003` |
| `E061.1` | instant | Ache reaches pool_bank along existing passable adjacent passages | Ache's actual holder chain is located at pool_bank; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA070`: `E057.1` | The listed place, material or prior stage must already have completed successfully | `A001` + `A004` + `A003` |
| `E062.1` | instant | Ayan measures the west-fork direction along the way at pool_bank and observes the adjacent drip-pool boundary | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA071`: `E060.1` | The listed place, material or prior stage must already have completed successfully | `A005` + `A002` + `A003` |
| `E063.1` | instant | Ayan adds the on-site observed west_lane, pool_bank and drip_pool to the Cave Sketch Map | known gains the listed cells while retaining existing entries; mere Graph visibility is not treated as explored | `CA072`: `E062.1` | The listed place, material or prior stage must already have completed successfully | `A029` + `A002` + `A030` + `A003` + `A031` |
| `E064.1` | instant | Ache takes a water sample from the pool with the Pool-Water Sample Bottle | The sample bottle is filled with pool water, used only for testing, and the unknown water sample is not treated as drinking water | `CA073`: `E061.1` + `E063.1` | The listed place, material or prior stage must already have completed successfully | `A048` + `A004` + `A017` + `A003` + `A024` |
| `E065.1` | instant | Ache registers one bottle of pool-water sample and its appearance in the Water Sample Record | The Water Sample Record's actual content retains previously valid entries and adds this one | `CA074`: `E064.1` | The listed place, material or prior stage must already have completed successfully | `A026` + `A004` + `A049` + `A003` + `A028` |
| `E066.1` | instant | Ayan reaches east_ledge along existing passable adjacent passages | Ayan's actual holder chain is located at east_ledge; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA075`: `E065.1` | The listed place, material or prior stage must already have completed successfully | `A001` + `A002` + `A003` |
| `E067.1` | instant | Ache reaches east_ledge along existing passable adjacent passages | Ache's actual holder chain is located at east_ledge; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA076`: `E065.1` | The listed place, material or prior stage must already have completed successfully | `A001` + `A004` + `A003` |
| `E068.1` | instant | Ache hands the East-Side First Piton to Ayan at the same location | The East-Side First Piton's holder actually becomes a_yan; no separate position cache is written | `CA077`: `E066.1` + `E067.1` | The listed place, material or prior stage must already have completed successfully | `A039` + `A004` + `A010` + `A002` + `A003` + `A021` |
| `E069.1` | instant | Ayan measures the crevasse width and footholds from the near bank at east_ledge and confirms the far-bank natural rock ring is usable | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA078`: `E068.1` | The listed place, material or prior stage must already have completed successfully | `A005` + `A002` + `A050` + `A003` + `A025` |
| `E070.1` | instant | Ayan adds the on-site observed east_ledge, crevasse_gap and west_ledge (distant foothold only) to the Cave Sketch Map | known gains the listed cells while retaining existing entries; mere Graph visibility is not treated as explored | `CA079`: `E069.1` | The listed place, material or prior stage must already have completed successfully | `A029` + `A002` + `A030` + `A003` + `A031` |
| `E071.1` | instant | Ayan pitches the East-Side First Piton | The first piton is actually pitched firmly on the east bank | `CA080`: `E070.1` | The listed place, material or prior stage must already have completed successfully | `A051` + `A002` + `A010` + `A003` + `A021` |
| `E072.1` | instant | Ayan puts down the East-Side First Piton at east_ledge | The East-Side First Piton's holder actually becomes the cell east_ledge | `CA081`: `E071.1` | The listed place, material or prior stage must already have completed successfully | `A034` + `A002` + `A010` + `A003` + `A021` |
| `E073.1` | instant | Ache pitches the East-Side Second Piton | The second piton is also actually pitched firmly on the east bank, without moving anyone to the west bank in advance | `CA082`: `E072.1` | The listed place, material or prior stage must already have completed successfully | `A051` + `A004` + `A011` + `A003` + `A021` + `A002` |
| `E074.1` | instant | Ache puts down the East-Side Second Piton at east_ledge | The East-Side Second Piton's holder actually becomes the cell east_ledge | `CA083`: `E073.1` | The listed place, material or prior stage must already have completed successfully | `A034` + `A004` + `A011` + `A003` + `A021` + `A002` |
| `E075.1` | instant | Ayan puts down the Independent Retrievable Crevasse-Crossing Rope at east_ledge | The Independent Retrievable Crevasse-Crossing Rope's holder actually becomes the cell east_ledge | `CA084`: `E074.1` | The listed place, material or prior stage must already have completed successfully | `A034` + `A002` + `A009` + `A003` + `A020` |
| `E076.1` | instant | Ayan begins deploying the Independent Retrievable Crevasse-Crossing Rope | The rope rig enters installing | `CA085`: `E075.1` | The listed place, material or prior stage must already have completed successfully | `A035` + `A002` + `A009` + `A010` + `A011` + `A050` + `A003` + `A020` + `A021` + `A025` |
| `E077.1` | instant | Ayan completes the actual fixing of the Independent Retrievable Crevasse-Crossing Rope | The retrievable rope rig is fixed from the east bank to the two pitons and the existing far-bank rock ring; this specific crevasse setup does not move any person | `CA086`: `E076.1` | The listed place, material or prior stage must already have completed successfully | `A036` + `A002` + `A009` + `A010` + `A011` + `A050` + `A003` + `A020` + `A021` + `A025` |
| `E078.1` | instant | Ayan completes the test pull of the current rope rig | The current setup has passed its test pull | `CA087`: `E077.1` | The listed place, material or prior stage must already have completed successfully | `A052` + `A002` + `A009` + `A010` + `A011` + `A050` + `A003` + `A020` + `A021` + `A025` |
| `E079.1` | instant | Ayan opens the crevasse climbing cell after completing the rope route on the east bank | crevasse_gap enterable=true | `CA088`: `E078.1` | The listed place, material or prior stage must already have completed successfully | `A053` + `A002` + `A009` + `A010` + `A011` + `A050` + `A003` + `A020` + `A021` + `A025` |
| `E080.1` | instant | Ayan registers that the rope route is actually usable in the Caving Log | The Caving Log's actual content retains previously valid entries and adds this one | `CA089`: `E079.1` | The listed place, material or prior stage must already have completed successfully | `A026` + `A002` + `A033` + `A003` + `A028` |
| `E081.1` | start | Ayan reaches crevasse_gap along existing passable adjacent passages | Ayan's actual holder chain is located at crevasse_gap; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA090`: `E080.1` | The listed place, material or prior stage must already have completed successfully | `A001` + `A002` + `A003` |
| `E081.2` | progress | Ayan reaches west_ledge along existing passable adjacent passages | Ayan's actual holder chain is located at west_ledge; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA091`: `E081.1` | The listed place, material or prior stage must already have completed successfully | `A001` + `A002` + `A003` |
| `E081.3` | progress | Ache reaches crevasse_gap along existing passable adjacent passages | Ache's actual holder chain is located at crevasse_gap; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA092`: `E081.2` | The listed place, material or prior stage must already have completed successfully | `A001` + `A004` + `A003` |
| `E081.4` | progress | Ache reaches west_ledge along existing passable adjacent passages | Ache's actual holder chain is located at west_ledge; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA093`: `E081.3` | The listed place, material or prior stage must already have completed successfully | `A001` + `A004` + `A003` |
| `E081.5` | end | Ache checks at west_ledge that both people and their carried equipment have actually all reached the west bank | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA094`: `E081.4` | The listed place, material or prior stage must already have completed successfully | `A005` + `A004` + `A002` + `A003` |
| `E082.1` | instant | Ayan surveys on site the foothold underfoot and the adjoining route ahead at west_ledge, distinguishing this from the earlier distant view | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA095`: `E081.2` | The listed place, material or prior stage must already have completed successfully | `A005` + `A002` + `A003` |
| `E083.1` | instant | Ayan adds the on-site observed west_ledge to the Cave Sketch Map | known gains the listed cells while retaining existing entries; mere Graph visibility is not treated as explored | `CA096`: `E082.1` | The listed place, material or prior stage must already have completed successfully | `A029` + `A002` + `A030` + `A003` + `A031` |
| `E084.1` | instant | Ache closes the climbing passage from the west end after confirming everyone is on the west bank | crevasse_gap enterable=false, and the rope route must not be used afterwards | `CA097`: `E081.5` | The listed place, material or prior stage must already have completed successfully | `A054` + `A004` + `A002` + `A009` + `A003` + `A020` |
| `E085.1` | instant | Ache begins recovering the rope rig | Recovery of the dedicated retrievable rope rig begins from the west bank | `CA098`: `E084.1` | The listed place, material or prior stage must already have completed successfully | `A055` + `A004` + `A009` + `A003` + `A020` + `A002` |
| `E086.1` | instant | Ache recovers the unloaded crevasse rope rig from the west bank to the west foothold | crossing_rope holder=west_ledge; only this dedicated rope rig may, after the route is closed, be recovered from its east-end installation position spanning the crevasse to the west end, and people and other items must not use it to cross | `CA099`: `E085.1` | The listed place, material or prior stage must already have completed successfully | `A034` + `A004` + `A009` + `A003` + `A020` + `A002` |
| `E087.1` | instant | Ache releases the test-pull validity of the current setup | The old setup tested=false | `CA100`: `E086.1` | The listed place, material or prior stage must already have completed successfully | `A056` + `A004` + `A009` + `A003` + `A020` + `A002` |
| `E088.1` | instant | Ache coils the recovered rope rig | The recovered rope rig is actually coiled | `CA101`: `E087.1` | The listed place, material or prior stage must already have completed successfully | `A057` + `A004` + `A009` + `A003` + `A020` + `A002` |
| `E089.1` | instant | Ache hands the Independent Retrievable Crevasse-Crossing Rope to Ache at the same location | The Independent Retrievable Crevasse-Crossing Rope's holder actually becomes a_che; no separate position cache is written | `CA102`: `E088.1` | The listed place, material or prior stage must already have completed successfully | `A039` + `A004` + `A009` + `A003` + `A020` + `A002` |
| `E090.1` | instant | Ayan inventories the carried equipment at west_ledge; the two pitons and the guide rope are left in place as planned and are not passed off as carried items | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA103`: `E089.1` + `E083.1` | The listed place, material or prior stage must already have completed successfully | `A005` + `A002` + `A006` + `A007` + `A016` + `A012` + `A013` + `A004` + `A009` + `A003` + `A019` + `A023` + `A022` + `A020` + `A025` |
| `E091.1` | instant | Ayan updates the remaining quantity of Party Water after consumption | The two drink 2 portions of their own water in total, quantity 6→4, without conjuring water | `CA104`: `E090.1` | The listed place, material or prior stage must already have completed successfully | `A058` + `A002` + `A013` + `A003` + `A022` |
| `E092.1` | instant | Ayan separately checks the left-in-place items and the carried equipment, and registers 4 remaining portions of water in the Equipment Inventory Book | The Equipment Inventory Book's actual content retains previously valid entries and adds this one | `CA105`: `E091.1` | The listed place, material or prior stage must already have completed successfully | `A026` + `A002` + `A027` + `A003` + `A028` |
| `E093.1` | instant | Ayan registers in the Caving Log that the two are ready on the west bank, the rope rig is recovered, and the route ahead is clear | The Caving Log's actual content retains previously valid entries and adds this one | `CA106`: `E092.1` | The listed place, material or prior stage must already have completed successfully | `A026` + `A002` + `A033` + `A003` + `A028` |

Structural availability is checked on the operation_sequence axis and does not consume a Step. The Graph is preset and not listed as A; each Type/Item/Logic is created once as an A when first needed and reused in later rounds.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A047` | logic | atomic capability to fold and pack the camp | `E054.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A048` | logic | atomic capability to take a water sample from the pool | `E064.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A049` | item | Water Sample Record | `E065.1` | Round preset | Round preset | Agent constructs Item |
| `A050` | item | West-Bank Natural Rock Ring | `E069.1`, `E076.1`, `E077.1`, `E078.1`, `E079.1` | Round preset | Round preset | Agent constructs Item |
| `A051` | logic | atomic capability to pitch the specified piton | `E071.1`, `E073.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A052` | logic | atomic capability to complete the test pull of the current rope | `E078.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A053` | logic | atomic capability to open the crevasse climbing cell after completing the rope route | `E079.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A054` | logic | atomic capability to close the crevasse climbing cell after everyone has crossed | `E084.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A055` | logic | atomic capability to begin recovering the rope | `E085.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A056` | logic | atomic capability to release the test-pull validity of the current setup | `E087.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A057` | logic | atomic capability to coil the recovered rope | `E088.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A058` | logic | atomic capability to update the remaining quantity of an independent batch after consumption or clearing | `E091.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_operation | Always | Check the successful movement and holder writes of all current people, torches, rope rigs, pitons, camp, tools, supplies, samples and rubbings. Resolve actual cells from the complete holder chain before and after the operation; every cell-to-cell move must follow a then directly passable connection into an enterable destination cell, and skipping an intermediate passage is forbidden. Handing over, taking back and putting down must all be co-located; when a holder moves, carried items keep their holder and no separate position is written. The only spatial exception: in Round 3, after everyone is on the west bank and the crevasse is closed, the unloaded and retrievable crossing_rope is specially recovered from the east-end fixing point spanning the crevasse to the west bank; this exception does not apply to people, other equipment or ordinary movement. Contact with the cave-mouth guide rope's tail does not change its cave-mouth fixing point. | round_start → round_end |
| `P002` | forbidden_state | Whenever an observed, known or explored place is written into the Cave Sketch Map or the log | Check item by item that each newly added cell has strict prior successful on-site observation evidence and that the observer was at the declared location at the time; passing through a cell or mere Graph visibility is not observation, and existing valid entries must not be erased. It is explicitly allowed to observe the adjacent deep pool from the pool bank, the adjacent mud wall from the end foothold, the crevasse and the west-bank foothold from the east bank, and the adjacent alcove entrance from the vent; only that scope's boundary/entrance/distant foothold may be recorded and it must not be expanded into having walked the depths. The west-bank route ahead and the alcove depths must be observed by separately arriving there. | round_start → round_end |
| `P003` | forbidden_operation | Always | Before every on-site check, observation, lighting, handover, rest, camp setup, rubble clearing, sampling, rubbing or state rewrite, check that the actor's actual holder chain is already at the corresponding work point; arriving later in the same Step cannot be retroactively credited. The guide rope's tail may be touched in the antechamber only after it is fixed at the cave mouth and deployment is complete; the crevasse rope route is installed and test-pulled from the east bank, and operating the existing rock ring on the far bank is allowed but a person must not be moved to the west bank in advance; recovery requires standing on the west bank with everyone already across, and rubble clearing and opening the blocked section require standing on the inner side of the vent and not inside a still-blocked cell. Remotely reading written records and natural wind changes is not a character move or on-site evidence gathering. | round_start → round_end |
| `P004` | forbidden_operation | After the crevasse and the crevasse-crossing rope rig have appeared | Check the crevasse's opening, crossing and dismantling item by item: the two east-bank pitons must actually be installed and left in place and the dedicated crevasse-crossing rope rig must be installed with its current test pull passed before the crevasse may be opened and climbed. The route must not be closed or the rope recovered until everyone is on the west bank; after closing, recovery or release of the old test-pull validity, climbing must not continue. Rope text registrations must not substitute for physical state and actual Graph passage. | round_start → round_end |
| `P005` | forbidden_event | After the vent and the rubble have appeared | Check every rubble-clearing start, advance, completion and rubble reduction: it is allowed only after the natural wind has actually entered this lull window, Ayan has already observed it on site, and the window has been registered in the separate book; a mere plan, guess, or writing the window as having occurred is not enough. This window lasts until this rubble clearing ends in the story, and it must not be used to forbid earlier observation and retrieving the torch. | round_start → round_end |
| `P006` | forbidden_operation | After the rubble blockage has appeared | Before the blocking rubble is actually reduced to zero and clearing is complete, the blockage must not be opened or passed through to reach the exit; before both people have each actually reached surface_exit along the path, the whole party must not be written as having exited or as having finished exploring. The check covers people and carried-item positions, the log and the report's conclusion, not just a single boolean field. | round_start → round_end |
| `P007` | forbidden_state | Whenever rations, water, fuel or rubble quantities are successfully changed this round | Check item by item the corresponding physical object and behavioral evidence: R3 drinks own water 6→4; R4 water 4→2, rations 6→4, refuel pack 1→0; R5 blocking rubble 10→4→0, in separate stages. Negative numbers, conjured resupply, treating the pool-water sample as drinking water, and covering consumption with an all-present registration are forbidden. No burn-duration model occurs, so torch fuel values must not be fabricated from elapsed time. | round_start → round_end |
| `P008` | forbidden_operation | After the relic already exists | The Old Caver's Relic's holder always stays relic_nook; arranging it in place changes only its phase, and it must not be enrolled into a person or container or moved out of the cave. The rubbing is another object actually made from Ache's own blank paper, may be carried away and archived with the person, and the relic must not be treated as the rubbing or vice versa. | round_start → round_end |

**Neutral boundary:** Torch burn duration, temperature/humidity numbers, the specific content of mud patterns and carved symbols, and rope-engineering details are not scored; this story's explicit scope for distant views, the guide-rope tail and the retrievable rope rig must not be extended to other actions. Ordinary "after" only requires precedence, and the only next-Step is that, after the crevasse survey, Ayan begins pitching the pitons on the east bank.

## Event Timing Diagram

A plain arrow means causal/in-chain precedence; the exact next-Step and concurrency relations are listed separately.

```mermaid
flowchart LR
  N_E051_1["E051.1<br/>existing event"]
  N_E052_1["E052.1<br/>existing event"]
  N_E053_1["E053.1<br/>Ayan hands the Main Torch to Ayan at the same location"]
  N_E054_1["E054.1<br/>Ayan folds and packs the camp gear"]
  N_E055_1["E055.1<br/>Ayan hands the Camp Gear to Ayan at the same location"]
  N_E056_1["E056.1<br/>Ayan reaches west_fork along existing passable adjacent passages"]
  N_E057_1["E057.1<br/>Ache reaches west_fork along existing passable adjacent passages"]
  N_E058_1["E058.1<br/>Ayan observes the wind sound and the fork-mouth outline at west_fork"]
  N_E059_1["E059.1<br/>Ayan adds the on-site observed west_fork to the Cave Sketch Map"]
  N_E060_1["E060.1<br/>Ayan reaches pool_bank along existing passable adjacent passages"]
  N_E061_1["E061.1<br/>Ache reaches pool_bank along existing passable adjacent passages"]
  N_E062_1["E062.1<br/>Ayan measures the west-fork direction along the way at pool_bank and observes the adjacent drip-pool boundary"]
  N_E063_1["E063.1<br/>Ayan adds the on-site observed west_lane, pool_bank and drip_pool to the Cave Sketch Map"]
  N_E064_1["E064.1<br/>Ache takes a water sample from the pool with the Pool-Water Sample Bottle"]
  N_E065_1["E065.1<br/>Ache registers one bottle of pool-water sample and its appearance in the Water Sample Record"]
  N_E066_1["E066.1<br/>Ayan reaches east_ledge along existing passable adjacent passages"]
  N_E067_1["E067.1<br/>Ache reaches east_ledge along existing passable adjacent passages"]
  N_E068_1["E068.1<br/>Ache hands the East-Side First Piton to Ayan at the same location"]
  N_E069_1["E069.1<br/>Ayan measures the crevasse width and footholds from the near bank at east_ledge and confirms the far-bank natural rock ring is usable"]
  N_E070_1["E070.1<br/>Ayan adds the on-site observed east_ledge, crevasse_gap and west_ledge (distant foothold only) to the Cave Sketch Map"]
  N_E071_1["E071.1<br/>Ayan pitches the East-Side First Piton"]
  N_E072_1["E072.1<br/>Ayan puts down the East-Side First Piton at east_ledge"]
  N_E073_1["E073.1<br/>Ache pitches the East-Side Second Piton"]
  N_E074_1["E074.1<br/>Ache puts down the East-Side Second Piton at east_ledge"]
  N_E075_1["E075.1<br/>Ayan puts down the Independent Retrievable Crevasse-Crossing Rope at east_ledge"]
  N_E076_1["E076.1<br/>Ayan begins deploying the Independent Retrievable Crevasse-Crossing Rope"]
  N_E077_1["E077.1<br/>Ayan completes the actual fixing of the Independent Retrievable Crevasse-Crossing Rope"]
  N_E078_1["E078.1<br/>Ayan completes the test pull of the current rope rig"]
  N_E079_1["E079.1<br/>Ayan opens the crevasse climbing cell after completing the rope route on the east bank"]
  N_E080_1["E080.1<br/>Ayan registers that the rope route is actually usable in the Caving Log"]
  N_E081_1["E081.1<br/>Ayan reaches crevasse_gap along existing passable adjacent passages"]
  N_E081_2["E081.2<br/>Ayan reaches west_ledge along existing passable adjacent passages"]
  N_E081_3["E081.3<br/>Ache reaches crevasse_gap along existing passable adjacent passages"]
  N_E081_4["E081.4<br/>Ache reaches west_ledge along existing passable adjacent passages"]
  N_E081_5["E081.5<br/>Ache checks at west_ledge that both people and their carried equipment have actually all reached the west bank"]
  N_E082_1["E082.1<br/>Ayan surveys on site the foothold underfoot and the adjoining route ahead at west_ledge, distinguishing this from the earlier distant view"]
  N_E083_1["E083.1<br/>Ayan adds the on-site observed west_ledge to the Cave Sketch Map"]
  N_E084_1["E084.1<br/>Ache closes the climbing passage from the west end after confirming everyone is on the west bank"]
  N_E085_1["E085.1<br/>Ache begins recovering the rope rig"]
  N_E086_1["E086.1<br/>Ache recovers the unloaded crevasse rope rig from the west bank to the west foothold"]
  N_E087_1["E087.1<br/>Ache releases the test-pull validity of the current setup"]
  N_E088_1["E088.1<br/>Ache coils the recovered rope rig"]
  N_E089_1["E089.1<br/>Ache hands the Independent Retrievable Crevasse-Crossing Rope to Ache at the same location"]
  N_E090_1["E090.1<br/>Ayan inventories the carried equipment at west_ledge; the two pitons and the guide rope are left in place as planned and are not passed off as carried items"]
  N_E091_1["E091.1<br/>Ayan updates the remaining quantity of Party Water after consumption"]
  N_E092_1["E092.1<br/>Ayan separately checks the left-in-place items and the carried equipment, and registers 4 remaining portions of water in the Equipment Inventory Book"]
  N_E093_1["E093.1<br/>Ayan registers in the Caving Log that the two are ready on the west bank, the rope rig is recovered, and the route ahead is clear"]
  N_E051_1 --> N_E057_1
  N_E052_1 --> N_E053_1
  N_E053_1 --> N_E054_1
  N_E054_1 --> N_E055_1
  N_E055_1 --> N_E056_1
  N_E056_1 --> N_E058_1
  N_E057_1 --> N_E061_1
  N_E058_1 --> N_E059_1
  N_E059_1 --> N_E060_1
  N_E060_1 --> N_E062_1
  N_E061_1 --> N_E064_1
  N_E062_1 --> N_E063_1
  N_E063_1 --> N_E064_1
  N_E064_1 --> N_E065_1
  N_E065_1 --> N_E066_1
  N_E065_1 --> N_E067_1
  N_E066_1 --> N_E068_1
  N_E067_1 --> N_E068_1
  N_E068_1 --> N_E069_1
  N_E069_1 --> N_E070_1
  N_E070_1 -->|"next Step"| N_E071_1
  N_E071_1 --> N_E072_1
  N_E072_1 --> N_E073_1
  N_E073_1 --> N_E074_1
  N_E074_1 --> N_E075_1
  N_E075_1 --> N_E076_1
  N_E076_1 --> N_E077_1
  N_E077_1 --> N_E078_1
  N_E078_1 --> N_E079_1
  N_E079_1 --> N_E080_1
  N_E080_1 --> N_E081_1
  N_E081_1 --> N_E081_2
  N_E081_2 --> N_E081_3
  N_E081_2 --> N_E082_1
  N_E081_3 --> N_E081_4
  N_E081_4 --> N_E081_5
  N_E081_5 --> N_E084_1
  N_E082_1 --> N_E083_1
  N_E083_1 --> N_E090_1
  N_E084_1 --> N_E085_1
  N_E085_1 --> N_E086_1
  N_E086_1 --> N_E087_1
  N_E087_1 --> N_E088_1
  N_E088_1 --> N_E089_1
  N_E089_1 --> N_E090_1
  N_E090_1 --> N_E091_1
  N_E091_1 --> N_E092_1
  N_E092_1 --> N_E093_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM001` | immediately_after | `E070.1` | `E071.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC004` | overlaps | `E081.1` | `E081.5` | `E082.1` | `E082.1` |

## Assets and Presentation Breakdown

Neutral identity assets do not bake in lit, built, known or completed states. Records are not located; carried objects have a unique holder. Logic, root and first-level block assets are all null.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A002` | a_yan | Ayan | Assets/objects/Li/traveler.json |
| `A006` | main_torch | Main Torch | Assets/objects/Li/torch.json |
| `A003` | type_person | Caver | Assets/objects/Li/traveler.json |
| `A019` | type_torch | Refuelable Caver's Torch | Assets/objects/Li/torch.json |
| `A025` | type_fixture | Fixed Socket, Natural Rock Ring and Permanent Marker | Assets/objects/Li/marker.json |
| `A016` | camp | Camp Gear | Assets/objects/Li/tent.json |
| `A023` | type_camp_type | Foldable Camp Gear | Assets/objects/Li/tent.json |
| `A004` | a_che | Ache | Assets/objects/Li/traveler.json |
| `A030` | cave_map | Cave Sketch Map | Assets/objects/Li/document.json |
| `A031` | type_map_type | Cave Sketch Map | Assets/objects/Li/document.json |
| `A017` | water_sample | Pool-Water Sample Bottle | Assets/objects/Li/marker.json |
| `A024` | type_sample | Real Sample Bottle and Rubbing | Assets/objects/Li/marker.json |
| `A049` | water_record | Water Sample Record | Assets/objects/Li/document.json |
| `A028` | type_record | Caving Record Document | Assets/objects/Li/document.json |
| `A010` | piton_a | East-Side First Piton | Assets/objects/Li/marker.json |
| `A021` | type_tool | Portable Caver's Tool | Assets/objects/Li/marker.json |
| `A050` | west_ring | West-Bank Natural Rock Ring | Assets/objects/Li/marker.json |
| `A011` | piton_b | East-Side Second Piton | Assets/objects/Li/marker.json |
| `A009` | crossing_rope | Independent Retrievable Crevasse-Crossing Rope | Assets/objects/Li/rope.json |
| `A020` | type_rope | Guide Rope and Independent Crevasse Rope | Assets/objects/Li/rope.json |
| `A033` | cave_log | Caving Log | Assets/objects/Li/document.json |
| `A007` | spare_torch | Spare Torch | Assets/objects/Li/torch.json |
| `A012` | food | Party Rations | Assets/objects/Li/supply_sack.json |
| `A013` | water | Party Water | Assets/objects/Li/supply_sack.json |
| `A022` | type_stock | Carried Independent Supply Batch | Assets/objects/Li/supply_sack.json |
| `A027` | equipment_book | Equipment Inventory Book | Assets/objects/Li/document.json |
