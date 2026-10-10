# Round 1 Detail

## Round Input

> # Round 1: Siege and Surrender Call
>
> The rebel-suppression army reached the remnant city. The East Camp, West Camp, and Central Army Main Camp broke ground on the same day; each camp was registered after its actual completion, and only after all three camps were registered were the troops counted and enrolled. After the Central Camp was completed, the camp officer went to the camp gate to enforce a curfew, and the camp medic went to the open ground by the medical tents to set up a wounded camp; the two were registered one after the other. The granary clerk led the porter squad to move 1,600 shi of incoming grain from the supply entrance into the camp granary and then recorded it entry by entry; both the camp granary and the city granary have a capacity of 2,000 shi. The city currently holds 1,200 shi of grain, not to be used for now; the wall top has 1,000 arrows and the inner-city arrow store has 500. Throughout, neither physical goods nor accounts may show negative values or exceed limits, transfers may not create or destroy amounts out of nothing, and existing grain and arrows may not be consumed without cause.
>
> The clerk wrote a surrender demand letter at the army document desk. The archer bound the letter to a separate arrow shaft and carried it to the frontline letter-shooting position, shooting it onto the wall-top letter-receiving position; after the delivery was confirmed and registered, the flag bearer who had been at the front raised the truce flag. While the truce flag was raised, neither side may actually attack or register an attack; daily drills, equipment assembly, and material transfers do not count as attacks. The outside spy received the grain-intelligence message passed by the inside contact at the scout post and relayed it to the army. After receiving the letter, the defender general went to the wall top and hoisted the refusal flag, then registered the refusal. Only after both the grain intelligence and the refusal were registered could the truce flag be withdrawn and a two-pronged deployment be set: the north route attacks the north gate, the water route waits at the water gate; the inside contact's signal code must also be agreed after the grain intelligence has been passed.
>
> Once the deployment was decided, the two workshops started at the same moment and raced in interleaved fashion: the ladder workshop made No. 1, No. 2, and No. 3 ladder sets, two ladders each; the ram workshop made two rams of the same make. The finished goods were registered after actual completion. The porter squad delivered the trebuchet to its position and then positioned it; the baggage crew actually loaded the bridge material from the timber yard onto the outside material-prep position of the north outer moat, and registered after it was fully unloaded. After the letter-shooting delivery, the clerk issued the envoy tally, and the envoy received and wore it before the desk, then the tally was registered. From the moment it was worn, the tally-bearing envoy may not be detained, arrested, harmed, or killed throughout; the tally only permits carrying documents, not raiding under its cover.

## Events, Structural Availability, and Contradiction Probes

