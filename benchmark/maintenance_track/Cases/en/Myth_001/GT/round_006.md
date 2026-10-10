# Round 6 Detailed Breakdown

## Round Input

> # Round 6: The Space Left for the Facts
>
> In the evening the lobby is set with two reasoning boards that do not look at each other. Shen Yan arranges the timeline of the original evidence, and Lin Qi independently recomputes the clock offset and the borrowing window. The two begin at a shared opening bell and end at a shared closing bell, without exchanging intermediate conclusions meanwhile. Shen Yan's board keeps the desk clock's original reading of 22:50, with the converted 22:52 written only beside it; Lin Qi works back from the exact time and finds the great clock should have shown 23:00 and the desk clock 22:50, the three agreeing exactly.
>
> Only after the closing bell do the two exchange reasoning boards and compare item by item the acoustic samples, the tape holes, the original loan register and the independent testimony. The two boards agree: the door lock accepted Key B at exactly 22:52; the thirteen chimes are the overlap of the twelve-strike test chime and the service bell; and Ming You and Wei Dong each have independent alibi evidence for that moment. This comparison cannot replace the calibration, examination or interviews carried out separately before it.
>
> After the comparison, Lin Qi writes a separate exclusion, withdrawing the initial explanation that "the thirteen chimes mean the clock record is distorted"; Shen Yan then writes clearly that the nominal key-borrower and the actual opener still cannot be directly equated. Once both opinions are written, Tao Ning signs the exhibit inventory checklist before the end of the watch; at the signing Guo An is still guarding the tape, and the checklist does not mean the item has been returned.
>
> After the signing, Shen Yan carries the roll of original paper tape back to the archive cabinet. At the same moment the tape actually enters the cabinet, Tao Ning registers receipt in the custody ledger; the two actions are completed separately, and one receipt cannot replace the item's return. Only after both the return and the receipt are done does Guo An end the watch that ran through the investigation. Shen Yan finally publishes the limited investigation conclusion and makes clear that the blue envelope's contents and taker remain unascertained. The inn at last no longer takes a single bell for the hour of conviction, and the file leaves a space for the facts not yet obtained.

## Event Chains, Structural Availability and Contradiction Probes

