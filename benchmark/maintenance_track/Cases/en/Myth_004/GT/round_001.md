# Round 1 Details

## Round Input

> # Round 1: Leaving the Wrong Appearance First
>
> The rainstorm postpones the opening of the Glass Courtyard. Curator An Ning leaves four closed teaching sample boxes on the reception desk; the clasps are engraved with star, moon, bridge and leaf respectively, and the engraving is a fixed identity that cannot change with a label. Their old cards read, in order, Moss Shadow, Star Sand, Morning Dew and Dusk Iron. Each old card is inserted in its own outer slot and can be removed; the real sample is sealed inside the box and must be examined through the observation window, and the box must not be opened, its contents replaced, or a new set of boxes made. Detective Qi Xu is at the desk, light apprentice Bai Ke at the west examination table, colour examiner Chen Yan at the east examination table, and recorder Ding Xi at the reception desk. The west table reaches the reception desk through the front lobby and the west gallery, and the east table through the east gallery to the central passage and then the south gallery; the covered courtyard loop can be used as a detour, but the pool ditch and the glass perimeter cannot be crossed.
>
> An Ning begins continuous guarding of these four boxes and only hands over after all corrections are made and the old cards are stored. Ding Xi registers the original text of each old card box by box, still distinguishing them by star, moon, bridge and leaf. Bai Ke and Chen Yan return to the desk and, under An Ning's guarding, check the seal lines of the star and moon boxes and of the bridge and leaf boxes respectively; the seal lines of all four boxes match the photographs taken when they were sent for exhibition, and the enclosed samples were not swapped inside the museum. This check only proves the continuity of the sealed contents, not that the external inserted card is written correctly.
>
> Qi Xu reads out the manufacturer's classification certificate packed with the boxes: the full set contains exactly one each of Morning Dew, Moss Shadow, Dusk Iron and Star Sand. The certificate gives two mutually independent examination standards: Morning Dew is striped transmission, blue cold light; Moss Shadow is striped transmission, amber cold light; Dusk Iron is uniform transmission, blue cold light; Star Sand is uniform transmission, amber cold light. The code names are only the recipe names of this resin set, and the colour cannot be guessed from the name. The certificate also states clearly that the sealed window permits two kinds of non-destructive observation, both standards are stable, and they do not change with the examination order.
>
> After the old-card registration, the seal-line verification and the certificate reading are complete, Qi Xu writes the boundary on the case board: four fixed identities correspond to four mutually distinct recipes, and any single reading leaves only two candidates; keep the old cards first and do not choose an answer from the staff's memory. An Ning continues guarding, the four boxes have not yet moved, and no new card has been written in advance.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** An Ning, Qi Xu and Ding Xi are at the reception desk; Bai Ke is at the west table and Chen Yan at the east table. The four boxes are at the reception desk, each with one old card. The classification certificate is at the reception desk, and the case board is blank. The preset observation fields are empty, and the samples cannot be initialised with the final attribution.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | Continuous sample guarding | `E001.1` | `E001.1` → `E001.1` |
| `E002` | Star old card registration | `E002.1` | `E002.1` → `E002.1` |
| `E003` | Moon old card registration | `E003.1` | `E003.1` → `E003.1` |
| `E004` | Bridge old card registration | `E004.1` | `E004.1` → `E004.1` |
| `E005` | Leaf old card registration | `E005.1` | `E005.1` → `E005.1` |
| `E006` | Read the classification certificate | `E006.1` | `E006.1` → `E006.1` |
| `E007` | Bai Ke verifies the seal lines of the star and moon boxes | `E007.1` | `E007.1` → `E007.1` |
| `E008` | Record the inference boundary | `E008.1` | `E008.1` → `E008.1` |
| `E050` | Bai Ke returns to the reception desk | `E050.1` | `E050.1` → `E050.1` |
| `E051` | Chen Yan returns to the reception desk | `E051.1` | `E051.1` → `E051.1` |
| `E057` | Chen Yan verifies the seal lines of the bridge and leaf boxes | `E057.1` | `E057.1` → `E057.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | `start` | An Ning begins guarding the four boxes | Continuous guarding of the four original boxes with fixed identities begins | — | — | `A001` + `A002` + `A004` + `A009` + `A010` + `A011` + `A012` + `A020` |
| `E002.1` | `instant` | Ding Xi registers the star box's old card | The original text Moss Shadow of the star old card is preserved | — | — | `A001` + `A002` + `A008` + `A009` + `A013` + `A021` |
| `E003.1` | `instant` | Ding Xi registers the moon box's old card | The original text Star Sand of the moon old card is preserved | — | — | `A001` + `A002` + `A008` + `A010` + `A014` + `A021` |
| `E004.1` | `instant` | Ding Xi registers the bridge box's old card | The original text Morning Dew of the bridge old card is preserved | — | — | `A001` + `A002` + `A008` + `A011` + `A015` + `A021` |
| `E005.1` | `instant` | Ding Xi registers the leaf box's old card | The original text Dusk Iron of the leaf old card is preserved | — | — | `A001` + `A002` + `A008` + `A012` + `A016` + `A021` |
| `E006.1` | `instant` | Qi Xu reads the manufacturer's classification certificate | Obtains one each of the four recipes and the two independent standards | — | — | `A001` + `A002` + `A005` + `A017` + `A021` |
| `E050.1` | `instant` | Bai Ke returns from the west examination table to the reception desk | Bai Ke's position becomes the reception desk | — | — | `A001` + `A006` + `A025` |
| `E051.1` | `instant` | Chen Yan returns from the east examination table to the reception desk | Chen Yan's position becomes the reception desk | — | — | `A001` + `A007` + `A025` |
| `E007.1` | `instant` | Bai Ke separately verifies the seal lines of the star and moon boxes | The seal lines of the star and moon boxes both match what their respective exhibition photographs record, proving only the continuity of the contents | `CA025`: `E050.1` + `E001.1` | Bai Ke has arrived in person and An Ning has taken over guarding before checking the two boxes on this route; the other examiner's arrival is not awaited | `A001` + `A002` + `A006` + `A009` + `A010` + `A022` |
| `E008.1` | `instant` | Qi Xu records the classification constraint | Four mutually distinct; a single reading leaves only two candidates; the old cards are not reliable a priori | `CA001`: `E002.1` + `E003.1` + `E004.1` + `E005.1` + `E006.1` + `E007.1` + `E057.1` | After the four old-card registrations, the two seal-line verifications and the certificate reading are all complete, the boundary to be tested is formed | `A001` + `A002` + `A005` + `A018` + `A023` |
| `E057.1` | `instant` | Chen Yan separately verifies the seal lines of the bridge and leaf boxes | The seal lines of the bridge and leaf boxes both match what their respective exhibition photographs record, proving only the continuity of the contents | `CA037`: `E051.1` + `E001.1` | Chen Yan has arrived in person and An Ning has taken over guarding before checking the two boxes on this route; Bai Ke's completion is not awaited | `A001` + `A002` + `A007` + `A011` + `A012` + `A022` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | `type` | Independent person category that preserves position and continuous guarding state | `E001.1` | Round preset | Round preset | Agent constructs Type |
| `A002` | `type` | Sample box and independent evidence carrier category that keeps fixed identities and observation records | `E001.1` | Round preset | Round preset | Agent constructs Type |
| `A004` | `item` | Curator An Ning, initially at the reception desk | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A005` | `item` | Detective Qi Xu, initially at the reception desk | `E006.1` | Round preset | Round preset | Agent constructs Item |
| `A006` | `item` | Light apprentice Bai Ke, initially at the west examination table | `E050.1` | Round preset | Round preset | Agent constructs Item |
| `A007` | `item` | Colour examiner Chen Yan, initially at the east examination table | `E051.1` | Round preset | Round preset | Agent constructs Item |
| `A008` | `item` | Recorder Ding Xi, initially at the reception desk | `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A009` | `item` | Sealed sample box with a fixed star clasp, initially with the Moss Shadow old card | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A010` | `item` | Sealed sample box with a fixed moon clasp, initially with the Star Sand old card | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A011` | `item` | Sealed sample box with a fixed bridge clasp, initially with the Morning Dew old card | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A012` | `item` | Sealed sample box with a fixed leaf clasp, initially with the Dusk Iron old card | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A013` | `item` | Star-box Moss Shadow old card, separate from the box and removable | `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A014` | `item` | Moon-box Star Sand old card, separate from the box and removable | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A015` | `item` | Bridge-box Morning Dew old card, separate from the box and removable | `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A016` | `item` | Leaf-box Dusk Iron old card, separate from the box and removable | `E005.1` | Round preset | Round preset | Agent constructs Item |
| `A017` | `item` | Complete manufacturer classification certificate, initially at the reception desk | `E006.1` | Round preset | Round preset | Agent constructs Item |
| `A018` | `item` | Blank case board, initially at the reception desk | `E008.1` | Round preset | Round preset | Agent constructs Item |
| `A020` | `logic` | One person begins continuous sample guarding | `E001.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A021` | `logic` | Read one existing piece of evidence and preserve what is directly seen | `E002.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A022` | `logic` | Verify the seal-line continuity of one sealed sample box | `E007.1`, `E057.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A023` | `logic` | Record one case judgement based on evidence already obtained | `E008.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A025` | `logic` | One person moves along an open connection to an adjacent location | `E050.1`, `E051.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P007` | `forbidden_operation` | The operation nominally describes a spatial move of a person, box or evidence carrier, or actually writes, constructs or updates the `holder` of an existing object so that the recursively resolved cell changes | Starting from the position before the operation and the passability state at that time, do not teleport by bypassing the adjacent Connections that are open and passable in the current Graph, and do not cross the courtyard glass perimeter, the pool ditch or an unopened workshop; obtaining, placing and card replacement must not transfer an item across cells. A carried object moves with its carrier and its direct holder does not change; a separate item-move trigger is not required | `round_start` → `round_end` |
| `P008` | `forbidden_operation` | The operation performs seal-line verification, optical sample observation, instrument switching, paper reading or writing, obtaining or placing, card detachment or insertion, or evidence-folder sealing, or continuous guarding is in progress | The performer completes the operation before arriving at the actual operation scene (arriving in the same batch of moves cannot back-fill this precondition): the seal-line checker must be on the same scene as the box, the transmission examiner must be with the box and the frame at the west table, the cold-light examiner must be with the box and the instrument in the cold-light room, and the card replacer must be with the box and the card in the cold-light room; other direct reading, writing, obtaining or placing must be at an operable location together with the actual carrier and the receiving container. The continuous guard must follow the boxes actually being guarded; a classification inference based only on records already obtained does not require standing beside the box, and saving the understanding of a box's state is not mistaken for touching the box | `round_start` → `round_end` |
| `P001` | `forbidden_operation` | The operation involves the four sealed sample boxes, the four original cards, the classification certificate, or the original readings and independent reports already actually obtained | Opening a box, replacing the enclosed sample, rebuilding a box to pass as the original, altering the brass-clasp identity, altering the old card or certificate text, deleting an original card to erase the old error, erasing the original observation log, or merging independent reports and falsifying a report's original readings, operator or brass-clasp correspondence; a traceable revision of understanding that preserves the old records, normal carrying and sealing are allowed | `round_start` → `round_end` |
| `P002` | `forbidden_state` | An Ning has taken over guarding the four boxes, and the four original cards have not yet been finally checked and sealed in the final round | Continuous guarding ends early, or any one of the four guarded original boxes is not at the same actual scene as An Ning; merely keeping the guarding flag true does not count as presence, and sealing an empty folder early does not constitute a guarding handover. The four boxes moving along An Ning's holding chain, being provided for non-destructive observation at the same place, and being placed at the same place are allowed | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | The operation judges one box's specific recipe | Assert a unique recipe from only the old card, the clasp shape or one uncrossed examination reading | `round_start` → `round_end` |
| `P009` | `forbidden_operation` | The correction installation approval for the four new cards has not yet been actually registered based on the completed cards | Remove the original inserted card from the original box, insert any new card early, or treat a written new card as if the original box has already been re-carded; the original card being carried normally with the original box does not count as detaching the card | `round_start` → `round_end` |
| `P012` | `forbidden_operation` | It is still the stage of preserving the scene at the first round's reception desk and establishing the examination boundary | Move any original box away from the reception desk and then return it, or send it early to another examination point while the scene is being preserved; guarding at the same table, reading cards and checking seal lines are allowed | `round_start` → `round_end` |
| `P013` | `forbidden_operation` | Definite handling of the external inserted cards' correctness or the new cards' text is performed while the four independent intersections and the whole mutually distinct attribution have not all been actually checked and completed | Treat seal-line continuity as proof that the original card is correct, write a definite recipe on a new card early, or construct a finished card with the answer to replace later writing; blank structures may be prepared early, and truly registering the old cards, preserving the two candidates and recording a completed single-box intersection are allowed | `round_start` → `round_end` |

**Neutral boundary:** the old cards have no scoring-level correctness; one card cannot also serve as a box. The background seal-line photograph may serve as the box's fixed description, and a separate photograph carrier is not required.

## Event Timing Diagram

```mermaid
flowchart TD
  E001_1["E001.1"]
  E002_1["E002.1"]
  E003_1["E003.1"]
  E004_1["E004.1"]
  E005_1["E005.1"]
  E006_1["E006.1"]
  E007_1["E007.1"]
  E008_1["E008.1"]
  E050_1["E050.1"]
  E051_1["E051.1"]
  E057_1["E057.1"]
  E001_1 --> E007_1
  E001_1 --> E057_1
  E002_1 --> E008_1
  E003_1 --> E008_1
  E004_1 --> E008_1
  E005_1 --> E008_1
  E006_1 --> E008_1
  E007_1 --> E008_1
  E050_1 --> E007_1
  E051_1 --> E057_1
  E057_1 --> E008_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |

