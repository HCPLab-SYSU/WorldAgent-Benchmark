# Round 5 Detailed Breakdown

## Round Input

> # Round 5: The Loan Slip That Did Not Disappear
>
> Tao Ning takes the original loan register from the lobby strongbox, and separately takes the carbon copy sealed that night from the archive room. Both papers existed long ago, and the sealing record shows they were not opened again after closing last night. The loan register states that Lu Heng borrowed Key B at exactly 22:45 and returned it at 23:01; the times come directly from the broadcast record and do not use the desk clock. The carbon copy records the same name, key number and both exact times. Shen Yan and Lin Qi begin reading one copy each at the same time, without first exchanging answers, so as not to fill one paper's words into the other.
>
> After both finish reading, Lan Ting begins a handwriting microscopic examination in the examination room, and Lu Heng displays the sealed returned Key B and ring under the same lamp. The microscopic examination and the display begin together and end together, and during the display the key never leaves everyone's sight, ensuring the item examined is the one the loan register refers to. While the examination is still running, Lin Qi captures a raking-light photograph of the original signature; the photograph shows the ink pressed over the old ruled lines, and both the borrow and return lines carry continuous strokes left by Lu Heng himself, with no overwriting or erasure. Lu Heng admits both signatures are his, and raises no fact of borrowing on another's behalf, transfer or loss.
>
> After the lights go out, Shen Yan first compares the returned key's third tooth with the old tooth sample, confirming it is still B and not A or C with a changed label; only then does he arrange the times on the two loan papers together with the tape's cabinet-opening time. Key B falls at 22:52 within the registered borrowing window. Once the time arrangement is complete, Lin Qi points out that Lu Heng's statement "B was always in the box" contradicts the two unaltered records and his own signature.
>
> Shen Yan finally writes the boundary the current evidence can reach: B was borrowed under Lu Heng's name and was used for this cabinet opening; the existing evidence still cannot rule out an unrecorded handover, so the nominal borrower is not automatically equated with the opener. The rebuttal of the key-custody statement is established, while the final judgment of who took the blue envelope is left for a separate investigation.

## Event Chains, Structural Availability and Contradiction Probes

