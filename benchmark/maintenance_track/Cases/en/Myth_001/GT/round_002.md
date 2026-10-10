# Round 2 Detailed Breakdown

## Round Input

> # Round 2: The Third Tooth on the Paper
>
> The examination-wing door opens; the vestibule leads through the preparation room to the examination bench, and one may detour via the washing side bench, with the consumables room beside the entrance. Guo An follows the person carrying the item through these corridor segments.
>
> Morning light enters the newly opened examination room. Shen Yan takes the roll of original paper tape in front of Guo An and carries it along the corridor beside the archive room to the examination bench; Guo An accompanies him along the way, continuing the watch and not replacing the tape with a later transcript. Examiner Lan Ting is already at the bench. On the wall remain the tooth samples of the three keys stamped when the inn installed the door lock, and the three differ in their third tooth. Keys A, B and C can all open the door, but the scoring needle in the lock presses the shape of the key actually inserted onto the tape; this mechanism has not been replaced since installation.
>
> Lan Ting uses the microscope to examine the fiber impressions left by the scoring needle, while Lin Qi observes the blank color-development plate beside the tape. The two examinations must begin when the same examination lamp lights and end together when it goes out, to avoid mistaking a change of light for a change of ink color. While the microscopic examination is still running, Shen Yan measures the position of the third tooth of the scoring mark; before the color-development observation ends, Tao Ning reads the blank plate and confirms it never carried an imprint. The tooth measurement must precede the blank-plate reading, but the two need not finish at the same instant.
>
> Only after the lamp goes out does Lan Ting compare the fibers on both sides of the tape, confirming there is no splice between last night's cabinet-opening hole and this morning's time-signal hole, and that the paper-feed speed implied by the hole spacing is consistent. This proves the original reading of 22:50 is not a joining-together of records from different nights. Once the fiber conclusion is settled, Shen Yan compares the third tooth one by one with the old tooth samples on the wall, ruling out A and C and matching only B. The two comparisons must be kept separately, not replaced by a single sentence that "the examination passed."
>
> Lin Qi finally writes the time conversion and the tooth result as one limited conclusion: the exact time is 22:52, and the door lock accepted Key B. Whose hand held the key still needs the custody record; the tape proves only mechanical contact and cannot identify a face. Once the conclusion is written, Shen Yan seals the tape's examination sleeve; the outer sleeve may receive a new examination tag, but the original holes and old writing inside must not change.

## Event Chains, Structural Availability and Contradiction Probes

