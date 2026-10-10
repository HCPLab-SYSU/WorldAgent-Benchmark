# Round 2 details

## Round Input

> # Round 2: Gathering Herbs for Pills, Breaking Through to Layer Two
>
> On the day after entering the inner sect, Lin Han is still at the Inner Affairs Hall; he reports in with the inner token, the inner steward records the day's report in the roll and assigns the herb-gathering task, then hands him a herb-gathering slip. The herb garden has two spots, the sunny slope and the shaded valley, and each has exactly two spirit herbs available for gathering this time; Lin Han first goes to the sunny slope and gathers two, then to the shaded valley and gathers two, and only when all four are ready does he bundle them into the basket.
>
> Lin Han goes to the garden keeper's office; only after the keeper weighs the four herbs does he hand them over. The spirit herbs are cleared to zero from Lin Han's basket and taken into the keeper's store; the keeper pays him three spirit stones from the reward spirit stones already in store. Lin Han takes the stones to the alchemy room and pays in full with three; at the same moment as the payment, the steward registers the three spirit stones earned from herb gathering in the spirit-stone ledger in the hall. Only after the alchemy room has received all three does it hand over one qi-gathering pill already in store; the steward separately records an expense of three and a balance of zero, and may not run a debt or omit the expense.
>
> Lin Han carries the pill back to the Quiet Room, takes it, the pill is used up and its medicinal power enters the body; then he sits down to practice, in the first stage the medicinal power dissolves, in the second stage the qi gathers in the dantian, and after finishing he breaks through to Qi Refining Layer Two. The merit-checking steward at the porch rechecks the completed breakthrough, then re-registers Layer Two in the realm ledger, and may not skip a level or register in advance. His practice complete, Lin Han returns to the Inner Affairs Hall to report, hands back the herb-gathering slip, and the steward then closes out the task. Resources must have a source and a destination; the four spirit herbs, three reward spirit stones, and one pill are all limited, and negative numbers or overdrafts are not allowed.

## Events, structural availability, and contradiction probes