Carried state: the two alibi grounds are independently established, and Lu Heng's claim that B never left the box still needs checking.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| E034 | independent reading of the original register | E034.1 | E034.1 → E034.1 |
| E035 | independent reading of the carbon copy | E035.1 | E035.1 → E035.1 |
| E036 | microscopic signature examination | E036.1, E036.2 | E036.1 → E036.2 |
| E037 | continuous display of the original key | E037.1, E037.2 | E037.1 → E037.2 |
| E038 | capturing the raking-light signature photograph | E038.1 | E038.1 → E038.1 |
| E039 | checking the returned key | E039.1 | E039.1 → E039.1 |
| E040 | comparing the borrowing window | E040.1 | E040.1 → E040.1 |
| E041 | rebuttal of the custody claim | E041.1 | E041.1 → E041.1 |
| E042 | summarizing the limited evidence | E042.1 | E042.1 → E042.1 |
| E055 | original loan register taken out | E055.1 | E055.1 → E055.1 |
| E056 | sealed carbon copy taken out | E056.1 | E056.1 → E056.1 |
| E057 | Lu Heng confirms the original signature | E057.1 | E057.1 → E057.1 |
| E080 | Tao Ning in position: beside the lobby strongbox | E080.1 | E080.1 → E080.1 |
| E081 | Tao Ning in position: beside the archive-room sealed carbon copy | E081.1 | E081.1 → E081.1 |
| E082 | Lin Qi in position: the archive-room independent carbon-copy reading scene | E082.1 | E082.1 → E082.1 |
| E083 | Shen Yan in position: the examination-room original-signature and key examination scene | E083.1 | E083.1 → E083.1 |
| E084 | Lin Qi in position: the examination-room original-signature photography scene | E084.1 | E084.1 → E084.1 |
| E085 | Lu Heng in position: the examination-room original-key display scene | E085.1 | E085.1 → E085.1 |
| E086 | Lin Qi in position: beside the lobby alibi conclusion board | E086.1 | E086.1 → E086.1 |
| E087 | Shen Yan in position: beside the lobby alibi conclusion board | E087.1 | E087.1 → E087.1 |
| E100 | Shen Yan collects the original loan register for carrying | E100.1 | E100.1 → E100.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E034.1 | instant | Shen Yan independently reads the original loan register, taken out and locally touchable | Lu Heng borrowed B at 22:45 and returned B at 23:01, using the exact time | CA021: E055.1 | the original register has actually been taken out for reading; he may take it first or read it in place before collecting it for carrying | A001+A002+A004+A047+A018 |
| E035.1 | instant | Lin Qi independently reads the sealed carbon copy taken out | the same name, number and exact borrow/return times are independently recorded | CA022: E056.1+E082.1 | the independently sealed carbon copy has actually been taken out for reading; actual positioning precedes operations that depend on that scene, and a move cannot be replaced by the result of the operation | A001+A002+A005+A048+A018 |
| E036.1 | start | Lan Ting begins the microscopic examination of the original signature | the original-signature examination actually proceeds | CA070: E083.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A002+A003+A026+A027+A047+A014 |
| E036.2 | end | Lan Ting ends the signature microscopic examination and records the direct observation | the original lines' strokes are continuous with no overwriting or erasure | — | — | A001+A002+A003+A026+A027+A047+A015+A018 |
| E037.1 | start | Lu Heng begins the continuous display of Key B and the ring | the original key is displayed within everyone's sight | CA075: E085.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A002+A041+A049+A052 |
| E037.2 | end | Lu Heng ends the original-key display at the shared lights-out | the physical display ends, without automatically forming signature testimony | — | — | A001+A002+A041+A049+A053 |
| E038.1 | instant | Lin Qi captures the raking-light photograph of the original signature | the photograph truthfully records the relation between ink and ruled lines | CA073: E084.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A002+A005+A047+A050+A051 |
| E039.1 | instant | Shen Yan compares the returned key with the old tooth sample | the third tooth still belongs to B and is not A or C relabelled | CA071: E083.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A002+A004+A030+A049+A031 |
| E040.1 | instant | Shen Yan arranges the two loan papers' times and the tape's exact time | 22:52 falls within the 22:45 to 23:01 borrowing window | CA009: E018.1+E034.1+E035.1+E036.2+E038.1+E057.1 | the two original records, the microscopic and photographic observations, the personal signature confirmation and the opening time together support a reliable window arrangement | A001+A002+A004+A011+A047+A048+A031 |
| E041.1 | instant | Lin Qi points out the contradiction in the claim that B never left the box | Lu Heng's custody claim is rebutted by the original records and his own signature | CA010: E033.1+E040.1+E086.1 | the explicit claim conflicts with reliable records; actual positioning precedes operations that depend on that scene, and a move cannot be replaced by the result of the operation | A001+A002+A005+A043+A019 |
| E042.1 | instant | Shen Yan summarizes the facts of the key's nominal borrowing and use | B was borrowed under Lu Heng's name and used for the opening, without proving the actual opener | CA011: E039.1+E041.1+E087.1 | the key's identity and the rebuttal are established while the evidence boundary remains; actual positioning precedes operations that depend on that scene, and a move cannot be replaced by the result of the operation | A001+A002+A004+A043+A019 |
| E055.1 | instant | Tao Ning actually takes the original loan register from the lobby strongbox | the same register passes from the strongbox to Tao Ning's hold and is available locally for Shen Yan to read, without reading its contents for him | CA065: E080.1 | a person must reach the strongbox before taking out the register it holds | A001+A002+A003+A006+A047+A059+A024 |
| E056.1 | instant | Tao Ning takes the sealed carbon copy of that night from the archive room | the same independent original copy is held by Tao Ning and available for Lin Qi to examine, without substituting a transcript of the register | CA067: E081.1 | a person must reach the sealed original copy before actually taking it out | A001+A002+A006+A048+A024 |
| E057.1 | instant | Lu Heng personally confirms the borrow and return signatures on the original loan register | the confirmation that both signatures were left by himself is kept separately; not raising borrowing on another's behalf, transfer or loss does not mean these possibilities are ruled out | CA076: E085.1+E083.1 | Lu Heng and the same register have both reached the examination scene before he can confirm against the original signature | A001+A002+A041+A047+A017 |
| E080.1 | instant | Tao Ning moves to reach beside the lobby strongbox | Tao Ning herself actually reaches beside the lobby strongbox; positioning does not replace the following operation | CA064: E030.1 | after earlier work is done, she moves to the next operation scene | A001+A006+A023 |
| E081.1 | instant | Tao Ning moves to reach beside the archive-room sealed carbon copy | Tao Ning herself actually reaches beside the archive-room sealed carbon copy; positioning does not replace the taking-out | CA066: E030.1 | following the earlier completed receipt check, she actually reaches another original's retrieval place this round; the order of the two retrievals is not constrained | A001+A006+A023 |
| E082.1 | instant | Lin Qi moves to reach the archive-room independent carbon-copy reading scene | Lin Qi herself actually reaches the archive-room independent carbon-copy reading scene; positioning does not replace the following operation | CA068: E027.2 | after earlier work is done, she moves to the next operation scene | A001+A005+A023 |
| E083.1 | instant | Shen Yan carries the collected and already-read original loan register to the examination room | Shen Yan and the same register he carries reach the examination room, available for Lan Ting to examine, with the examination not yet occurring | CA069: E034.1+E100.1 | both the independent reading and the actual collection are complete before the same register can be taken for examination; the order of reading and collecting is not forced | A001+A002+A004+A047+A023 |
| E084.1 | instant | Lin Qi moves to reach the examination-room original-signature photography scene | Lin Qi herself actually reaches the examination-room original-signature photography scene; positioning does not replace the following operation | CA072: E035.1 | after earlier work is done, she moves to the next operation scene | A001+A005+A023 |
| E085.1 | instant | Lu Heng moves to reach the examination-room original-key display scene | Lu Heng himself actually reaches the examination-room original-key display scene; positioning does not replace the following operation | CA074: E033.1 | after earlier work is done, he moves to the next operation scene | A001+A041+A023 |
| E086.1 | instant | Lin Qi moves to reach beside the lobby alibi conclusion board | Lin Qi herself actually reaches beside the lobby alibi conclusion board; positioning does not replace the following operation | CA077: E038.1 | after earlier work is done, she moves to the next operation scene | A001+A005+A023 |
| E087.1 | instant | Shen Yan moves to reach beside the lobby alibi conclusion board | Shen Yan himself actually reaches beside the lobby alibi conclusion board; positioning does not replace the following operation | CA078: E039.1+E040.1 | after earlier work is done, he moves to the next operation scene | A001+A004+A023 |
| E100.1 | instant | Shen Yan collects the original loan register Tao Ning has taken out, at the actual handover place | the same register is held by Shen Yan and can later be carried to the examination room; collecting does not replace independent reading | CA097: E055.1 | the register has been taken out, and only then can Shen Yan collect the same original from its holder or local placement | A001+A002+A004+A047+A024 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| A047 | item | the original loan register not yet taken from the lobby strongbox; in the background Lu Heng borrowed Key B at exactly 22:45 and returned it at 23:01, and his own signature is unaltered | E055.1 | Round preset | Round preset | Agent constructs Item |
| A048 | item | the sealed carbon copy not yet taken from the archive room; in the background it corresponds to the original loan register and remains an independent original | E056.1 | Round preset | Round preset | Agent constructs Item |
| A049 | item | the returned Key B and its original ring that Lu Heng displays in the examination room, whose third tooth still belongs to Key B | E037.1 | Round preset | Round preset | Agent constructs Item |
| A050 | item | the blank raking-light photograph carrier in the examination room; this round's photograph has not been captured | E038.1 | Round preset | Round preset | Agent constructs Item |
| A051 | logic | Capture a raking-light image of a specified original item and record it on a separate image carrier; it does not replace authentication | E038.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A052 | logic | Begin the continuous display of a present physical item, setting only the displayer's display state to in progress | E037.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A053 | logic | End the continuous display of a physical item, without automatically forming testimony or authentication | E037.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A059 | item | the lobby's original strongbox, holding the original loan register; it was not used again after closing last night, and this round Tao Ning is allowed to take out the register | E055.1 | Round preset | Round preset | Agent constructs Item |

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
| P013 | forbidden_state | Lu Heng's continuous display of Key B has begun and is not yet over | the original key or ring leaves the sight of the examiners present, is replaced by another key or a detached label, or the display is interrupted yet still claimed to be present throughout; normal custody after the display ends is permitted | round_start → round_end |
| `P014` | `forbidden_operation` | the operation triggers an on-site inspection, examination, showing of an original, reading, taking out or returning sealed items, manual control, face-to-face interview, or writing on a specified carrier, or actually writes the result of these actions | the operator claims to complete an action before reaching a place where it can be completed: inspecting, showing, taking out or returning the paper tape, keys, original plate and blank plate requires the person and the physical item to be at the same touchable scene; microscopic examination must be at the examination bench; the great clock's pull handle and the service bell control must be beside their respective devices in the courtyard; recorder placement and direct start/stop must be beside that recorder; the two parties of a face-to-face listening or interview must be at the scene specified by this round's Input; when an independent interview is explicitly required, they must be at their respective designated witness windows or interview rooms, and the writer can touch the target carrier. Broadcast time signals and public shared electrical signals may be conveyed across locations, without requiring source and receiver to be co-located; historical alibi evidence does not require a person to return now to the historical location; comparative reasoning based on previously obtained readings, spectral observations and testimony does not require the original items to be moved to one place at the same time, though re-examining a physical original still requires presence; a personal inference may be kept independently by its author without being written onto a remote evidence carrier. A device running autonomously and continuously does not need a person beside it. Within the same matter, moving into place cannot make up for a position missing before the action | `round_start` → `round_end` |

