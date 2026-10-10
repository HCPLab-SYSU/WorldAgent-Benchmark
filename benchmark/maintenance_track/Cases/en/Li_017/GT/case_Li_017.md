# Li_017: Rune Artisan Exam

This GT directory is the author-side authority for the case: `GT/case_Li_017.md` collects all Inputs, `GT/round_NNN.md` gives the per-round story, the event breakdown beyond the Graph and the evaluation contract, and `GT/graph.md` is the map of the whole case. The actual `Input/round_NNN.md`, Initial and Round Data must agree with all three; the evaluation contract is parsed mechanically from the fixed tables of `GT/round_NNN.md`, and no second structured GT is maintained.

- Case ID: `Li_017`
- Title: Rune Artisan Exam
- Rounds: 5
- Difficulties: Easy, Hard, Extreme
- All three Initials have empty Item and Logic and an identical Graph; all difficulties share the per-round Graph. Easy presets, per round, the Type, Item and atomic Logic first needed in that round; Hard presets only Type and Item; Extreme constructs them itself. The initial state of background objects is listed under the corresponding A, and construction is not a story action.
- Each E scores only one field write to one object or one independent behavior. Product state, each material rune's consumption, crystal/water remainder, an object's holder, display slot and tabletop state are all separate Es; the ends of one synthesis or setup transaction are completed in the same Step by a starts_together CC, and a downstream CA waits for all its ends. The same parameterized atomic Logic may serve independent Es on different entities, and multiple capabilities are not merged into one A. Several items already held move with the same character and are derived only from that character's holder change, without splitting out fake item writes.

## 1. All Inputs in Order

### 1.1 Round 1

> # Round 1: Three Runes, Two Fusions
>
> On the opening day of the Rune Artisan Guild exam, the apprentice walks from the Gate Court into the Exam Lobby to check in, then receives the exam token from the examiner waiting there; the assigned topic is "Steam and Flame-Wind." The exam rules state from the outset: before the exam token is issued, the apprentice must not touch the rune stones in the Elemental Vault, and must not carve any finished rune; combining a water pattern with a wind pattern is taboo, and no annihilation-type synthesis may appear at all; rune-stone stock and every ledger may change only for a justified reason, no balance may be written as negative, and after synthesis the remainder must agree with the quota minus the amount used, so any unjustified increase or decrease is non-compliant.
>
> With the exam token, the apprentice goes to the Elemental Vault and draws four rune stones at the quota, then goes to the Inscribing Desk and begins carving. Two fire runes are to be carved: first fire rune one, then fire rune two; the water rune's first cut is flawed, so its old pattern must be ground away and recarved before it is complete; the wind rune is carved afterward. With each rune carved, the rune-stone stock must be reduced and its remainder recorded at once; the water rune is recarved on the original stone and consumes no further stone. Once the four runes are complete comes synthesis: fire rune one combines with the water rune into one steam rune; fire rune two combines with the wind rune into one flame-wind rune, each fusion consuming the corresponding material runes. After both fusions, the apprentice rechecks the materials used and the finished runes, and enters them in the rune-material ledger at the Inscribing Desk.
>
> The apprentice picks up the two finished runes, carries them along the hall corridor to the Judging Desk, and hands them in together. After issuing the order, the examiner also walks to the Judging Desk, inspects the two runes, records the passing assessment, and adds the apprentice's name to the Artisan Register. This first exam ends here.

### 1.2 Round 2

> # Round 2: Manuals and Advanced Materials
>
> On the day after entering the Artisan Register, the Rune Artisan Guild issues the second assignment according to that register. At the Judging Desk the apprentice reclaims, on the strength of the Artisan Register, the steam rune and flame-wind rune handed in the day before; the examiner then issues a blank synthesis manual and orders the apprentice to transcribe the two advanced recipes into it by hand. Before the manual is transcribed, no advanced rune may be synthesized from it, and no one may skip the transcription and feed materials directly.
>
> Carrying the manual, the apprentice returns to the Inscribing Desk, first transcribes the steam recipe and then the flame-wind recipe; afterward, on the strength of the Artisan Register, goes to the Advanced Vault and draws two rune crystals at the quota, brings them back to the Inscribing Desk and washes them ready. The steam rune combines with one rune crystal into a mist-crystal rune; the flame-wind rune combines with the other rune crystal into a blaze-wind rune, each fusion consuming the material rune and the rune crystal used. The apprentice rechecks crystal use and the finished runes, enters them in the crystal ledger at the Inscribing Desk, picks up the two advanced runes, brings them with the manual to the Judging Desk, and hands the two runes in together.
>
> The examiner inspects the two runes and enters them in the assessment record, then seals the manual above the two passing records and files it in the archive slot of the Judging Desk as an archived advanced manual. This round's ledgers may change only for a justified reason and no balance may be written as negative; drawing the quota transfers two existing rune crystals and does not increase stock.

### 1.3 Round 3