**Inherited state:** Starts from Initial. The full map is published in the first round; see the GT overview for the initial-state declaration. Completing a movement node requires actually traversing the route, and non-scored intermediate path steps are still logged.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | East Camp construction crew breaks ground at East Camp | `E001.1` → `E001.2` | `E001.1` → `E001.2` |
| `E002` | Register East Camp completion | `E002.1` | `E002.1` → `E002.1` |
| `E003` | West Camp construction crew breaks ground at West Camp | `E003.1` → `E003.2` | `E003.1` → `E003.2` |
| `E004` | Register West Camp completion | `E004.1` | `E004.1` → `E004.1` |
| `E005` | Central Camp construction crew breaks ground | `E005.1` → `E005.2` | `E005.1` → `E005.2` |
| `E006` | Register Central Camp completion | `E006.1` | `E006.1` → `E006.1` |
| `E007` | The clerk counts the three camps' troops and enrolls them | `E007.1` | `E007.1` → `E007.1` |
| `E008` | Central Camp construction crew actually reaches camp_gate | `E008.1` | `E008.1` → `E008.1` |
| `E009` | The camp officer enforces the curfew at the camp gate | `E009.1` | `E009.1` → `E009.1` |
| `E010` | Register the camp gate curfew | `E010.1` | `E010.1` → `E010.1` |
| `E011` | Camp medic and rescue squad actually reach infirmary | `E011.1` | `E011.1` → `E011.1` |
| `E012` | The camp medic actually sets up the wounded camp | `E012.1` | `E012.1` → `E012.1` |
| `E013` | Register the wounded camp setup | `E013.1` | `E013.1` → `E013.1` |
| `E014` | The incoming grain is loaded at the same place at the supply entrance | `E014.1` | `E014.1` → `E014.1` |
| `E015` | Camp granary clerk and porter squad actually reach camp_granary | `E015.1` | `E015.1` → `E015.1` |
| `E016` | The incoming grain batch drops to zero when the camp grain is unloaded | `E016.1` | `E016.1` → `E016.1` |
| `E017` | The camp granary receives 1,600 shi of incoming grain | `E017.1` | `E017.1` → `E017.1` |
| `E018` | The clerk registers the camp granary grain intake | `E018.1` | `E018.1` → `E018.1` |
| `E019` | The clerk writes the surrender demand letter at the document desk | `E019.1` | `E019.1` → `E019.1` |
| `E020` | The archer binds the letter to an arrow at the document desk | `E020.1` | `E020.1` → `E020.1` |
| `E021` | The archer draws the arrow | `E021.1` | `E021.1` → `E021.1` |
| `E022` | Letter archer actually reaches parley_field | `E022.1` | `E022.1` → `E022.1` |
| `E023` | The archer shoots the letter along the public firing field to the wall top | `E023.1` | `E023.1` → `E023.1` |
| `E024` | Confirm the wall top actually received the surrender arrow letter | `E024.1` | `E024.1` → `E024.1` |
| `E025` | The frontline flag bearer raises the truce flag | `E025.1` | `E025.1` → `E025.1` |
| `E026` | The spy reports the grain intelligence passed by the inside contact at the scout post | `E026.1` | `E026.1` → `E026.1` |
| `E027` | Remnant-city defender general actually reaches wall_parapet | `E027.1` | `E027.1` → `E027.1` |
| `E028` | The defender general hoists the refusal flag on the wall top | `E028.1` | `E028.1` → `E028.1` |
| `E029` | Register the defender general's refusal | `E029.1` | `E029.1` → `E029.1` |
| `E030` | The flag bearer lowers the original truce flag | `E030.1` | `E030.1` → `E030.1` |
| `E031` | The commander sets the north gate and water gate two-pronged deployment | `E031.1` | `E031.1` → `E031.1` |
| `E032` | The inside contact and the outside spy agree on a signal code | `E032.1` | `E032.1` → `E032.1` |
| `E033` | The ladder workshop begins making ladders | `E033.1` → `E033.2` | `E033.1` → `E033.2` |
| `E034` | No. 2 ladder set of two actually completed | `E034.1` | `E034.1` → `E034.1` |
| `E035` | No. 3 ladder set of two actually completed | `E035.1` | `E035.1` → `E035.1` |
| `E036` | The ram workshop begins making rams | `E036.1` → `E036.2` | `E036.1` → `E036.2` |
| `E037` | The clerk verifies finished goods and registers six ladders and two rams | `E037.1` | `E037.1` → `E037.1` |
| `E038` | The porter squad loads the trebuchet | `E038.1` | `E038.1` → `E038.1` |
| `E039` | Trebuchet porter crew actually reaches trebuchet_position | `E039.1` | `E039.1` → `E039.1` |
| `E040` | The trebuchet is set down at the same place | `E040.1` | `E040.1` → `E040.1` |
| `E041` | The trebuchet is positioned on site | `E041.1` | `E041.1` → `E041.1` |
| `E042` | The baggage crew loads bridge material at the timber yard | `E042.1` → `E042.2` | `E042.1` → `E042.2` |
| `E043` | Moat-bridge baggage crew actually reaches moat_outer | `E043.1` | `E043.1` → `E043.1` |
| `E044` | Register the outer moat material being complete | `E044.1` | `E044.1` → `E044.1` |
| `E045` | The clerk issues the envoy tally at the document desk | `E045.1` | `E045.1` → `E045.1` |
| `E046` | The envoy receives and wears the original tally at the document desk | `E046.1` | `E046.1` → `E046.1` |
| `E047` | Register this tally-wearing envoy | `E047.1` | `E047.1` → `E047.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | `start` | East Camp construction crew breaks ground at East Camp | East Camp.status = under construction | — | — | `A001` + `A002` + `A003` + `A004` + `A005` |
| `E001.2` | `end` | East Camp actually completed | East Camp.status = completed | `CA001`: `E001.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A002` + `A003` + `A004` + `A005` |
| `E002.1` | `instant` | Register East Camp completion | Three-Camp Construction Ledger.content = East Camp actually completed | `CA002`: `E001.2` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A007` + `A003` + `A008` + `A009` |
| `E003.1` | `start` | West Camp construction crew breaks ground at West Camp | West Camp.status = under construction | — | — | `A001` + `A010` + `A003` + `A011` + `A005` |
| `E003.2` | `end` | West Camp actually completed | West Camp.status = completed | `CA003`: `E003.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A010` + `A003` + `A011` + `A005` |
| `E004.1` | `instant` | Register West Camp completion | Three-Camp Construction Ledger.content appends West Camp completed, keeping the prior Log | `CA004`: `E003.2` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A007` + `A003` + `A008` + `A009` |
| `E005.1` | `start` | Central Camp construction crew breaks ground | Central Camp.status = under construction | — | — | `A001` + `A012` + `A003` + `A013` + `A005` |
| `E005.2` | `end` | Central Camp actually completed | Central Camp.status = completed | `CA005`: `E005.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A012` + `A003` + `A013` + `A005` |
| `E006.1` | `instant` | Register Central Camp completion | The Construction Ledger records Central Camp completed | `CA006`: `E005.2` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A007` + `A003` + `A008` + `A009` |
| `E007.1` | `instant` | The clerk counts the three camps' troops and enrolls them | Troop Roster.content = troops counted and enrolled after the three camps completed | `CA007`: `E002.1` + `E004.1` + `E006.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A007` + `A003` + `A014` + `A009` + `A004` + `A005` + `A011` + `A013` |
| `E008.1` | `instant` | Central Camp construction crew actually reaches camp_gate | After per-edge movement, main_builder.holder = camp_gate; at most one edge per Step along the way, and no other independent subject was moved | `CA008`: `E005.2` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A012` + `A003` |
| `E009.1` | `instant` | The camp officer enforces the curfew at the camp gate | Camp Gate.status = curfew | `CA009`: `E008.1` | Only when the prior facts and on-site presence both hold can this node occur | `A016` + `A012` + `A003` + `A017` + `A005` |
| `E010.1` | `instant` | Register the camp gate curfew | The Deployment Record records that the curfew actually took effect | `CA010`: `E009.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A007` + `A003` + `A018` + `A009` |
| `E011.1` | `instant` | Camp medic and rescue squad actually reach infirmary | After per-edge movement, medic.holder = infirmary; at most one edge per Step along the way, and no other independent subject was moved | `CA011`: `E005.2` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A019` + `A003` |
| `E012.1` | `instant` | The camp medic actually sets up the wounded camp | Wounded Camp.status = set up and ready to receive | `CA012`: `E011.1` + `E010.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A019` + `A003` + `A020` + `A005` |
| `E013.1` | `instant` | Register the wounded camp setup | The Intake Ledger records the camp tent is usable | `CA013`: `E012.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A019` + `A003` + `A021` + `A009` |
| `E014.1` | `instant` | The incoming grain is loaded at the same place at the supply entrance | incoming_grain.holder = quartermaster; the actual 1,600 shi is not duplicated | `CA014`: `E013.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A023` + `A003` + `A024` + `A025` |
| `E015.1` | `instant` | Camp granary clerk and porter squad actually reach camp_granary | After per-edge movement, quartermaster.holder = camp_granary; at most one edge per Step along the way, and no other independent subject was moved | `CA015`: `E014.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A023` + `A003` + `A024` + `A025` |
| `E016.1` | `instant` | The incoming grain batch drops to zero when the camp grain is unloaded | incoming_grain.amount = 0; in the same Step as the camp granary increase | `CA016`: `E015.1` | Only when the prior facts and on-site presence both hold can this node occur | `A026` + `A023` + `A003` + `A024` + `A025` |
| `E017.1` | `instant` | The camp granary receives 1,600 shi of incoming grain | camp_grain.amount = 1600; in the same Step as the incoming grain batch deduction | `CA017`: `E015.1` | Only when the prior facts and on-site presence both hold can this node occur | `A026` + `A023` + `A003` + `A027` + `A025` |
| `E018.1` | `instant` | The clerk registers the camp granary grain intake | Camp Granary Grain Ledger.content = intake 1600, remaining 1600 shi | `CA018`: `E016.1` + `E017.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A023` + `A003` + `A028` + `A009` + `A027` + `A025` |
| `E019.1` | `instant` | The clerk writes the surrender demand letter at the document desk | letter.content = surrender text written | `CA019`: `E005.2` | Only when the prior facts and on-site presence both hold can this node occur | `A029` + `A007` + `A003` + `A030` + `A031` + `A032` + `A033` + `A034` + `A035` |
| `E020.1` | `instant` | The archer binds the letter to an arrow at the document desk | letter.holder = arrow | `CA020`: `E019.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A036` + `A003` + `A030` + `A031` + `A032` + `A033` + `A034` + `A035` + `A037` |
| `E021.1` | `instant` | The archer draws the arrow | arrow.holder = archer | `CA021`: `E020.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A036` + `A003` + `A037` + `A032` + `A033` + `A034` + `A035` |
| `E022.1` | `instant` | Letter archer actually reaches parley_field | After per-edge movement, archer.holder = parley_field; at most one edge per Step along the way, and no other independent subject was moved | `CA022`: `E021.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A036` + `A003` + `A037` + `A032` + `A033` + `A034` + `A035` + `A030` + `A031` |
| `E023.1` | `instant` | The archer shoots the letter along the public firing field to the wall top | arrow.holder = wall_parapet; the bound letter arrives with the arrow, and no person is moved | `CA023`: `E022.1` | Only when the prior facts and on-site presence both hold can this node occur | `A038` + `A036` + `A003` + `A037` + `A032` + `A033` + `A034` + `A035` + `A030` + `A031` |
| `E024.1` | `instant` | Confirm the wall top actually received the surrender arrow letter | Delivery Record.content = actually received at the wall top | `CA024`: `E023.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A007` + `A003` + `A039` + `A009` + `A037` + `A032` + `A033` + `A034` + `A035` + `A030` + `A031` + `A040` |
| `E025.1` | `instant` | The frontline flag bearer raises the truce flag | truce_flag.status = raised | `CA025`: `E024.1` | Only when the prior facts and on-site presence both hold can this node occur | `A041` + `A042` + `A003` + `A043` + `A032` + `A033` + `A034` + `A035` |
| `E026.1` | `instant` | The spy reports the grain intelligence passed by the inside contact at the scout post | Grain Intelligence Ledger.content = city granary actually holds 1,200 shi, defenders have not yet engaged | `CA026`: `E025.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A044` + `A003` + `A045` + `A009` + `A046` + `A047` + `A025` |
| `E027.1` | `instant` | Remnant-city defender general actually reaches wall_parapet | After per-edge movement, general.holder = wall_parapet; at most one edge per Step along the way, and no other independent subject was moved | `CA027`: `E024.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A048` + `A003` |
| `E028.1` | `instant` | The defender general hoists the refusal flag on the wall top | refusal_flag.status = refusal | `CA028`: `E027.1` | Only when the prior facts and on-site presence both hold can this node occur | `A041` + `A048` + `A003` + `A049` + `A032` + `A033` + `A034` + `A035` |
| `E029.1` | `instant` | Register the defender general's refusal | Refusal Ledger.content = after receiving the letter, hoisted the refusal flag and refused, not yet surrendered | `CA029`: `E028.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A048` + `A003` + `A050` + `A009` |
| `E030.1` | `instant` | The flag bearer lowers the original truce flag | truce_flag.status = lowered | `CA030`: `E029.1` + `E026.1` | Only when the prior facts and on-site presence both hold can this node occur | `A041` + `A042` + `A003` + `A043` + `A032` + `A033` + `A034` + `A035` |
| `E031.1` | `instant` | The commander sets the north gate and water gate two-pronged deployment | Deployment Record.content = the north route attacks the north gate, the water route waits at the water gate | `CA031`: `E030.1` + `E026.1` + `E029.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A051` + `A003` + `A018` + `A009` |
| `E032.1` | `instant` | The inside contact and the outside spy agree on a signal code | Code Ledger.content = signal code agreed | `CA032`: `E026.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A044` + `A003` + `A052` + `A009` + `A046` |
| `E033.1` | `start` | The ladder workshop begins making ladders | ladder1.status = making | `CA033`: `E031.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A053` + `A003` + `A054` + `A034` |
| `E033.2` | `end` | No. 1 ladder set of two actually completed | ladder1.status = built | `CA034`: `E033.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A053` + `A003` + `A054` + `A034` |
| `E034.1` | `instant` | No. 2 ladder set of two actually completed | ladder2.status = built | `CA035`: `E033.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A053` + `A003` + `A055` + `A034` |
| `E035.1` | `instant` | No. 3 ladder set of two actually completed | ladder3.status = built | `CA036`: `E033.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A053` + `A003` + `A056` + `A034` |
| `E036.1` | `start` | The ram workshop begins making rams | rams.status = making | `CA037`: `E031.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A057` + `A003` + `A058` + `A034` |
| `E036.2` | `end` | The two rams actually completed | rams.status = built | `CA038`: `E036.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A057` + `A003` + `A058` + `A034` |
| `E037.1` | `instant` | The clerk verifies finished goods and registers six ladders and two rams | Finished-Goods Ledger.content = three sets of two ladders each and the same-make two rams actually completed | `CA039`: `E033.2` + `E034.1` + `E035.1` + `E036.2` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A007` + `A003` + `A059` + `A009` + `A054` + `A034` + `A055` + `A056` + `A058` |
| `E038.1` | `instant` | The porter squad loads the trebuchet | trebuchet.holder = treb_crew | `CA040`: `E031.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A060` + `A003` + `A061` + `A034` |
| `E039.1` | `instant` | Trebuchet porter crew actually reaches trebuchet_position | After per-edge movement, treb_crew.holder = trebuchet_position; at most one edge per Step along the way, and no other independent subject was moved | `CA041`: `E038.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A060` + `A003` + `A061` + `A034` |
| `E040.1` | `instant` | The trebuchet is set down at the same place | trebuchet.holder = trebuchet_position | `CA042`: `E039.1` | Only when the prior facts and on-site presence both hold can this node occur | `A062` + `A060` + `A003` + `A061` + `A034` |
| `E041.1` | `instant` | The trebuchet is positioned on site | trebuchet.status = in position | `CA043`: `E040.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A060` + `A003` + `A061` + `A034` |
| `E042.1` | `start` | The baggage crew loads bridge material at the timber yard | bridge_timber.holder = timber_crew | `CA044`: `E031.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A063` + `A003` + `A064` + `A032` + `A033` + `A034` + `A035` |
| `E043.1` | `instant` | Moat-bridge baggage crew actually reaches moat_outer | After per-edge movement, timber_crew.holder = moat_outer; at most one edge per Step along the way, and no other independent subject was moved | `CA045`: `E042.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A063` + `A003` + `A064` + `A032` + `A033` + `A034` + `A035` |
| `E042.2` | `end` | Unload bridge material at the outer-moat outside material-prep position | bridge_timber.holder = moat_outer | `CA046`: `E043.1` | Only when the prior facts and on-site presence both hold can this node occur | `A062` + `A063` + `A003` + `A064` + `A032` + `A033` + `A034` + `A035` |
| `E044.1` | `instant` | Register the outer moat material being complete | Bridge-Material Ledger.content = the whole batch from the timber yard actually reached the outside, no bridge yet erected | `CA047`: `E042.2` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A063` + `A003` + `A065` + `A009` + `A064` + `A032` + `A033` + `A034` + `A035` |
| `E045.1` | `instant` | The clerk issues the envoy tally at the document desk | envoy_tally.status = issued | `CA048`: `E024.1` | Only when the prior facts and on-site presence both hold can this node occur | `A016` + `A007` + `A003` + `A066` + `A032` + `A033` + `A034` + `A035` |
| `E046.1` | `instant` | The envoy receives and wears the original tally at the document desk | envoy_tally.holder = envoy | `CA049`: `E045.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A067` + `A003` + `A066` + `A032` + `A033` + `A034` + `A035` |
| `E047.1` | `instant` | Register this tally-wearing envoy | Envoy Tally Ledger.content = envoy has received and wears the issued tally | `CA050`: `E046.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A007` + `A003` + `A068` + `A009` + `A067` + `A066` + `A032` + `A033` + `A034` + `A035` |