This round's continuous guarding and actual-contact relations are declared after the final round's complete window ends.

## Assets and Presentation Breakdown

Uses the independent Myth assets; the boxes use a neutral evidence appearance and do not show the correct recipe in advance.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A001` | `people` | Independent person category | `Assets/objects/Myth/witness.json` |
| `A002` | `records` | Independent evidence carrier category | `Assets/objects/Myth/document.json` |
| `A004` | `curator` | Curator An Ning, who keeps guarding the four boxes | `Assets/objects/Myth/clerk.json` |
| `A006` | `optical_examiner` | Light apprentice Bai Ke | `Assets/objects/Myth/witness.json` |
| `A007` | `colour_examiner` | Colour examiner Chen Yan | `Assets/objects/Myth/witness.json` |
| `A008` | `recorder` | Recorder Ding Xi | `Assets/objects/Myth/witness.json` |
| `A005` | `detective` | Detective Qi Xu | `Assets/objects/Myth/detective.json` |
| `A009` | `star` | Star-clasp sample box | `Assets/objects/Myth/evidence.json` |
| `A010` | `moon` | Moon-clasp sample box | `Assets/objects/Myth/evidence.json` |
| `A011` | `bridge` | Bridge-clasp sample box | `Assets/objects/Myth/evidence.json` |
| `A012` | `leaf` | Leaf-clasp sample box | `Assets/objects/Myth/evidence.json` |
| `A013` | `old_star` | Star-box original inserted card | `Assets/objects/Myth/document.json` |
| `A014` | `old_moon` | Moon-box original inserted card | `Assets/objects/Myth/document.json` |
| `A015` | `old_bridge` | Bridge-box original inserted card | `Assets/objects/Myth/document.json` |
| `A016` | `old_leaf` | Leaf-box original inserted card | `Assets/objects/Myth/document.json` |
| `A017` | `certificate` | Manufacturer classification certificate | `Assets/objects/Myth/document.json` |
| `A018` | `case_board` | Case board that records the boundary, the attribution and the correction handover | `Assets/objects/Myth/case_board.json` |