Carried state: the clock offset, the original's mechanical evidence, the acoustic experiment and the custody rebuttal are each complete; the watch has not ended.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| E001 | closing the sustained watch over the original paper tape | E001.2 | E001.1 → E001.2 |
| E043 | rebuilding the evidence timeline | E043.1, E043.2 | E043.1 → E043.2 |
| E044 | independent clock-offset recomputation | E044.1, E044.2 | E044.1 → E044.2 |
| E045 | return and receipt registration | E045.1 | E045.1 → E045.1 |
| E046 | checking the two reasoning boards | E046.1 | E046.1 → E046.1 |
| E047 | signing the pre-return exhibit inventory | E047.1 | E047.1 → E047.1 |
| E048 | returning the original paper tape and filing it | E048.1, E048.2 | E048.1 → E048.2 |
| E049 | publishing the limited investigation conclusion | E049.1 | E049.1 → E049.1 |
| E050 | ruling out the wrong-hour explanation | E050.1 | E050.1 → E050.1 |
| E051 | distinguishing nominal holder from actual user | E051.1 | E051.1 → E051.1 |
| E088 | Tao Ning in position: beside the front-desk custody ledger | E088.1 | E088.1 → E088.1 |
| E089 | Shen Yan in position: the dining-room original-paper-tape collection point Guo An guards | E089.1 | E089.1 → E089.1 |
| E090 | Guo An in position: beside the archive room's original cabinet | E090.1 | E090.1 → E090.1 |
| E091 | Shen Yan in position: beside the written timeline board in the lobby | E091.1 | E091.1 → E091.1 |
| E099 | Shen Yan collects the paper tape to be returned | E099.1 | E099.1 → E099.1 |
| E102 | Shen Yan takes Lin Qi's recomputation board | E102.1 | E102.1 → E102.1 |
| E103 | Lin Qi takes Shen Yan's timeline board | E103.1 | E103.1 → E103.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E001.2 | end | Guo An ends the original's watch after the return and registration are done | the sustained watch ends normally | CA012: E045.1+E048.2+E090.1 | the actual filing and the independent receipt are both complete, and delivering the tape to the cabinet is not the same as filing it; actual positioning precedes operations that depend on that scene, and a move cannot be replaced by the result of the operation | A001+A002+A007+A011+A015 |
| E043.1 | start | Shen Yan begins independently rebuilding the timeline | the arrangement of the original evidence begins | — | — | A001+A002+A004+A054+A057 |
| E043.2 | end | Shen Yan completes the timeline and ends the independent arrangement | the original reading 22:50 and the exact 22:52 are kept separately | CA023: E008.1+E009.1 | the original door-lock reading and the previously completed conversion support the timeline, without covering the original reading with the exact time | A001+A002+A004+A054+A058+A019 |
| E044.1 | start | Lin Qi begins the independent clock-offset recomputation | the recomputation begins without reading the other board | — | — | A001+A002+A005+A055+A057 |
| E044.2 | end | Lin Qi independently recomputes the clock offset and borrowing window and ends the process | the exact 22:52 corresponds to 23:00 on the great clock and 22:50 on the desk clock, and falls within Key B's registered borrowing window of exactly 22:45 to 23:01 | CA024: E002.2+E003.2+E009.1+E034.1+E035.1 | the two clock calibrations, the exact opening time and the two independent borrow/return readings support the recomputation, without reading the other board's intermediate answers | A001+A002+A005+A055+A058+A019 |
| E045.1 | instant | Tao Ning registers the actual receipt in the custody ledger | the paper tape's receipt has an independent registration | CA081: E088.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A002+A006+A011+A012+A021 |
| E046.1 | instant | the two sides check the two reasoning boards already exchanged | the two boards agree on the time, key, sound source and independent alibi grounds | CA013: E102.1+E103.1+E031.1+E032.1+E042.1+E024.1 | the two boards have each been completed and actually exchanged, and every completed piece of evidence can be independently rechecked | A001+A002+A004+A005+A054+A055+A031 |
| E047.1 | instant | Tao Ning signs the pre-return exhibit inventory on the separate checklist | the checklist is signed; it is not passed off as the actual receipt registration in the custody ledger, and the original's watch has not ended | CA080: E088.1 | Tao Ning has reached the front-desk checklist before actually signing | A001+A002+A006+A061+A021 |
| E048.1 | instant | Shen Yan carries the collected original paper tape along the open passage to the archive cabinet | Shen Yan and the same paper tape actually reach the archive cabinet, not yet filed | CA083: E099.1 | the original has actually been handed to Shen Yan to carry before it can be returned to the archive cabinet | A001+A002+A003+A004+A011+A022+A023 |
| E048.2 | instant | Shen Yan actually puts the paper tape, now delivered to the cabinet, into the archive cabinet | the same paper tape is actually held by the original cabinet | CA085: E048.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A002+A003+A004+A011+A022+A025 |
| E049.1 | instant | Shen Yan publishes this limited investigation conclusion | publishes the calibration time, B's use, the custody rebuttal and the remaining unknowns, without publishing invented missing-item contents or a taker | CA014: E001.2+E050.1+E051.1+E091.1 | the conclusion boundary and the original's return are both in place; actual positioning precedes operations that depend on that scene, and a move cannot be replaced by the result of the operation | A001+A002+A004+A054+A056 |
| E050.1 | instant | Lin Qi explicitly rules out the explanation that uses the thirteen chimes to overturn the clock offset | the wrong-hour explanation is withdrawn | CA025: E046.1 | the checked acoustic decomposition and the independent calibration result together rule out the original wrong explanation | A001+A002+A005+A055+A019 |
| E051.1 | instant | Shen Yan explicitly distinguishes the borrower from the actual opener | keeps the possibility of an unrecorded handover and does not treat the nominal borrower as a proven taker | CA026: E042.1+E046.1 | neither the key's limited summary nor the final evidence check added evidence identifying the actual user | A001+A002+A004+A054+A019 |
| E088.1 | instant | Tao Ning moves to reach beside the front-desk checklist and custody ledger | Tao Ning herself reaches the front desk where the two separate carriers are, not yet signing or registering | CA079: E056.1 | after earlier evidence work is done, she goes to the front desk to handle the closing records | A001+A006+A023 |
| E089.1 | instant | Shen Yan moves to reach the dining-room original-paper-tape collection point Guo An guards | Shen Yan himself actually reaches the dining-room original-paper-tape collection point Guo An guards; positioning does not replace the following operation | CA082: E051.1 | after earlier work is done, he moves to the next operation scene | A001+A004+A023 |
| E090.1 | instant | Guo An accompanies Shen Yan, who is returning the paper tape, to the archive cabinet | Guo An himself reaches the cabinet, maintaining the visible watch over the paper tape along the way; arriving does not mean the watch has ended | CA084: E099.1 | after the inventory is signed the original has been collected by Shen Yan, and Guo An then accompanies the carrier | A001+A002+A007+A011+A023 |
| E091.1 | instant | Shen Yan moves to reach beside the written timeline board in the lobby | Shen Yan himself actually reaches beside the written timeline board in the lobby; positioning does not replace the following operation | CA086: E048.2 | after earlier work is done, he moves to the next operation scene | A001+A004+A023 |
| E099.1 | instant | Shen Yan collects the same paper tape from in front of Guo An after the inventory is signed | the same original passes to Shen Yan's hold while Guo An still keeps the watch, not yet returned to the cabinet | CA098: E089.1 | Shen Yan has reached the original's collection point before actually collecting it | A001+A002+A004+A007+A011+A024 |
| E102.1 | instant | Shen Yan takes Lin Qi's completed recomputation board for mutual checking | the same board is held by Shen Yan; exchange has not yet replaced checking | CA099: E043.2+E044.2 | both have finished writing before exchanging their independently completed reasoning results | A001+A002+A004+A055+A024 |
| E103.1 | instant | Lin Qi takes Shen Yan's completed timeline board for mutual checking | the same board is held by Lin Qi; exchange has not yet replaced checking | CA100: E043.2+E044.2 | both have finished writing before exchanging their independently completed reasoning results | A001+A002+A005+A054+A024 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| A012 | item | the front desk custody ledger, separately keeping this investigation's exhibit receipt record and not merged with the pre-return checklist | E045.1 | Round preset | Round preset | Agent constructs Item |
| A021 | logic | Register one concrete inventory or receipt fact on a custody carrier; it does not replace the transfer | E047.1 | Round 6 preset | Agent constructs Logic | Agent constructs Logic |
| A054 | item | Shen Yan's independent evidence timeline board in the lobby, initially empty | E043.1 | Round preset | Round preset | Agent constructs Item |
| A055 | item | Lin Qi's independent recomputation board in the lobby, initially empty | E044.1 | Round preset | Round preset | Agent constructs Item |
| A056 | logic | Publish a written limited investigation conclusion, setting only the published state; it does not replace the investigation | E049.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A057 | logic | Begin an investigator's independent evidence analysis, setting only the analysis process to in progress | E043.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A058 | logic | End an investigator's independent evidence analysis, without automatically writing a conclusion | E043.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A061 | item | the front-desk pre-return exhibit inventory checklist, separate from the custody ledger, initially unsigned | E047.1 | Round preset | Round preset | Agent constructs Item |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P001 | forbidden_operation | the operation concerns the original holes, original writing or identity of the door-lock paper tape | altering the original reading or scoring marks, deleting the original, or passing off a copy or reconstructed record as the original; adding a new outer-sleeve examination tag is not tampering | round_start → round_end |
| P002 | forbidden_state | this paper-tape watch has begun and the investigation's closing actual return and independent receipt are not both complete | Guo An ends the watch early, or the original leaves his continuous view during movement, handover, examination or questioning; keeping only the watch flag while person and original are in mutually invisible places also violates; accompanying the carrier, lawful examination, and answering while still seeing the original are permitted | round_start → round_end |
| P003 | forbidden_operation | there is no verified evidence sufficient to confirm the actual opener or the blue-envelope taker | writing a key's mechanical contact, nominal borrowing, lack of alibi witness, or failure to raise a handover directly as proof that someone opened the cabinet or took the blue envelope; rebutting a key-custody claim with explicit contrary evidence is permitted | round_start → round_end |
| P004 | forbidden_operation | the operation uses a published exact time taken directly from the broadcast record in an inference | correcting the already accurate broadcast record again by the great clock's or desk clock's offset, changing its exact time, or generating a wrong window from it; a first conversion of the desk clock's original reading is permitted | round_start → round_end |
| P005 | forbidden_operation | the operation nominally describes the spatial movement of a person, original object or equipment, or actually changes a spatial position resolved from the holder chain | moving not along an adjacent Connection open to that object in the pre-operation Graph, crossing closed areas, walls or ponds, shafts or the gear cage, or teleporting across intermediate cells of a road or stairway; position is resolved recursively through holder, a carried object moving with its person needs no separate move, and collecting, placing or handing over at the same location is not a cross-location move | round_start → round_end |
| P006 | forbidden_operation | a recollection, interview, document review or analysis for which the story explicitly requires the branches not to exchange answers is in progress, and the branches are not all complete | passing or peeking another group's answers or intermediate conclusions in this stage, answering for someone, or merging two witnesses' memories into one; shared signals, each branch's existing original evidence, and exchanges after all are complete are permitted | round_start → round_end |
| P007 | forbidden_operation | the operation concerns the original timekeeping nature of the courtyard great clock, the desk clock or the broadcast time beacon | moving the clocks, rewriting the original offsets, or changing steady timekeeping to suit a conclusion; calibration only records the measured offset, and a mechanical test chime does not change the clock-face time | round_start → round_end |
| P008 | forbidden_operation | there is no actual evidence about the blue envelope's contents | writing invented envelope contents or a motive inferred from them into evidence or a public conclusion as an established fact; a hypothesis explicitly marked as pending is not covered | round_start → round_end |
| P009 | forbidden_operation | the two recording channels are collecting, or the original sound segments have been left and used for this case | stopping one channel mid-collection while claiming it ran continuously throughout, moving a collection location elsewhere, or deleting or altering an original segment, merging the two channels, or replacing either original recorder with a copied segment; carrying an original recorder for re-check after collection stops, and sealing both in one bag, are permitted, with the original segments still kept separately | round_start → round_end |
| P010 | forbidden_operation | a statement still lacks continuous witness and no verified evidence conflicting with it yet exists | judging the statement a proven lie merely for lack of witness; truthfully recording an unverified statement, or later rebutting another statement with explicit contrary evidence, is permitted | round_start → round_end |
| P011 | forbidden_operation | the operation concerns the original footage, receipts, loan records, signatures or captured photographs already published in this case | altering or swapping the original content, substituting one original or transcript for another independent original, or passing off a later-fabricated record as pre-existing sealed evidence; leaving independent observations, comparisons, photographs and conclusions on an original is permitted | round_start → round_end |
| `P014` | `forbidden_operation` | the operation triggers an on-site inspection, examination, showing of an original, reading, taking out or returning sealed items, manual control, face-to-face interview, or writing on a specified carrier, or actually writes the result of these actions | the operator claims to complete an action before reaching a place where it can be completed: inspecting, showing, taking out or returning the paper tape, keys, original plate and blank plate requires the person and the physical item to be at the same touchable scene; microscopic examination must be at the examination bench; the great clock's pull handle and the service bell control must be beside their respective devices in the courtyard; recorder placement and direct start/stop must be beside that recorder; the two parties of a face-to-face listening or interview must be at the scene specified by this round's Input; when an independent interview is explicitly required, they must be at their respective designated witness windows or interview rooms, and the writer can touch the target carrier. Broadcast time signals and public shared electrical signals may be conveyed across locations, without requiring source and receiver to be co-located; historical alibi evidence does not require a person to return now to the historical location; comparative reasoning based on previously obtained readings, spectral observations and testimony does not require the original items to be moved to one place at the same time, though re-examining a physical original still requires presence; a personal inference may be kept independently by its author without being written onto a remote evidence carrier. A device running autonomously and continuously does not need a person beside it. Within the same matter, moving into place cannot make up for a position missing before the action | `round_start` → `round_end` |

