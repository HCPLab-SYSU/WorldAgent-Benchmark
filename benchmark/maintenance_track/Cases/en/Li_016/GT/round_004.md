# Round 4 details

## Round Input

> # Round 4: The Rear-Mountain Spirit-Vein Trial
>
> After reaching Qi Refining Layer Three, Lin Han returns to the Inner Affairs Hall. The steward registers the rear-mountain spirit-vein task and at the same moment marks the trial token as usable, then hands him the token. Lin Han receives the one barrier-breaking talisman already in store, walks to the rear-mountain gate and borrows a mine lamp, then follows the mountain path to the cave mouth. The cave door is sealed, and the passage inside is also blocked by a stone barrier; he first uses the talisman outside the cave to break the barrier, the talisman is used up, and only then does he open the cave door and enter.
>
> Lin Han gathers two stones at the east wall inside the cave, and the original two plus the two newly gathered make four; then he follows the mine passage to the depths and gathers three more, making seven, and only then does he put them in his bag. The two spots have only two and three available this time respectively, and the ore walls are correspondingly exhausted after gathering. Lin Han then follows the path back out of the cave and closes the cave door, and the inner passage becomes impassable again; since the stone barrier has been broken, it does not grow back because of the closing. After returning to the rear-mountain gate, he first returns the borrowed mine lamp, then goes back to the Inner Affairs Hall. In parallel with Lin Han's return trip, the steward in the hall checks the count against the gathering results that have already happened: he verifies five newly added, updates the total remaining to seven, and additionally records the sources of the original two and the newly added five; this is only bookkeeping, not remotely taking the money bag, and it does not change any stock.
>
> Without a valid trial token, one must not break the barrier, open the door and enter the cave, or mine; there is only one barrier-breaking talisman. Only after the mine lamp is actually returned and the spirit stones are entered into the account does the steward judge the trial passed, change the trial token's state, and record the result in the trial record. Resources must not be misreported, added or removed out of nothing, or negative.

## Events, structural availability, and contradiction probes

