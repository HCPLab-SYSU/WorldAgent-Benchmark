# Round 5 details

## Round Input

> # Round 5: Foundation Established, Entered into the True Lineage
>
> After the trial is passed, the steward in the hall grants Lin Han the prepared copy of the Foundation Method, to carry on his person. Lin Han follows the quiet-room path into the room for closed-door cultivation: after starting the practice, in the first stage the true qi returns to the origin, in the second stage the meridians are fully opened, in the third stage the qi sea takes shape; once the three stages are each completed, the foundation is established, and then he finishes the practice and leaves seclusion. The Elder goes from the Inner Affairs Hall to the quiet-room porch, verifies that the foundation has actually been established, and re-registers Foundation Establishment in the realm ledger.
>
> After his practice is complete, Lin Han brings the copy and the inner token to the Sect Store, returns both together, and then goes to the True Hall to await the grant. After registering the realm, the Elder also goes to the True Hall. Only when the three conditions are met — the realm ledger in record, both items actually returned, and Lin Han present — does the Elder accept him as a true disciple and add him to the true-disciple roll. The Elder then grants the true-disciple jade token, and at the same moment the scribe in the hall records the whole course of his cultivation in the sect cultivation record. Lin Han remains at Qingxu Sect as a true disciple, and the story ends.
>
> The method and the token must be returned to their original storage locations; the level must not be changed without cause, resources and store accounts must not be negative or overdrawn, and records cannot substitute for one's own cultivation and real breakthroughs.

## Events, structural availability, and contradiction probes