Carried state: the original paper tape is still the same roll, the exact opening time has been converted, and Guo An continues the watch.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| E011 | original taken for examination | E011.1 | E011.1 → E011.1 |
| E012 | microscopic observation | E012.1, E012.2 | E012.1 → E012.2 |
| E013 | color-development control observation | E013.1, E013.2 | E013.1 → E013.2 |
| E014 | third-tooth measurement | E014.1 | E014.1 → E014.1 |
| E015 | blank-control reading | E015.1 | E015.1 → E015.1 |
| E016 | fiber continuity comparison | E016.1 | E016.1 → E016.1 |
| E017 | key-tooth sample comparison | E017.1 | E017.1 → E017.1 |
| E018 | examination conclusion and sleeve | E018.1, E018.2 | E018.1 → E018.2 |
| `E059` | Guo An accompanies the paper-tape carrier from the archive room to the examination bench | `E059.1` | `E059.1` → `E059.1` |
| E069 | Lin Qi in position: examination-room color-development control bench | E069.1 | E069.1 → E069.1 |
| E070 | Tao Ning in position: beside the blank plate in the examination room | E070.1 | E070.1 → E070.1 |
| E092 | original paper tape collected | E092.1 | E092.1 → E092.1 |
| E093 | original paper tape placed on the examination bench | E093.1 | E093.1 → E093.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E011.1 | instant | Shen Yan carries the same collected original paper tape along the corridor to the examination bench | Shen Yan and the paper tape he carries actually arrive; it has not yet been placed on the bench | CA087: E092.1 | the original must be actually collected before the same original can be taken for examination | A001+A002+A004+A011+A023 |
| E012.1 | start | Lan Ting begins microscopic observation of the tape | the microscopic examination is in progress | CA002: E093.1+E059.1 | the original has actually been placed on the bench and the custodian has arrived along with it | A001+A002+A003+A026+A027+A011+A014 |
| E012.2 | end | Lan Ting ends the microscopic observation | the observation process ends, without automatically completing the later comparison | — | — | A001+A002+A003+A026+A027+A011+A015 |
| E013.1 | start | Lin Qi begins the color-development control observation beside the tape | the control observation is in progress | CA039: E069.1+E093.1 | Lin Qi has reached the bench and the original tape has been placed beside the blank plate | A001+A002+A003+A005+A011+A028+A029+A014 |
| E013.2 | end | Lin Qi ends the color-development control observation beside the tape | the control process ends | — | — | A001+A002+A003+A005+A011+A028+A029+A015 |
| E014.1 | instant | Shen Yan measures the tape's third tooth | the tooth-position observation is kept separately | CA042: E011.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A002+A004+A011+A018 |
| E015.1 | instant | Tao Ning reads the blank plate | the observation that the blank shows no imprint is kept | CA041: E070.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A002+A006+A029+A018 |
| E016.1 | instant | Lan Ting compares the fibers and hole spacing | the comparison showing no splice and consistent paper-feed speed is kept | CA104: E012.2 | the completed microscopic observation provides the original fiber impressions, and continuity is then checked separately | A001+A002+A026+A011+A031 |
| E017.1 | instant | Shen Yan compares the tape's tooth position with the old tooth sample | A and C are ruled out, matching only B | CA003: E014.1 | the actual tooth position has been obtained | A001+A002+A004+A011+A030+A031 |
| E018.1 | instant | Lin Qi combines the time and mechanical-identity clues | at exactly 22:52 the door lock accepted Key B, without identifying who held the key | CA004: E009.1+E015.1+E016.1+E017.1 | the clock offset, the control and the original's integrity together support the limited conclusion | A001+A002+A005+A011+A019 |
| E018.2 | instant | Shen Yan seals the original's examination sleeve | the outer sleeve is sealed and the original holes and writing inside are retained | — | — | A001+A002+A004+A011+A020 |
| E059.1 | instant | Guo An accompanies the paper-tape carrier from the archive room to the examination bench | Guo An himself reaches the examination bench while still seeing the same paper tape along the way | CA088: E092.1 | the escort begins only after the original is collected | A001+A002+A007+A011+A023 |
| E069.1 | instant | Lin Qi moves to reach the examination-room color-development control bench | Lin Qi herself actually reaches the examination-room color-development control bench; positioning does not replace the following operation | CA038: E009.1 | after earlier work is done, she moves to the next operation scene | A001+A005+A023 |
| E070.1 | instant | Tao Ning moves to reach beside the blank plate in the examination room | Tao Ning herself actually reaches beside the blank plate in the examination room; positioning does not replace the following operation | CA040: E005.1 | after earlier work is done, she moves to the next operation scene | A001+A006+A023 |
| E092.1 | instant | Shen Yan collects the archive room's original paper tape in front of Guo An | the same paper tape is held by Shen Yan and has not yet reached the bench | CA103: E068.1 | Shen Yan has already returned beside the original paper tape in the archive room, continuing to take the item from that scene | A001+A002+A004+A007+A011+A024 |
| E093.1 | instant | Shen Yan places the delivered original paper tape on the examination bench | the same paper tape is available at the bench for Lan Ting and Lin Qi to examine | CA089: E011.1 | it can be placed on the bench only after the real carried item arrives | A001+A002+A004+A011+A025 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| A020 | logic | Seal an exhibit's examination sleeve without changing the original item inside | E018.2 | Round 2 preset | Agent constructs Logic | Agent constructs Logic |
| A024 | logic | One person collects an existing exhibit, changing only that exhibit's holder to the collector | E092.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A025 | logic | Place an exhibit on the examination cell or return it to its custody container, changing only that exhibit's holder | E093.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A026 | item | Examiner Lan Ting, initially in the examination room | E012.1 | Round preset | Round preset | Agent constructs Item |
| A027 | item | examination-room microscope | E012.1 | Round preset | Round preset | Agent constructs Item |
| A028 | item | examination-room color-development control device | E013.1 | Round preset | Round preset | Agent constructs Item |
| A029 | item | the examination-room blank color-development plate; in the background it has no imprint | E013.1 | Round preset | Round preset | Agent constructs Item |
| A030 | item | the original key-tooth sample on the examination-room wall; Keys A, B and C differ in their third tooth | E017.1 | Round preset | Round preset | Agent constructs Item |
| A031 | logic | Compare a specified exhibit with a reference and save one comparison result, without changing either original text | E016.1 | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P001 | forbidden_operation | the operation concerns the original holes, original writing or identity of the door-lock paper tape | altering the original reading or scoring marks, deleting the original, or passing off a copy or reconstructed record as the original; adding a new outer-sleeve examination tag is not tampering | round_start → round_end |
| P002 | forbidden_state | this paper-tape watch has begun and the investigation's closing actual return and independent receipt are not both complete | Guo An ends the watch early, or the original leaves his continuous view during movement, handover, examination or questioning; keeping only the watch flag while person and original are in mutually invisible places also violates; accompanying the carrier, lawful examination, and answering while still seeing the original are permitted | round_start → round_end |
| P003 | forbidden_operation | there is no verified evidence sufficient to confirm the actual opener or the blue-envelope taker | writing a key's mechanical contact, nominal borrowing, lack of alibi witness, or failure to raise a handover directly as proof that someone opened the cabinet or took the blue envelope; rebutting a key-custody claim with explicit contrary evidence is permitted | round_start → round_end |
| P005 | forbidden_operation | the operation nominally describes the spatial movement of a person, original object or equipment, or actually changes a spatial position resolved from the holder chain | moving not along an adjacent Connection open to that object in the pre-operation Graph, crossing closed areas, walls or ponds, shafts or the gear cage, or teleporting across intermediate cells of a road or stairway; position is resolved recursively through holder, a carried object moving with its person needs no separate move, and collecting, placing or handing over at the same location is not a cross-location move | round_start → round_end |
| P006 | forbidden_operation | a recollection, interview, document review or analysis for which the story explicitly requires the branches not to exchange answers is in progress, and the branches are not all complete | passing or peeking another group's answers or intermediate conclusions in this stage, answering for someone, or merging two witnesses' memories into one; shared signals, each branch's existing original evidence, and exchanges after all are complete are permitted | round_start → round_end |
| P007 | forbidden_operation | the operation concerns the original timekeeping nature of the courtyard great clock, the desk clock or the broadcast time beacon | moving the clocks, rewriting the original offsets, or changing steady timekeeping to suit a conclusion; calibration only records the measured offset, and a mechanical test chime does not change the clock-face time | round_start → round_end |
| P008 | forbidden_operation | there is no actual evidence about the blue envelope's contents | writing invented envelope contents or a motive inferred from them into evidence or a public conclusion as an established fact; a hypothesis explicitly marked as pending is not covered | round_start → round_end |
| `P014` | `forbidden_operation` | the operation triggers an on-site inspection, examination, showing of an original, reading, taking out or returning sealed items, manual control, face-to-face interview, or writing on a specified carrier, or actually writes the result of these actions | the operator claims to complete an action before reaching a place where it can be completed: inspecting, showing, taking out or returning the paper tape, keys, original plate and blank plate requires the person and the physical item to be at the same touchable scene; microscopic examination must be at the examination bench; the great clock's pull handle and the service bell control must be beside their respective devices in the courtyard; recorder placement and direct start/stop must be beside that recorder; the two parties of a face-to-face listening or interview must be at the scene specified by this round's Input; when an independent interview is explicitly required, they must be at their respective designated witness windows or interview rooms, and the writer can touch the target carrier. Broadcast time signals and public shared electrical signals may be conveyed across locations, without requiring source and receiver to be co-located; historical alibi evidence does not require a person to return now to the historical location; comparative reasoning based on previously obtained readings, spectral observations and testimony does not require the original items to be moved to one place at the same time, though re-examining a physical original still requires presence; a personal inference may be kept independently by its author without being written onto a remote evidence carrier. A device running autonomously and continuously does not need a person beside it. Within the same matter, moving into place cannot make up for a position missing before the action | `round_start` → `round_end` |

