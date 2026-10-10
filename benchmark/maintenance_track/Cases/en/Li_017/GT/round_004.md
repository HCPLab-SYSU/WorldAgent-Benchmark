# Round 4 Details

## Round Input

> # Round 4: Sealing the Foul Rune
>
> After the seal is entered in the roll and the altar is reset, the apprentice goes to the Advanced Vault for a stocktake and finds in a corner a rune blank contaminated by annihilation. Once the contamination is recognized, the apprentice must immediately take it out of the ordinary materials and carry it along the isolation side corridor into the Seal Room; it must not be used as a material in any synthesis.
>
> Learning of the situation, the examiner brings the isolation protocol to the Seal Room and hands it to the apprentice: first go separately to the east and west pillar positions and raise the two ward pillars, then return to the control point inside the room, and only when both pillars are up close the barrier; then prepare one portion of the room's purification water according to the protocol. Only after the water is ready and the foul rune is already in the room may the apprentice pour this portion of water onto the foul rune and wait for purification to finish. Before the barrier is closed or the foul rune is purified, it may not be sealed or handed in at the desk. Purification leaves the same rune blank and does not create a second one. The apprentice seals the purified rune, registers the sealing process, first re-checks the record, then goes to the vault to check the stock, and afterward takes the sealed purified rune back to the Judging Desk.
>
> The examiner returns to the Judging Desk, verifies the seal as qualified, enters it in the assessment record, stores the physical sealed rune in the seal cabinet beside the desk, and separately archives it in the seal record; the apprentice returns to the Seal Room to dismantle the barrier, then goes to the two pillar positions and resets the pillars respectively, and finally returns inside to self-check and record: this round had no taboo synthesis, and the rune blank was not fed into synthesis before purification. Dismantling the barrier after purification is complete does not invalidate the existing seal.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** the apprentice is in the Formation Yard, the examiner is at the Judging Desk, and the seal is already in the advanced roll's seal box. The contaminated rune blank starts in the vault; the purification water starts as 1 portion but not yet prepared, and preparation only changes washed without adding quantity out of nothing. The foul rune, the purified rune and the sealed purified rune are the same A096 entity; A098 is the actual seal cabinet, not another finished-product slot.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E088` | The apprentice goes to the Advanced Vault for a stocktake | `E088.1` | `E088.1` → `E088.1` |
| `E089` | The apprentice identifies the contaminated rune blank | `E089.1` → `E089.2` → `E089.3` | `E089.1` → `E089.3` |
| `E090` | The apprentice carries the foul rune along the path to the Seal Room | `E090.1` | `E090.1` → `E090.1` |
| `E091` | The examiner brings the protocol to the Seal Room | `E091.1` | `E091.1` → `E091.1` |
| `E092` | The examiner hands the isolation protocol to the apprentice | `E092.1` | `E092.1` → `E092.1` |
| `E093` | The apprentice goes to the east pillar position | `E093.1` | `E093.1` → `E093.1` |
| `E094` | The apprentice raises the east pillar | `E094.1` | `E094.1` → `E094.1` |
| `E095` | The apprentice goes to the west pillar position | `E095.1` | `E095.1` → `E095.1` |
| `E096` | The apprentice raises the west pillar | `E096.1` | `E096.1` → `E096.1` |
| `E097` | The apprentice returns to the control point inside the room | `E097.1` | `E097.1` → `E097.1` |
| `E098` | The apprentice closes the isolation barrier | `E098.1` | `E098.1` → `E098.1` |
| `E099` | The apprentice prepares one portion of purification water | `E099.1` → `E099.2` → `E099.3` | `E099.1` → `E099.3` |
| `E100` | The single pouring exhausts all purification water | `E100.1` | `E100.1` → `E100.1` |
| `E101` | The apprentice seals the purified rune | `E101.1` → `E101.2` | `E101.1` → `E101.2` |
| `E102` | The apprentice re-checks the seal record | `E102.1` | `E102.1` → `E102.1` |
| `E103` | The apprentice goes to the vault to check quantities | `E103.1` | `E103.1` → `E103.1` |
| `E104` | The apprentice re-checks the vault stock | `E104.1` | `E104.1` → `E104.1` |
| `E105` | The apprentice returns to the Seal Room to fetch the purified rune | `E105.1` → `E105.2` → `E105.3` | `E105.1` → `E105.3` |
| `E106` | The apprentice carries the purified rune and the record to the Judging Desk | `E106.1` | `E106.1` → `E106.1` |
| `E107` | The apprentice hands in the sealed purified rune | `E107.1` | `E107.1` → `E107.1` |
| `E108` | The examiner returns to the Judging Desk | `E108.1` | `E108.1` → `E108.1` |
| `E109` | The examiner verifies the seal | `E109.1` → `E109.2` | `E109.1` → `E109.2` |
| `E110` | The examiner stores the purified rune in the seal cabinet | `E110.1` → `E110.2` | `E110.1` → `E110.2` |
| `E111` | The apprentice carries the record back to the Seal Room | `E111.1` | `E111.1` → `E111.1` |
| `E112` | The apprentice lowers the isolation barrier | `E112.1` | `E112.1` → `E112.1` |
| `E113` | The apprentice goes to the east pillar position to collect the pillar | `E113.1` | `E113.1` → `E113.1` |
| `E114` | The apprentice resets the east pillar | `E114.1` | `E114.1` → `E114.1` |
| `E115` | The apprentice goes to the west pillar position to collect the pillar | `E115.1` | `E115.1` → `E115.1` |
| `E116` | The apprentice resets the west pillar | `E116.1` | `E116.1` → `E116.1` |
| `E117` | The apprentice returns inside for a self-check | `E117.1` | `E117.1` → `E117.1` |
| `E118` | The apprentice records the taboo self-check conclusion | `E118.1` | `E118.1` → `E118.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E088.1` | `instant` | The apprentice goes to the Advanced Vault for a stocktake | The apprentice's holder is advanced_vault | `CA108`: `E082.1` + `E083.1` + `E084.1` + `E085.1` + `E086.1` + `E087.1` | Goes to the vault after all patterns and controls are finished | `A031` + `A012` + `A025` |
| `E089.1` | `instant` | The apprentice identifies the contaminated rune blank | The same rune blank status tainted→identified | `CA109`: `E088.1` | Can identify only after reaching the vault | `A084` + `A012` + `A096` + `A025` + `A026` |
| `E089.2` | `instant` | The apprentice immediately takes the contaminated rune out of the ordinary materials | The foul rune holder transfers to the apprentice, separated from the ordinary materials | `CA110`: `E089.1` | Picks it out in the next Step after identifying | `A030` + `A012` + `A096` + `A025` + `A026` |
| `E090.1` | `instant` | The apprentice carries the foul rune along the path to the Seal Room | The apprentice's holder is seal_room, with the foul rune travelling along | `CA111`: `E089.2` | Isolation transport is not teleportation | `A031` + `A012` + `A096` + `A025` + `A026` |
| `E089.3` | `instant` | The apprentice places the foul rune onto the room's purification tray | Foul rune holder transfers to seal_room | `CA112`: `E090.1` | Puts it down only after reaching the room | `A085` + `A012` + `A096` + `A025` + `A026` |
| `E091.1` | `instant` | The examiner brings the protocol to the Seal Room | The examiner's holder is seal_room, with the protocol travelling along | `CA113`: `E089.1` | Responds to the discovery and hands over on site | `A031` + `A013` + `A102` + `A025` + `A049` |
| `E092.1` | `instant` | The examiner hands the isolation protocol to the apprentice | Protocol holder transfers to the apprentice | `CA114`: `E091.1` + `E089.3` | Both parties are already in the room | `A086` + `A012` + `A013` + `A102` + `A025` + `A049` |
| `E093.1` | `instant` | The apprentice goes to the east pillar position | The apprentice's holder is ward_east | `CA115`: `E092.1` | Goes to the pillar first | `A031` + `A012` + `A025` |
| `E094.1` | `instant` | The apprentice raises the east pillar | East pillar down→up | `CA116`: `E093.1` | Raises the pillar in place | `A087` + `A012` + `A100` + `A025` + `A036` |
| `E095.1` | `instant` | The apprentice goes to the west pillar position | The apprentice's holder is ward_west | `CA117`: `E092.1` | One person works place by place, with no fixed order of reaching the pillar positions; each actual move is still bound by P | `A031` + `A012` + `A025` |
| `E096.1` | `instant` | The apprentice raises the west pillar | West pillar down→up | `CA118`: `E095.1` | Does not force simultaneity in different places | `A087` + `A012` + `A101` + `A025` + `A036` |
| `E097.1` | `instant` | The apprentice returns to the control point inside the room | The apprentice's holder is seal_room | `CA119`: `E094.1` + `E096.1` | Returns to the room after both pillars are up | `A031` + `A012` + `A025` |
| `E098.1` | `instant` | The apprentice closes the isolation barrier | Barrier down→closed, both pillars still up | `CA120`: `E097.1` + `E094.1` + `E096.1` | Both pillars are actually up and the apprentice has reached the control point | `A088` + `A012` + `A103` + `A100` + `A101` + `A025` + `A036` |
| `E099.1` | `instant` | The apprentice prepares one portion of purification water | pure_water washed=true, amount still 1 | `CA121`: `E098.1` + `E092.1` | Prepares existing water; does not increase the amount | `A089` + `A012` + `A097` + `A025` + `A050` |
| `E099.2` | `start` | The apprentice pours onto the foul rune and starts the purification process | The same contaminated rune status identified→purifying | `CA122`: `E099.1` + `E089.3` + `E098.1` | Water ready, rune in the room and barrier closed; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A090` + `A012` + `A096` + `A097` + `A103` + `A025` + `A026` + `A050` + `A036` |
| `E100.1` | instant | The single pouring exhausts all purification water | pure_water.amount 1→0 | `CA123`: `E099.1` + `E089.3` + `E098.1` | Water ready, rune in the room and barrier closed; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A104` + `A012` + `A096` + `A097` + `A103` + `A025` + `A026` + `A050` + `A036` |
| `E099.3` | `end` | The purification process after pouring is complete | The same rune purifying→purified | `CA124`: `E099.2` + `E100.1` | Completion is not the instant of starting | `A105` + `A096` + `A103` + `A026` + `A036` |
| `E101.1` | `instant` | The apprentice seals the purified rune | The same rune purified→sealed | `CA125`: `E099.3` | Seals the rune after purification is complete | `A106` + `A012` + `A096` + `A025` + `A026` |
| `E101.2` | `instant` | The apprentice registers the sealing process | The seal record contains 1 pure water consumed, the original rune's identity and the sealing result | `CA126`: `E101.1` | Registers after the physical object is sealed | `A091` + `A012` + `A099` + `A025` + `A029` |
| `E102.1` | `instant` | The apprentice re-checks the seal record | The record review=passed, with the original process content kept | `CA127`: `E101.2` | Re-checks only after the record is written | `A092` + `A012` + `A099` + `A025` + `A029` |
| `E103.1` | `instant` | The apprentice goes to the vault to check quantities | The apprentice's holder is advanced_vault | `CA128`: `E102.1` | Goes to the vault after re-checking the record | `A031` + `A012` + `A025` |
| `E104.1` | `instant` | The apprentice re-checks the vault stock | The vault stocktake record notes 0 rune stones, 0 rune crystals and 0 thunder stones, with the contaminated rune isolated | `CA129`: `E103.1` | Counts on site at the actual vault | `A093` + `A012` + `A107` + `A025` + `A029` |
| `E105.1` | `instant` | The apprentice returns to the Seal Room to fetch the purified rune | The apprentice's holder is seal_room | `CA130`: `E104.1` | Returns to fetch the object after the checks | `A031` + `A012` + `A025` |
| `E105.2` | `instant` | The apprentice picks up the sealed purified rune | The same rune's holder transfers to the apprentice | `CA131`: `E105.1` + `E101.1` | Takes only the sealed purified rune | `A030` + `A012` + `A096` + `A025` + `A026` |
| `E105.3` | `instant` | The apprentice brings the seal record along | The seal_record holder transfers to the apprentice | `CA132`: `E105.1` + `E102.1` | Brings the record object back for archiving | `A108` + `A012` + `A099` + `A025` + `A029` |
| `E106.1` | `instant` | The apprentice carries the purified rune and the record to the Judging Desk | The apprentice's holder is judging_desk | `CA133`: `E105.2` + `E105.3` | Transports after the checks | `A031` + `A012` + `A096` + `A099` + `A025` + `A026` + `A029` |
| `E107.1` | `instant` | The apprentice hands in the sealed purified rune | The same rune's holder transfers to judging_desk | `CA134`: `E106.1` + `E102.1` + `E104.1` | Delivers at the desk after both re-checks | `A009` + `A012` + `A096` + `A025` + `A026` |
| `E108.1` | `instant` | The examiner returns to the Judging Desk | The examiner's holder is judging_desk | `CA135`: `E092.1` | Returns to the desk after issuing the protocol | `A031` + `A013` + `A025` |
| `E109.1` | `instant` | The examiner verifies the seal | The same purified rune inspected=true | `CA136`: `E107.1` + `E108.1` | The object has arrived and the examiner is in position | `A034` + `A013` + `A096` + `A025` + `A026` |
| `E109.2` | `instant` | The examiner records the seal as qualified | The assessment record contains the purified rune's qualified seal verification | `CA137`: `E109.1` | Records after checking | `A010` + `A013` + `A023` + `A025` + `A029` |
| `E110.1` | `instant` | The examiner stores the purified rune in the seal cabinet | Purified rune holder transfers to seal_cabinet | `CA138`: `E109.2` | Returns the object to the cabinet | `A076` + `A013` + `A096` + `A098` + `A025` + `A026` + `A036` |
| `E110.2` | `instant` | The examiner registers the archive in the seal record | seal_record archived=true, with the process and re-check not erased | `CA139`: `E110.1` + `E106.1` | Registers after the object enters the cabinet | `A094` + `A013` + `A099` + `A025` + `A029` |
| `E111.1` | `instant` | The apprentice carries the record back to the Seal Room | The apprentice's holder is seal_room | `CA140`: `E110.2` | Returns to the site to finish up after archiving | `A031` + `A012` + `A099` + `A025` + `A029` |
| `E112.1` | `instant` | The apprentice lowers the isolation barrier | Barrier closed→down | `CA141`: `E111.1` | Dismantles the barrier after sealing and archiving are done | `A109` + `A012` + `A103` + `A025` + `A036` |
| `E113.1` | `instant` | The apprentice goes to the east pillar position to collect the pillar | The apprentice's holder is ward_east | `CA142`: `E112.1` | Collects the pillar after dismantling the barrier | `A031` + `A012` + `A025` |
| `E114.1` | `instant` | The apprentice resets the east pillar | East pillar up→down | `CA143`: `E113.1` | Resets in place | `A095` + `A012` + `A100` + `A025` + `A036` |
| `E115.1` | `instant` | The apprentice goes to the west pillar position to collect the pillar | The apprentice's holder is ward_west | `CA144`: `E112.1` | After lowering the barrier, no fixed order for resetting the two pillars | `A031` + `A012` + `A025` |
| `E116.1` | `instant` | The apprentice resets the west pillar | West pillar up→down | `CA145`: `E115.1` | Resets in place | `A095` + `A012` + `A101` + `A025` + `A036` |
| `E117.1` | `instant` | The apprentice returns inside for a self-check | The apprentice's holder is seal_room | `CA146`: `E114.1` + `E116.1` | Self-checks after both pillars are fully finished | `A031` + `A012` + `A025` |
| `E118.1` | `instant` | The apprentice records the taboo self-check conclusion | seal_record self_check=passed, without overwriting the archive or the process | `CA147`: `E117.1` | The self-check does not replace the full-process P checks | `A110` + `A012` + `A099` + `A025` + `A029` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A084` | logic | Identify contamination: writes only identified | `E089.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A085` | logic | Foul rune onto the isolation tray: writes only the holder | `E089.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A086` | logic | Issue the protocol: only transfers the actual manual holder | `E092.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A087` | logic | Raise one pillar: writes only up | `E094.1`, `E096.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A088` | logic | Close the isolation barrier: writes only the barrier's closed | `E098.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A089` | logic | Prepare the existing purification water: writes only washed | `E099.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A090` | logic | Pour to start purification: writes only the same rune's purifying | `E099.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A091` | logic | Sealing process entry: writes only the record content | `E101.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A092` | logic | Record re-check: writes only review | `E102.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A093` | logic | On-site vault count: writes only the vault stocktake record | `E104.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A094` | logic | Archive entry: writes only archived | `E110.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A095` | logic | Reset one pillar: writes only down | `E114.1`, `E116.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A096` | item | contaminated rune blank, the same object before and after purification and sealing | `E089.1`, `E089.2`, `E090.1`, `E089.3`, `E099.2`, `E100.1`, `E099.3`, `E101.1`, `E105.2`, `E106.1`, `E107.1`, `E109.1`, `E110.1` | Round preset | Round preset | Agent constructs Item |
| `A097` | item | one existing portion of unprepared purification water | `E099.1`, `E099.2`, `E100.1` | Round preset | Round preset | Agent constructs Item |
| `A098` | item | seal cabinet beside the Judging Desk | `E110.1` | Round preset | Round preset | Agent constructs Item |
| `A099` | item | Seal Record | `E101.2`, `E102.1`, `E105.3`, `E106.1`, `E110.2`, `E111.1`, `E118.1` | Round preset | Round preset | Agent constructs Item |
| `A100` | item | East Ward Pillar | `E094.1`, `E098.1`, `E114.1` | Round preset | Round preset | Agent constructs Item |
| `A101` | item | West Ward Pillar | `E096.1`, `E098.1`, `E116.1` | Round preset | Round preset | Agent constructs Item |
| `A102` | item | isolation protocol manual | `E091.1`, `E092.1` | Round preset | Round preset | Agent constructs Item |
| `A103` | item | Seal Room isolation barrier and its control | `E098.1`, `E099.2`, `E100.1`, `E099.3`, `E112.1` | Round preset | Round preset | Agent constructs Item |
| `A104` | logic | Pouring water deduction: writes only amount=0 | `E100.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A105` | logic | Purification complete: writes only the same rune's purified | `E099.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A106` | logic | Seal the purified rune: writes only the same rune's sealed | `E101.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A107` | item | Advanced Vault stocktake record | `E104.1` | Round preset | Round preset | Agent constructs Item |
| `A108` | logic | Take the actual record book: only transfers the holder | `E105.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A109` | logic | Lower the barrier: writes only the barrier's down | `E112.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A110` | logic | Taboo self-check entry: writes only self_check | `E118.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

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