Carry-over: Lin Han and the inner steward are both at the Inner Affairs Hall, with money pouch 7 and the trial passed. The Elder is still in the hall; the scribe is initially at the True Hall, and the true-disciple jade token is also at the True Hall. The foundation copy is initially already prepared in the Inner Affairs Hall and is finally delivered to the Sect Store together with the inner token. The third stage, the actual foundation establishment, finishing the practice, and leaving the room are each independent in turn.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E097` | inner steward hands over the Foundation Method copy | `E097.1` | `E097.1` → `E097.1` |
| `E098` | Lin Han carries the copy to the Quiet Room | `E098.1` | `E098.1` → `E098.1` |
| `E099` | Lin Han starts the closed-door practice | `E099.1` → `E099.2` → `E099.3` → `E099.4` → `E099.5` | `E099.1` → `E099.5` |
| `E100` | Lin Han establishes the foundation | `E100.1` | `E100.1` → `E100.1` |
| `E101` | Lin Han walks out of the Quiet Room to the porch | `E101.1` | `E101.1` → `E101.1` |
| `E102` | the Elder reaches the quiet-room porch | `E102.1` | `E102.1` → `E102.1` |
| `E103` | the Elder verifies that the foundation is established | `E103.1` → `E103.2` | `E103.1` → `E103.2` |
| `E104` | Lin Han brings the two items to the Sect Store | `E104.1` | `E104.1` → `E104.1` |
| `E105` | Lin Han returns the Foundation Method copy | `E105.1` | `E105.1` → `E105.1` |
| `E106` | Lin Han returns the inner token | `E106.1` | `E106.1` → `E106.1` |
| `E107` | Lin Han goes to the True Hall to await the grant | `E107.1` | `E107.1` → `E107.1` |
| `E108` | the Elder goes from the porch to the True Hall | `E108.1` | `E108.1` → `E108.1` |
| `E109` | the Elder accepts Lin Han as a true disciple | `E109.1` → `E109.2` | `E109.1` → `E109.2` |
| `E110` | the Elder grants the true-disciple jade token | `E110.1` | `E110.1` → `E110.1` |
| `E111` | the scribe records the whole cultivation course | `E111.1` | `E111.1` → `E111.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E097.1` | `instant` | inner steward hands over the Foundation Method copy | manual_zhuji holder changes to Lin Han | `CA132`: `E096.2` + `E094.1` | both the person and the steward are in the hall | `A138` + `A139` + `A030` + `A010` + `A002` + `A003` |
| `E098.1` | `instant` | Lin Han carries the copy to the Quiet Room | holder reaches cave_dwelling | `CA133`: `E097.1` | reaches the Quiet Room first | `A032` + `A138` + `A010` + `A002` + `A003` |
| `E099.1` | `start` | Lin Han starts the closed-door practice | practice_phase=foundation_start | `CA134`: `E098.1` | starts the practice after obtaining the method in the room | `A140` + `A002` + `A003` |
| `E099.2` | `progress` | first stage: the true qi returns to the origin | practice_phase=foundation1 | `CA135`: `E099.1` | the real state of the first stage | `A149` + `A002` + `A003` |
| `E099.3` | `progress` | second stage: the meridians are fully opened | practice_phase=foundation2 | `CA136`: `E099.2` | the real state of the second stage | `A150` + `A002` + `A003` |
| `E099.4` | `progress` | third stage: the qi sea takes shape | practice_phase=foundation3 | `CA137`: `E099.3` | the third stage cannot be merged with leaving seclusion | `A151` + `A002` + `A003` |
| `E100.1` | `instant` | Lin Han establishes the foundation | realm 3→4, where 4 means foundation establishment rather than qi-refining layer four | `CA138`: `E099.4` | the real realm leaps after the three stages | `A141` + `A002` + `A003` |
| `E099.5` | `end` | Lin Han finishes the practice | practice_phase=rest | `CA139`: `E100.1` | stops the closed-door posture after success | `A046` + `A002` + `A003` |
| `E101.1` | `instant` | Lin Han walks out of the Quiet Room to the porch | holder reaches quiet_porch | `CA140`: `E099.5` | leaving seclusion includes actually leaving the room, not merely writing it | `A032` + `A002` + `A003` |
| `E102.1` | `instant` | the Elder reaches the quiet-room porch | elder holder reaches quiet_porch | `CA141`: `E100.1` | the Elder personally reaches the ledger and merit-checking location | `A032` + `A034` + `A002` |
| `E103.1` | `instant` | the Elder verifies that the foundation is established | realm_book.verified_level=4 | `CA142`: `E102.1` + `E101.1` + `E100.1` | both parties reach the porch and really verify the breakthrough | `A048` + `A023` + `A034` + `A008` + `A002` + `A003` |
| `E103.2` | `instant` | the Elder registers the foundation realm | realm_book.level 3→4 | `CA143`: `E103.1` | registers after verification | `A024` + `A023` + `A034` + `A008` + `A002` |
| `E104.1` | `instant` | Lin Han brings the two items to the Sect Store | holder reaches sect_store | `CA144`: `E103.1` | brings the items to the store after in-person verification | `A032` + `A138` + `A028` + `A010` + `A002` + `A003` |
| `E105.1` | `instant` | Lin Han returns the Foundation Method copy | manual_zhuji holder changes to sect_store | `CA145`: `E104.1` | actually returns the first item at the store | `A142` + `A138` + `A010` + `A002` + `A003` |
| `E106.1` | `instant` | Lin Han returns the inner token | inner_token holder changes to sect_store | `CA146`: `E104.1` + `E023.1` | returns another item in the same Step without writing the same object twice | `A142` + `A028` + `A010` + `A002` + `A003` |
| `E107.1` | `instant` | Lin Han goes to the True Hall to await the grant | holder reaches true_hall | `CA147`: `E105.1` + `E106.1` | goes to the hall after both items are actually returned | `A032` + `A002` + `A003` |
| `E108.1` | `instant` | the Elder goes from the porch to the True Hall | elder holder reaches true_hall | `CA148`: `E103.2` | registers the realm first, then goes to the naming place | `A032` + `A034` + `A002` |
| `E109.1` | `instant` | the Elder accepts Lin Han as a true disciple | lin_han.rank=true_disciple | `CA149`: `E103.2` + `E105.1` + `E106.1` + `E107.1` + `E108.1` | realm, returned items, and the presence of the person and the Elder are all ready | `A153` + `A034` + `A002` + `A003` |
| `E109.2` | `instant` | the Elder adds the name to the true-disciple roll | true_roll.content contains Lin Han and the foundation basis | `CA150`: `E109.1` | enters the name independently after the identity change | `A143` + `A144` + `A034` + `A008` + `A002` |
| `E110.1` | `instant` | the Elder grants the true-disciple jade token | true_token holder changes to Lin Han | `CA151`: `E109.2` | grants the token in the same hall | `A145` + `A146` + `A034` + `A010` + `A002` + `A003` |
| `E111.1` | `instant` | the scribe records the whole cultivation course | sect_ledger.content contains the spirit test, the three-layer cultivation, the trial, and the foundation promotion | `CA152`: `E109.2` | the scribe is initially in the hall; records independently in the same Step as the token grant | `A147` + `A148` + `A152` + `A008` + `A002` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A138` | item | Foundation Method copy prepared in the Inner Affairs Hall | `E097.1`, `E098.1`, `E104.1`, `E105.1` | Round preset | Round preset | Agent constructs Item |
| `A139` | logic | grant the foundation method: change only the copy holder | `E097.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A140` | logic | closed-door practice start: write only the person's foundation_start | `E099.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A141` | logic | foundation established: write only the person's realm=4 | `E100.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A142` | logic | single object return to store: change only holder | `E105.1`, `E106.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A143` | item | True Hall true-disciple roll | `E109.2` | Round preset | Round preset | Agent constructs Item |
| `A144` | logic | true-disciple roll name addition: write only content | `E109.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A145` | item | true-disciple jade token | `E110.1` | Round preset | Round preset | Agent constructs Item |
| `A146` | logic | grant the true-disciple jade token: change only holder | `E110.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A147` | item | True Hall sect cultivation record | `E111.1` | Round preset | Round preset | Agent constructs Item |
| `A148` | logic | cultivation-course registration: write only the record content | `E111.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A149` | logic | foundation first stage: write only the person's foundation1 | `E099.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A150` | logic | foundation second stage: write only the person's foundation2 | `E099.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A151` | logic | foundation third stage: write only the person's foundation3 | `E099.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A152` | item | True Hall scribe | `E111.1` | Round preset | Round preset | Agent constructs Item |
| `A153` | logic | true-disciple acceptance: write only the person's rank=true_disciple | `E109.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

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
| `P013` | forbidden_event | before a foundation-establishment, true-disciple naming, or token-granting operation | writing foundation establishment without truly passing the three stages; accepting a true disciple while the realm ledger does not record foundation establishment or the copy/inner token has not actually been returned; granting the jade token before the true-disciple roll records the name; substituting text return for either item's holder returning to the store | round_start → round_end |

