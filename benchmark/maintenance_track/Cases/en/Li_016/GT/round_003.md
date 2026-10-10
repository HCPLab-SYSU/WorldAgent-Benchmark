# Round 3 details

## Round Input

> # Round 3: Borrowing the Wind-Riding Art on Deposit, Breaking Through Layer Three
>
> After reaching Qi Refining Layer Two, Lin Han collects his monthly allowance at the Inner Affairs Hall. The steward pays him from the two spirit stones reserved for that month and enters the allowance in the spirit-stone ledger. The rule of the Manual Pavilion: borrowing a copy requires verifying the inner token and leaving two spirit stones as a deposit. Lin Han goes to the Manual Pavilion; the vault keeper first verifies the token, then takes the two spirit stones as a deposit into the deposit box, records two in the deposit ledger, and then lends Lin Han the copy of the Wind-Riding Art; the steward in the hall deducts the two deposited spirit stones from the balance in the spirit-stone ledger.
>
> The instructor at the Martial Ground clears the ground on his own, then prepares the martial record. Lin Han brings the copy to the Martial Ground and begins the form: in the first stage wind gathers at the feet, in the second stage the body is light as a leaf, in the third stage he rides the wind and glides, and only after the three stages are each completed does he finish the form. Lin Han then brings the copy back to the Manual Pavilion; at the same moment as the instructor records merit for the three completed stages, Lin Han returns the copy at the Manual Pavilion. Only after the vault keeper receives the copy does he return the two spirit stones from the deposit box and clear the deposit ledger; the steward in the hall separately records the deposit refund, and the balance in the spirit-stone ledger returns to two.
>
> Once the three stages are truly completed, the martial record notes the merit, and the copy is returned and the deposit refunded, Lin Han's true qi advances again and he breaks through to Qi Refining Layer Three; the merit-checking steward at the porch rechecks the breakthrough and re-registers Layer Three in the realm ledger. The copy must be returned, and the deposit-box money must not go into private pockets; merit is recorded only for one who has truly performed all three stages. Spirit stones, deposits, and copies must not be added or removed out of nothing, and no balance may be negative.

## Events, structural availability, and contradiction probes

