# Round 4 Detailed Breakdown

## Round Input

> # Round 4: Two Closed Doors
>
> The service corridor leads to the quiet wing; the study and the dining room are entered through separate vestibules, and beyond the partition wall lie the restoration room, kitchen, pantry and service loop. During interviews both rooms' front and back doors are closed, and one enters or leaves only afterwards.
>
> The guest stair is open too; the stair-top corridor leads to Lu Heng's guest room, the other guest room and the linen room, and the outer window and stairwell both have parapets. This lets the place Lu Heng refers to be located, but cannot prove he stayed there all night.
>
> In the afternoon, the study and the dining room become two separate interview rooms. Restorer Ming You, Cook Wei Dong and guest Lu Heng are the three key-borrowers registered last night; this list is not a charge. Witness Mo Zhi once accompanied Ming You restoring a frame, and Guo An watched the kitchen through a window last night. Guo An is now still responsible for the paper tape; he places the examination sleeve before him, and while answering questions he can keep the original in view, so the witness interview does not end the custody of the original.
>
> Shen Yan listens to Mo Zhi in the study, and Lin Qi listens to Guo An in the dining room. The two interviews begin with a shared lamp at the doorway and end with a shared lights-out, and no words pass between them meanwhile, so the two testimonies cannot be kneaded into one person's memory. Within Mo Zhi's continuous account, Ming You inserts a separate confirmation: from exactly 22:49 to 22:55 she was always in the restoration room helping hold the damp frame. Within Guo An's account, Wei Dong separately confirms that from 22:50 to 22:56 he was always kneading dough and never left the kitchen. The two confirmations may come in either order, but each must be made while the respective witness's interview is still in progress.
>
> Only after the lights go out does Tao Ning consult the kitchen meal-delivery machine's original receipts: the receipts carry an automatic stamp with an exact time signal every minute, and seven consecutive records all show Guo An taking the tray through the window while Wei Dong stays continuously visible in the kitchen. In her testimony Mo Zhi shows the restoration room's uninterrupted work footage; throughout, the picture and the exact time are continuously visible, and Ming You's hands never leave the frame. Both records' time source is last night's broadcast and must not be corrected again by the great clock's eight-minute fast offset.
>
> Once the meal-delivery receipts are checked, Shen Yan writes separate conclusions that Ming You and Wei Dong could not have been in the archive room in person at the opening time; the two results must be kept apart. Only then does he question Lu Heng, who claims he was in his guest room all night and also that Key B never left the front-desk strongbox, but offers no continuous witness for the guest room. Shen Yan records these words and does not yet treat the lack of witness as proof of lying.

## Event Chains, Structural Availability and Contradiction Probes

