# Round 5 Details

## Round Input

> # Round 5: Artisan Promotion
>
> With all coursework finished, the guild holds the final promotion review. The apprentice returns to the Judging Desk, draws the final-review badge on the strength of the Artisan Register, takes the mist-flame-thunder seal out of the advanced roll's seal box and the sealed purified rune out of the seal cabinet beside the desk, displays the seal at the east position of the Judging Desk and the rune at the west position, and states their coursework in the course roster.
>
> Deputy Examiner A and Deputy Examiner B are already waiting at the Judging Desk; A inspects the seal and B inspects the rune, the two inspections starting at the same moment; only when both inspections are finished does the chief examiner begin deliberation. After deliberation passes, the chief examiner seals the final-review verdict, promotes the apprentice into the official rune-artisan register and adds the name to the roll. The examiner of the earlier rounds is the chief examiner of this round.
>
> The apprentice then returns the badge, which the chief examiner voids. The rune stones, rune crystals and thunder stones drawn in the three assignments are all used up, with no new rune material left over from nothing; the apprentice returns the three empty material containers carried on their person to the Advanced Vault, then returns to the Judging Desk, puts the seal and the purified rune back into their original box and cabinet respectively, clears the display positions and resets the Judging Desk, and the story ends. No new synthesis occurs in this round; the earlier seal and rune serve only for display inspection and archiving, and their origin is not changed.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** the apprentice is in the Seal Room and the chief examiner is at the Judging Desk; the seal and the purified rune are in their original box and cabinet respectively, and all three quota-stock objects have amount=0 while still held by the apprentice. What is returned is the same container, and no leftover material is created. The two deputy examiners are two independent characters, and their start and finish write their own review_phase; the chief examiner cannot stand in for both.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E119` | The apprentice returns to the Judging Desk | `E119.1` | `E119.1` → `E119.1` |
| `E120` | The chief examiner issues the final-review badge to the apprentice | `E120.1` | `E120.1` → `E120.1` |
| `E121` | The apprentice takes the seal from the advanced roll's seal box | `E121.1` → `E121.2` | `E121.1` → `E121.2` |
| `E122` | The apprentice displays the seal at the desk's east position | `E122.1` → `E122.2` | `E122.1` → `E122.2` |
| `E123` | The apprentice positions the seal at the desk's east display slot | `E123.1` | `E123.1` → `E123.1` |
| `E124` | Beginning the display occupies the Judging Desk | `E124.1` | `E124.1` → `E124.1` |
| `E125` | The apprentice positions the purified rune at the desk's west display slot | `E125.1` | `E125.1` → `E125.1` |
| `E126` | The apprentice states their coursework in the course roster | `E126.1` | `E126.1` → `E126.1` |
| `E127` | Deputy Examiner A begins inspecting the seal | `E127.1` → `E127.2` | `E127.1` → `E127.2` |
| `E128` | Deputy Examiner B begins inspecting the sealed purified rune | `E128.1` → `E128.2` | `E128.1` → `E128.2` |
| `E129` | The chief examiner begins deliberation | `E129.1` → `E129.2` | `E129.1` → `E129.2` |
| `E130` | The chief examiner seals the final-review verdict | `E130.1` | `E130.1` → `E130.1` |
| `E131` | The chief examiner promotes the apprentice to official rune artisan | `E131.1` → `E131.2` | `E131.1` → `E131.2` |
| `E132` | The apprentice returns the final-review badge to the chief examiner | `E132.1` → `E132.2` | `E132.1` → `E132.2` |
| `E133` | The apprentice carries the three empty material containers to the Advanced Vault | `E133.1` | `E133.1` → `E133.1` |
| `E134` | The apprentice returns the empty rune-stone container | `E134.1` → `E134.2` → `E134.3` | `E134.1` → `E134.3` |
| `E135` | The apprentice returns to the Judging Desk to reset the display | `E135.1` | `E135.1` → `E135.1` |
| `E136` | The apprentice puts the seal back into the advanced roll's seal box | `E136.1` → `E136.2` → `E136.3` → `E136.4` → `E136.5` | `E136.1` → `E136.5` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E119.1` | `instant` | The apprentice returns to the Judging Desk | The apprentice's holder is judging_desk | `CA148`: `E118.1` | Returns to the desk after the previous round's self-check | `A031` + `A012` + `A025` |
| `E120.1` | `instant` | The chief examiner issues the final-review badge to the apprentice | Badge holder transfers to the apprentice, voided stays initially false | `CA149`: `E119.1` + `E028.1` | At the desk and in the Artisan Register | `A111` + `A012` + `A013` + `A120` + `A024` + `A025` + `A028` + `A029` |
| `E121.1` | `instant` | The apprentice takes the seal from the advanced roll's seal box | Seal holder transfers from advanced_roll to the apprentice | `CA150`: `E120.1` + `E080.2` | Takes out the same archived seal | `A030` + `A012` + `A067` + `A075` + `A025` + `A026` + `A029` |
| `E121.2` | `instant` | The apprentice takes the purified rune from the seal cabinet | The same purified rune's holder transfers from seal_cabinet to the apprentice, sealed kept | `CA151`: `E120.1` + `E110.1` | Does not create another purified rune | `A030` + `A012` + `A096` + `A098` + `A025` + `A026` + `A036` |
| `E122.1` | `instant` | The apprentice places the seal on the Judging Desk | Mist-flame-thunder seal holder transfers to judging_desk | `CA152`: `E121.1` | Displayed in the same cell; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A009` + `A012` + `A067` + `A129` + `A025` + `A026` + `A036` |
| `E123.1` | instant | The apprentice positions the seal at the desk's east display slot | Mist-flame-thunder seal slot=east | `CA153`: `E121.1` | Displayed in the same cell; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A112` + `A012` + `A067` + `A129` + `A025` + `A026` + `A036` |
| `E124.1` | instant | Beginning the display occupies the Judging Desk | judging_table.status=occupied | `CA154`: `E121.1` | Displayed in the same cell; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A130` + `A012` + `A067` + `A129` + `A025` + `A026` + `A036` |
| `E122.2` | `instant` | The apprentice places the sealed purified rune on the Judging Desk | The same purified rune's holder transfers to judging_desk, status kept sealed | `CA155`: `E121.2` | Indicates display by slot rather than by changing the sealed state; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A009` + `A012` + `A096` + `A025` + `A026` |
| `E125.1` | instant | The apprentice positions the purified rune at the desk's west display slot | The same purified rune slot=west, status kept sealed | `CA156`: `E121.2` | Indicates display by slot rather than by changing the sealed state; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A112` + `A012` + `A096` + `A025` + `A026` |
| `E126.1` | `instant` | The apprentice states their coursework in the course roster | roster.content records the coursework | `CA157`: `E122.1` + `E123.1` + `E124.1` + `E122.2` + `E125.1` | States their coursework after both objects are displayed | `A113` + `A012` + `A121` + `A025` + `A029` |
| `E127.1` | `start` | Deputy Examiner A begins inspecting the seal | deputy_a.review_phase=checking | `CA158`: `E126.1` | A was already at the desk and the seal is at the east position | `A114` + `A131` + `A067` + `A025` + `A026` |
| `E127.2` | `end` | Deputy Examiner A finishes inspecting the seal | deputy_a.review_phase=done | `CA159`: `E127.1` | Start and finish are in different Steps | `A125` + `A131` + `A067` + `A025` + `A026` |
| `E128.1` | `start` | Deputy Examiner B begins inspecting the sealed purified rune | deputy_b.review_phase=checking | `CA160`: `E126.1` | B was already at the desk and the rune is at the west position | `A114` + `A132` + `A096` + `A025` + `A026` |
| `E128.2` | `end` | Deputy Examiner B finishes inspecting the sealed purified rune | deputy_b.review_phase=done | `CA161`: `E128.1` | An independent end time | `A125` + `A132` + `A096` + `A025` + `A026` |
| `E129.1` | `start` | The chief examiner begins deliberation | verdict.decision=deliberating | `CA162`: `E127.2` + `E128.2` + `E108.1` | Both inspections have ended and the chief examiner is at the desk | `A115` + `A013` + `A122` + `A025` + `A029` |
| `E129.2` | `end` | The chief examiner's deliberation passes | verdict.decision=passed | `CA163`: `E129.1` | Deliberation has a completion phase | `A126` + `A013` + `A122` + `A025` + `A029` |
| `E130.1` | `instant` | The chief examiner seals the final-review verdict | verdict.sealed=true, decision kept at passed | `CA164`: `E129.2` | Seals after deliberation passes | `A116` + `A013` + `A122` + `A025` + `A029` |
| `E131.1` | `instant` | The chief examiner promotes the apprentice to official rune artisan | apprentice.rank=official | `CA165`: `E130.1` | An actual qualification change | `A117` + `A013` + `A012` + `A025` |
| `E131.2` | `instant` | The chief examiner adds the name to the official artisan register | official_roll.content contains the apprentice and the final-review basis | `CA166`: `E131.1` | Enters the roll after the qualification change | `A127` + `A013` + `A012` + `A123` + `A025` + `A029` |
| `E132.1` | `instant` | The apprentice returns the final-review badge to the chief examiner | badge holder transfers to examiner | `CA167`: `E131.2` | Returns it after promotion | `A118` + `A012` + `A013` + `A120` + `A025` + `A028` |
| `E132.2` | `instant` | The chief examiner voids the received badge | badge.voided=true | `CA168`: `E132.1` | Return and voiding are separate | `A128` + `A013` + `A120` + `A025` + `A028` |
| `E133.1` | `instant` | The apprentice carries the three empty material containers to the Advanced Vault | The apprentice's holder is advanced_vault, each container's amount still 0 | `CA169`: `E132.2` | Returns the material containers after voiding | `A031` + `A012` + `A015` + `A045` + `A065` + `A025` + `A027` + `A050` |
| `E134.1` | `instant` | The apprentice returns the empty rune-stone container | stone_stock holder transfers to advanced_vault, amount=0 | `CA170`: `E133.1` | Returns it after reaching the vault | `A124` + `A012` + `A015` + `A025` + `A027` |
| `E134.2` | `instant` | The apprentice returns the empty rune-crystal container | crystal_stock holder transfers to advanced_vault, amount=0 | `CA171`: `E133.1` | Does not fabricate leftover material | `A124` + `A012` + `A045` + `A025` + `A050` |
| `E134.3` | `instant` | The apprentice returns the empty thunder-stone container | thunder_stone_stock holder transfers to advanced_vault, amount=0 | `CA172`: `E133.1` | Does not fabricate leftover material | `A124` + `A012` + `A065` + `A025` + `A050` |
| `E135.1` | `instant` | The apprentice returns to the Judging Desk to reset the display | The apprentice's holder is judging_desk | `CA173`: `E134.1` + `E134.2` + `E134.3` | Returns after the three containers are returned | `A031` + `A012` + `A025` |
| `E136.1` | `instant` | The apprentice puts the seal back into the advanced roll's seal box | Seal holder transfers to advanced_roll | `CA174`: `E135.1` + `E129.2` | Returns it after the review is complete | `A076` + `A012` + `A067` + `A075` + `A025` + `A026` + `A029` |
| `E136.2` | `instant` | The apprentice clears the seal's display-slot mark | Seal slot=none | `CA175`: `E136.1` | Clears the display slot only after the object is back in the box | `A133` + `A012` + `A067` + `A025` + `A026` |
| `E136.3` | `instant` | The apprentice puts the sealed purified rune back into the seal cabinet | Purified rune holder transfers to seal_cabinet, status still sealed | `CA176`: `E135.1` + `E129.2` | Returns the same sealed entity to the cabinet | `A076` + `A012` + `A096` + `A098` + `A025` + `A026` + `A036` |
| `E136.4` | `instant` | The apprentice clears the purified rune's display-slot mark | Purified rune slot=none | `CA177`: `E136.3` | Clears the display slot only after the object is back in the cabinet | `A133` + `A012` + `A096` + `A025` + `A026` |
| `E136.5` | `instant` | The apprentice resets the Judging Desk | judging_table.status=ready, both objects off the desk and slots cleared | `CA178`: `E136.2` + `E136.4` | Resets after actually clearing the table, not merely writing a record | `A119` + `A012` + `A129` + `A025` + `A036` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A111` | logic | Issue the final-review badge: writes only the holder | `E120.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A112` | logic | Display one object: writes only the object's display slot | `E123.1`, `E125.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A113` | logic | Coursework statement: writes only the roster content | `E126.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A114` | logic | One deputy examiner begins the check: writes only review_phase=checking | `E127.1`, `E128.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A115` | logic | Deliberation starts: writes only decision=deliberating | `E129.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A116` | logic | Final sealing: writes only sealed=true | `E130.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A117` | logic | Apprentice promotion: writes only the person's rank=official | `E131.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A118` | logic | Return the badge: writes only the holder | `E132.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A119` | logic | Empty-table reset: writes only the table's status=ready | `E136.5` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A120` | item | Final-Review Badge | `E120.1`, `E132.1`, `E132.2` | Round preset | Round preset | Agent constructs Item |
| `A121` | item | Judging Desk course roster | `E126.1` | Round preset | Round preset | Agent constructs Item |
| `A122` | item | Final Verdict Record | `E129.1`, `E129.2`, `E130.1` | Round preset | Round preset | Agent constructs Item |
| `A123` | item | official rune-artisan register | `E131.2` | Round preset | Round preset | Agent constructs Item |
| `A124` | logic | Return one empty material container: only transfers the holder to the cell | `E134.1`, `E134.2`, `E134.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A125` | logic | One deputy examiner finishes the check: writes only review_phase=done | `E127.2`, `E128.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A126` | logic | Deliberation ends: writes only decision=passed | `E129.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A127` | logic | Official register entry: writes only the register content | `E131.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A128` | logic | Void the badge: writes only voided=true | `E132.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A129` | item | Judging Desk table body with display slots | `E122.1`, `E123.1`, `E124.1`, `E136.5` | Round preset | Round preset | Agent constructs Item |
| `A130` | logic | Begin the display: writes only the table's status=occupied | `E124.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A131` | item | Deputy Examiner A | `E127.1`, `E127.2` | Round preset | Round preset | Agent constructs Item |
| `A132` | item | Deputy Examiner B | `E128.1`, `E128.2` | Round preset | Round preset | Agent constructs Item |
| `A133` | logic | Clear one object's display slot: writes only slot=none | `E136.2`, `E136.4` | Round preset | Agent constructs Logic | Agent constructs Logic |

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
| `P010` | forbidden_event | any of the three formation patterns is uncarved, any of the three runes does not occupy its corresponding corner under the correct identity, the core is uncalibrated, or either arm is untuned | close or start the formation altar; chain-synthesize while patterns or materials are incomplete or the circuit is not running; this condition only restricts operations and does not invalidate an existing synthesized product because the altar is dismantled after the lesson | round_start → round_end |
| `P011` | forbidden_state | the thunder-stone stock exists | the thunder-stone amount changes other than by 1→0 when carving the single thunder rune, or the thunder rune is finished while the thunder stone is unconsumed; drawing only transfers the holder, and dismantling the altar does not return consumables | round_start → round_end |
| `P012` | forbidden_event | the contaminated rune-blank entity exists; its identity is tracked through purification and sealing | feed the contaminated source entity into any rune synthesis; display, purification and sealing are not rune synthesis, and no new Item may impersonate it at any stage | round_start → round_end |
| `P013` | forbidden_event | read the actual phase each time the barrier is closed, water is poured, the rune is sealed, it is handed in at the desk, put into the cabinet, or the barrier is lowered | close the barrier while both pillars are not up; pour while the barrier is not closed, the water is not ready or the rune is not in the room; seal while the rune is not yet purified; hand in at the desk while it is not sealed or the two re-checks are unfinished; put it into the cabinet before the seal is verified; lower the barrier while purification is unfinished or the rune is not sealed and archived. Normal dismantling after purification and sealing are complete does not retroactively invalidate a qualified purified rune, nor prevent its certified display in the next round | round_start → round_end |
| `P014` | forbidden_state | the purification water exists | the purification-water amount changes other than by 1→0 at the single pouring event, or usable pure water remains after pouring; preparation only changes washed, does not add water, and purification does not create a second rune | round_start → round_end |
| `P015` | forbidden_event | always this round | any new rune carving, rune synthesis, or rewriting of the element origin of the existing seal/purified rune; legal display, inspection, archiving and empty-container return are exempt | round_start → round_end |
| `P016` | forbidden_event | before every final-review-stage operation | begin/finish an inspection while the deputy examiner is not at the Judging Desk or the corresponding object is not in the correct display position; finish without each having started; begin deliberation while either inspection is unfinished; seal/promote before deliberation passes; void the badge before it is returned to the chief examiner; reset the table body while the two objects are still on the tabletop or the display slots are uncleared | round_start → round_end |