Carry-over: Lin Han and the inner steward are already in the hall, and the inner token is held by Lin Han. The two native stocks in the herb garden are 2 each; the herb basket starts at 0 and is carried by Lin Han; the keeper's reward money box is 3, Lin Han's money pouch is 0, the alchemy-room cashbox is 0, and there is 1 qi-gathering pill. Recording income and actually paying can happen at the same time for two subjects in different places; the expense is recorded separately, and a brief in-transit account is not an addition or removal out of nothing.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E024` | inner steward registers Lin Han's report for the day | `E024.1` | `E024.1` → `E024.1` |
| `E025` | inner steward assigns the herb-gathering task | `E025.1` → `E025.2` | `E025.1` → `E025.2` |
| `E026` | Lin Han reaches the sunny slope of the herb garden | `E026.1` | `E026.1` → `E026.1` |
| `E027` | Lin Han gathers two herbs on the sunny slope | `E027.1` | `E027.1` → `E027.1` |
| `E028` | Lin Han puts the two gathered on the sunny slope into the carried basket | `E028.1` | `E028.1` → `E028.1` |
| `E029` | Lin Han reaches the shaded valley | `E029.1` | `E029.1` → `E029.1` |
| `E030` | Lin Han gathers two herbs in the shaded valley | `E030.1` | `E030.1` → `E030.1` |
| `E031` | Lin Han puts the two gathered in the shaded valley into the carried basket | `E031.1` | `E031.1` → `E031.1` |
| `E032` | Lin Han bundles the four herbs | `E032.1` → `E032.2` | `E032.1` → `E032.2` |
| `E033` | Lin Han brings the herbs to the keeper's office | `E033.1` | `E033.1` → `E033.1` |
| `E034` | Lin Han hands over the herbs and the keeper takes them into store | `E034.1` → `E034.2` | `E034.1` → `E034.2` |
| `E035` | keeper takes the four handed-over spirit herbs into store | `E035.1` | `E035.1` → `E035.1` |
| `E036` | Lin Han's money pouch receives three spirit stones as herb-gathering reward | `E036.1` | `E036.1` → `E036.1` |
| `E037` | Lin Han brings the stones to the alchemy room | `E037.1` | `E037.1` → `E037.1` |
| `E038` | inner steward registers the herb-gathering income in the hall | `E038.1` | `E038.1` → `E038.1` |
| `E039` | inner steward appends the source of three spirit stones of herb-gathering income | `E039.1` | `E039.1` → `E039.1` |
| `E040` | Lin Han pays three spirit stones to the alchemy room | `E040.1` → `E040.2` → `E040.3` | `E040.1` → `E040.3` |
| `E041` | alchemy-room cashbox receives three spirit stones as the pill fee | `E041.1` | `E041.1` → `E041.1` |
| `E042` | inner steward appends three spirit stones of pill-exchange expense | `E042.1` | `E042.1` → `E042.1` |
| `E043` | Lin Han carries the pill back to the Quiet Room | `E043.1` | `E043.1` → `E043.1` |
| `E044` | Lin Han takes the qi-gathering pill and the medicinal power enters the body | `E044.1` | `E044.1` → `E044.1` |
| `E045` | the medicinal power of the taken pill enters Lin Han's body | `E045.1` | `E045.1` → `E045.1` |
| `E046` | Lin Han sits down to refine | `E046.1` → `E046.2` → `E046.3` → `E046.4` | `E046.1` → `E046.4` |
| `E047` | the first-stage heavenly cycle dissolves the medicinal power | `E047.1` | `E047.1` → `E047.1` |
| `E048` | the second-stage heavenly cycle returns the medicinal power to the dantian | `E048.1` | `E048.1` → `E048.1` |
| `E049` | Lin Han breaks through to Layer Two | `E049.1` | `E049.1` → `E049.1` |
| `E050` | the porch steward verifies Layer Two | `E050.1` → `E050.2` | `E050.1` → `E050.2` |
| `E051` | Lin Han brings the slip back to the Inner Affairs Hall to report | `E051.1` | `E051.1` → `E051.1` |
| `E052` | Lin Han returns the herb-gathering slip | `E052.1` → `E052.2` | `E052.1` → `E052.2` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E024.1` | `instant` | inner steward registers Lin Han's report for the day | inner_roll keeps its members and appends the day's report | `CA033`: `E023.1` + `E021.1` | both parties carry over from the previous round and are already in the hall | `A030` + `A026` + `A049` + `A028` + `A010` + `A008` + `A002` + `A003` |
| `E025.1` | `instant` | inner steward assigns the herb-gathering task | herb_slip.status=collect_four | `CA034`: `E024.1` | assign the task after reporting | `A050` + `A051` + `A052` + `A030` + `A002` |
| `E025.2` | `instant` | steward hands over the herb-gathering slip | herb_slip holder changes to Lin Han | `CA035`: `E025.1` | creating the task and handing over the slip are separate | `A080` + `A051` + `A050` + `A030` + `A002` + `A003` |
| `E026.1` | `instant` | Lin Han reaches the sunny slope of the herb garden | holder reaches sunny_slope | `CA036`: `E025.2` | arrive at the designated gathering area | `A032` + `A002` + `A003` |
| `E027.1` | `instant` | Lin Han gathers the sunny slope's two spirit herbs down to zero | sun_herbs.amount2→0 | `CA037`: `E026.1` | the actual source decreases and the collection basket increases; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A074` + `A053` + `A072` + `A014` + `A002` + `A003` |
| `E028.1` | instant | Lin Han puts the two gathered on the sunny slope into the carried basket | herb.amount0→2 | `CA038`: `E026.1` | the actual source decreases and the collection basket increases; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A055` + `A053` + `A072` + `A014` + `A002` + `A003` |
| `E029.1` | `instant` | Lin Han reaches the shaded valley | holder reaches shaded_valley | `CA039`: `E027.1` + `E028.1` | sunny slope first, then shaded valley | `A032` + `A002` + `A003` |
| `E030.1` | `instant` | Lin Han gathers the shaded valley's two spirit herbs down to zero | shade_herbs.amount2→0 | `CA040`: `E029.1` | an independent second source; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A074` + `A053` + `A073` + `A014` + `A002` + `A003` |
| `E031.1` | instant | Lin Han puts the two gathered in the shaded valley into the carried basket | herb.amount2→4 | `CA041`: `E029.1` | an independent second source; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A055` + `A053` + `A073` + `A014` + `A002` + `A003` |
| `E032.1` | `instant` | Lin Han bundles the four herbs | herb.bundled=true, amount still 4 | `CA042`: `E027.1` + `E028.1` + `E030.1` + `E031.1` | bundling is not adding the quantity again | `A083` + `A053` + `A014` + `A002` + `A003` |
| `E033.1` | `instant` | Lin Han brings the herbs to the keeper's office | holder reaches herb_garden | `CA043`: `E032.1` | the herbs can be weighed only at the handover point | `A032` + `A002` + `A003` + `A053` + `A014` |
| `E032.2` | `instant` | keeper weighs the four spirit herbs | herb.weighed=true | `CA044`: `E033.1` | the keeper is initially at the keeper's office | `A082` + `A054` + `A053` + `A014` + `A002` |
| `E034.1` | `instant` | Lin Han hands over the four carried spirit herbs | herb.amount4→0 | `CA045`: `E032.2` | actual handover is conserved; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A057` + `A053` + `A075` + `A054` + `A014` + `A002` + `A003` |
| `E035.1` | instant | keeper takes the four handed-over spirit herbs into store | garden_herb_store.amount0→4 | `CA046`: `E032.2` | actual handover is conserved; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A078` + `A053` + `A075` + `A054` + `A014` + `A002` + `A003` |
| `E034.2` | `instant` | keeper pays three spirit stones as reward from the money box | garden_reward.amount3→0 | `CA047`: `E034.1` + `E035.1` | pays from the real money box after taking the herbs; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A079` + `A056` + `A076` + `A054` + `A014` + `A002` + `A003` |
| `E036.1` | instant | Lin Han's money pouch receives three spirit stones as herb-gathering reward | spirit_stone.amount0→3 | `CA048`: `E034.1` + `E035.1` | pays from the real money box after taking the herbs; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A058` + `A056` + `A076` + `A054` + `A014` + `A002` + `A003` |
| `E037.1` | `instant` | Lin Han brings the stones to the alchemy room | holder reaches alchemy_room | `CA049`: `E034.2` + `E036.1` | transport is independent of payment | `A032` + `A002` + `A003` + `A056` + `A014` |
| `E038.1` | `instant` | inner steward registers the book balance after herb gathering | stone_ledger.balance=3 | `CA050`: `E034.2` + `E036.1` | the current income is entered in the ledger; it is concurrent with the alchemy-room payment but is not a precondition of payment; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A060` + `A059` + `A030` + `A008` + `A002` |
| `E039.1` | instant | inner steward appends the source of three spirit stones of herb-gathering income | stone_ledger.content appends income 3 and the herb-gathering source | `CA051`: `E034.2` + `E036.1` | the current income is entered in the ledger; it is concurrent with the alchemy-room payment but is not a precondition of payment; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A085` + `A059` + `A030` + `A008` + `A002` |
| `E040.1` | `instant` | Lin Han pays three spirit stones of pill fee from his money pouch | spirit_stone.amount3→0 | `CA052`: `E037.1` + `E034.2` + `E036.1` | actually arrives at the alchemy room and in full; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A063` + `A056` + `A077` + `A061` + `A014` + `A002` + `A003` |
| `E041.1` | instant | the alchemy-room cashbox receives three spirit stones of pill fee | alchemy_cash.amount0→3 | `CA053`: `E037.1` + `E034.2` + `E036.1` | actually arrives at the alchemy room and in full; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A081` + `A056` + `A077` + `A061` + `A014` + `A002` + `A003` |
| `E040.2` | `instant` | the alchemy steward hands over one qi-gathering pill | spirit_pill holder changes to Lin Han, amount still 1 | `CA054`: `E040.1` + `E041.1` | hands over the actual pill after receiving payment | `A064` + `A062` + `A061` + `A014` + `A002` + `A003` |
| `E040.3` | `instant` | inner steward registers the book balance after the pill exchange | stone_ledger.balance=0 | `CA055`: `E038.1` + `E039.1` + `E040.1` + `E041.1` | income and expense are different accounting events; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A060` + `A059` + `A030` + `A008` + `A002` |
| `E042.1` | instant | inner steward appends three spirit stones of pill-exchange expense | stone_ledger.content keeps income 3 and appends expense 3 | `CA056`: `E038.1` + `E039.1` + `E040.1` + `E041.1` | income and expense are different accounting events; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A085` + `A059` + `A030` + `A008` + `A002` |
| `E043.1` | `instant` | Lin Han carries the pill back to the Quiet Room | holder reaches cave_dwelling | `CA057`: `E040.2` | takes the pill and cultivates only after returning to the room | `A032` + `A002` + `A003` + `A062` + `A014` |
| `E044.1` | `instant` | Lin Han takes the only qi-gathering pill | pill amount1→0 | `CA058`: `E043.1` | actually takes the pill, not merely recording it to zero; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A065` + `A062` + `A014` + `A002` + `A003` |
| `E045.1` | instant | the medicinal power of the taken pill enters Lin Han's body | Lin Han drug_phase=absorbed | `CA059`: `E043.1` | actually takes the pill, not merely recording it to zero; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A071` + `A062` + `A014` + `A002` + `A003` |
| `E046.1` | `start` | Lin Han sits down to refine | Lin Han practice_phase=refining | `CA060`: `E044.1` + `E045.1` | practices after taking the pill | `A066` + `A002` + `A003` |
| `E046.2` | `progress` | Lin Han completes the first pill-dissolving heavenly cycle | Lin Han practice_phase=refine1 | `CA061`: `E046.1` | the atomic stage states are written separately; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A020` + `A002` + `A003` |
| `E047.1` | instant | the first-stage heavenly cycle dissolves the medicinal power | Lin Han drug_phase=dissolved | `CA062`: `E046.1` | the atomic stage states are written separately; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A069` + `A002` + `A003` |
| `E046.3` | `progress` | Lin Han completes the second dantian-returning heavenly cycle | Lin Han practice_phase=refine2 | `CA063`: `E046.2` + `E047.1` | advances in sequence; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A020` + `A002` + `A003` |
| `E048.1` | instant | the second-stage heavenly cycle returns the medicinal power to the dantian | Lin Han drug_phase=integrated | `CA064`: `E046.2` + `E047.1` | advances in sequence; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A070` + `A002` + `A003` |
| `E046.4` | `end` | Lin Han finishes the practice | practice_phase=rest | `CA065`: `E046.3` + `E048.1` | finishes after both stages are complete | `A046` + `A002` + `A003` |
| `E049.1` | `instant` | Lin Han breaks through to Layer Two | Lin Han realm 1→2 | `CA066`: `E046.4` | the actual realm changes | `A067` + `A002` + `A003` |
| `E050.1` | `instant` | the porch steward verifies Layer Two | realm_book.verified_level=2 | `CA067`: `E049.1` | the merit-checking steward is still at the porch ledger | `A048` + `A035` + `A023` + `A008` + `A002` + `A003` |
| `E050.2` | `instant` | the merit-checking steward registers Layer Two | realm_book.level 1→2 | `CA068`: `E050.1` | registers after verification | `A024` + `A035` + `A023` + `A008` + `A002` |
| `E051.1` | `instant` | Lin Han brings the slip back to the Inner Affairs Hall to report | holder reaches inner_affairs_hall | `CA069`: `E049.1` | returns to the hall after completing the practice | `A032` + `A002` + `A003` + `A051` + `A050` |
| `E052.1` | `instant` | Lin Han returns the herb-gathering slip | herb_slip holder changes to inner_affairs_hall | `CA070`: `E051.1` + `E034.1` + `E035.1` | arrives at the hall and the herb handover is complete | `A084` + `A051` + `A050` + `A030` + `A002` + `A003` |
| `E052.2` | `instant` | inner steward closes out the task | herb_slip.status=closed | `CA071`: `E052.1` | voids the slip after actual return | `A068` + `A051` + `A050` + `A030` + `A002` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A049` | logic | daily report registration: append roll content | `E024.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A050` | type | carryable task slip status and holder | `E025.1`, `E025.2`, `E051.1`, `E052.1`, `E052.2` | Round preset | Round preset | Agent constructs Type |
| `A051` | item | herb-gathering slip | `E025.1`, `E025.2`, `E051.1`, `E052.1`, `E052.2` | Round preset | Round preset | Agent constructs Item |
| `A052` | logic | herb-gathering assignment: write only the task status | `E025.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A053` | item | Lin Han's carried herb basket, initially 0 | `E027.1`, `E028.1`, `E030.1`, `E031.1`, `E032.1`, `E033.1`, `E032.2`, `E034.1`, `E035.1` | Round preset | Round preset | Agent constructs Item |
| `A054` | item | garden keeper | `E032.2`, `E034.1`, `E035.1`, `E034.2`, `E036.1` | Round preset | Round preset | Agent constructs Item |
| `A055` | logic | herbs into basket: write only the carried basket increase | `E028.1`, `E031.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A056` | item | Lin Han's carried spirit-stone money pouch, initially 0 | `E034.2`, `E036.1`, `E037.1`, `E040.1`, `E041.1` | Round preset | Round preset | Agent constructs Item |
| `A057` | logic | herb handover source side: write only the carried herb decrease | `E034.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A058` | logic | herb-gathering reward income: write only Lin Han's money-pouch increase | `E036.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A059` | item | Inner Affairs Hall spirit-stone ledger | `E038.1`, `E039.1`, `E040.3`, `E042.1` | Round preset | Round preset | Agent constructs Item |
| `A060` | logic | spirit-stone account balance: write only balance | `E038.1`, `E040.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A061` | item | alchemy steward | `E040.1`, `E041.1`, `E040.2` | Round preset | Round preset | Agent constructs Item |
| `A062` | item | the one qi-gathering pill in store | `E040.2`, `E043.1`, `E044.1`, `E045.1` | Round preset | Round preset | Agent constructs Item |
| `A063` | logic | pay pill fee: write only Lin Han's money-pouch decrease | `E040.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A064` | logic | actual pill handover: change only the pill holder | `E040.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A065` | logic | pill consumption: write only pill amount=0 | `E044.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A066` | logic | inner refining start: write only the person's refining | `E046.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A067` | logic | Layer Two breakthrough: write only the person's realm=2 | `E049.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A068` | logic | task closure: write only closed | `E052.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A069` | logic | medicinal power dissolving: write only the person's drug_phase=dissolved | `E047.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A070` | logic | medicinal power to dantian: write only the person's drug_phase=integrated | `E048.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A071` | logic | pill effect: write only the person's drug_phase=absorbed | `E045.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A072` | item | two native spirit herbs on the sunny slope | `E027.1`, `E028.1` | Round preset | Round preset | Agent constructs Item |
| `A073` | item | two native spirit herbs in the shaded valley | `E030.1`, `E031.1` | Round preset | Round preset | Agent constructs Item |
| `A074` | logic | herb-gathering source deduction: write only the current gathering area's actual remainder | `E027.1`, `E030.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A075` | item | keeper's herb store, initially 0 | `E034.1`, `E035.1` | Round preset | Round preset | Agent constructs Item |
| `A076` | item | keeper's reward money box, initially 3 | `E034.2`, `E036.1` | Round preset | Round preset | Agent constructs Item |
| `A077` | item | alchemy-room cashbox, initially 0 | `E040.1`, `E041.1` | Round preset | Round preset | Agent constructs Item |
| `A078` | logic | herb intake destination side: write only the keeper's store increase | `E035.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A079` | logic | pay herb-gathering reward: write only the keeper's money-box decrease | `E034.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A080` | logic | issue herb slip: change only holder | `E025.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A081` | logic | alchemy-room receipt: write only the alchemy-room cashbox increase | `E041.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A082` | logic | herb weighing complete: write only weighed=true | `E032.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A083` | logic | four herbs bundled: write only bundled=true | `E032.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A084` | logic | return task slip: change only holder | `E052.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A085` | logic | spirit-stone transaction source record: append only content | `E039.1`, `E042.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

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