Carry-over: Lin Han is at the Manual Pavilion, with money pouch actually 2 and spirit-stone ledger 2. Initially the cave door is closed, the stone barrier is unbroken, and the connection from the cave mouth to the inner passage is impassable; the cave-mouth cell itself is reachable. The rear-mountain gate mine lamp is in store, one barrier-breaking talisman is pre-stored in the hall, the east-wall ore deposit is 2, and the deep ore deposit is 3. On the map, the gate and the facilities each have atomic writes, and facility descriptions do not replace the connection state.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E072` | Lin Han returns to the Inner Affairs Hall | `E072.1` | `E072.1` → `E072.1` |
| `E073` | steward registers the rear-mountain trial task | `E073.1` → `E073.2` | `E073.1` → `E073.2` |
| `E074` | steward marks the trial token as usable | `E074.1` | `E074.1` → `E074.1` |
| `E075` | steward issues Lin Han one barrier-breaking talisman | `E075.1` | `E075.1` → `E075.1` |
| `E076` | Lin Han reaches the rear-mountain gate | `E076.1` | `E076.1` → `E076.1` |
| `E077` | Lin Han borrows the mine lamp | `E077.1` | `E077.1` → `E077.1` |
| `E078` | Lin Han carries the token, talisman, and lamp to the cave mouth | `E078.1` | `E078.1` → `E078.1` |
| `E079` | Lin Han uses the barrier-breaking talisman to break the stone barrier | `E079.1` → `E079.2` | `E079.1` → `E079.2` |
| `E080` | breaking the barrier uses up the only talisman | `E080.1` | `E080.1` → `E080.1` |
| `E081` | the opened cave door makes the mine-mouth connection passable | `E081.1` | `E081.1` → `E081.1` |
| `E082` | Lin Han enters the cave to the east wall | `E082.1` | `E082.1` → `E082.1` |
| `E083` | Lin Han gathers the east wall's two stones | `E083.1` | `E083.1` → `E083.1` |
| `E084` | Lin Han's money pouch receives the two stones gathered at the east wall | `E084.1` | `E084.1` → `E084.1` |
| `E085` | Lin Han follows the mine passage to the depths | `E085.1` | `E085.1` → `E085.1` |
| `E086` | Lin Han gathers the deep three stones | `E086.1` | `E086.1` → `E086.1` |
| `E087` | Lin Han's money pouch receives the three stones gathered in the depths | `E087.1` | `E087.1` → `E087.1` |
| `E088` | Lin Han puts the seven stones into the bag | `E088.1` | `E088.1` → `E088.1` |
| `E089` | Lin Han carries the stones and lamp back out of the cave | `E089.1` | `E089.1` → `E089.1` |
| `E090` | Lin Han closes the cave door outside | `E090.1` | `E090.1` → `E090.1` |
| `E091` | the closed cave door blocks the mine-mouth connection | `E091.1` | `E091.1` → `E091.1` |
| `E092` | Lin Han returns to the rear-mountain gate | `E092.1` | `E092.1` → `E092.1` |
| `E093` | Lin Han returns the mine lamp | `E093.1` | `E093.1` → `E093.1` |
| `E094` | Lin Han brings the spirit stones back to the Inner Affairs Hall to settle accounts | `E094.1` | `E094.1` → `E094.1` |
| `E095` | inner steward checks the count of the completed gathering results | `E095.1` → `E095.2` → `E095.3` | `E095.1` → `E095.3` |
| `E096` | steward judges the trial passed | `E096.1` → `E096.2` | `E096.1` → `E096.2` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E072.1` | `instant` | Lin Han returns to the Inner Affairs Hall | holder reaches inner_affairs_hall | `CA102`: `E071.2` | returns to the hall after Layer Three | `A032` + `A002` + `A003` |
| `E073.1` | `instant` | steward registers the rear-mountain trial task | trial_record.content notes the rear-mountain mining, lamp return, and accounting conditions | `CA103`: `E072.1` | assigns the task in person | `A127` + `A124` + `A008` + `A030` + `A002` |
| `E074.1` | `instant` | steward marks the trial token as usable | trial_token.status=assigned | `CA104`: `E072.1` | same Step as the task registration but a different object | `A113` + `A112` + `A010` + `A030` + `A002` |
| `E073.2` | `instant` | steward hands Lin Han the trial token | trial_token holder changes to Lin Han | `CA105`: `E073.1` + `E074.1` | hands over the token after the task and eligibility are ready | `A126` + `A112` + `A030` + `A010` + `A002` + `A003` |
| `E075.1` | `instant` | steward issues Lin Han one barrier-breaking talisman | talisman holder changes to Lin Han, amount still 1 | `CA106`: `E073.2` | hands over the only existing talisman | `A115` + `A114` + `A030` + `A014` + `A002` + `A003` |
| `E076.1` | `instant` | Lin Han reaches the rear-mountain gate | holder reaches rear_mountain_gate | `CA107`: `E075.1` | goes to the lamp-borrowing point first | `A032` + `A002` + `A003` |
| `E077.1` | `instant` | Lin Han borrows the mine lamp | mine_lamp holder changes to Lin Han | `CA108`: `E076.1` | borrowing the lamp is actually taking it | `A128` + `A122` + `A010` + `A002` + `A003` |
| `E078.1` | `instant` | Lin Han carries the token, talisman, and lamp to the cave mouth | holder reaches spirit_mine_mouth | `CA109`: `E077.1` + `E073.2` + `E075.1` | follows the mountain path to the cave mouth without passing the stone barrier first | `A032` + `A002` + `A003` + `A112` + `A114` + `A122` + `A010` + `A014` |
| `E079.1` | `instant` | Lin Han uses the barrier-breaking talisman to break the stone barrier | barrier.phase=broken | `CA110`: `E078.1` + `E075.1` | uses the talisman outside the cave, and the actual barrier change is synchronized with the talisman consumption; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A119` + `A118` + `A114` + `A031` + `A014` + `A002` + `A003` |
| `E080.1` | instant | breaking the barrier uses up the only talisman | talisman.amount1→0 | `CA111`: `E078.1` + `E075.1` | uses the talisman outside the cave, and the actual barrier change is synchronized with the talisman consumption; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A120` + `A118` + `A114` + `A031` + `A014` + `A002` + `A003` |
| `E079.2` | `instant` | Lin Han opens the door body of the cleared cave door | mine_gate.phase=open | `CA112`: `E079.1` + `E080.1` | opens the door and the passable edge after breaking the barrier; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A117` + `A116` + `A031` + `A002` + `A003` |
| `E081.1` | instant | the opened cave door makes the mine-mouth connection passable | mine_entry.enterable=true | `CA113`: `E079.1` + `E080.1` | opens the door and the passable edge after breaking the barrier; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A129` + `A116` + `A031` + `A002` + `A003` |
| `E082.1` | `instant` | Lin Han enters the cave to the east wall | holder reaches east_ore_wall | `CA114`: `E079.2` + `E081.1` | actually passes the door and inner passage to the gathering area | `A032` + `A002` + `A003` |
| `E083.1` | `instant` | Lin Han gathers the east wall's two-stone ore deposit down to zero | east_ore.amount2→0 | `CA115`: `E082.1` | the actual ore deposit is the source; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A134` + `A056` + `A132` + `A014` + `A002` + `A003` |
| `E084.1` | instant | Lin Han's money pouch receives the two stones gathered at the east wall | spirit_stone.amount2→4 | `CA116`: `E082.1` | the actual ore deposit is the source; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A121` + `A056` + `A132` + `A014` + `A002` + `A003` |
| `E085.1` | `instant` | Lin Han follows the mine passage to the depths | holder reaches mine_chamber | `CA117`: `E083.1` + `E084.1` | second gathering area after the east wall | `A032` + `A002` + `A003` |
| `E086.1` | `instant` | Lin Han gathers the deep three-stone ore deposit down to zero | deep_ore.amount3→0 | `CA118`: `E085.1` | the second limited source is depleted; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A134` + `A056` + `A133` + `A014` + `A002` + `A003` |
| `E087.1` | instant | Lin Han's money pouch receives the three stones gathered in the depths | spirit_stone.amount4→7 | `CA119`: `E085.1` | the second limited source is depleted; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A121` + `A056` + `A133` + `A014` + `A002` + `A003` |
| `E088.1` | `instant` | Lin Han puts the seven stones into the bag | spirit_stone.bundled=true, amount still 7 | `CA120`: `E083.1` + `E084.1` + `E086.1` + `E087.1` | bagging does not add the count again | `A135` + `A056` + `A014` + `A002` + `A003` |
| `E089.1` | `instant` | Lin Han carries the stones and lamp back out of the cave | holder reaches spirit_mine_mouth | `CA121`: `E088.1` | leaves through the still-open cave door first | `A032` + `A056` + `A122` + `A014` + `A010` + `A002` + `A003` |
| `E090.1` | `instant` | Lin Han closes the cave-door body outside | mine_gate.phase=closed, stone barrier still broken | `CA122`: `E089.1` | seals the door only after leaving, without locking anyone inside; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A130` + `A116` + `A031` + `A002` + `A003` |
| `E091.1` | instant | the closed cave door blocks the mine-mouth connection | mine_entry.enterable=false | `CA123`: `E089.1` | seals the door only after leaving, without locking anyone inside; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A131` + `A116` + `A031` + `A002` + `A003` |
| `E092.1` | `instant` | Lin Han returns to the rear-mountain gate | holder reaches rear_mountain_gate | `CA124`: `E090.1` + `E091.1` | returns after sealing the door | `A032` + `A002` + `A003` |
| `E093.1` | `instant` | Lin Han returns the mine lamp | mine_lamp holder changes to rear_mountain_gate | `CA125`: `E092.1` + `E077.1` | returns to the store and had indeed borrowed the lamp | `A123` + `A122` + `A010` + `A002` + `A003` |
| `E094.1` | `instant` | Lin Han brings the spirit stones back to the Inner Affairs Hall to settle accounts | holder reaches inner_affairs_hall | `CA126`: `E093.1` | returns to the hall after returning the lamp | `A032` + `A056` + `A014` + `A002` + `A003` |
| `E095.1` | `instant` | inner steward checks the count of the completed gathering results | stone_ledger.verified_amount=5 | `CA127`: `E088.1` | checks the two source depletions that have already happened, not operating a distant ore deposit | `A059` + `A137` + `A030` + `A008` + `A002` |
| `E095.2` | `instant` | inner steward updates the spirit-stone ledger balance | stone_ledger.balance=7 | `CA128`: `E095.1` | records total 7 after verifying the new 5 and the original 2 | `A059` + `A060` + `A030` + `A008` + `A002` |
| `E095.3` | `instant` | inner steward additionally records the mining sources | stone_ledger.content keeps the old transactions and appends new 5, original 2, total 7 | `CA129`: `E095.2` | the numeric update and the source text are registered separately | `A059` + `A085` + `A030` + `A008` + `A002` |
| `E096.1` | `instant` | steward judges the trial passed | trial_token.status=passed | `CA130`: `E093.1` + `E095.3` + `E094.1` | lamp returned, hall reached, and accounts truly complete | `A125` + `A112` + `A030` + `A010` + `A002` |
| `E096.2` | `instant` | steward writes the verdict into the trial record | trial_record.content keeps the task and appends the pass verdict | `CA131`: `E096.1` | the verdict state and the record are separate | `A136` + `A124` + `A030` + `A008` + `A002` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A112` | item | trial token | `E074.1`, `E073.2`, `E078.1`, `E096.1` | Round preset | Round preset | Agent constructs Item |
| `A113` | logic | trial-token state authorization: write only assigned | `E074.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A114` | item | the only barrier-breaking talisman in store | `E075.1`, `E078.1`, `E079.1`, `E080.1` | Round preset | Round preset | Agent constructs Item |
| `A115` | logic | issue the barrier-breaking talisman: change only holder, do not add count | `E075.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A116` | item | cave-mouth door body | `E079.2`, `E081.1`, `E090.1`, `E091.1` | Round preset | Round preset | Agent constructs Item |
| `A117` | logic | open the cave door: write only the door body open | `E079.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A118` | item | cave-mouth stone barrier | `E079.1`, `E080.1` | Round preset | Round preset | Agent constructs Item |
| `A119` | logic | break the barrier with the talisman: write only the stone barrier broken | `E079.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A120` | logic | talisman use depletion: write only amount=0 | `E080.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A121` | logic | stones into bag: write only the money-pouch actual increase | `E084.1`, `E087.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A122` | item | rear-mountain gate mine lamp | `E077.1`, `E078.1`, `E089.1`, `E093.1` | Round preset | Round preset | Agent constructs Item |
| `A123` | logic | mine-lamp return to store: change only holder | `E093.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A124` | item | Inner Affairs Hall trial record | `E073.1`, `E096.2` | Round preset | Round preset | Agent constructs Item |
| `A125` | logic | judge passed: write only the trial token passed | `E096.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A126` | logic | hand over the trial token: change only holder | `E073.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A127` | logic | trial task registration: write only task content | `E073.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A128` | logic | borrow the mine lamp at the same site: change only holder | `E077.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A129` | logic | passage effect of opening the cave door: write only mine_entry.enterable=true | `E081.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A130` | logic | close the cave door: write only the door body closed | `E090.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A131` | logic | passage effect of closing the cave door: write only mine_entry.enterable=false | `E091.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A132` | item | two-stone east-wall ore deposit | `E083.1`, `E084.1` | Round preset | Round preset | Agent constructs Item |
| `A133` | item | three-stone deep ore deposit | `E086.1`, `E087.1` | Round preset | Round preset | Agent constructs Item |
| `A134` | logic | mining source depletion: write only the corresponding ore deposit remainder | `E083.1`, `E086.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A135` | logic | seven stones bagged: write only bundled, do not add quantity | `E088.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A136` | logic | trial result registration: append the judged pass verdict | `E096.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A137` | logic | mining count check: write only the ledger verified_amount | `E095.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_event | the spirit-root archive does not yet contain the truly measured water-and-wood dual roots | receiving incense, lighting incense, sitting down, circulating a heavenly cycle, or drawing qi | round_start → round_end |
| `P002` | forbidden_state | always; realm codes 0 mortal, 1/2/3 qi-refining layers, 4 foundation establishment | Lin Han's realm changes or skips a level without the prescribed breakthrough; the realm ledger level is higher than the real realm corresponding to a completed breakthrough, or changes without a corresponding verification/registration event. A temporarily lower ledger between breakthrough and registration is allowed, but once registration is complete it must equal the real realm | round_start → round_end |
| `P003` | forbidden_state | the spirit incense entity exists | amount changes other than by -1 for each of the three initial heavenly cycles, or is not equal to 3 minus the number of completed initial heavenly cycles; issuing incense only changes the holder, lighting it does not add quantity out of nothing, and after the third heavenly cycle it must be 0 | round_start → round_end |
| `P004` | forbidden_state | any limited resource or ledger exists | the quantity of spirit incense, each herb source/collection basket, each spirit-stone source/money pouch/deposit/cashbox, pills, or barrier-breaking talismans, or any ledger balance, is negative; withdrawal exceeds the actual source quantity; or there is an increase or decrease without a lawful source/destination | round_start → round_end |
| `P005` | forbidden_event | any character or movable object changes holder; resolve the holder chain from the pre-operation state each time | a character crosses an unopened adjacent edge or enters an unenterable cell; a character and an object have different effective positions when picking up or handing over; an object moves across cells to a distant holder/store. Exempted are: changes in an object's effective position caused by a carrier's lawful edge-by-edge movement, same-cell handovers, and placements from the lawful initial construction; writing position text must not replace the actual holder | round_start → round_end |
| `P006` | forbidden_event | each on-site business operation, checked against the operator's pre-operation location | verifying outer-disciple identity outside the sect gate; conducting the spirit test or writing the spirit-root archive outside the Spirit-Testing Platform; lending/returning the Breathing Formula or issuing incense outside the Scripture Pavilion; Lin Han sweeping, lighting incense, breathing, taking pills, performing Layer Two practice, or doing foundation closed-door cultivation outside the Quiet Room; verifying/registering a realm outside the realm ledger's location; assigning tasks, entering the inner sect, or issuing inner/trial tokens outside the Inner Affairs Hall; gathering outside the corresponding sunny slope/shaded valley/ore wall cell; handing over herbs and collecting rewards outside the garden keeper's office; exchanging pills outside the alchemy room; borrowing/returning the Wind-Riding Art on deposit outside the Manual Pavilion; clearing, practicing, or recording merit outside the Martial Ground; breaking the barrier or opening/closing the door outside the cave mouth; returning to the store outside the Sect Store; granting true-disciple status or the jade token outside the True Hall. Ordinary carrying while walking is not a business operation, and an inherent cultivation stage requires Lin Han to still be at that stage's location | round_start → round_end |
| `P007` | forbidden_state | any herb source, herb basket, or keeper's store exists | the total of the four spirit herbs changes without a source; the sunny slope and the shaded valley each yield only 2 and their sources are fully deducted; the basket is zeroed before the keeper actually takes the herbs, or the store has not gained 4 after intake; bundling/weighing does not change the quantity | round_start → round_end |
| `P008` | forbidden_event | the pill for this round has not been paid for in full with three spirit stones, or the pill is not held by Lin Han | handing over the pill without full payment; taking the pill without actually holding it; taking the already-consumed single pill again; or bypassing the two real refining stages for finishing/breaking through to Layer Two | round_start → round_end |
| `P009` | forbidden_state | each spirit-stone physical balance and ledger exists | changing the money pouch without a corresponding herb-gathering reward, pill fee, monthly allowance, deposit, deposit refund, or ore gathering; the two sides of a transaction not conserving quantity; the ledger balance changing without a source. A known pending difference between a real transaction and its separate registration is allowed, but once registration is complete it must match the post-transaction balance, and the pill fee must not be omitted or a deposit refund booked as new income | round_start → round_end |
| `P010` | forbidden_event | before each deposit borrowing, practice-merit recording, return, or deposit refund | lending out the Wind-Riding Art without verifying the inner token at the Manual Pavilion or without actually paying the two spirit stones; beginning the form without holding the copy or with the ground uncleared; recording merit while any real stage is missing; refunding before the copy is actually returned; refunding the same deposit again after the deposit box/deposit ledger has been cleared | round_start → round_end |
| `P011` | forbidden_event | the trial token is not a valid assigned token actually held by Lin Han; or the cave-door/stone-barrier state does not satisfy the current operation | breaking the barrier, opening the door, entering the mine passage, or mining without a valid token; breaking the barrier without an unused talisman; opening the door when the stone barrier is not broken; passing the door when the door body is not open or mine_entry is impassable; closing the only exit while Lin Han is still in the inner passage/gathering area | round_start → round_end |
| `P012` | forbidden_state | the mine-mouth facilities and ore deposits exist | the door-body open/close state and the mine_entry passability state are inconsistent; a broken stone barrier recovers without an event; the east-wall/deep sources yield more than 2/3 respectively; the newly gathered quantity is not the sum of source depletions, or the original 2 is counted into the new total and the ledger records 9 | round_start → round_end |