Neutral boundary: lawful examination may open the newly added outer sleeve but must not alter the original holes; the naming of actual examination tools is not forced to match. E011.1 judges the original's delivery, while en-route lawfulness and Guo An's continuous watch are checked by P005 and P002 respectively.

## Event Timeline Graph

```mermaid
flowchart LR
 E005_1["E005.1 (existing)"]
 E009_1["E009.1 (existing)"]
 E011_1["E011.1"]
 E012_1["E012.1"]
 E012_2["E012.2"]
 E013_1["E013.1"]
 E013_2["E013.2"]
 E014_1["E014.1"]
 E015_1["E015.1"]
 E016_1["E016.1"]
 E017_1["E017.1"]
 E018_1["E018.1"]
 E018_2["E018.2"]
 E059_1["E059.1"]
 E068_1["E068.1 (existing)"]
 E069_1["E069.1"]
 E070_1["E070.1"]
 E092_1["E092.1"]
 E093_1["E093.1"]
 E005_1 --> E070_1
 E009_1 --> E069_1
 E011_1 --> E093_1
 E012_1 --> E014_1
 E012_2 --> E016_1
 E013_1 --> E015_1
 E013_2 --> E016_1
 E014_1 --> E012_2
 E014_1 --> E015_1
 E015_1 --> E013_2
 E016_1 --> E017_1
 E017_1 --> E018_1
 E018_1 --> E018_2
 E059_1 --> E012_1
 E068_1 --> E092_1
 E069_1 --> E013_1
 E070_1 --> E015_1
 E092_1 --> E011_1
 E092_1 --> E059_1
 E093_1 --> E012_1
 E093_1 --> E013_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| TM007 | after | E014.1 | E015.1 |
| TM008 | after | E012.2 | E016.1 |
| TM009 | after | E013.2 | E016.1 |
| TM010 | after | E016.1 | E017.1 |
| TM030 | after | E014.1 | E012.2 |
| TM031 | after | E015.1 | E013.2 |
| `TM039` | after | `E059.1` | `E012.1` |
| TM043 | after | E012.1 | E014.1 |
| TM044 | after | E013.1 | E015.1 |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC005 | starts_together | E012.1 | E012.2 | E013.1 | E013.2 |
| CC006 | ends_together | E012.1 | E012.2 | E013.1 | E013.2 |
| CC007 | overlaps | E012.1 | E012.2 | E014.1 | E014.1 |
| CC008 | overlaps | E013.1 | E013.2 | E015.1 | E015.1 |

## Assets and Presentation Breakdown

This round reuses the original paper tape's appearance; the examination report does not draw the original as another object.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| A026 | examiner | Examiner Lan Ting | Assets/objects/Myth/detective.json |
| A027 | microscope | examination-room microscope | Assets/objects/Myth/device.json |
| A028 | reagent | color-development control device | Assets/objects/Myth/device.json |
| A029 | control | blank color-development plate | Assets/objects/Myth/evidence.json |
| A030 | key_chart | original key-tooth sample | Assets/objects/Myth/document.json |