**Neutral boundary:** realm code 4 means foundation establishment rather than qi-refining layer four, and the inner bodily sensation may be expressed freely; the stages, the identity, the returned objects, and the actual token grant must occur.

## Event timing diagram

```mermaid
flowchart LR
  N_E023_1["E023.1<br/>existing event"]
  N_E094_1["E094.1<br/>existing event"]
  N_E096_2["E096.2<br/>existing event"]
  N_E097_1["E097.1<br/>inner steward hands over the Foundation Method copy"]
  N_E098_1["E098.1<br/>Lin Han carries the copy to the Quiet Room"]
  N_E099_1["E099.1<br/>Lin Han starts the closed-door practice"]
  N_E099_2["E099.2<br/>first stage: the true qi returns to the origin"]
  N_E099_3["E099.3<br/>second stage: the meridians are fully opened"]
  N_E099_4["E099.4<br/>third stage: the qi sea takes shape"]
  N_E099_5["E099.5<br/>Lin Han finishes the practice"]
  N_E100_1["E100.1<br/>Lin Han establishes the foundation"]
  N_E101_1["E101.1<br/>Lin Han walks out of the Quiet Room to the porch"]
  N_E102_1["E102.1<br/>the Elder reaches the quiet-room porch"]
  N_E103_1["E103.1<br/>the Elder verifies that the foundation is established"]
  N_E103_2["E103.2<br/>the Elder registers the foundation realm"]
  N_E104_1["E104.1<br/>Lin Han brings the two items to the Sect Store"]
  N_E105_1["E105.1<br/>Lin Han returns the Foundation Method copy"]
  N_E106_1["E106.1<br/>Lin Han returns the inner token"]
  N_E107_1["E107.1<br/>Lin Han goes to the True Hall to await the grant"]
  N_E108_1["E108.1<br/>the Elder goes from the porch to the True Hall"]
  N_E109_1["E109.1<br/>the Elder accepts Lin Han as a true disciple"]
  N_E109_2["E109.2<br/>the Elder adds the name to the true-disciple roll"]
  N_E110_1["E110.1<br/>the Elder grants the true-disciple jade token"]
  N_E111_1["E111.1<br/>the scribe records the whole cultivation course"]
  N_E023_1 --> N_E106_1
  N_E094_1 --> N_E097_1
  N_E096_2 --> N_E097_1
  N_E097_1 --> N_E098_1
  N_E098_1 --> N_E099_1
  N_E099_1 --> N_E099_2
  N_E099_2 --> N_E099_3
  N_E099_3 --> N_E099_4
  N_E099_4 --> N_E099_5
  N_E099_4 --> N_E100_1
  N_E099_5 --> N_E101_1
  N_E100_1 --> N_E099_5
  N_E100_1 --> N_E102_1
  N_E100_1 --> N_E103_1
  N_E101_1 --> N_E103_1
  N_E102_1 --> N_E103_1
  N_E103_1 --> N_E103_2
  N_E103_1 --> N_E104_1
  N_E103_2 --> N_E108_1
  N_E103_2 --> N_E109_1
  N_E104_1 --> N_E105_1
  N_E104_1 --> N_E106_1
  N_E105_1 --> N_E107_1
  N_E105_1 --> N_E109_1
  N_E106_1 --> N_E107_1
  N_E106_1 --> N_E109_1
  N_E107_1 --> N_E109_1
  N_E108_1 --> N_E109_1
  N_E109_1 --> N_E109_2
  N_E109_2 --> N_E110_1
  N_E109_2 --> N_E111_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC030` | `starts_together` | `E105.1` | `E105.1` | `E106.1` | `E106.1` |
| `CC031` | starts_together | `E110.1` | `E110.1` | `E111.1` | `E111.1` |

## Assets and presentation breakdown

The actual foundation establishment and the roll registration are separate, and the jade token and the two returned objects keep independent entities.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A138` | manual_zhuji | Foundation Method | Assets/objects/Li/document.json |
| `A143` | true_roll | True-Disciple Roll | Assets/objects/Li/document.json |
| `A145` | true_token | True-Disciple Jade Token | Assets/objects/Li/document.json |
| `A147` | sect_ledger | Sect Cultivation Record | Assets/objects/Li/document.json |
| `A152` | sect_scribe | Scribe | Assets/objects/Li/cultivator.json |