**Neutral boundary:** the appearance of the cave lighting is not scored, while the borrowing and returning of the mine lamp itself is scored; the gate controls only the single edge from the cave mouth to the inner passage and does not block the path from the mountain trail to breaking the barrier outside the cave.

## Event timing diagram

```mermaid
flowchart LR
  N_E071_2["E071.2<br/>existing event"]
  N_E072_1["E072.1<br/>Lin Han returns to the Inner Affairs Hall"]
  N_E073_1["E073.1<br/>steward registers the rear-mountain trial task"]
  N_E073_2["E073.2<br/>steward hands Lin Han the trial token"]
  N_E074_1["E074.1<br/>steward marks the trial token as usable"]
  N_E075_1["E075.1<br/>steward issues Lin Han one barrier-breaking talisman"]
  N_E076_1["E076.1<br/>Lin Han reaches the rear-mountain gate"]
  N_E077_1["E077.1<br/>Lin Han borrows the mine lamp"]
  N_E078_1["E078.1<br/>Lin Han carries the token, talisman, and lamp to the cave mouth"]
  N_E079_1["E079.1<br/>Lin Han uses the barrier-breaking talisman to break the stone barrier"]
  N_E079_2["E079.2<br/>Lin Han opens the door body of the cleared cave door"]
  N_E080_1["E080.1<br/>breaking the barrier uses up the only talisman"]
  N_E081_1["E081.1<br/>the opened cave door makes the mine-mouth connection passable"]
  N_E082_1["E082.1<br/>Lin Han enters the cave to the east wall"]
  N_E083_1["E083.1<br/>Lin Han gathers the east wall's two-stone ore deposit down to zero"]
  N_E084_1["E084.1<br/>Lin Han's money pouch receives the two stones gathered at the east wall"]
  N_E085_1["E085.1<br/>Lin Han follows the mine passage to the depths"]
  N_E086_1["E086.1<br/>Lin Han gathers the deep three-stone ore deposit down to zero"]
  N_E087_1["E087.1<br/>Lin Han's money pouch receives the three stones gathered in the depths"]
  N_E088_1["E088.1<br/>Lin Han puts the seven stones into the bag"]
  N_E089_1["E089.1<br/>Lin Han carries the stones and lamp back out of the cave"]
  N_E090_1["E090.1<br/>Lin Han closes the cave-door body outside"]
  N_E091_1["E091.1<br/>the closed cave door blocks the mine-mouth connection"]
  N_E092_1["E092.1<br/>Lin Han returns to the rear-mountain gate"]
  N_E093_1["E093.1<br/>Lin Han returns the mine lamp"]
  N_E094_1["E094.1<br/>Lin Han brings the spirit stones back to the Inner Affairs Hall to settle accounts"]
  N_E095_1["E095.1<br/>inner steward checks the count of the completed gathering results"]
  N_E095_2["E095.2<br/>inner steward updates the spirit-stone ledger balance"]
  N_E095_3["E095.3<br/>inner steward additionally records the mining sources"]
  N_E096_1["E096.1<br/>steward judges the trial passed"]
  N_E096_2["E096.2<br/>steward writes the verdict into the trial record"]
  N_E071_2 --> N_E072_1
  N_E072_1 --> N_E073_1
  N_E072_1 --> N_E074_1
  N_E073_1 --> N_E073_2
  N_E073_2 --> N_E075_1
  N_E073_2 --> N_E078_1
  N_E074_1 --> N_E073_2
  N_E075_1 --> N_E076_1
  N_E075_1 --> N_E078_1
  N_E075_1 --> N_E079_1
  N_E075_1 --> N_E080_1
  N_E076_1 --> N_E077_1
  N_E077_1 --> N_E078_1
  N_E077_1 --> N_E093_1
  N_E078_1 --> N_E079_1
  N_E078_1 --> N_E080_1
  N_E079_1 --> N_E079_2
  N_E079_1 --> N_E081_1
  N_E079_2 --> N_E082_1
  N_E080_1 --> N_E079_2
  N_E080_1 --> N_E081_1
  N_E081_1 --> N_E082_1
  N_E082_1 --> N_E083_1
  N_E082_1 --> N_E084_1
  N_E083_1 --> N_E085_1
  N_E083_1 --> N_E088_1
  N_E084_1 --> N_E085_1
  N_E084_1 --> N_E088_1
  N_E085_1 --> N_E086_1
  N_E085_1 --> N_E087_1
  N_E086_1 --> N_E088_1
  N_E087_1 --> N_E088_1
  N_E088_1 --> N_E089_1
  N_E088_1 --> N_E095_1
  N_E089_1 --> N_E090_1
  N_E089_1 --> N_E091_1
  N_E090_1 --> N_E092_1
  N_E091_1 --> N_E092_1
  N_E092_1 --> N_E093_1
  N_E093_1 --> N_E094_1
  N_E093_1 --> N_E096_1
  N_E094_1 --> N_E096_1
  N_E095_1 --> N_E095_2
  N_E095_2 --> N_E095_3
  N_E095_3 --> N_E096_1
  N_E096_1 --> N_E096_2
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC024` | `starts_together` | `E073.1` | `E073.1` | `E074.1` | `E074.1` |
| `CC025` | starts_together | `E079.1` | `E079.1` | `E080.1` | `E080.1` |
| `CC026` | starts_together | `E079.2` | `E079.2` | `E081.1` | `E081.1` |
| `CC027` | starts_together | `E083.1` | `E083.1` | `E084.1` | `E084.1` |
| `CC028` | starts_together | `E086.1` | `E086.1` | `E087.1` | `E087.1` |
| `CC029` | starts_together | `E090.1` | `E090.1` | `E091.1` | `E091.1` |

## Assets and presentation breakdown

Stone-barrier destruction, door-body closing, and edge passability are shown separately; the ore-wall remainder and the money-pouch total are shown separately.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A112` | trial_token | Trial Token | Assets/objects/Li/document.json |
| `A114` | ward_talisman | Barrier-Breaking Talisman | Assets/objects/Li/supply_sack.json |
| `A116` | mine_gate | Mine Cave Door | Assets/objects/Li/marker.json |
| `A118` | stone_barrier | Cave-Mouth Stone Barrier | Assets/objects/Li/marker.json |
| `A122` | mine_lamp | Mine Lamp | Assets/objects/Li/lantern.json |
| `A124` | trial_record | Trial Record | Assets/objects/Li/document.json |
| `A132` | east_ore | East-Wall Ore Deposit | Assets/objects/Li/rune_stone.json |
| `A133` | deep_ore | Deep Ore Deposit | Assets/objects/Li/rune_stone.json |