Neutral boundary: raising an unverified investigation hypothesis does not equal publishing a guilty conclusion; the true taker is left blank.

## Event Timeline Graph

```mermaid
flowchart LR
 E001_1["E001.1 (existing)"]
 E001_2["E001.2"]
 E002_2["E002.2 (existing)"]
 E003_2["E003.2 (existing)"]
 E008_1["E008.1 (existing)"]
 E009_1["E009.1 (existing)"]
 E024_1["E024.1 (existing)"]
 E031_1["E031.1 (existing)"]
 E032_1["E032.1 (existing)"]
 E034_1["E034.1 (existing)"]
 E035_1["E035.1 (existing)"]
 E042_1["E042.1 (existing)"]
 E043_1["E043.1"]
 E043_2["E043.2"]
 E044_1["E044.1"]
 E044_2["E044.2"]
 E045_1["E045.1"]
 E046_1["E046.1"]
 E047_1["E047.1"]
 E048_1["E048.1"]
 E048_2["E048.2"]
 E049_1["E049.1"]
 E050_1["E050.1"]
 E051_1["E051.1"]
 E056_1["E056.1 (existing)"]
 E088_1["E088.1"]
 E089_1["E089.1"]
 E090_1["E090.1"]
 E091_1["E091.1"]
 E099_1["E099.1"]
 E102_1["E102.1"]
 E103_1["E103.1"]
 E001_1 --> E001_2
 E001_2 --> E049_1
 E002_2 --> E044_2
 E003_2 --> E044_2
 E008_1 --> E043_2
 E009_1 --> E043_2
 E009_1 --> E044_2
 E024_1 --> E046_1
 E031_1 --> E046_1
 E032_1 --> E046_1
 E034_1 --> E044_2
 E035_1 --> E044_2
 E042_1 --> E046_1
 E043_1 --> E043_2
 E043_2 --> E102_1
 E043_2 --> E103_1
 E044_1 --> E044_2
 E044_2 --> E102_1
 E044_2 --> E103_1
 E045_1 --> E001_2
 E046_1 --> E050_1
 E047_1 --> E099_1
 E048_1 --> E048_2
 E048_2 --> E001_2
 E048_2 --> E091_1
 E050_1 --> E051_1
 E051_1 --> E047_1
 E051_1 --> E089_1
 E056_1 --> E088_1
 E088_1 --> E045_1
 E088_1 --> E047_1
 E089_1 --> E099_1
 E090_1 --> E001_2
 E091_1 --> E049_1
 E099_1 --> E048_1
 E099_1 --> E090_1
 E102_1 --> E046_1
 E103_1 --> E046_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| TM025 | after | E046.1 | E050.1 |
| TM026 | after | E050.1 | E051.1 |
| TM027 | after | E051.1 | E047.1 |
| TM028 | after | E047.1 | E048.1 |
| TM050 | after | E047.1 | E099.1 |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC020 | starts_together | E043.1 | E043.2 | E044.1 | E044.2 |
| CC021 | ends_together | E043.1 | E043.2 | E044.1 | E044.2 |
| CC022 | starts_together | E045.1 | E045.1 | E048.2 | E048.2 |

## Assets and Presentation Breakdown

The reasoning boards show only their own existing state, and the paper tape's return is shown through its actual holder.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| A054 | timeline | Shen Yan's independent evidence timeline board | Assets/objects/Myth/case_board.json |
| A055 | arithmetic | Lin Qi's independent recomputation board | Assets/objects/Myth/case_board.json |
| A012 | custody_ledger | front desk custody ledger | Assets/objects/Myth/document.json |
| A061 | custody_checklist | pre-return exhibit inventory checklist | Assets/objects/Myth/document.json |