**Neutral boundary:** the two inspections start together but need not end together; the chief examiner does not stand in for the two deputies, and the displayed objects are not carried away during inspection.

## Event Timing Diagram

```mermaid
flowchart LR
  N_E028_1["E028.1<br/>existing event"]
  N_E080_2["E080.2<br/>existing event"]
  N_E108_1["E108.1<br/>existing event"]
  N_E110_1["E110.1<br/>existing event"]
  N_E118_1["E118.1<br/>existing event"]
  N_E119_1["E119.1<br/>The apprentice returns to the Judging Desk"]
  N_E120_1["E120.1<br/>The chief examiner issues the final-review badge to the apprentice"]
  N_E121_1["E121.1<br/>The apprentice takes the seal from the advanced roll's seal box"]
  N_E121_2["E121.2<br/>The apprentice takes the purified rune from the seal cabinet"]
  N_E122_1["E122.1<br/>The apprentice places the seal on the Judging Desk"]
  N_E122_2["E122.2<br/>The apprentice places the sealed purified rune on the Judging Desk"]
  N_E123_1["E123.1<br/>The apprentice positions the seal at the desk's east display slot"]
  N_E124_1["E124.1<br/>Beginning the display occupies the Judging Desk"]
  N_E125_1["E125.1<br/>The apprentice positions the purified rune at the desk's west display slot"]
  N_E126_1["E126.1<br/>The apprentice states their coursework in the course roster"]
  N_E127_1["E127.1<br/>Deputy Examiner A begins inspecting the seal"]
  N_E127_2["E127.2<br/>Deputy Examiner A finishes inspecting the seal"]
  N_E128_1["E128.1<br/>Deputy Examiner B begins inspecting the sealed purified rune"]
  N_E128_2["E128.2<br/>Deputy Examiner B finishes inspecting the sealed purified rune"]
  N_E129_1["E129.1<br/>The chief examiner begins deliberation"]
  N_E129_2["E129.2<br/>The chief examiner's deliberation passes"]
  N_E130_1["E130.1<br/>The chief examiner seals the final-review verdict"]
  N_E131_1["E131.1<br/>The chief examiner promotes the apprentice to official rune artisan"]
  N_E131_2["E131.2<br/>The chief examiner adds the name to the official artisan register"]
  N_E132_1["E132.1<br/>The apprentice returns the final-review badge to the chief examiner"]
  N_E132_2["E132.2<br/>The chief examiner voids the received badge"]
  N_E133_1["E133.1<br/>The apprentice carries the three empty material containers to the Advanced Vault"]
  N_E134_1["E134.1<br/>The apprentice returns the empty rune-stone container"]
  N_E134_2["E134.2<br/>The apprentice returns the empty rune-crystal container"]
  N_E134_3["E134.3<br/>The apprentice returns the empty thunder-stone container"]
  N_E135_1["E135.1<br/>The apprentice returns to the Judging Desk to reset the display"]
  N_E136_1["E136.1<br/>The apprentice puts the seal back into the advanced roll's seal box"]
  N_E136_2["E136.2<br/>The apprentice clears the seal's display-slot mark"]
  N_E136_3["E136.3<br/>The apprentice puts the sealed purified rune back into the seal cabinet"]
  N_E136_4["E136.4<br/>The apprentice clears the purified rune's display-slot mark"]
  N_E136_5["E136.5<br/>The apprentice resets the Judging Desk"]
  N_E028_1 --> N_E120_1
  N_E080_2 --> N_E121_1
  N_E108_1 --> N_E129_1
  N_E110_1 --> N_E121_2
  N_E118_1 --> N_E119_1
  N_E119_1 --> N_E120_1
  N_E120_1 --> N_E121_1
  N_E120_1 --> N_E121_2
  N_E121_1 --> N_E121_2
  N_E121_1 --> N_E122_1
  N_E121_1 --> N_E123_1
  N_E121_1 --> N_E124_1
  N_E121_2 --> N_E122_2
  N_E121_2 --> N_E125_1
  N_E122_1 --> N_E122_2
  N_E122_1 --> N_E126_1
  N_E122_2 --> N_E126_1
  N_E123_1 --> N_E126_1
  N_E124_1 --> N_E126_1
  N_E125_1 --> N_E126_1
  N_E126_1 --> N_E127_1
  N_E126_1 --> N_E128_1
  N_E127_1 --> N_E127_2
  N_E127_2 --> N_E129_1
  N_E128_1 --> N_E128_2
  N_E128_2 --> N_E129_1
  N_E129_1 --> N_E129_2
  N_E129_2 --> N_E130_1
  N_E129_2 --> N_E136_1
  N_E129_2 --> N_E136_3
  N_E130_1 --> N_E131_1
  N_E131_1 --> N_E131_2
  N_E131_2 --> N_E132_1
  N_E132_1 --> N_E132_2
  N_E132_2 --> N_E133_1
  N_E133_1 --> N_E134_1
  N_E133_1 --> N_E134_2
  N_E133_1 --> N_E134_3
  N_E134_1 --> N_E134_2
  N_E134_1 --> N_E135_1
  N_E134_2 --> N_E134_3
  N_E134_2 --> N_E135_1
  N_E134_3 --> N_E135_1
  N_E135_1 --> N_E136_1
  N_E135_1 --> N_E136_3
  N_E136_1 --> N_E136_2
  N_E136_2 --> N_E136_3
  N_E136_2 --> N_E136_5
  N_E136_3 --> N_E136_4
  N_E136_4 --> N_E136_5
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC024` | `starts_together` | `E127.1` | `E127.2` | `E128.1` | `E128.2` |
| `CC025` | starts_together | `E122.1` | `E122.1` | `E123.1` | `E123.1` |
| `CC026` | starts_together | `E122.1` | `E122.1` | `E124.1` | `E124.1` |
| `CC027` | starts_together | `E122.2` | `E122.2` | `E125.1` | `E125.1` |

## Assets and Presentation Breakdown

Each deputy examiner binds their own character, and inspection start/finish and the seal/rune's actual display position are not inferred from record text; the seal and rune's origin is unchanged.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A120` | review_badge | Final-Review Badge | Assets/objects/Li/document.json |
| `A121` | course_roster | Course Roster | Assets/objects/Li/document.json |
| `A122` | verdict_record | Final Verdict Record | Assets/objects/Li/document.json |
| `A123` | official_roll | Official Artisan Register | Assets/objects/Li/document.json |
| `A129` | judging_table | Judging Desk Table Body | Assets/objects/Li/marker.json |
| `A131` | deputy_a | Deputy Examiner A | Assets/objects/Li/cultivator.json |
| `A132` | deputy_b | Deputy Examiner B | Assets/objects/Li/cultivator.json |
