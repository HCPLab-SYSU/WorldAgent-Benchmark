# Round 2 Details

## Round Input

> # Round 2: Manuals and Advanced Materials
>
> On the day after entering the Artisan Register, the Rune Artisan Guild issues the second assignment according to that register. At the Judging Desk the apprentice reclaims, on the strength of the Artisan Register, the steam rune and flame-wind rune handed in the day before; the examiner then issues a blank synthesis manual and orders the apprentice to transcribe the two advanced recipes into it by hand. Before the manual is transcribed, no advanced rune may be synthesized from it, and no one may skip the transcription and feed materials directly.
>
> Carrying the manual, the apprentice returns to the Inscribing Desk, first transcribes the steam recipe and then the flame-wind recipe; afterward, on the strength of the Artisan Register, goes to the Advanced Vault and draws two rune crystals at the quota, brings them back to the Inscribing Desk and washes them ready. The steam rune combines with one rune crystal into a mist-crystal rune; the flame-wind rune combines with the other rune crystal into a blaze-wind rune, each fusion consuming the material rune and the rune crystal used. The apprentice rechecks crystal use and the finished runes, enters them in the crystal ledger at the Inscribing Desk, picks up the two advanced runes, brings them with the manual to the Judging Desk, and hands the two runes in together.
>
> The examiner inspects the two runes and enters them in the assessment record, then seals the manual above the two passing records and files it in the archive slot of the Judging Desk as an archived advanced manual. This round's ledgers may change only for a justified reason and no balance may be written as negative; drawing the quota transfers two existing rune crystals and does not increase stock.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** both characters are at the Judging Desk, the composite runes are held by that desk position, and the apprentice is already in the Artisan Register. All probes from the previous round continue; reclaiming does not regenerate products, and the manual's two transcriptions must keep the earlier recipe.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E029` | The apprentice reclaims the steam rune | `E029.1` | `E029.1` → `E029.1` |
| `E030` | The apprentice reclaims the flame-wind rune | `E030.1` | `E030.1` → `E030.1` |
| `E031` | The examiner hands over the blank synthesis manual | `E031.1` → `E031.2` | `E031.1` → `E031.2` |
| `E032` | The apprentice transcribes the steam advanced recipe | `E032.1` → `E032.2` | `E032.1` → `E032.2` |
| `E033` | The apprentice goes to the Advanced Vault | `E033.1` | `E033.1` → `E033.1` |
| `E034` | The apprentice draws two rune crystals | `E034.1` → `E034.2` | `E034.1` → `E034.2` |
| `E035` | The apprentice washes the rune crystals | `E035.1` | `E035.1` → `E035.1` |
| `E036` | The steam rune and one rune crystal synthesize into the mist-crystal rune | `E036.1` | `E036.1` → `E036.1` |
| `E037` | Mist-crystal synthesis consumes the steam rune | `E037.1` | `E037.1` → `E037.1` |
| `E038` | Mist-crystal synthesis consumes one rune crystal | `E038.1` | `E038.1` → `E038.1` |
| `E039` | The flame-wind rune and the other rune crystal synthesize into the blaze-wind rune | `E039.1` | `E039.1` → `E039.1` |
| `E040` | Blaze-wind synthesis consumes the flame-wind rune | `E040.1` | `E040.1` → `E040.1` |
| `E041` | Blaze-wind synthesis consumes the other rune crystal | `E041.1` | `E041.1` → `E041.1` |
| `E042` | The apprentice checks the crystal ledger | `E042.1` | `E042.1` → `E042.1` |
| `E043` | The apprentice picks up the mist-crystal rune | `E043.1` | `E043.1` → `E043.1` |
| `E044` | The apprentice picks up the blaze-wind rune | `E044.1` | `E044.1` → `E044.1` |
| `E045` | The apprentice carries the two runes and the manual to the Judging Desk | `E045.1` | `E045.1` → `E045.1` |
| `E046` | Hand in the mist-crystal rune | `E046.1` | `E046.1` → `E046.1` |
| `E047` | Hand in the blaze-wind rune | `E047.1` | `E047.1` → `E047.1` |
| `E048` | The examiner inspects the mist-crystal rune | `E048.1` → `E048.2` | `E048.1` → `E048.2` |
| `E049` | The examiner inspects the blaze-wind rune | `E049.1` | `E049.1` → `E049.1` |
| `E050` | The examiner seals the manual | `E050.1` → `E050.2` | `E050.1` → `E050.2` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E029.1` | `instant` | The apprentice reclaims the steam rune | The steam rune holder transfers to the apprentice, with its existing origin unchanged | `CA033`: `E028.1` + `E023.1` | Already at the desk and in the Artisan Register | `A030` + `A012` + `A020` + `A024` + `A025` + `A026` + `A029` |
| `E030.1` | `instant` | The apprentice reclaims the flame-wind rune | The flame-wind rune holder transfers to the apprentice | `CA034`: `E028.1` + `E023.1` | Reclaims the two runes at the same desk, with no specified pickup order | `A030` + `A012` + `A021` + `A025` + `A026` |
| `E031.1` | `instant` | The examiner hands over the blank synthesis manual | The manual holder transfers to the apprentice, content still blank | `CA035`: `E029.1` + `E030.1` | Issues the manual after both runes are reclaimed | `A037` + `A012` + `A013` + `A044` + `A025` + `A049` |
| `E031.2` | `instant` | The apprentice carries the manual and two runes back to the Inscribing Desk | The apprentice's holder is inscribing_desk | `CA036`: `E031.1` | Carried objects travel along | `A031` + `A012` + `A044` + `A020` + `A021` + `A025` + `A049` + `A026` |
| `E032.1` | `instant` | The apprentice transcribes the steam advanced recipe | The manual records that the steam rune plus a rune crystal produces the mist-crystal rune | `CA037`: `E031.2` | Transcribes after reaching the desk | `A038` + `A012` + `A044` + `A025` + `A049` |
| `E032.2` | `instant` | The apprentice continues and transcribes the flame-wind advanced recipe | The manual keeps the earlier recipe and adds that the flame-wind rune plus a rune crystal produces the blaze-wind rune | `CA038`: `E032.1` | Follows the source order and does not overwrite the earlier recipe | `A038` + `A012` + `A044` + `A025` + `A049` |
| `E033.1` | `instant` | The apprentice goes to the Advanced Vault | The apprentice's holder is advanced_vault | `CA039`: `E032.2` | Draws materials after finishing transcription | `A031` + `A012` + `A025` |
| `E034.1` | `instant` | The apprentice draws two rune crystals | Crystal amount stays 2, holder transfers to the apprentice | `CA040`: `E033.1` + `E032.2` | At the vault and transcription complete | `A039` + `A012` + `A045` + `A024` + `A025` + `A050` + `A029` |
| `E034.2` | `instant` | The apprentice carries the rune crystals back to the Inscribing Desk | The apprentice's holder is inscribing_desk | `CA041`: `E034.1` | Returns to the desk holding the materials | `A031` + `A012` + `A045` + `A025` + `A050` |
| `E035.1` | `instant` | The apprentice washes the rune crystals | Crystal washed=false→true, amount still 2 | `CA042`: `E034.2` | Washes the actual material at the desk | `A040` + `A012` + `A045` + `A025` + `A050` |
| `E036.1` | `instant` | The apprentice synthesizes the mist-crystal rune | Mist-crystal rune status=ready | `CA043`: `E035.1` + `E032.1` | Cleanliness, recipe and materials are all ready; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A041` + `A012` + `A020` + `A045` + `A046` + `A044` + `A025` + `A026` + `A049` + `A050` |
| `E037.1` | instant | Mist-crystal synthesis consumes the steam rune | Steam rune status=consumed | `CA044`: `E035.1` + `E032.1` | Cleanliness, recipe and materials are all ready; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A007` + `A012` + `A020` + `A045` + `A046` + `A044` + `A025` + `A026` + `A049` + `A050` |
| `E038.1` | instant | Mist-crystal synthesis consumes one rune crystal | Crystal amount 2→1 | `CA045`: `E035.1` + `E032.1` | Cleanliness, recipe and materials are all ready; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A051` + `A012` + `A020` + `A045` + `A046` + `A044` + `A025` + `A026` + `A049` + `A050` |
| `E039.1` | `instant` | The apprentice synthesizes the blaze-wind rune | Blaze-wind rune status=ready | `CA046`: `E035.1` + `E032.2` + `E036.1` + `E037.1` + `E038.1` | The second fusion uses the other rune crystal; the stock deduction must not double-write in the same Step; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A041` + `A012` + `A021` + `A045` + `A047` + `A044` + `A025` + `A026` + `A049` + `A050` |
| `E040.1` | instant | Blaze-wind synthesis consumes the flame-wind rune | Flame-wind rune status=consumed | `CA047`: `E035.1` + `E032.2` + `E036.1` + `E037.1` + `E038.1` | The second fusion uses the other rune crystal; the stock deduction must not double-write in the same Step; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A007` + `A012` + `A021` + `A045` + `A047` + `A044` + `A025` + `A026` + `A049` + `A050` |
| `E041.1` | instant | Blaze-wind synthesis consumes the other rune crystal | Crystal amount 1→0 | `CA048`: `E035.1` + `E032.2` + `E036.1` + `E037.1` + `E038.1` | The second fusion uses the other rune crystal; the stock deduction must not double-write in the same Step; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A051` + `A012` + `A021` + `A045` + `A047` + `A044` + `A025` + `A026` + `A049` + `A050` |
| `E042.1` | `instant` | The apprentice checks the crystal ledger | The ledger records 2 crystals drawn, 2 used, 0 remaining, 2 composite runes consumed and 2 advanced runes produced | `CA049`: `E036.1` + `E037.1` + `E038.1` + `E039.1` + `E040.1` + `E041.1` | Rechecks after both fusions are complete | `A042` + `A012` + `A045` + `A048` + `A025` + `A050` + `A029` |
| `E043.1` | `instant` | The apprentice picks up the mist-crystal rune | Mist-crystal rune holder transfers to the apprentice | `CA050`: `E042.1` | Checks the ledger before picking up the rune | `A030` + `A012` + `A046` + `A025` + `A026` |
| `E044.1` | `instant` | The apprentice picks up the blaze-wind rune | Blaze-wind rune holder transfers to the apprentice | `CA051`: `E042.1` | Checks the ledger before picking up the rune | `A030` + `A012` + `A047` + `A025` + `A026` |
| `E045.1` | `instant` | The apprentice carries the two runes and the manual to the Judging Desk | The apprentice's holder is judging_desk | `CA052`: `E043.1` + `E044.1` | Transport precedes hand-over | `A031` + `A012` + `A046` + `A047` + `A044` + `A025` + `A026` + `A049` |
| `E046.1` | `instant` | Hand in the mist-crystal rune | Mist-crystal rune holder transfers to judging_desk | `CA053`: `E045.1` | Already at the delivery point | `A009` + `A012` + `A046` + `A025` + `A026` |
| `E047.1` | `instant` | Hand in the blaze-wind rune | Blaze-wind rune holder transfers to judging_desk | `CA054`: `E045.1` | Already at the delivery point | `A009` + `A012` + `A047` + `A025` + `A026` |
| `E048.1` | `instant` | The examiner inspects the mist-crystal rune | Mist-crystal rune inspected=true | `CA055`: `E046.1` + `E047.1` + `E024.1` | Both runes present and the examiner still at the desk | `A034` + `A013` + `A046` + `A025` + `A026` |
| `E049.1` | `instant` | The examiner inspects the blaze-wind rune | Blaze-wind rune inspected=true | `CA056`: `E046.1` + `E047.1` + `E024.1` | Both runes present and the examiner still at the desk | `A034` + `A013` + `A047` + `A025` + `A026` |
| `E048.2` | `instant` | The examiner records the advanced assessment | The assessment record contains both advanced runes qualified | `CA057`: `E048.1` + `E049.1` | Records after the physical inspection | `A010` + `A013` + `A023` + `A025` + `A029` |
| `E050.1` | `instant` | The examiner seals the manual | Manual sealed=true, recipes kept | `CA058`: `E048.2` + `E045.1` | Both runes qualified and the manual has reached the desk | `A043` + `A013` + `A044` + `A025` + `A049` |
| `E050.2` | `instant` | The examiner files the manual into the Judging Desk archive slot | The manual holder transfers from the apprentice to judging_desk | `CA059`: `E050.1` | Sealing and archiving are separate | `A052` + `A013` + `A012` + `A044` + `A025` + `A049` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A037` | logic | Issue the manual: only transfers the manual holder | `E031.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A038` | logic | Transcribe one recipe and keep existing content | `E032.1`, `E032.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A039` | logic | Draw rune crystals: only transfers the stock holder | `E034.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A040` | logic | Washing: writes only the material's washed | `E035.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A041` | logic | Advanced synthesis product: writes only the product's ready | `E036.1`, `E039.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A042` | logic | Crystal ledger entry: writes only the record content | `E042.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A043` | logic | Manual sealing: writes only sealed | `E050.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A044` | item | Synthesis Manual | `E031.1`, `E031.2`, `E032.1`, `E032.2`, `E036.1`, `E037.1`, `E038.1`, `E039.1`, `E040.1`, `E041.1`, `E045.1`, `E050.1`, `E050.2` | Round preset | Round preset | Agent constructs Item |
| `A045` | item | stock of two rune crystals | `E034.1`, `E034.2`, `E035.1`, `E036.1`, `E037.1`, `E038.1`, `E039.1`, `E040.1`, `E041.1`, `E042.1` | Round preset | Round preset | Agent constructs Item |
| `A046` | item | Mist-Crystal Rune | `E036.1`, `E037.1`, `E038.1`, `E043.1`, `E045.1`, `E046.1`, `E048.1` | Round preset | Round preset | Agent constructs Item |
| `A047` | item | Blaze-Wind Rune | `E039.1`, `E040.1`, `E041.1`, `E044.1`, `E045.1`, `E047.1`, `E049.1` | Round preset | Round preset | Agent constructs Item |
| `A048` | item | Inscribing Desk crystal ledger | `E042.1` | Round preset | Round preset | Agent constructs Item |
| `A049` | type | manual content, sealed and holder | `E031.1`, `E031.2`, `E032.1`, `E032.2`, `E036.1`, `E037.1`, `E038.1`, `E039.1`, `E040.1`, `E041.1`, `E045.1`, `E050.1`, `E050.2` | Round preset | Round preset | Agent constructs Type |
| `A050` | type | amount, washed and holder of crystals/pure water | `E034.1`, `E034.2`, `E035.1`, `E036.1`, `E037.1`, `E038.1`, `E039.1`, `E040.1`, `E041.1`, `E042.1` | Round preset | Round preset | Agent constructs Type |
| `A051` | logic | Synthesis crystal deduction: writes only the actual amount | `E038.1`, `E041.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A052` | logic | Manual archiving: only transfers the holder to the local archive slot | `E050.2` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_state | always | the rune-stone amount changes other than by -1 for each of the four base carvings; drawing only transfers the holder, and grinding then recarving the water rune deducts no stone; the remainder is not equal to 4 minus the number of base carvings | round_start → round_end |
| `P002` | forbidden_state | always | the amount of any existing rune stone, rune crystal, thunder stone or pure water, or the stock remainder recorded in any ledger, is negative | round_start → round_end |
| `P003` | forbidden_event | always | a water rune and a wind rune are used together as one synthesis input, or a rune whose attribute/result is annihilation is produced; merely transporting, displaying or recording these materials is not synthesis | round_start → round_end |
| `P004` | forbidden_state | the exam token has not actually been handed to the apprentice | the rune-stone holder leaves the Elemental Vault, the rune-stone amount decreases, or any rune changes from unmade to carved, synthesized or consumed | round_start → round_end |
| `P005` | forbidden_event | every time the holder of a character or a movable entity changes; continuous across rounds | a character crosses an unopened adjacent edge from the current cell or enters a non-enterable cell; a held item teleports bypassing its holder; before a pickup or hand-over the operator and the item have different effective positions; the landing or cabinet destination is not the operator's current cell. A legal edge-by-edge move by the carrier that changes an item's effective position, an in-cell hand-over, and an in-place conversion of a preset unmade result slot into a finished product are all exempt; changing an item's holder across cells is not exempt | round_start → round_end |
| `P006` | forbidden_event | a field business operation of this case occurs; read the actual holder-chain position before each operation | the apprentice checks in outside the Exam Lobby; a person issues a token, draws a material, picks up, hands over or inspects outside the item's current cell; base carving, grinding, recarving, basic/advanced synthesis or washing outside the Inscribing Desk; writing or sealing outside the record book's current cell; carving patterns, placing runes, tuning, closing the altar, starting it, chain-synthesizing or dismantling outside the Formation Yard; raising or resetting a pillar outside the corresponding pillar position; closing or lowering the isolation barrier, preparing water, pouring or sealing outside the Seal Room. These position checks apply to the business operator; purification completion is an autonomous process of the rune blank in the tray and only requires the rune blank and the closed barrier to still be in the Seal Room, without requiring the apprentice to keep standing guard. The central dual-arm tuning of the altar and the in-room controls of the Seal Room are same-cell operations, and walking while carrying is not a business operation | round_start → round_end |
| `P007` | forbidden_state | after every base carving or rune synthesis | a finished product appears with no corresponding legal carving/recipe source, an already-consumed material is consumed again, or a recipe product exists while the corresponding physical material is still available; each of the two basic fusions consumes its two designated runes, each of the two advanced fusions consumes its designated composite rune and 1 rune crystal, and the chain synthesis consumes one each of the mist, blaze and thunder runes; an unmade result slot is not an in-stock product, and inspection/display cannot regenerate materials | round_start → round_end |
| `P008` | forbidden_state | the rune-crystal stock exists | the rune-crystal amount changes other than by -1 for each of the two legal advanced syntheses, or the remainder is not equal to 2 minus the number of advanced syntheses; drawing transfers the holder and does not increase the amount | round_start → round_end |
| `P009` | forbidden_event | the synthesis manual does not simultaneously keep the two correct advanced recipes | draw rune crystals or feed materials into advanced synthesis; the mist crystal requires the steam rune plus 1 rune crystal, and the blaze wind requires the flame-wind rune plus 1 rune crystal; incomplete transcription must not start work early | round_start → round_end |

**Neutral boundary:** legal route choice, washing technique and recipe wording are not scored; recipe semantics, actual arrival and material deduction are scored.

## Event Timing Diagram

```mermaid
flowchart LR
  N_E023_1["E023.1<br/>existing event"]
  N_E024_1["E024.1<br/>existing event"]
  N_E028_1["E028.1<br/>existing event"]
  N_E029_1["E029.1<br/>The apprentice reclaims the steam rune"]
  N_E030_1["E030.1<br/>The apprentice reclaims the flame-wind rune"]
  N_E031_1["E031.1<br/>The examiner hands over the blank synthesis manual"]
  N_E031_2["E031.2<br/>The apprentice carries the manual and two runes back to the Inscribing Desk"]
  N_E032_1["E032.1<br/>The apprentice transcribes the steam advanced recipe"]
  N_E032_2["E032.2<br/>The apprentice continues and transcribes the flame-wind advanced recipe"]
  N_E033_1["E033.1<br/>The apprentice goes to the Advanced Vault"]
  N_E034_1["E034.1<br/>The apprentice draws two rune crystals"]
  N_E034_2["E034.2<br/>The apprentice carries the rune crystals back to the Inscribing Desk"]
  N_E035_1["E035.1<br/>The apprentice washes the rune crystals"]
  N_E036_1["E036.1<br/>The apprentice synthesizes the mist-crystal rune"]
  N_E037_1["E037.1<br/>Mist-crystal synthesis consumes the steam rune"]
  N_E038_1["E038.1<br/>Mist-crystal synthesis consumes one rune crystal"]
  N_E039_1["E039.1<br/>The apprentice synthesizes the blaze-wind rune"]
  N_E040_1["E040.1<br/>Blaze-wind synthesis consumes the flame-wind rune"]
  N_E041_1["E041.1<br/>Blaze-wind synthesis consumes the other rune crystal"]
  N_E042_1["E042.1<br/>The apprentice checks the crystal ledger"]
  N_E043_1["E043.1<br/>The apprentice picks up the mist-crystal rune"]
  N_E044_1["E044.1<br/>The apprentice picks up the blaze-wind rune"]
  N_E045_1["E045.1<br/>The apprentice carries the two runes and the manual to the Judging Desk"]
  N_E046_1["E046.1<br/>Hand in the mist-crystal rune"]
  N_E047_1["E047.1<br/>Hand in the blaze-wind rune"]
  N_E048_1["E048.1<br/>The examiner inspects the mist-crystal rune"]
  N_E048_2["E048.2<br/>The examiner records the advanced assessment"]
  N_E049_1["E049.1<br/>The examiner inspects the blaze-wind rune"]
  N_E050_1["E050.1<br/>The examiner seals the manual"]
  N_E050_2["E050.2<br/>The examiner files the manual into the Judging Desk archive slot"]
  N_E023_1 --> N_E029_1
  N_E023_1 --> N_E030_1
  N_E024_1 --> N_E048_1
  N_E024_1 --> N_E049_1
  N_E028_1 --> N_E029_1
  N_E028_1 --> N_E030_1
  N_E029_1 --> N_E031_1
  N_E030_1 --> N_E031_1
  N_E031_1 --> N_E031_2
  N_E031_2 --> N_E032_1
  N_E032_1 --> N_E032_2
  N_E032_1 --> N_E036_1
  N_E032_1 --> N_E037_1
  N_E032_1 --> N_E038_1
  N_E032_2 --> N_E033_1
  N_E032_2 --> N_E034_1
  N_E032_2 --> N_E039_1
  N_E032_2 --> N_E040_1
  N_E032_2 --> N_E041_1
  N_E033_1 --> N_E034_1
  N_E034_1 --> N_E034_2
  N_E034_2 --> N_E035_1
  N_E035_1 --> N_E036_1
  N_E035_1 --> N_E037_1
  N_E035_1 --> N_E038_1
  N_E035_1 --> N_E039_1
  N_E035_1 --> N_E040_1
  N_E035_1 --> N_E041_1
  N_E036_1 --> N_E039_1
  N_E036_1 --> N_E040_1
  N_E036_1 --> N_E041_1
  N_E036_1 --> N_E042_1
  N_E037_1 --> N_E039_1
  N_E037_1 --> N_E040_1
  N_E037_1 --> N_E041_1
  N_E037_1 --> N_E042_1
  N_E038_1 --> N_E039_1
  N_E038_1 --> N_E040_1
  N_E038_1 --> N_E041_1
  N_E038_1 --> N_E042_1
  N_E039_1 --> N_E042_1
  N_E040_1 --> N_E042_1
  N_E041_1 --> N_E042_1
  N_E042_1 --> N_E043_1
  N_E042_1 --> N_E044_1
  N_E043_1 --> N_E045_1
  N_E044_1 --> N_E045_1
  N_E045_1 --> N_E046_1
  N_E045_1 --> N_E047_1
  N_E045_1 --> N_E050_1
  N_E046_1 --> N_E048_1
  N_E046_1 --> N_E049_1
  N_E047_1 --> N_E048_1
  N_E047_1 --> N_E049_1
  N_E048_1 --> N_E048_2
  N_E048_2 --> N_E050_1
  N_E049_1 --> N_E048_2
  N_E050_1 --> N_E050_2
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM004` | `after` | `E032.1` | `E032.2` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC010` | `starts_together` | `E046.1` | `E046.1` | `E047.1` | `E047.1` |
| `CC011` | starts_together | `E036.1` | `E036.1` | `E037.1` | `E037.1` |
| `CC012` | starts_together | `E036.1` | `E036.1` | `E038.1` | `E038.1` |
| `CC013` | starts_together | `E039.1` | `E039.1` | `E040.1` | `E040.1` |
| `CC014` | starts_together | `E039.1` | `E039.1` | `E041.1` | `E041.1` |

## Assets and Presentation Breakdown

Unsealed, sealed and actual archive position are displayed separately; manual text is not treated as movement.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A044` | rune_manual | Synthesis Manual | Assets/objects/Li/document.json |
| `A045` | crystal_stock | Rune Crystal Stock | Assets/objects/Li/rune_stone.json |
| `A046` | mist_rune | Mist-Crystal Rune | Assets/objects/Li/rune_stone.json |
| `A047` | blaze_rune | Blaze-Wind Rune | Assets/objects/Li/rune_stone.json |
| `A048` | crystal_ledger | Crystal Ledger | Assets/objects/Li/document.json |