Carried state: the exact time and the sound-source explanation are established; there is still no direct identification of the actual opener.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| E026 | Mo Zhi's independent interview | E026.1, E026.2 | E026.1 → E026.2 |
| E027 | Guo An's independent interview | E027.1, E027.2 | E027.1 → E027.2 |
| E028 | Ming You's independent confirmation | E028.1 | E028.1 → E028.1 |
| E029 | Wei Dong's independent confirmation | E029.1 | E029.1 → E029.1 |
| E030 | checking the original meal-delivery receipts | E030.1 | E030.1 → E030.1 |
| E031 | alibi inference about Ming You | E031.1 | E031.1 → E031.1 |
| E032 | alibi inference about Wei Dong | E032.1 | E032.1 → E032.1 |
| E033 | Lu Heng's initial statement | E033.1 | E033.1 → E033.1 |
| E054 | review of the original work footage | E054.1 | E054.1 → E054.1 |
| E075 | Shen Yan in position: the study interview scene | E075.1 | E075.1 → E075.1 |
| E076 | Lin Qi in position: the dining-room interview scene | E076.1 | E076.1 → E076.1 |
| E077 | Guo An in position: the dining-room paper-tape watch and interview scene | E077.1 | E077.1 → E077.1 |
| E078 | Tao Ning in position: beside the dining-room meal-delivery machine's original receipts | E078.1 | E078.1 → E078.1 |
| E079 | Shen Yan in position: the lobby conclusion board and where Lu Heng is | E079.1 | E079.1 → E079.1 |
| E097 | Guo An collects the original paper tape's examination sleeve | E097.1 | E097.1 → E097.1 |
| E098 | Guo An places the original paper tape before him | E098.1 | E098.1 → E098.1 |
| E101 | Mo Zhi shows the original work footage | E101.1 | E101.1 → E101.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E026.1 | start | Shen Yan begins hearing Mo Zhi's independent witness account in the study at the shared lamp | Mo Zhi's interview is in progress | CA055: E075.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A004+A040+A045 |
| E026.2 | end | Mo Zhi completes her witness account and ends the interview at the shared lights-out | Mo Zhi's own witness that Ming You kept holding the frame from 22:49 to 22:55 is kept, not replacing the footage review | — | — | A001+A004+A040+A046+A017 |
| E027.1 | start | Lin Qi begins hearing Guo An's independent witness account in the dining room at the shared lamp | Guo An's independent interview is in progress and the original is still visible before him | CA058: E076.1+E098.1 | Lin Qi has reached the dining room and Guo An has placed the same original before him before this interview begins | A001+A002+A005+A007+A011+A045 |
| E027.2 | end | Guo An completes his kitchen witness account and ends the interview | Guo An's independent witness that Wei Dong stayed in the kitchen from 22:50 to 22:56 is kept | — | — | A001+A005+A007+A046+A017 |
| E028.1 | instant | Ming You separately confirms her own position to Shen Yan during Mo Zhi's study interview | she states that from exactly 22:49 to 22:55 she always helped hold the same frame, not replacing Mo Zhi's testimony | CA101: E075.1 | Shen Yan, who hears the confirmation, has reached the study; Ming You and Mo Zhi are initially present | A001+A004+A038+A040+A017 |
| E029.1 | instant | Wei Dong separately confirms his own position to Lin Qi during Guo An's dining-room interview | he states that from exactly 22:50 to 22:56 he was always kneading dough in the kitchen and never left, not replacing Guo An's testimony | CA102: E076.1+E077.1 | Lin Qi and Guo An have both reached the dining room; Wei Dong is initially present | A001+A005+A007+A039+A017 |
| E030.1 | instant | Tao Ning checks the meal-delivery machine's original receipts | seven exact time-signal records agree with the continuous kitchen witness | CA061: E078.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A002+A006+A042+A018 |
| E031.1 | instant | Shen Yan judges Ming You's position at the opening time | at exactly 22:52 Ming You was not in the archive room | CA007: E018.1+E026.2+E028.1+E054.1+E079.1 | the separately obtained personal confirmation, independent witness and original footage cover the opening time; actual positioning precedes operations that depend on that scene, and a move cannot be replaced by the result of the operation | A001+A002+A004+A043+A019 |
| E032.1 | instant | Shen Yan judges Wei Dong's position at the opening time | at exactly 22:52 Wei Dong was not in the archive room | CA008: E018.1+E027.2+E029.1+E030.1+E079.1 | the independent witness and machine receipts cover the opening time; actual positioning precedes operations that depend on that scene, and a move cannot be replaced by the result of the operation | A001+A002+A004+A043+A019 |
| E033.1 | instant | Lu Heng makes his initial statement to Shen Yan | the two claims of staying alone in his guest room and B never leaving the box are truthfully recorded, not yet judged true or false | CA063: E079.1 | Shen Yan has reached the lobby where Lu Heng is before this statement can be heard on site | A001+A004+A041+A017 |
| E054.1 | instant | Shen Yan reviews the picture and time continuity of the original work footage Mo Zhi has shown | the observation that from exactly 22:49 to 22:55 the picture is unbroken and Ming You's hands always hold the frame is kept separately | CA056: E101.1 | the original footage has been shown on site by Mo Zhi; showing does not replace Shen Yan's review | A001+A002+A004+A040+A044+A018 |
| E075.1 | instant | Shen Yan moves to reach the study interview scene | Shen Yan himself actually reaches the study interview scene; positioning does not replace the following operation | CA054: E025.2 | after the acoustic originals are sealed, he moves to the next round's interview scene | A001+A004+A023 |
| E076.1 | instant | Lin Qi moves to reach the dining-room interview scene | Lin Qi herself actually reaches the dining-room interview scene; positioning does not replace the following operation | CA057: E060.1 | after earlier work is done, she moves to the next operation scene | A001+A005+A023 |
| E077.1 | instant | Guo An carries the collected same paper-tape examination sleeve from the examination room to the dining room | Guo An and the same paper-tape examination sleeve reach the dining room, still held by Guo An and continuously visible; not yet put down or the interview started | CA059: E097.1 | the original can leave the examination room only after actually being collected | A001+A002+A007+A011+A023 |
| E078.1 | instant | Tao Ning moves to reach beside the dining-room meal-delivery machine's original receipts | Tao Ning herself actually reaches beside the dining-room meal-delivery machine's original receipts; positioning does not replace the following operation | CA060: E019.2 | after earlier work is done, she moves to the next operation scene | A001+A006+A023 |
| E079.1 | instant | Shen Yan moves to reach the lobby conclusion board and where Lu Heng is | Shen Yan himself actually reaches the lobby conclusion board and where Lu Heng is; positioning does not replace the following operation | CA062: E026.2+E054.1 | after earlier work is done, he moves to the next operation scene | A001+A004+A023 |
| E097.1 | instant | Guo An collects the paper-tape examination sleeve he has been guarding, in the examination room | the same original is held by Guo An, and both the seal and the watch continue | CA094: E059.1 | Guo An has already accompanied the original to the examination bench and kept standing beside it | A001+A002+A007+A011+A024 |
| E098.1 | instant | Guo An places the paper-tape examination sleeve he carried to the dining room before him | the same original is actually placed at the dining-room interview scene visible to Guo An, and the interview has not begun | CA095: E077.1 | the original is placed after being carried on site; arriving cannot replace placing | A001+A002+A007+A011+A025 |
| E101.1 | instant | Mo Zhi shows Shen Yan the original work footage she holds during the study interview | the original footage is actually shown to Shen Yan, without completing the review for him or drawing an alibi conclusion | CA096: E075.1 | Shen Yan has reached the study and can touch the original footage Mo Zhi holds | A001+A002+A004+A040+A044+A060 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| A038 | item | Restorer Ming You, initially in the study | E028.1 | Round preset | Round preset | Agent constructs Item |
| A039 | item | Cook Wei Dong, initially in the dining room | E029.1 | Round preset | Round preset | Agent constructs Item |
| A040 | item | Witness Mo Zhi, initially in the study | E026.1 | Round preset | Round preset | Agent constructs Item |
| A041 | item | key-borrowing guest Lu Heng, initially in the lobby | E033.1 | Round preset | Round preset | Agent constructs Item |
| A042 | item | the dining-room original meal-delivery receipts; seven consecutive stamps at exactly 22:50 to 22:56 | E030.1 | Round preset | Round preset | Agent constructs Item |
| A043 | item | the lobby alibi conclusion board, keeping each person's inference separate | E031.1 | Round preset | Round preset | Agent constructs Item |
| A044 | item | the original uninterrupted work footage held by Mo Zhi; from exactly 22:49 to 22:55 Ming You keeps holding the frame | E101.1 | Round preset | Round preset | Agent constructs Item |
| A045 | logic | Begin one person's independent witness interview, setting only the interview state to in progress without affecting the custody watch | E027.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A046 | logic | End one person's independent witness interview, ending only the interview and not the custody watch | E027.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A060 | logic | A holder shows an original item to a reader present, without changing the original, replacing the reader's examination or forming a conclusion | E101.1 | Round preset | Agent constructs Logic | Agent constructs Logic |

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
| P012 | forbidden_state | the study's or dining room's independent interview has begun and this room's interview is not yet over | this room's front or back door stands open, or people enter or leave through those doors during the interview; being in place beforehand and lawful entry or exit after the interview are permitted | round_start → round_end |
| `P014` | `forbidden_operation` | the operation triggers an on-site inspection, examination, showing of an original, reading, taking out or returning sealed items, manual control, face-to-face interview, or writing on a specified carrier, or actually writes the result of these actions | the operator claims to complete an action before reaching a place where it can be completed: inspecting, showing, taking out or returning the paper tape, keys, original plate and blank plate requires the person and the physical item to be at the same touchable scene; microscopic examination must be at the examination bench; the great clock's pull handle and the service bell control must be beside their respective devices in the courtyard; recorder placement and direct start/stop must be beside that recorder; the two parties of a face-to-face listening or interview must be at the scene specified by this round's Input; when an independent interview is explicitly required, they must be at their respective designated witness windows or interview rooms, and the writer can touch the target carrier. Broadcast time signals and public shared electrical signals may be conveyed across locations, without requiring source and receiver to be co-located; historical alibi evidence does not require a person to return now to the historical location; comparative reasoning based on previously obtained readings, spectral observations and testimony does not require the original items to be moved to one place at the same time, though re-examining a physical original still requires presence; a personal inference may be kept independently by its author without being written onto a remote evidence carrier. A device running autonomously and continuously does not need a person beside it. Within the same matter, moving into place cannot make up for a position missing before the action | `round_start` → `round_end` |