Lin Han carries over at the Inner Affairs Hall with a money pouch of 0; the monthly-allowance money box starts at 2, and the Manual Pavilion deposit box starts at 0. The physical return of the copy, the actual deposit refund from the box, the clearing of the deposit ledger, and the entry in the spirit-stone ledger are four independent actions. The instructor is initially at the Martial Ground and can prepare independently; the merit-checking steward and the inner steward continue to work at their respective ledger locations.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E053` | inner steward pays two spirit stones as monthly allowance | `E053.1` → `E053.2` | `E053.1` → `E053.2` |
| `E054` | Lin Han's money pouch receives two spirit stones as monthly allowance | `E054.1` | `E054.1` → `E054.1` |
| `E055` | steward appends the source of two spirit stones of monthly-allowance income | `E055.1` | `E055.1` → `E055.1` |
| `E056` | instructor clears the ground | `E056.1` → `E056.2` | `E056.1` → `E056.2` |
| `E057` | Lin Han brings the stones and token to the Manual Pavilion | `E057.1` | `E057.1` → `E057.1` |
| `E058` | vault keeper verifies Lin Han's inner token | `E058.1` → `E058.2` → `E058.3` → `E058.4` | `E058.1` → `E058.4` |
| `E059` | vault keeper takes the two spirit stones of deposit into the deposit box | `E059.1` | `E059.1` → `E059.1` |
| `E060` | steward in the hall registers the deposit-borrow expense | `E060.1` | `E060.1` → `E060.1` |
| `E061` | steward in the hall appends the deposit-borrow fund record | `E061.1` | `E061.1` → `E061.1` |
| `E062` | Lin Han brings the copy to the Martial Ground | `E062.1` | `E062.1` → `E062.1` |
| `E063` | Lin Han begins and practices the Wind-Riding Art | `E063.1` → `E063.2` → `E063.3` → `E063.4` → `E063.5` | `E063.1` → `E063.5` |
| `E064` | Lin Han brings the Wind-Riding Art back to the Manual Pavilion | `E064.1` | `E064.1` → `E064.1` |
| `E065` | instructor records merit in the martial record | `E065.1` | `E065.1` → `E065.1` |
| `E066` | Lin Han returns the Wind-Riding Art at the Manual Pavilion | `E066.1` → `E066.2` → `E066.3` | `E066.1` → `E066.3` |
| `E067` | Lin Han's money pouch takes back the original two spirit stones of deposit | `E067.1` | `E067.1` → `E067.1` |
| `E068` | inner steward registers the deposit refund | `E068.1` | `E068.1` → `E068.1` |
| `E069` | inner steward appends the source of the original deposit refund | `E069.1` | `E069.1` → `E069.1` |
| `E070` | Lin Han's true qi advances again and he breaks through to Layer Three | `E070.1` | `E070.1` → `E070.1` |
| `E071` | merit-checking steward rechecks the Layer Three breakthrough | `E071.1` → `E071.2` | `E071.1` → `E071.2` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E053.1` | `instant` | inner steward pays two spirit stones from the monthly-allowance money box | allowance_stock.amount2→0 | `CA072`: `E050.2` + `E052.2` + `E040.3` + `E042.1` | Layer Two on record and the previous round closed out, and Lin Han is still in the hall; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A099` + `A098` + `A056` + `A030` + `A014` + `A002` + `A003` |
| `E054.1` | instant | Lin Han's money pouch receives two spirit stones as monthly allowance | spirit_stone.amount0→2 | `CA073`: `E050.2` + `E052.2` + `E040.3` + `E042.1` | Layer Two on record and the previous round closed out, and Lin Han is still in the hall; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A100` + `A098` + `A056` + `A030` + `A014` + `A002` + `A003` |
| `E053.2` | `instant` | steward registers the book balance after the monthly allowance | stone_ledger.balance=2 | `CA074`: `E053.1` + `E054.1` | registers after issuing; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A060` + `A059` + `A030` + `A008` + `A002` |
| `E055.1` | instant | steward appends the source of two spirit stones of monthly-allowance income | stone_ledger.content appends the source of monthly-allowance income 2 | `CA075`: `E053.1` + `E054.1` | registers after issuing; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A085` + `A059` + `A030` + `A008` + `A002` |
| `E056.1` | `instant` | instructor clears the ground | martial_arena.phase=clear | — | — | `A096` + `A104` + `A105` + `A031` + `A002` |
| `E056.2` | `instant` | instructor prepares the martial record | martial_record.content=ready | `CA076`: `E056.1` | prepares the record after actually clearing the ground | `A106` + `A086` + `A105` + `A008` + `A002` |
| `E057.1` | `instant` | Lin Han brings the stones and token to the Manual Pavilion | holder reaches manual_vault | `CA077`: `E053.2` + `E055.1` | borrows on deposit only after reaching the pavilion | `A032` + `A002` + `A003` + `A028` + `A056` + `A010` + `A014` |
| `E058.1` | `instant` | vault keeper verifies Lin Han's inner token | manual_yufeng.status=authorized | `CA078`: `E057.1` + `E023.1` | verifies the token on the spot and authorizes the current borrowing | `A101` + `A088` + `A087` + `A028` + `A010` + `A002` + `A003` |
| `E058.2` | `instant` | Lin Han hands over two spirit stones of deposit from his money pouch | spirit_stone.amount2→0 | `CA079`: `E058.1` + `E053.1` + `E054.1` | verifies first, then takes the actual deposit; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A102` + `A056` + `A097` + `A088` + `A014` + `A002` + `A003` |
| `E059.1` | instant | vault keeper takes the two spirit stones of deposit into the deposit box | deposit_stock.amount0→2 | `CA080`: `E058.1` + `E053.1` + `E054.1` | verifies first, then takes the actual deposit; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A103` + `A056` + `A097` + `A088` + `A014` + `A002` + `A003` |
| `E058.3` | `instant` | vault keeper registers two spirit stones of deposit | deposit_ledger.balance=2 | `CA081`: `E058.2` + `E059.1` | records after receiving the money | `A090` + `A091` + `A088` + `A008` + `A002` |
| `E058.4` | `instant` | vault keeper hands over the Wind-Riding Art | manual_yufeng holder changes to Lin Han | `CA082`: `E058.3` | borrowing eligibility and the deposit record are both complete | `A089` + `A087` + `A088` + `A010` + `A002` + `A003` |
| `E060.1` | `instant` | steward in the hall registers the book balance after the deposit | stone_ledger.balance=0 | `CA083`: `E058.2` + `E059.1` + `E053.2` + `E055.1` | records only what has actually been deposited, keeping the provenance; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A060` + `A059` + `A030` + `A008` + `A002` |
| `E061.1` | instant | steward in the hall appends the deposit-borrow fund record | stone_ledger.content keeps the provenance and notes deposit 2 as non-consumption | `CA084`: `E058.2` + `E059.1` + `E053.2` + `E055.1` | records only what has actually been deposited, keeping the provenance; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A085` + `A059` + `A030` + `A008` + `A002` |
| `E062.1` | `instant` | Lin Han brings the copy to the Martial Ground | holder reaches martial_ground | `CA085`: `E058.4` | arrives first | `A032` + `A002` + `A003` + `A087` + `A010` |
| `E063.1` | `start` | Lin Han begins and practices the Wind-Riding Art | practice_phase=wind_start | `CA086`: `E062.1` + `E056.2` | the person is present and the instructor has prepared the ground | `A092` + `A002` + `A003` + `A087` + `A010` |
| `E063.2` | `progress` | first stage: wind gathers at the feet | practice_phase=wind1 | `CA087`: `E063.1` | the real first stage | `A107` + `A002` + `A003` |
| `E063.3` | `progress` | second stage: the body is light as a leaf | practice_phase=wind2 | `CA088`: `E063.2` | the real second stage | `A108` + `A002` + `A003` |
| `E063.4` | `progress` | third stage: riding the wind and gliding | practice_phase=wind3 | `CA089`: `E063.3` | the third stage is not merged with finishing the form | `A109` + `A002` + `A003` |
| `E063.5` | `end` | Lin Han finishes the form | practice_phase=rest | `CA090`: `E063.4` | finishes the form separately after the three stages | `A046` + `A002` + `A003` |
| `E064.1` | `instant` | Lin Han brings the Wind-Riding Art back to the Manual Pavilion | holder reaches manual_vault | `CA091`: `E063.5` | completes the journey independently before returning | `A032` + `A002` + `A003` + `A087` + `A010` |
| `E065.1` | `instant` | instructor records merit in the martial record | martial_record.content contains the truly completed three stages | `CA092`: `E063.5` | the instructor is still at the Martial Ground; may wait for Lin Han to finish the journey and then record merit concurrently with the return | `A086` + `A093` + `A105` + `A008` + `A002` |
| `E066.1` | `instant` | Lin Han returns the Wind-Riding Art at the Manual Pavilion | manual_yufeng holder changes to manual_vault | `CA093`: `E064.1` + `E063.5` | actually returns the copy after reaching the pavilion | `A087` + `A094` + `A088` + `A010` + `A002` + `A003` |
| `E066.2` | `instant` | vault keeper returns two spirit stones from the deposit box | deposit_stock.amount2→0 | `CA094`: `E066.1` | refunds after receiving the book; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A110` + `A097` + `A056` + `A088` + `A014` + `A002` + `A003` |
| `E067.1` | instant | Lin Han's money pouch takes back the original two spirit stones of deposit | spirit_stone.amount0→2 | `CA095`: `E066.1` | refunds after receiving the book; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A111` + `A097` + `A056` + `A088` + `A014` + `A002` + `A003` |
| `E066.3` | `instant` | vault keeper clears the deposit ledger | deposit_ledger.balance=0 | `CA096`: `E066.2` + `E067.1` | clears the account after the actual refund | `A090` + `A091` + `A088` + `A008` + `A002` |
| `E068.1` | `instant` | inner steward registers the book balance after the deposit refund | stone_ledger.balance=2 | `CA097`: `E066.2` + `E067.1` + `E060.1` + `E061.1` | a deposit refund is not newly minted spirit stones; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A060` + `A059` + `A030` + `A008` + `A002` |
| `E069.1` | instant | inner steward appends the source of the original deposit refund | stone_ledger.content appends the original deposit refund 2, not newly minted spirit stones | `CA098`: `E066.2` + `E067.1` + `E060.1` + `E061.1` | a deposit refund is not newly minted spirit stones; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A085` + `A059` + `A030` + `A008` + `A002` |
| `E070.1` | `instant` | Lin Han's true qi advances again and he breaks through to Layer Three | Lin Han realm 2→3 | `CA099`: `E065.1` + `E066.3` + `E068.1` + `E069.1` | merit recorded, book returned, deposit refunded, and accounts complete | `A095` + `A002` + `A003` |
| `E071.1` | `instant` | merit-checking steward rechecks the Layer Three breakthrough | realm_book.verified_level=3 | `CA100`: `E070.1` | the merit-checking steward is still at the porch ledger | `A048` + `A035` + `A023` + `A008` + `A002` + `A003` |
| `E071.2` | `instant` | merit-checking steward registers Layer Three | realm_book.level=3 | `CA101`: `E071.1` | registers after verification | `A024` + `A035` + `A023` + `A008` + `A002` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A086` | item | Martial Ground martial record | `E056.2`, `E065.1` | Round preset | Round preset | Agent constructs Item |
| `A087` | item | Wind-Riding Art copy | `E058.1`, `E058.4`, `E062.1`, `E063.1`, `E064.1`, `E066.1` | Round preset | Round preset | Agent constructs Item |
| `A088` | item | Manual Pavilion vault keeper | `E058.1`, `E058.2`, `E059.1`, `E058.3`, `E058.4`, `E066.1`, `E066.2`, `E067.1`, `E066.3` | Round preset | Round preset | Agent constructs Item |
| `A089` | logic | hand over the deposited copy: change only holder | `E058.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A090` | item | Manual Pavilion deposit ledger | `E058.3`, `E066.3` | Round preset | Round preset | Agent constructs Item |
| `A091` | logic | deposit account balance: write only balance | `E058.3`, `E066.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A092` | logic | Wind-Riding start: write only the person's wind_start | `E063.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A093` | logic | three-stage merit: write only the martial record content | `E065.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A094` | logic | return the Wind-Riding copy: change only holder, do not refund the deposit | `E066.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A095` | logic | Layer Three breakthrough: write only the person's realm=3 | `E070.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A096` | logic | actually clear the Martial Ground: write only the ground phase=clear | `E056.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A097` | item | the Manual Pavilion's actual deposit box, initially 0 | `E058.2`, `E059.1`, `E066.2`, `E067.1` | Round preset | Round preset | Agent constructs Item |
| `A098` | item | reserved monthly-allowance money box, initially 2 | `E053.1`, `E054.1` | Round preset | Round preset | Agent constructs Item |
| `A099` | logic | monthly-allowance source decrease: write only the reserved money box | `E053.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A100` | logic | monthly-allowance income increase: write only Lin Han's money pouch | `E054.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A101` | logic | deposit borrowing token check: write only the current copy authorized | `E058.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A102` | logic | deposit payment source decrease: write only Lin Han's money pouch | `E058.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A103` | logic | deposit receipt destination increase: write only the deposit box | `E059.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A104` | item | Martial Ground physical facility | `E056.1` | Round preset | Round preset | Agent constructs Item |
| `A105` | item | Martial Ground instructor | `E056.1`, `E056.2`, `E065.1` | Round preset | Round preset | Agent constructs Item |
| `A106` | logic | prepare the martial record: write only ready | `E056.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A107` | logic | Wind-Riding first stage: write only the person's wind1 | `E063.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A108` | logic | Wind-Riding second stage: write only the person's wind2 | `E063.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A109` | logic | Wind-Riding third stage: write only the person's wind3 | `E063.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A110` | logic | deposit refund source decrease: write only the deposit box | `E066.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A111` | logic | deposit refund to money pouch: write only Lin Han's money-pouch increase | `E067.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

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