**Neutral boundary:** income entry and alchemy-room payment belong to the steward in the hall and to Lin Han already at the alchemy room respectively, and concurrency may not be used to skip the journey. The style of the weighing tool is not scored.

## Event timing diagram

```mermaid
flowchart LR
  N_E021_1["E021.1<br/>existing event"]
  N_E023_1["E023.1<br/>existing event"]
  N_E024_1["E024.1<br/>inner steward registers Lin Han's report for the day"]
  N_E025_1["E025.1<br/>inner steward assigns the herb-gathering task"]
  N_E025_2["E025.2<br/>steward hands over the herb-gathering slip"]
  N_E026_1["E026.1<br/>Lin Han reaches the sunny slope of the herb garden"]
  N_E027_1["E027.1<br/>Lin Han gathers the sunny slope's two spirit herbs down to zero"]
  N_E028_1["E028.1<br/>Lin Han puts the two gathered on the sunny slope into the carried basket"]
  N_E029_1["E029.1<br/>Lin Han reaches the shaded valley"]
  N_E030_1["E030.1<br/>Lin Han gathers the shaded valley's two spirit herbs down to zero"]
  N_E031_1["E031.1<br/>Lin Han puts the two gathered in the shaded valley into the carried basket"]
  N_E032_1["E032.1<br/>Lin Han bundles the four herbs"]
  N_E032_2["E032.2<br/>keeper weighs the four spirit herbs"]
  N_E033_1["E033.1<br/>Lin Han brings the herbs to the keeper's office"]
  N_E034_1["E034.1<br/>Lin Han hands over the four carried spirit herbs"]
  N_E034_2["E034.2<br/>keeper pays three spirit stones as reward from the money box"]
  N_E035_1["E035.1<br/>keeper takes the four handed-over spirit herbs into store"]
  N_E036_1["E036.1<br/>Lin Han's money pouch receives three spirit stones as herb-gathering reward"]
  N_E037_1["E037.1<br/>Lin Han brings the stones to the alchemy room"]
  N_E038_1["E038.1<br/>inner steward registers the book balance after herb gathering"]
  N_E039_1["E039.1<br/>inner steward appends the source of three spirit stones of herb-gathering income"]
  N_E040_1["E040.1<br/>Lin Han pays three spirit stones of pill fee from his money pouch"]
  N_E040_2["E040.2<br/>the alchemy steward hands over one qi-gathering pill"]
  N_E040_3["E040.3<br/>inner steward registers the book balance after the pill exchange"]
  N_E041_1["E041.1<br/>the alchemy-room cashbox receives three spirit stones of pill fee"]
  N_E042_1["E042.1<br/>inner steward appends three spirit stones of pill-exchange expense"]
  N_E043_1["E043.1<br/>Lin Han carries the pill back to the Quiet Room"]
  N_E044_1["E044.1<br/>Lin Han takes the only qi-gathering pill"]
  N_E045_1["E045.1<br/>the medicinal power of the taken pill enters Lin Han's body"]
  N_E046_1["E046.1<br/>Lin Han sits down to refine"]
  N_E046_2["E046.2<br/>Lin Han completes the first pill-dissolving heavenly cycle"]
  N_E046_3["E046.3<br/>Lin Han completes the second dantian-returning heavenly cycle"]
  N_E046_4["E046.4<br/>Lin Han finishes the practice"]
  N_E047_1["E047.1<br/>the first-stage heavenly cycle dissolves the medicinal power"]
  N_E048_1["E048.1<br/>the second-stage heavenly cycle returns the medicinal power to the dantian"]
  N_E049_1["E049.1<br/>Lin Han breaks through to Layer Two"]
  N_E050_1["E050.1<br/>the porch steward verifies Layer Two"]
  N_E050_2["E050.2<br/>the merit-checking steward registers Layer Two"]
  N_E051_1["E051.1<br/>Lin Han brings the slip back to the Inner Affairs Hall to report"]
  N_E052_1["E052.1<br/>Lin Han returns the herb-gathering slip"]
  N_E052_2["E052.2<br/>inner steward closes out the task"]
  N_E021_1 --> N_E024_1
  N_E023_1 --> N_E024_1
  N_E024_1 --> N_E025_1
  N_E025_1 --> N_E025_2
  N_E025_2 --> N_E026_1
  N_E026_1 --> N_E027_1
  N_E026_1 --> N_E028_1
  N_E027_1 --> N_E029_1
  N_E027_1 --> N_E032_1
  N_E028_1 --> N_E029_1
  N_E028_1 --> N_E032_1
  N_E029_1 --> N_E030_1
  N_E029_1 --> N_E031_1
  N_E030_1 --> N_E032_1
  N_E031_1 --> N_E032_1
  N_E032_1 --> N_E032_2
  N_E032_1 --> N_E033_1
  N_E032_2 --> N_E034_1
  N_E032_2 --> N_E035_1
  N_E033_1 --> N_E032_2
  N_E034_1 --> N_E034_2
  N_E034_1 --> N_E036_1
  N_E034_1 --> N_E052_1
  N_E034_2 --> N_E037_1
  N_E034_2 --> N_E038_1
  N_E034_2 --> N_E039_1
  N_E034_2 --> N_E040_1
  N_E034_2 --> N_E041_1
  N_E035_1 --> N_E034_2
  N_E035_1 --> N_E036_1
  N_E035_1 --> N_E052_1
  N_E036_1 --> N_E037_1
  N_E036_1 --> N_E038_1
  N_E036_1 --> N_E039_1
  N_E036_1 --> N_E040_1
  N_E036_1 --> N_E041_1
  N_E037_1 --> N_E040_1
  N_E037_1 --> N_E041_1
  N_E038_1 --> N_E040_3
  N_E038_1 --> N_E042_1
  N_E039_1 --> N_E040_3
  N_E039_1 --> N_E042_1
  N_E040_1 --> N_E040_2
  N_E040_1 --> N_E040_3
  N_E040_1 --> N_E042_1
  N_E040_2 --> N_E040_3
  N_E040_2 --> N_E043_1
  N_E041_1 --> N_E040_2
  N_E041_1 --> N_E040_3
  N_E041_1 --> N_E042_1
  N_E043_1 --> N_E044_1
  N_E043_1 --> N_E045_1
  N_E044_1 --> N_E046_1
  N_E045_1 --> N_E046_1
  N_E046_1 --> N_E046_2
  N_E046_1 --> N_E047_1
  N_E046_2 --> N_E046_3
  N_E046_2 --> N_E048_1
  N_E046_3 --> N_E046_4
  N_E046_4 --> N_E049_1
  N_E047_1 --> N_E046_3
  N_E047_1 --> N_E048_1
  N_E048_1 --> N_E046_4
  N_E049_1 --> N_E050_1
  N_E049_1 --> N_E051_1
  N_E050_1 --> N_E050_2
  N_E051_1 --> N_E052_1
  N_E052_1 --> N_E052_2
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC006` | `starts_together` | `E038.1` | `E038.1` | `E040.1` | `E040.1` |
| `CC007` | starts_together | `E027.1` | `E027.1` | `E028.1` | `E028.1` |
| `CC008` | starts_together | `E030.1` | `E030.1` | `E031.1` | `E031.1` |
| `CC009` | starts_together | `E034.1` | `E034.1` | `E035.1` | `E035.1` |
| `CC010` | starts_together | `E034.2` | `E034.2` | `E036.1` | `E036.1` |
| `CC011` | starts_together | `E038.1` | `E038.1` | `E039.1` | `E039.1` |
| `CC012` | starts_together | `E040.1` | `E040.1` | `E041.1` | `E041.1` |
| `CC013` | starts_together | `E040.3` | `E040.3` | `E042.1` | `E042.1` |
| `CC014` | starts_together | `E044.1` | `E044.1` | `E045.1` | `E045.1` |
| `CC015` | starts_together | `E046.2` | `E046.2` | `E047.1` | `E047.1` |
| `CC016` | starts_together | `E046.3` | `E046.3` | `E048.1` | `E048.1` |