> # Round 3: Three-Rune Chain
>
> After the advanced manual is archived, the examiner issues the formation map and orders the apprentice to lay an elemental circuit in the Formation Yard. The circuit requires first carving three patterns—east, west and center—on the formation altar according to the map; before all three patterns are carved, the altar must not be closed, and no rune may be fed into synthesis.
>
> Carrying the map, the apprentice goes to the Formation Yard, carves the three patterns one by one according to the map, then returns to the Judging Desk to fetch the mist-crystal rune and blaze-wind rune synthesized in the previous round and places them at the east and west corners of the altar respectively. The third corner needs a thunder rune: on the strength of the Artisan Register the apprentice goes to the Advanced Vault, draws one thunder stone, returns to the Inscribing Desk, spends that stone to carve a thunder rune, and brings it back to the yard to fill the third corner. The three corners are all within the operating range of the same tabletop. Once the three runes are seated, the apprentice calibrates the formation core; using the two independent tuners on the central control seat, the apprentice tunes the east and west corners at the same moment. Only when both corners are tuned may the altar be closed and the circuit started.
>
> Once the circuit starts, the three runes chain-synthesize into one mist-flame-thunder seal, and all three runes are consumed entirely. The apprentice enters the circuit process into the Formation Yard's circuit record and takes the seal to the Judging Desk. The examiner verifies the seal as qualified, enters it in the assessment record, records the seal in the advanced roll, and stores it in the seal box that is one with the advanced roll; the apprentice then returns to the Formation Yard, stops the circuit, dismantles the altar, and resets the three patterns and the tuners.

### 1.4 Round 4

> # Round 4: Sealing the Foul Rune
>
> After the seal is entered in the roll and the altar is reset, the apprentice goes to the Advanced Vault for a stocktake and finds in a corner a rune blank contaminated by annihilation. Once the contamination is recognized, the apprentice must immediately take it out of the ordinary materials and carry it along the isolation side corridor into the Seal Room; it must not be used as a material in any synthesis.
>
> Learning of the situation, the examiner brings the isolation protocol to the Seal Room and hands it to the apprentice: first go separately to the east and west pillar positions and raise the two ward pillars, then return to the control point inside the room, and only when both pillars are up close the barrier; then prepare one portion of the room's purification water according to the protocol. Only after the water is ready and the foul rune is already in the room may the apprentice pour this portion of water onto the foul rune and wait for purification to finish. Before the barrier is closed or the foul rune is purified, it may not be sealed or handed in at the desk. Purification leaves the same rune blank and does not create a second one. The apprentice seals the purified rune, registers the sealing process, first re-checks the record, then goes to the vault to check the stock, and afterward takes the sealed purified rune back to the Judging Desk.
>
> The examiner returns to the Judging Desk, verifies the seal as qualified, enters it in the assessment record, stores the physical sealed rune in the seal cabinet beside the desk, and separately archives it in the seal record; the apprentice returns to the Seal Room to dismantle the barrier, then goes to the two pillar positions and resets the pillars respectively, and finally returns inside to self-check and record: this round had no taboo synthesis, and the rune blank was not fed into synthesis before purification. Dismantling the barrier after purification is complete does not invalidate the existing seal.

### 1.5 Round 5

> # Round 5: Artisan Promotion
>
> With all coursework finished, the guild holds the final promotion review. The apprentice returns to the Judging Desk, draws the final-review badge on the strength of the Artisan Register, takes the mist-flame-thunder seal out of the advanced roll's seal box and the sealed purified rune out of the seal cabinet beside the desk, displays the seal at the east position of the Judging Desk and the rune at the west position, and states their coursework in the course roster.
>
> Deputy Examiner A and Deputy Examiner B are already waiting at the Judging Desk; A inspects the seal and B inspects the rune, the two inspections starting at the same moment; only when both inspections are finished does the chief examiner begin deliberation. After deliberation passes, the chief examiner seals the final-review verdict, promotes the apprentice into the official rune-artisan register and adds the name to the roll. The examiner of the earlier rounds is the chief examiner of this round.
>
> The apprentice then returns the badge, which the chief examiner voids. The rune stones, rune crystals and thunder stones drawn in the three assignments are all used up, with no new rune material left over from nothing; the apprentice returns the three empty material containers carried on their person to the Advanced Vault, then returns to the Judging Desk, puts the seal and the purified rune back into their original box and cabinet respectively, clears the display positions and resets the Judging Desk, and the story ends. No new synthesis occurs in this round; the earlier seal and rune serve only for display inspection and archiving, and their origin is not changed.

## Cross-Round Notes

The five rounds successively complete base rune carving, recipe advancement, the three-rune altar chain, contamination purification and sealing, and the final promotion. Holders, positions, recipes, consumption, archives and phases all genuinely persist; the water rune is still one rune through grinding/recarving, and the contaminated rune is likewise always one rune through purification/sealing. An unformed rune result slot does not count as an in-stock product, and products and consumables must correspond synchronously.

An A is declared in the round of first actual use and reused later; every probe, from its first appearance, continuously covers through the last round as same-ID, same-text fragments, and does not misjudge when its condition does not hold. For example, a legal barrier lowering after purification and sealing is complete does not retroactively negate the sealing result. All characters use the actual holder for arrival, arrive separately before operating in different places, and items travel along the holding chain.

The "leftover rune material" mentioned in the source's last round contradicts the fact that the quotas of the first four rounds are fully exhausted, so it has been explicitly changed to returning three empty material containers, without creating leftover material. The complete area contains ordinary hall corridors, vault-area passages, maintenance side corridors, rest branches and non-enterable compound walls; all passable edges are adjacent hex cells, and task-point direct connections are not used to replace travel distance.