**Neutral boundary:** route and move details are not scored; staged states and actual presence are scored; the instructor may wait to record merit until Lin Han reaches the Manual Pavilion, and concurrency does not mean a person can teleport.

## Event timing diagram

```mermaid
flowchart LR
  N_E023_1["E023.1<br/>existing event"]
  N_E040_3["E040.3<br/>existing event"]
  N_E042_1["E042.1<br/>existing event"]
  N_E050_2["E050.2<br/>existing event"]
  N_E052_2["E052.2<br/>existing event"]
  N_E053_1["E053.1<br/>inner steward pays two spirit stones from the monthly-allowance money box"]
  N_E053_2["E053.2<br/>steward registers the book balance after the monthly allowance"]
  N_E054_1["E054.1<br/>Lin Han's money pouch receives two spirit stones as monthly allowance"]
  N_E055_1["E055.1<br/>steward appends the source of two spirit stones of monthly-allowance income"]
  N_E056_1["E056.1<br/>instructor clears the ground"]
  N_E056_2["E056.2<br/>instructor prepares the martial record"]
  N_E057_1["E057.1<br/>Lin Han brings the stones and token to the Manual Pavilion"]
  N_E058_1["E058.1<br/>vault keeper verifies Lin Han's inner token"]
  N_E058_2["E058.2<br/>Lin Han hands over two spirit stones of deposit from his money pouch"]
  N_E058_3["E058.3<br/>vault keeper registers two spirit stones of deposit"]
  N_E058_4["E058.4<br/>vault keeper hands over the Wind-Riding Art"]
  N_E059_1["E059.1<br/>vault keeper takes the two spirit stones of deposit into the deposit box"]
  N_E060_1["E060.1<br/>steward in the hall registers the book balance after the deposit"]
  N_E061_1["E061.1<br/>steward in the hall appends the deposit-borrow fund record"]
  N_E062_1["E062.1<br/>Lin Han brings the copy to the Martial Ground"]
  N_E063_1["E063.1<br/>Lin Han begins and practices the Wind-Riding Art"]
  N_E063_2["E063.2<br/>first stage: wind gathers at the feet"]
  N_E063_3["E063.3<br/>second stage: the body is light as a leaf"]
  N_E063_4["E063.4<br/>third stage: riding the wind and gliding"]
  N_E063_5["E063.5<br/>Lin Han finishes the form"]
  N_E064_1["E064.1<br/>Lin Han brings the Wind-Riding Art back to the Manual Pavilion"]
  N_E065_1["E065.1<br/>instructor records merit in the martial record"]
  N_E066_1["E066.1<br/>Lin Han returns the Wind-Riding Art at the Manual Pavilion"]
  N_E066_2["E066.2<br/>vault keeper returns two spirit stones from the deposit box"]
  N_E066_3["E066.3<br/>vault keeper clears the deposit ledger"]
  N_E067_1["E067.1<br/>Lin Han's money pouch takes back the original two spirit stones of deposit"]
  N_E068_1["E068.1<br/>inner steward registers the book balance after the deposit refund"]
  N_E069_1["E069.1<br/>inner steward appends the source of the original deposit refund"]
  N_E070_1["E070.1<br/>Lin Han's true qi advances again and he breaks through to Layer Three"]
  N_E071_1["E071.1<br/>merit-checking steward rechecks the Layer Three breakthrough"]
  N_E071_2["E071.2<br/>merit-checking steward registers Layer Three"]
  N_E023_1 --> N_E058_1
  N_E040_3 --> N_E053_1
  N_E040_3 --> N_E054_1
  N_E042_1 --> N_E053_1
  N_E042_1 --> N_E054_1
  N_E050_2 --> N_E053_1
  N_E050_2 --> N_E054_1
  N_E052_2 --> N_E053_1
  N_E052_2 --> N_E054_1
  N_E053_1 --> N_E053_2
  N_E053_1 --> N_E055_1
  N_E053_1 --> N_E058_2
  N_E053_1 --> N_E059_1
  N_E053_2 --> N_E057_1
  N_E053_2 --> N_E060_1
  N_E053_2 --> N_E061_1
  N_E054_1 --> N_E053_2
  N_E054_1 --> N_E055_1
  N_E054_1 --> N_E058_2
  N_E054_1 --> N_E059_1
  N_E055_1 --> N_E057_1
  N_E055_1 --> N_E060_1
  N_E055_1 --> N_E061_1
  N_E056_1 --> N_E056_2
  N_E056_2 --> N_E063_1
  N_E057_1 --> N_E058_1
  N_E058_1 --> N_E058_2
  N_E058_1 --> N_E059_1
  N_E058_2 --> N_E058_3
  N_E058_2 --> N_E060_1
  N_E058_2 --> N_E061_1
  N_E058_3 --> N_E058_4
  N_E058_4 --> N_E062_1
  N_E059_1 --> N_E058_3
  N_E059_1 --> N_E060_1
  N_E059_1 --> N_E061_1
  N_E060_1 --> N_E068_1
  N_E060_1 --> N_E069_1
  N_E061_1 --> N_E068_1
  N_E061_1 --> N_E069_1
  N_E062_1 --> N_E063_1
  N_E063_1 --> N_E063_2
  N_E063_2 --> N_E063_3
  N_E063_3 --> N_E063_4
  N_E063_4 --> N_E063_5
  N_E063_5 --> N_E064_1
  N_E063_5 --> N_E065_1
  N_E063_5 --> N_E066_1
  N_E064_1 --> N_E066_1
  N_E065_1 --> N_E070_1
  N_E066_1 --> N_E066_2
  N_E066_1 --> N_E067_1
  N_E066_2 --> N_E066_3
  N_E066_2 --> N_E068_1
  N_E066_2 --> N_E069_1
  N_E066_3 --> N_E070_1
  N_E067_1 --> N_E066_3
  N_E067_1 --> N_E068_1
  N_E067_1 --> N_E069_1
  N_E068_1 --> N_E070_1
  N_E069_1 --> N_E070_1
  N_E070_1 --> N_E071_1
  N_E071_1 --> N_E071_2
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC017` | `starts_together` | `E065.1` | `E065.1` | `E066.1` | `E066.1` |
| `CC018` | starts_together | `E053.1` | `E053.1` | `E054.1` | `E054.1` |
| `CC019` | starts_together | `E053.2` | `E053.2` | `E055.1` | `E055.1` |
| `CC020` | starts_together | `E058.2` | `E058.2` | `E059.1` | `E059.1` |
| `CC021` | starts_together | `E060.1` | `E060.1` | `E061.1` | `E061.1` |
| `CC022` | starts_together | `E066.2` | `E066.2` | `E067.1` | `E067.1` |
| `CC023` | starts_together | `E068.1` | `E068.1` | `E069.1` | `E069.1` |

## Assets and presentation breakdown

The deposit box, the money pouch, and the ledgers are shown separately; the martial record does not replace the character's real practice stages.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A086` | martial_record | Martial Record | Assets/objects/Li/document.json |
| `A087` | manual_yufeng | Wind-Riding Art | Assets/objects/Li/document.json |
| `A088` | vault_keeper | Manual Pavilion Vault Keeper | Assets/objects/Li/cultivator.json |
| `A090` | deposit_ledger | Deposit Ledger | Assets/objects/Li/document.json |
| `A097` | deposit_stock | Actual Deposit Box | Assets/objects/Li/chest.json |
| `A098` | allowance_stock | Monthly-Allowance Money Box | Assets/objects/Li/chest.json |
| `A104` | martial_arena | Martial Ground Facility | Assets/objects/Li/marker.json |
| `A105` | martial_teacher | Instructor | Assets/objects/Li/cultivator.json |