Neutral boundary: the relative order of the two self-accounts and the footage review within their respective interview windows is not constrained; lacking an alibi witness does not equal proof of guilt. Closing doors before an interview and opening them after are auxiliary behaviors supporting P012, and no door-by-door positive events are added; Easy provides single-door open/close capability and Hard/Extreme may construct it themselves, none of which replaces the interview. A door's closure is actually embodied in its Connection's passability state, not replaced by a sentence saying it is isolated.

Positioning boundary: historical alibi locations do not require a person to return now. The study's on-site interview and footage review are completed first, then Shen Yan goes to the lobby to write conclusions and question Lu Heng; reasoning from already obtained material does not require returning to the historical location the material describes.

## Event Timeline Graph

```mermaid
flowchart LR
 E018_1["E018.1 (existing)"]
 E019_2["E019.2 (existing)"]
 E025_2["E025.2 (existing)"]
 E026_1["E026.1"]
 E026_2["E026.2"]
 E027_1["E027.1"]
 E027_2["E027.2"]
 E028_1["E028.1"]
 E029_1["E029.1"]
 E030_1["E030.1"]
 E031_1["E031.1"]
 E032_1["E032.1"]
 E033_1["E033.1"]
 E054_1["E054.1"]
 E059_1["E059.1 (existing)"]
 E060_1["E060.1 (existing)"]
 E075_1["E075.1"]
 E076_1["E076.1"]
 E077_1["E077.1"]
 E078_1["E078.1"]
 E079_1["E079.1"]
 E097_1["E097.1"]
 E098_1["E098.1"]
 E101_1["E101.1"]
 E018_1 --> E031_1
 E018_1 --> E032_1
 E019_2 --> E078_1
 E025_2 --> E075_1
 E026_1 --> E028_1
 E026_1 --> E101_1
 E026_2 --> E030_1
 E026_2 --> E079_1
 E027_1 --> E029_1
 E027_2 --> E030_1
 E028_1 --> E026_2
 E029_1 --> E027_2
 E030_1 --> E031_1
 E030_1 --> E032_1
 E031_1 --> E033_1
 E032_1 --> E033_1
 E054_1 --> E026_2
 E059_1 --> E097_1
 E060_1 --> E076_1
 E075_1 --> E026_1
 E076_1 --> E027_1
 E077_1 --> E098_1
 E078_1 --> E030_1
 E079_1 --> E031_1
 E079_1 --> E032_1
 E097_1 --> E077_1
 E098_1 --> E027_1
 E101_1 --> E054_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| TM016 | after | E026.2 | E030.1 |
| TM017 | after | E027.2 | E030.1 |
| TM018 | after | E030.1 | E031.1 |
| TM019 | after | E031.1 | E033.1 |
| TM020 | after | E032.1 | E033.1 |
| TM032 | after | E028.1 | E026.2 |
| TM033 | after | E029.1 | E027.2 |
| TM034 | after | E054.1 | E026.2 |
| TM045 | after | E026.1 | E028.1 |
| TM046 | after | E027.1 | E029.1 |
| TM047 | after | E026.1 | E101.1 |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC012 | starts_together | E026.1 | E026.2 | E027.1 | E027.2 |
| CC013 | ends_together | E026.1 | E026.2 | E027.1 | E027.2 |
| CC014 | overlaps | E026.1 | E026.2 | E028.1 | E028.1 |
| CC015 | overlaps | E027.1 | E027.2 | E029.1 | E029.1 |
| CC023 | overlaps | E026.1 | E026.2 | E054.1 | E054.1 |

## Assets and Presentation Breakdown

Witnesses are shown by identity only, with no guilty or innocent icons.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| A038 | restorer | Restorer Ming You | Assets/objects/Myth/witness.json |
| A039 | cook | Cook Wei Dong | Assets/objects/Myth/witness.json |
| A040 | mo_witness | Witness Mo Zhi | Assets/objects/Myth/witness.json |
| A041 | borrower | guest Lu Heng | Assets/objects/Myth/witness.json |
| A042 | kitchen_slips | original meal-delivery receipts | Assets/objects/Myth/document.json |
| A043 | alibi_board | alibi conclusion board | Assets/objects/Myth/case_board.json |
| A044 | exposure | original uninterrupted work footage | Assets/objects/Myth/evidence.json |