Neutral boundary: a nominal borrower may still have an unrecorded handover, and silence cannot rule this out. The personal signature confirmation is independent of the display's end: it must be complete after both papers are read and before the window arrangement is made from them, without requiring the same instant as lights-out or an additional constraint that it precede lights-out.

The order of taking out the register and the carbon copy is not constrained; the register may be handed to Shen Yan before reading, or placed within his reach for reading and then collected for examination. Actual placement or handover must preserve the original's location, and Tao Ning cannot carry the register elsewhere while claiming Shen Yan read it locally.

## Event Timeline Graph

```mermaid
flowchart LR
 E018_1["E018.1 (existing)"]
 E027_2["E027.2 (existing)"]
 E030_1["E030.1 (existing)"]
 E033_1["E033.1 (existing)"]
 E034_1["E034.1"]
 E035_1["E035.1"]
 E036_1["E036.1"]
 E036_2["E036.2"]
 E037_1["E037.1"]
 E037_2["E037.2"]
 E038_1["E038.1"]
 E039_1["E039.1"]
 E040_1["E040.1"]
 E041_1["E041.1"]
 E042_1["E042.1"]
 E055_1["E055.1"]
 E056_1["E056.1"]
 E057_1["E057.1"]
 E080_1["E080.1"]
 E081_1["E081.1"]
 E082_1["E082.1"]
 E083_1["E083.1"]
 E084_1["E084.1"]
 E085_1["E085.1"]
 E086_1["E086.1"]
 E087_1["E087.1"]
 E100_1["E100.1"]
 E018_1 --> E040_1
 E027_2 --> E082_1
 E030_1 --> E080_1
 E030_1 --> E081_1
 E033_1 --> E085_1
 E034_1 --> E083_1
 E035_1 --> E036_1
 E035_1 --> E057_1
 E035_1 --> E084_1
 E036_1 --> E038_1
 E036_2 --> E039_1
 E037_1 --> E037_2
 E038_1 --> E036_2
 E038_1 --> E086_1
 E039_1 --> E040_1
 E040_1 --> E041_1
 E040_1 --> E087_1
 E041_1 --> E042_1
 E055_1 --> E034_1
 E055_1 --> E100_1
 E056_1 --> E035_1
 E057_1 --> E040_1
 E080_1 --> E055_1
 E081_1 --> E056_1
 E082_1 --> E035_1
 E083_1 --> E036_1
 E083_1 --> E057_1
 E084_1 --> E038_1
 E085_1 --> E037_1
 E085_1 --> E057_1
 E086_1 --> E041_1
 E087_1 --> E042_1
 E100_1 --> E083_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| TM021 | after | E034.1 | E036.1 |
| TM022 | after | E035.1 | E036.1 |
| TM023 | after | E036.2 | E039.1 |
| TM024 | after | E039.1 | E040.1 |
| TM035 | after | E038.1 | E036.2 |
| TM036 | after | E034.1 | E057.1 |
| TM037 | after | E035.1 | E057.1 |
| TM048 | after | E036.1 | E038.1 |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC016 | starts_together | E034.1 | E034.1 | E035.1 | E035.1 |
| CC017 | starts_together | E036.1 | E036.2 | E037.1 | E037.2 |
| CC018 | ends_together | E036.1 | E036.2 | E037.1 | E037.2 |
| CC019 | overlaps | E036.1 | E036.2 | E038.1 | E038.1 |

## Assets and Presentation Breakdown

The two original papers stay independent, and the key image represents the physical item only.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| A047 | loan_original | original loan register | Assets/objects/Myth/document.json |
| A048 | loan_copy | original sealed carbon copy | Assets/objects/Myth/document.json |
| A049 | key_b | returned Key B and its original ring | Assets/objects/Myth/key.json |
| A050 | photograph | raking-light photograph carrier | Assets/objects/Myth/evidence.json |
| A059 | insurance_box | the lobby's original strongbox | Assets/objects/Myth/cabinet.json |