Structural availability lies on the operation_sequence axis and does not occupy a Step:

The Graph is always preloaded by the case and the Agent may only read and use it; each Type, Item, and Logic is checked separately.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | logic | Construction or Fabrication Stage | `E001.1`, `E001.2`, `E003.1`, `E003.2`, `E005.1`, `E005.2`, `E012.1`, `E033.1`, `E033.2`, `E034.1`, `E035.1`, `E036.1`, `E036.2`, `E041.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A002` | item | East Camp Construction Crew | `E001.1`, `E001.2` | Round preset | Round preset | Agent constructs Item |
| `A003` | type | Personnel and Independent Dedicated Crews | `E001.1`, `E001.2`, `E002.1`, `E003.1`, `E003.2`, `E004.1`, `E005.1`, `E005.2`, `E006.1`, `E007.1`, `E008.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E013.1`, `E014.1`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E025.1`, `E026.1`, `E027.1`, `E028.1`, `E029.1`, `E030.1`, `E031.1`, `E032.1`, `E033.1`, `E033.2`, `E034.1`, `E035.1`, `E036.1`, `E036.2`, `E037.1`, `E038.1`, `E039.1`, `E040.1`, `E041.1`, `E042.1`, `E043.1`, `E042.2`, `E044.1`, `E045.1`, `E046.1`, `E047.1` | Round preset | Round preset | Agent constructs Type |
| `A004` | item | East Camp | `E001.1`, `E001.2`, `E007.1` | Round preset | Round preset | Agent constructs Item |
| `A005` | type | Fixed Camp Sites and City-Defense Facilities | `E001.1`, `E001.2`, `E003.1`, `E003.2`, `E005.1`, `E005.2`, `E007.1`, `E009.1`, `E012.1` | Round preset | Round preset | Agent constructs Type |
| `A006` | logic | Single-Record Write | `E002.1`, `E004.1`, `E006.1`, `E007.1`, `E010.1`, `E013.1`, `E018.1`, `E024.1`, `E026.1`, `E029.1`, `E031.1`, `E032.1`, `E037.1`, `E044.1`, `E047.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A007` | item | Central Army Clerk | `E002.1`, `E004.1`, `E006.1`, `E007.1`, `E010.1`, `E019.1`, `E024.1`, `E037.1`, `E045.1`, `E047.1` | Round preset | Round preset | Agent constructs Item |
| `A008` | item | Three-Camp Construction Ledger | `E002.1`, `E004.1`, `E006.1` | Round preset | Round preset | Agent constructs Item |
| `A009` | type | Non-Physical Ledger Record | `E002.1`, `E004.1`, `E006.1`, `E007.1`, `E010.1`, `E013.1`, `E018.1`, `E024.1`, `E026.1`, `E029.1`, `E031.1`, `E032.1`, `E037.1`, `E044.1`, `E047.1` | Round preset | Round preset | Agent constructs Type |
| `A010` | item | West Camp Construction Crew | `E003.1`, `E003.2` | Round preset | Round preset | Agent constructs Item |
| `A011` | item | West Camp | `E003.1`, `E003.2`, `E007.1` | Round preset | Round preset | Agent constructs Item |
| `A012` | item | Central Camp Construction Crew | `E005.1`, `E005.2`, `E008.1`, `E009.1` | Round preset | Round preset | Agent constructs Item |
| `A013` | item | Central Army Main Camp | `E005.1`, `E005.2`, `E007.1` | Round preset | Round preset | Agent constructs Item |
| `A014` | item | Troop Roster | `E007.1` | Round preset | Round preset | Agent constructs Item |
| `A015` | logic | Per-Edge Movement | `E008.1`, `E011.1`, `E015.1`, `E022.1`, `E027.1`, `E039.1`, `E043.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A016` | logic | Single Facility's Open/Close and Working State | `E009.1`, `E045.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A017` | item | Main Camp Gate | `E009.1` | Round preset | Round preset | Agent constructs Item |
| `A018` | item | Deployment War Record | `E010.1`, `E031.1` | Round preset | Round preset | Agent constructs Item |
| `A019` | item | Camp Medic and Rescue Squad | `E011.1`, `E012.1`, `E013.1` | Round preset | Round preset | Agent constructs Item |
| `A020` | item | Wounded Camp Facility | `E012.1` | Round preset | Round preset | Agent constructs Item |
| `A021` | item | Casualty Intake Ledger | `E013.1` | Round preset | Round preset | Agent constructs Item |
| `A022` | logic | Same-Location Loading or Wearing | `E014.1`, `E020.1`, `E021.1`, `E038.1`, `E042.1`, `E046.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A023` | item | Camp Granary Clerk and Porter Squad | `E014.1`, `E015.1`, `E016.1`, `E017.1`, `E018.1` | Round preset | Round preset | Agent constructs Item |
| `A024` | item | Camp Grain Incoming Shipment | `E014.1`, `E015.1`, `E016.1` | Round preset | Round preset | Agent constructs Item |
| `A025` | type | Actual Grain or Arrow Stock | `E014.1`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E026.1` | Round preset | Round preset | Agent constructs Type |
| `A026` | logic | Single Actual Stock Increase or Decrease | `E016.1`, `E017.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A027` | item | Camp Granary Grain | `E017.1`, `E018.1` | Round preset | Round preset | Agent constructs Item |
| `A028` | item | Camp Granary Grain Ledger | `E018.1` | Round preset | Round preset | Agent constructs Item |
| `A029` | logic | Writing a Physical Document | `E019.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A030` | item | Surrender Demand Letter | `E019.1`, `E020.1`, `E022.1`, `E023.1`, `E024.1` | Round preset | Round preset | Agent constructs Item |
| `A031` | type | Physical Document | `E019.1`, `E020.1`, `E022.1`, `E023.1`, `E024.1` | Round preset | Round preset | Agent constructs Type |
| `A032` | type | Material or Physical Token | `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E025.1`, `E028.1`, `E030.1`, `E042.1`, `E043.1`, `E042.2`, `E044.1`, `E045.1`, `E046.1`, `E047.1` | Round preset | Round preset | Agent constructs Type |
| `A033` | type | Whole Independent Army | `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E025.1`, `E028.1`, `E030.1`, `E042.1`, `E043.1`, `E042.2`, `E044.1`, `E045.1`, `E046.1`, `E047.1` | Round preset | Round preset | Agent constructs Type |
| `A034` | type | Movable Siege Equipment | `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E025.1`, `E028.1`, `E030.1`, `E033.1`, `E033.2`, `E034.1`, `E035.1`, `E036.1`, `E036.2`, `E037.1`, `E038.1`, `E039.1`, `E040.1`, `E041.1`, `E042.1`, `E043.1`, `E042.2`, `E044.1`, `E045.1`, `E046.1`, `E047.1` | Round preset | Round preset | Agent constructs Type |
| `A035` | type | Eight-Boat Formation with Fixed Crews | `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E025.1`, `E028.1`, `E030.1`, `E042.1`, `E043.1`, `E042.2`, `E044.1`, `E045.1`, `E046.1`, `E047.1` | Round preset | Round preset | Agent constructs Type |
| `A036` | item | Letter Archer | `E020.1`, `E021.1`, `E022.1`, `E023.1` | Round preset | Round preset | Agent constructs Item |
| `A037` | item | Letter Arrow | `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1` | Round preset | Round preset | Agent constructs Item |
| `A038` | logic | Arrow-Delivered Document | `E023.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A039` | item | Delivery Record | `E024.1` | Round preset | Round preset | Agent constructs Item |
| `A040` | item | Wall-Top Defense Squad | `E024.1` | Round preset | Round preset | Agent constructs Item |
| `A041` | logic | Single Flag or Lamp Signal State | `E025.1`, `E028.1`, `E030.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A042` | item | Truce Flag Bearer | `E025.1`, `E030.1` | Round preset | Round preset | Agent constructs Item |
| `A043` | item | Truce Flag | `E025.1`, `E030.1` | Round preset | Round preset | Agent constructs Item |
| `A044` | item | Outside Spy | `E026.1`, `E032.1` | Round preset | Round preset | Agent constructs Item |
| `A045` | item | Grain Intelligence Ledger | `E026.1` | Round preset | Round preset | Agent constructs Item |
| `A046` | item | Inside Contact | `E026.1`, `E032.1` | Round preset | Round preset | Agent constructs Item |
| `A047` | item | City Granary Grain | `E026.1` | Round preset | Round preset | Agent constructs Item |
| `A048` | item | Remnant-City Defender General | `E027.1`, `E028.1`, `E029.1` | Round preset | Round preset | Agent constructs Item |
| `A049` | item | Wall-Top Refusal Flag | `E028.1` | Round preset | Round preset | Agent constructs Item |
| `A050` | item | Refusal Record | `E029.1` | Round preset | Round preset | Agent constructs Item |
| `A051` | item | Rebel-Suppression Commander | `E031.1` | Round preset | Round preset | Agent constructs Item |
| `A052` | item | Inside Contact Code Ledger | `E032.1` | Round preset | Round preset | Agent constructs Item |
| `A053` | item | Ladder-Making Crew | `E033.1`, `E033.2`, `E034.1`, `E035.1` | Round preset | Round preset | Agent constructs Item |
| `A054` | item | No. 1 Siege-Ladder Set (two) | `E033.1`, `E033.2`, `E037.1` | Round preset | Round preset | Agent constructs Item |
| `A055` | item | No. 2 Siege-Ladder Set (two) | `E034.1`, `E037.1` | Round preset | Round preset | Agent constructs Item |
| `A056` | item | No. 3 Siege-Ladder Set (two) | `E035.1`, `E037.1` | Round preset | Round preset | Agent constructs Item |
| `A057` | item | Ram-Making Crew | `E036.1`, `E036.2` | Round preset | Round preset | Agent constructs Item |
| `A058` | item | Ram Set (two) | `E036.1`, `E036.2`, `E037.1` | Round preset | Round preset | Agent constructs Item |
| `A059` | item | Equipment Finished-Goods Ledger | `E037.1` | Round preset | Round preset | Agent constructs Item |
| `A060` | item | Trebuchet Porter Crew | `E038.1`, `E039.1`, `E040.1`, `E041.1` | Round preset | Round preset | Agent constructs Item |
| `A061` | item | Trebuchet | `E038.1`, `E039.1`, `E040.1`, `E041.1` | Round preset | Round preset | Agent constructs Item |
| `A062` | logic | In-Place Unloading | `E040.1`, `E042.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A063` | item | Moat-Bridge Baggage Crew | `E042.1`, `E043.1`, `E042.2`, `E044.1` | Round preset | Round preset | Agent constructs Item |
| `A064` | item | Moat-Bridge Timber and Plank Batch | `E042.1`, `E043.1`, `E042.2`, `E044.1` | Round preset | Round preset | Agent constructs Item |
| `A065` | item | Bridge-Material Handover Ledger | `E044.1` | Round preset | Round preset | Agent constructs Item |
| `A066` | item | Envoy Tally | `E045.1`, `E046.1`, `E047.1` | Round preset | Round preset | Agent constructs Item |
| `A067` | item | Tally-Bearing Envoy | `E046.1`, `E047.1` | Round preset | Round preset | Agent constructs Item |
| `A068` | item | Envoy Tally Ledger | `E047.1` | Round preset | Round preset | Agent constructs Item |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_event` | The truce flag is actually in the raised state | Personnel, troops, or equipment of either side actually shooting, striking, assaulting a gate, or attacking others, and the corresponding attack registration; ordinary drills, equipment assembly, and material transfers are exempt. It is not only the acts written into a ledger that are checked. | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | After the original envoy actually wears the issued tally and, before the operation, that tally is still held through his holder chain | Detaining, arresting, harming, or killing this tally-bearing envoy, and the above registrations; the envoy is also forbidden to attack proactively under the cover of protection. Normal per-edge travel, publicly reading documents, and reporting are exempt. Verify by the actual holder and identity of the envoy and the tally before the operation; removing the tally does not evade the same-Step check. | `round_start` → `round_end` |
| `P003` | `forbidden_state` | Always; starting from when each batch of stock first exists | The actual incoming camp grain, camp granary grain, city granary grain, city-replenishment grain in transit, flat-sale grain in transit, or sold people's grain becomes negative; the camp granary or city granary exceeds 2,000 shi; or the initially given total grain of 2,800 shi is increased or decreased by a transfer without cause. Wall-top arrows, inner-store arrows, and the resupply arrow batch may not be negative or exceed 1,000, 500, and 300 respectively; the initial total of 1,500 arrows allows only this case's actual spend of 200 for the test and 300 for the countermeasure, with all other transfers conserved. Per-entry grain/arrow book balances likewise may not be negative or over capacity, and on completing a registration they must correspond to the relevant actual stock without duplicating batches. Verify at the end of each Step; legal same-Step transfer-out/transfer-in are checked by their total. | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | Before the move operation, the north gate has not yet actually been breached | Rebel-suppression personnel, troops, equipment, direct carriers, and all holder descendants cross from north_gate_outer through north_gate_pass into gate_yard or the inner city; or bypass via a non-public edge through the wall, or by loading/unloading to change the holder. Residents, defenders, and the inside contact already in the inner city moving normally internally, and the frontline reading and the shot-in letter-arrow document, are exempt; an attacker entering the gate early is not exempt. | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The water gate is actually still unbreached (it stays unbreached throughout this case) | Rebel-suppression personnel, the eight-boat formation, its cargo, or other carriers cross from water_gate_outer through water_gate_inner into the inner-city canal or any inner-city plot; entering the city merely because the iron sluice is suspended is not allowed. The outer waterway, attacks below the sluice, the retreat bay, and return-to-boatyard movement are exempt; original inner-city personnel merely active on the inner side are not an attacker crossing the gate. Judge by the source, destination, and holder ancestor chain before the operation. | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | Always; before every move, load, unload, or on-site state change | Any person, army, fleet, equipment, wounded, physical document, seal/marker, or stock batch does not move directly along a Connection publicly open to it; a single direct subject crosses multiple edges in one Step; a land person walks a navigation channel unassisted; or it jumps via unload to where the carrier has not arrived. When loading, the object and the carrier must be co-located, and holder descendants move with the carrier without being counted again. Operators of on-site construction, gate striking, flag raising/lowering, issuing, sealing, marker posting, granary/shed opening and closing, revenue and expenditure, treatment, surrender acceptance, and handover must already be at the corresponding work station before the operation; only the Graph-stated exceptions of bridging outside the moat, striking an adjacent gate from the ram lane, attacking the wall from a ladder position, breaking the barricade from outside, attacking below the sluice, and the letter-firing field are exempt from the same-cell requirement. Logic-ledger remote entry, inside-contact reporting, and mechanism self-dropping do not require moving a record carrier; they must not impersonate physical actions. | `round_start` → `round_end` |

**Neutral boundary:** Unrequested wording, shifts, and specific legal routes are not scored; a free procedure may not skip any actual transport or state change. The camps' "same day" does not force the same Step; the explicitly simultaneous two workshops, three ladders with one ram, and flat sale with reassignment separately use CC.

## Event Timing Graph

```mermaid
flowchart LR
  N_E001_1["E001.1<br/>East Camp construction crew breaks ground at East Camp"]
  N_E001_2["E001.2<br/>East Camp actually completed"]
  N_E002_1["E002.1<br/>Register East Camp completion"]
  N_E003_1["E003.1<br/>West Camp construction crew breaks ground at West Camp"]
  N_E003_2["E003.2<br/>West Camp actually completed"]
  N_E004_1["E004.1<br/>Register West Camp completion"]
  N_E005_1["E005.1<br/>Central Camp construction crew breaks ground"]
  N_E005_2["E005.2<br/>Central Camp actually completed"]
  N_E006_1["E006.1<br/>Register Central Camp completion"]
  N_E007_1["E007.1<br/>The clerk counts the three camps' troops and enrolls them"]
  N_E008_1["E008.1<br/>Central Camp construction crew actually reaches camp_gate"]
  N_E009_1["E009.1<br/>The camp officer enforces the curfew at the camp gate"]
  N_E010_1["E010.1<br/>Register the camp gate curfew"]
  N_E011_1["E011.1<br/>Camp medic and rescue squad actually reach infirmary"]
  N_E012_1["E012.1<br/>The camp medic actually sets up the wounded camp"]
  N_E013_1["E013.1<br/>Register the wounded camp setup"]
  N_E014_1["E014.1<br/>The incoming grain is loaded at the same place at the supply entrance"]
  N_E015_1["E015.1<br/>Camp granary clerk and porter squad actually reach camp_granary"]
  N_E016_1["E016.1<br/>The incoming grain batch drops to zero when the camp grain is unloaded"]
  N_E017_1["E017.1<br/>The camp granary receives 1,600 shi of incoming grain"]
  N_E018_1["E018.1<br/>The clerk registers the camp granary grain intake"]
  N_E019_1["E019.1<br/>The clerk writes the surrender demand letter at the document desk"]
  N_E020_1["E020.1<br/>The archer binds the letter to an arrow at the document desk"]
  N_E021_1["E021.1<br/>The archer draws the arrow"]
  N_E022_1["E022.1<br/>Letter archer actually reaches parley_field"]
  N_E023_1["E023.1<br/>The archer shoots the letter along the public firing field to the wall top"]
  N_E024_1["E024.1<br/>Confirm the wall top actually received the surrender arrow letter"]
  N_E025_1["E025.1<br/>The frontline flag bearer raises the truce flag"]
  N_E026_1["E026.1<br/>The spy reports the grain intelligence passed by the inside contact at the scout post"]
  N_E027_1["E027.1<br/>Remnant-city defender general actually reaches wall_parapet"]
  N_E028_1["E028.1<br/>The defender general hoists the refusal flag on the wall top"]
  N_E029_1["E029.1<br/>Register the defender general's refusal"]
  N_E030_1["E030.1<br/>The flag bearer lowers the original truce flag"]
  N_E031_1["E031.1<br/>The commander sets the north gate and water gate two-pronged deployment"]
  N_E032_1["E032.1<br/>The inside contact and the outside spy agree on a signal code"]
  N_E033_1["E033.1<br/>The ladder workshop begins making ladders"]
  N_E033_2["E033.2<br/>No. 1 ladder set of two actually completed"]
  N_E034_1["E034.1<br/>No. 2 ladder set of two actually completed"]
  N_E035_1["E035.1<br/>No. 3 ladder set of two actually completed"]
  N_E036_1["E036.1<br/>The ram workshop begins making rams"]
  N_E036_2["E036.2<br/>The two rams actually completed"]
  N_E037_1["E037.1<br/>The clerk verifies finished goods and registers six ladders and two rams"]
  N_E038_1["E038.1<br/>The porter squad loads the trebuchet"]
  N_E039_1["E039.1<br/>Trebuchet porter crew actually reaches trebuchet_position"]
  N_E040_1["E040.1<br/>The trebuchet is set down at the same place"]
  N_E041_1["E041.1<br/>The trebuchet is positioned on site"]
  N_E042_1["E042.1<br/>The baggage crew loads bridge material at the timber yard"]
  N_E042_2["E042.2<br/>Unload bridge material at the outer-moat outside material-prep position"]
  N_E043_1["E043.1<br/>Moat-bridge baggage crew actually reaches moat_outer"]
  N_E044_1["E044.1<br/>Register the outer moat material being complete"]
  N_E045_1["E045.1<br/>The clerk issues the envoy tally at the document desk"]
  N_E046_1["E046.1<br/>The envoy receives and wears the original tally at the document desk"]
  N_E047_1["E047.1<br/>Register this tally-wearing envoy"]
  N_E001_1 --> N_E001_2
  N_E001_2 --> N_E002_1
  N_E002_1 --> N_E007_1
  N_E003_1 --> N_E003_2
  N_E003_2 --> N_E004_1
  N_E004_1 --> N_E007_1
  N_E005_1 --> N_E005_2
  N_E005_2 --> N_E006_1
  N_E005_2 --> N_E008_1
  N_E005_2 --> N_E011_1
  N_E005_2 --> N_E019_1
  N_E006_1 --> N_E007_1
  N_E008_1 --> N_E009_1
  N_E009_1 --> N_E010_1
  N_E010_1 --> N_E012_1
  N_E011_1 --> N_E012_1
  N_E012_1 --> N_E013_1
  N_E013_1 --> N_E014_1
  N_E014_1 --> N_E015_1
  N_E015_1 --> N_E016_1
  N_E015_1 --> N_E017_1
  N_E016_1 --> N_E018_1
  N_E017_1 --> N_E018_1
  N_E019_1 --> N_E020_1
  N_E020_1 --> N_E021_1
  N_E021_1 --> N_E022_1
  N_E022_1 --> N_E023_1
  N_E023_1 --> N_E024_1
  N_E024_1 --> N_E025_1
  N_E024_1 --> N_E027_1
  N_E024_1 --> N_E045_1
  N_E025_1 --> N_E026_1
  N_E026_1 --> N_E030_1
  N_E026_1 --> N_E031_1
  N_E026_1 --> N_E032_1
  N_E027_1 --> N_E028_1
  N_E028_1 --> N_E029_1
  N_E029_1 --> N_E030_1
  N_E029_1 --> N_E031_1
  N_E030_1 --> N_E031_1
  N_E031_1 --> N_E033_1
  N_E031_1 --> N_E036_1
  N_E031_1 --> N_E038_1
  N_E031_1 --> N_E042_1
  N_E033_1 --> N_E033_2
  N_E033_1 --> N_E034_1
  N_E033_1 --> N_E035_1
  N_E033_2 --> N_E037_1
  N_E034_1 --> N_E037_1
  N_E035_1 --> N_E037_1
  N_E036_1 --> N_E036_2
  N_E036_2 --> N_E037_1
  N_E038_1 --> N_E039_1
  N_E039_1 --> N_E040_1
  N_E040_1 --> N_E041_1
  N_E042_1 --> N_E042_2
  N_E042_1 --> N_E043_1
  N_E042_2 --> N_E044_1
  N_E043_1 --> N_E042_2
  N_E045_1 --> N_E046_1
  N_E046_1 --> N_E047_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC001` | `starts_together` | `E016.1` | `E016.1` | `E017.1` | `E017.1` |
| `CC002` | `starts_together` | `E033.1` | `E033.2` | `E036.1` | `E036.2` |
| `CC003` | `overlaps` | `E033.1` | `E033.2` | `E036.1` | `E036.2` |

## Asset and Presentation Breakdown

Logic records without a holder are not placed on the map; physical documents and markers are located by their real holder.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A002` | east_builder | East Camp Construction Crew | Assets/objects/Li/artisan.json |
| `A003` | person | Personnel and Independent Dedicated Crews | Assets/objects/Li/guard.json |
| `A004` | east_site | East Camp | Assets/objects/Li/tent.json |
| `A005` | site | Fixed Camp Sites and City-Defense Facilities | Assets/objects/Li/marker.json |
| `A007` | clerk | Central Army Clerk | Assets/objects/Li/investigator.json |
| `A008` | camp_book | Three-Camp Construction Ledger | Assets/objects/Li/document.json |
| `A009` | record | Non-Physical Ledger Record | Assets/objects/Li/document.json |
| `A010` | west_builder | West Camp Construction Crew | Assets/objects/Li/artisan.json |
| `A011` | west_site | West Camp | Assets/objects/Li/tent.json |
| `A012` | main_builder | Central Camp Construction Crew | Assets/objects/Li/artisan.json |
| `A013` | main_site | Central Army Main Camp | Assets/objects/Li/tent.json |
| `A014` | muster_book | Troop Roster | Assets/objects/Li/document.json |
| `A017` | curfew | Main Camp Gate | Assets/objects/Li/gate.json |
| `A018` | staff_book | Deployment War Record | Assets/objects/Li/document.json |
| `A019` | medic | Camp Medic and Rescue Squad | Assets/objects/Li/medic.json |
| `A020` | infirmary_site | Wounded Camp Facility | Assets/objects/Li/tent.json |
| `A021` | medical_book | Casualty Intake Ledger | Assets/objects/Li/document.json |
| `A023` | quartermaster | Camp Granary Clerk and Porter Squad | Assets/objects/Li/artisan.json |
| `A024` | incoming_grain | Camp Grain Incoming Shipment | Assets/objects/Li/supply_sack.json |
| `A025` | stock | Actual Grain or Arrow Stock | Assets/objects/Li/supply_sack.json |
| `A027` | camp_grain | Camp Granary Grain | Assets/objects/Li/supply_sack.json |
| `A028` | camp_grain_book | Camp Granary Grain Ledger | Assets/objects/Li/document.json |
| `A030` | letter | Surrender Demand Letter | Assets/objects/Li/document.json |
| `A031` | document | Physical Document | Assets/objects/Li/document.json |
| `A032` | cargo | Material or Physical Token | Assets/objects/Li/marker.json |
| `A033` | force | Whole Independent Army | Assets/objects/Li/guard.json |
| `A034` | gear | Movable Siege Equipment | Assets/objects/Li/marker.json |
| `A035` | fleet | Eight-Boat Formation with Fixed Crews | Assets/objects/Li/cargo_boat.json |
| `A036` | archer | Letter Archer | Assets/objects/Li/guard.json |
| `A037` | arrow | Letter Arrow | Assets/objects/Li/marker.json |
| `A039` | delivery_book | Delivery Record | Assets/objects/Li/document.json |
| `A040` | defender | Wall-Top Defense Squad | Assets/objects/Li/guard.json |
| `A042` | flagbearer | Truce Flag Bearer | Assets/objects/Li/guard.json |
| `A043` | truce_flag | Truce Flag | Assets/objects/Li/marker.json |
| `A044` | spy | Outside Spy | Assets/objects/Li/traveler.json |
| `A045` | intel_book | Grain Intelligence Ledger | Assets/objects/Li/document.json |
| `A046` | inside_contact | Inside Contact | Assets/objects/Li/civilian.json |
| `A047` | city_grain | City Granary Grain | Assets/objects/Li/supply_sack.json |
| `A048` | general | Remnant-City Defender General | Assets/objects/Li/guard.json |
| `A049` | refusal_flag | Wall-Top Refusal Flag | Assets/objects/Li/marker.json |
| `A050` | refusal_book | Refusal Record | Assets/objects/Li/document.json |
| `A051` | commander | Rebel-Suppression Commander | Assets/objects/Li/guard.json |
| `A052` | code_book | Inside Contact Code Ledger | Assets/objects/Li/document.json |
| `A053` | ladder_crew | Ladder-Making Crew | Assets/objects/Li/artisan.json |
| `A054` | ladder1 | No. 1 Siege-Ladder Set (two) | Assets/objects/Li/marker.json |
| `A055` | ladder2 | No. 2 Siege-Ladder Set (two) | Assets/objects/Li/marker.json |
| `A056` | ladder3 | No. 3 Siege-Ladder Set (two) | Assets/objects/Li/marker.json |
| `A057` | ram_crew | Ram-Making Crew | Assets/objects/Li/artisan.json |
| `A058` | rams | Ram Set (two) | Assets/objects/Li/marker.json |
| `A059` | gear_book | Equipment Finished-Goods Ledger | Assets/objects/Li/document.json |
| `A060` | treb_crew | Trebuchet Porter Crew | Assets/objects/Li/artisan.json |
| `A061` | trebuchet | Trebuchet | Assets/objects/Li/marker.json |
| `A063` | timber_crew | Moat-Bridge Baggage Crew | Assets/objects/Li/artisan.json |
| `A064` | bridge_timber | Moat-Bridge Timber and Plank Batch | Assets/objects/Li/crate.json |
| `A065` | timber_book | Bridge-Material Handover Ledger | Assets/objects/Li/document.json |
| `A066` | envoy_tally | Envoy Tally | Assets/objects/Li/document.json |
| `A067` | envoy | Tally-Bearing Envoy | Assets/objects/Li/guard.json |
| `A068` | envoy_book | Envoy Tally Ledger | Assets/objects/Li/document.json |