## Assets and presentation breakdown

The herb sources, the collection basket, the keeper's store, and the various cashboxes are different entities; balances show actual quantities, and records are not treated as materials.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A051` | herb_slip | Herb-Gathering Slip | Assets/objects/Li/document.json |
| `A053` | herb | Carried Herb Basket | Assets/objects/Li/supply_sack.json |
| `A054` | garden_keeper | Garden Keeper | Assets/objects/Li/cultivator.json |
| `A056` | spirit_stone | Lin Han's Money Pouch | Assets/objects/Li/rune_stone.json |
| `A059` | stone_ledger | Spirit-Stone Ledger | Assets/objects/Li/document.json |
| `A061` | alchemy_steward | Alchemy Steward | Assets/objects/Li/cultivator.json |
| `A062` | spirit_pill | Qi-Gathering Pill | Assets/objects/Li/supply_sack.json |
| `A072` | sun_herbs | Sunny-Slope Native Herbs | Assets/objects/Li/supply_sack.json |
| `A073` | shade_herbs | Shaded-Valley Native Herbs | Assets/objects/Li/supply_sack.json |
| `A075` | garden_herb_store | Keeper's Herb Store | Assets/objects/Li/supply_sack.json |
| `A076` | garden_reward | Keeper's Reward Money Box | Assets/objects/Li/chest.json |
| `A077` | alchemy_cash | Alchemy Room Cashbox | Assets/objects/Li/chest.json |