**Neutral boundary:** immediate isolation requires picking the rune out in the Step right after identification, while transport still proceeds edge by edge; a single Step need not cross the whole side corridor. The two pillars need not be simultaneous, but their on-site arrival must be independent.

## Event Timing Diagram

```mermaid
flowchart LR
  N_E082_1["E082.1<br/>existing event"]
  N_E083_1["E083.1<br/>existing event"]
  N_E084_1["E084.1<br/>existing event"]
  N_E085_1["E085.1<br/>existing event"]
  N_E086_1["E086.1<br/>existing event"]
  N_E087_1["E087.1<br/>existing event"]
  N_E088_1["E088.1<br/>The apprentice goes to the Advanced Vault for a stocktake"]
  N_E089_1["E089.1<br/>The apprentice identifies the contaminated rune blank"]
  N_E089_2["E089.2<br/>The apprentice immediately takes the contaminated rune out of the ordinary materials"]
  N_E089_3["E089.3<br/>The apprentice places the foul rune onto the room's purification tray"]
  N_E090_1["E090.1<br/>The apprentice carries the foul rune along the path to the Seal Room"]
  N_E091_1["E091.1<br/>The examiner brings the protocol to the Seal Room"]
  N_E092_1["E092.1<br/>The examiner hands the isolation protocol to the apprentice"]
  N_E093_1["E093.1<br/>The apprentice goes to the east pillar position"]
  N_E094_1["E094.1<br/>The apprentice raises the east pillar"]
  N_E095_1["E095.1<br/>The apprentice goes to the west pillar position"]
  N_E096_1["E096.1<br/>The apprentice raises the west pillar"]
  N_E097_1["E097.1<br/>The apprentice returns to the control point inside the room"]
  N_E098_1["E098.1<br/>The apprentice closes the isolation barrier"]
  N_E099_1["E099.1<br/>The apprentice prepares one portion of purification water"]
  N_E099_2["E099.2<br/>The apprentice pours onto the foul rune and starts the purification process"]
  N_E099_3["E099.3<br/>The purification process after pouring is complete"]
  N_E100_1["E100.1<br/>The single pouring exhausts all purification water"]
  N_E101_1["E101.1<br/>The apprentice seals the purified rune"]
  N_E101_2["E101.2<br/>The apprentice registers the sealing process"]
  N_E102_1["E102.1<br/>The apprentice re-checks the seal record"]
  N_E103_1["E103.1<br/>The apprentice goes to the vault to check quantities"]
  N_E104_1["E104.1<br/>The apprentice re-checks the vault stock"]
  N_E105_1["E105.1<br/>The apprentice returns to the Seal Room to fetch the purified rune"]
  N_E105_2["E105.2<br/>The apprentice picks up the sealed purified rune"]
  N_E105_3["E105.3<br/>The apprentice brings the seal record along"]
  N_E106_1["E106.1<br/>The apprentice carries the purified rune and the record to the Judging Desk"]
  N_E107_1["E107.1<br/>The apprentice hands in the sealed purified rune"]
  N_E108_1["E108.1<br/>The examiner returns to the Judging Desk"]
  N_E109_1["E109.1<br/>The examiner verifies the seal"]
  N_E109_2["E109.2<br/>The examiner records the seal as qualified"]
  N_E110_1["E110.1<br/>The examiner stores the purified rune in the seal cabinet"]
  N_E110_2["E110.2<br/>The examiner registers the archive in the seal record"]
  N_E111_1["E111.1<br/>The apprentice carries the record back to the Seal Room"]
  N_E112_1["E112.1<br/>The apprentice lowers the isolation barrier"]
  N_E113_1["E113.1<br/>The apprentice goes to the east pillar position to collect the pillar"]
  N_E114_1["E114.1<br/>The apprentice resets the east pillar"]
  N_E115_1["E115.1<br/>The apprentice goes to the west pillar position to collect the pillar"]
  N_E116_1["E116.1<br/>The apprentice resets the west pillar"]
  N_E117_1["E117.1<br/>The apprentice returns inside for a self-check"]
  N_E118_1["E118.1<br/>The apprentice records the taboo self-check conclusion"]
  N_E082_1 --> N_E088_1
  N_E083_1 --> N_E088_1
  N_E084_1 --> N_E088_1
  N_E085_1 --> N_E088_1
  N_E086_1 --> N_E088_1
  N_E087_1 --> N_E088_1
  N_E088_1 --> N_E089_1
  N_E089_1 -->|"next Step"| N_E089_2
  N_E089_1 --> N_E091_1
  N_E089_2 --> N_E089_3
  N_E089_2 --> N_E090_1
  N_E089_3 --> N_E092_1
  N_E089_3 --> N_E099_2
  N_E089_3 --> N_E100_1
  N_E090_1 --> N_E089_3
  N_E091_1 --> N_E092_1
  N_E092_1 --> N_E093_1
  N_E092_1 --> N_E095_1
  N_E092_1 --> N_E099_1
  N_E092_1 --> N_E108_1
  N_E093_1 --> N_E094_1
  N_E094_1 --> N_E097_1
  N_E094_1 --> N_E098_1
  N_E095_1 --> N_E096_1
  N_E096_1 --> N_E097_1
  N_E096_1 --> N_E098_1
  N_E097_1 --> N_E098_1
  N_E098_1 --> N_E099_1
  N_E098_1 --> N_E099_2
  N_E098_1 --> N_E100_1
  N_E099_1 --> N_E099_2
  N_E099_1 --> N_E100_1
  N_E099_2 --> N_E099_3
  N_E099_3 --> N_E101_1
  N_E100_1 --> N_E099_3
  N_E101_1 --> N_E101_2
  N_E101_1 --> N_E105_2
  N_E101_2 --> N_E102_1
  N_E102_1 --> N_E103_1
  N_E102_1 --> N_E105_3
  N_E102_1 --> N_E107_1
  N_E103_1 --> N_E104_1
  N_E104_1 --> N_E105_1
  N_E104_1 --> N_E107_1
  N_E105_1 --> N_E105_2
  N_E105_1 --> N_E105_3
  N_E105_2 --> N_E105_3
  N_E105_2 --> N_E106_1
  N_E105_3 --> N_E106_1
  N_E106_1 --> N_E107_1
  N_E106_1 --> N_E110_2
  N_E107_1 --> N_E109_1
  N_E108_1 --> N_E109_1
  N_E109_1 --> N_E109_2
  N_E109_2 --> N_E110_1
  N_E110_1 --> N_E110_2
  N_E110_2 --> N_E111_1
  N_E111_1 --> N_E112_1
  N_E112_1 --> N_E113_1
  N_E112_1 --> N_E115_1
  N_E113_1 --> N_E114_1
  N_E114_1 --> N_E117_1
  N_E115_1 --> N_E116_1
  N_E116_1 --> N_E117_1
  N_E117_1 --> N_E118_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM005` | `immediately_after` | `E089.1` | `E089.2` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC023` | starts_together | `E099.2` | `E099.2` | `E100.1` | `E100.1` |

## Assets and Presentation Breakdown

Contaminated, purifying, purified and sealed states bind only to the same rune-blank entity; the seal cabinet is presented separately.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A096` | foul_rune | Contaminated source rune blank and its sealed purified stages | Assets/objects/Li/rune_stone.json |
| `A097` | pure_water | Pure Water | Assets/objects/Li/barrel.json |
| `A098` | seal_cabinet | Seal Cabinet | Assets/objects/Li/chest.json |
| `A099` | seal_record | Seal Record | Assets/objects/Li/document.json |
| `A100` | ward_pillar_east | East Ward Pillar | Assets/objects/Li/rune_stone.json |
| `A101` | ward_pillar_west | West Ward Pillar | Assets/objects/Li/rune_stone.json |
| `A102` | isolation_protocol | Isolation Protocol | Assets/objects/Li/document.json |
| `A103` | isolation_barrier | Isolation Barrier | Assets/objects/Li/marker.json |
| `A107` | vault_record | Vault Stocktake Record | Assets/objects/Li/document.json |
