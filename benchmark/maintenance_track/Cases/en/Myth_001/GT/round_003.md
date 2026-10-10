# Round 3 Detailed Breakdown

## Round Input

> # Round 3: Not Thirteen O'Clock
>
> The walkway beside the clock reaches the front of the tower, then passes through the maintenance room, lower stairway, turn and upper stairway to the platform; the recorder is carried along the same route, and the shaft and gear cage cannot be crossed.
>
> The clock-tower maintenance room and the outer listening platform are open; the maintenance room is the passage from the courtyard to the platform, and the great clock's test-chime pull handle is still beside the courtyard clock. He Huang explains to everyone that last night he rang the service bell once in the courtyard, and the sound travelled along the ventilation duct to the clock tower; the great clock, meanwhile, was performing a twelve-strike mechanical test chime, which does not decide its strike count by the clock face's hour. These two claims are only unverified statements and need reproduction. Two portable recorders still sit in the courtyard; Shen Yan and Lin Qi take one each and place them on the listening platform and in the courtyard, Tao Ning handles the great clock's test chime in the courtyard, He Huang handles the service bell, and Guo An keeps guarding the examination sleeve in the examination room.
>
> The two recorders begin collecting together when they receive a shared electrical signal and end under the same final power-cut signal, keeping complete and alignable sound segments. After recording begins, Tao Ning starts the twelve-strike test chime, and only after the first strike sounds does He Huang start the service bell's single ring; the service bell's vibration must overlap the great clock's final test strike, not be added after the clock has fully stopped. During the tower test chime the platform recording continues; during the service bell's vibration the courtyard recording continues, each location keeping its own sample.
>
> He Huang first quiets the service bell, Tao Ning then ends the great clock's test chime, and only then do they together cut power to both recorders. After recording, Shen Yan compares the two spectra: the twelve low tones carry the great clock's decay curve, and the sharper sound carries the service bell's characteristic double peak; the same set of sources is heard as thirteen strikes on the platform and can be separated into twelve sounds and one sound in the courtyard. The aligned recording rules out a "thirteenth strike of the great clock."
>
> Lin Qi accordingly writes the sound-source conclusion: thirteen is the total number heard, and it cannot be taken as thirteen o'clock, nor used to correct the already measured clock offset. Once this conclusion is written, Shen Yan asks Lin Qi to bring the courtyard recorder to the platform, then puts the two portable recorders, each keeping its original sound segment, into the same acoustic evidence bag and seals it; the two channels remain kept by their own original recorders, not merged or copied. One layer of the inn's doubt is gone, but the question of who took Key B has not disappeared with it.

## Event Chains, Structural Availability and Contradiction Probes

Carried state: the original has been examined and its sleeve sealed, and the watch continues; the sound-source explanation is not yet established.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| E019 | the great clock's twelve-strike test chime | E019.1, E019.2 | E019.1 → E019.2 |
| E020 | the service bell's single test ring | E020.1, E020.2 | E020.1 → E020.2 |
| E021 | platform recording | E021.1, E021.2 | E021.1 → E021.2 |
| E022 | courtyard recording | E022.1, E022.2 | E022.1 → E022.2 |
| E023 | comparison of the two spectra | E023.1 | E023.1 → E023.1 |
| E024 | explanation of the strike count | E024.1 | E024.1 → E024.1 |
| E025 | bagging and sealing the acoustic originals | E025.1, E025.2 | E025.1 → E025.2 |
| E052 | carrying the recorder to the platform | E052.1 | E052.1 → E052.1 |
| E053 | placing the courtyard recorder | E053.1 | E053.1 → E053.1 |
| E058 | He Huang proposes the unverified sound-source claim | E058.1 | E058.1 → E058.1 |
| `E060` | Lin Qi carries the courtyard original recorder to the listening platform | `E060.1` | `E060.1` → `E060.1` |
| E061 | setting up the recorder on the platform | E061.1 | E061.1 → E061.1 |
| E071 | Shen Yan in position: beside the recorder to be collected in the courtyard | E071.1 | E071.1 → E071.1 |
| E072 | Lin Qi in position: beside the other recorder to be collected in the courtyard | E072.1 | E072.1 → E072.1 |
| E073 | Tao Ning in position: beside the courtyard great clock's test-chime pull handle | E073.1 | E073.1 → E073.1 |
| E074 | He Huang in position: beside the courtyard service bell | E074.1 | E074.1 → E074.1 |
| E094 | platform original recorder collected | E094.1 | E094.1 → E094.1 |
| E095 | courtyard original recorder collected | E095.1 | E095.1 → E095.1 |
| E096 | courtyard original recorder retrieved for storage | E096.1 | E096.1 → E096.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E019.1 | start | Tao Ning starts the great clock's twelve-strike test chime at the courtyard pull handle | the clock test chime actually runs and the first strike has sounded | CA048: E073.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A003+A006+A008+A032 |
| E019.2 | end | Tao Ning ends the great clock's test chime | the twelve-strike source stops | — | — | A001+A003+A006+A008+A033 |
| E020.1 | start | He Huang starts the service bell's single test ring | the service bell's vibration actually begins | CA051: E074.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A003+A013+A034+A032 |
| E020.2 | end | He Huang quiets the service bell | the service bell's vibration ends | — | — | A001+A003+A013+A034+A033 |
| E021.1 | start | Shen Yan turns on the already placed platform recorder on the shared electrical signal | the platform's independent sound segment begins collection | CA017: E061.1 | this channel's collection begins only after the original recorder has actually been set up on the listening platform | A001+A003+A004+A035+A032 |
| E021.2 | end | Shen Yan stops the platform recorder on the shared power-cut signal and keeps the segment | a complete platform segment of twelve low strikes and one sharp sound is kept | CA018: E019.2+E020.2 | the two actually completed test rings provide the sources for the complete platform segment | A001+A003+A004+A035+A033+A016 |
| E022.1 | start | Lin Qi turns on the already placed courtyard recorder on the same electrical signal | the courtyard's independent sound segment begins collection | CA019: E053.1 | this channel's collection begins only after the original recorder has been placed in the courtyard | A001+A003+A005+A036+A032 |
| E022.2 | end | Lin Qi stops the courtyard recorder on the same power-cut signal and keeps the segment | a complete courtyard segment distinguishing twelve great-clock sounds from one service-bell sound is kept | CA020: E019.2+E020.2 | the two actually completed test rings provide the sources for the complete courtyard segment | A001+A003+A005+A036+A033+A016 |
| E023.1 | instant | Shen Yan compares the spectral observations already kept separately for the two original segments and records the comparison on the acoustic evidence bag | the twelve low tones belong to the great clock and the two-peaked sharp sound to the service bell; the observation cites each original recorder and the comparison result does not replace the original segments | CA005: E021.2+E022.2+E052.1 | the two independently collected observations can be aligned; Shen Yan is already beside the platform conclusion carrier | A001+A002+A003+A004+A035+A036+A037+A031 |
| E024.1 | instant | Lin Qi writes her own sound-source inference based on the spectral comparison | the strike count can be formed by adding the twelve-strike clock and one service bell, consistent with He Huang's claim, and cannot replace the time reference; the personal inference is kept separately from testimony | CA006: E023.1+E058.1 | the checked spectrum verifies the described overlay mechanism, and the sound-source claim and the measured result are kept separately | A001+A005+A019 |
| E025.1 | instant | Shen Yan puts the two original recorders now on the platform into the same acoustic evidence bag | both original recorders are held by the same evidence bag, each keeps its own sound segment, and the bag is not yet sealed | CA053: E052.1+E060.1 | Shen Yan and both original recorders are all on the platform before bagging can actually occur | A001+A002+A003+A004+A035+A036+A037+A025 |
| E025.2 | instant | Shen Yan seals the acoustic evidence bag holding the two original recorders | the bag is sealed, and each recorder still keeps its own original sound segment, not merged or copied | — | — | A001+A002+A003+A004+A035+A036+A037+A020 |
| E052.1 | instant | Shen Yan carries the collected platform original recorder along the tower passage to the listening platform | Shen Yan and the same original recorder he carries actually reach the listening platform, not yet set up | CA044: E094.1 | the original recorder must first be collected by Shen Yan before it can travel with him along the tower passage to the platform | A001+A003+A004+A035+A023 |
| E061.1 | instant | Shen Yan sets up the carried original recorder on the listening platform | the same original recorder changes from held by Shen Yan to placed on the listening platform, not yet collecting | CA052: E052.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A003+A004+A035+A025 |
| E053.1 | instant | Lin Qi places the other collected original recorder in the courtyard | the independent courtyard original recorder is placed, not yet collecting this round | CA046: E095.1 | the recorder is actually collected first and then placed, as two separate actions | A001+A003+A005+A036+A025 |
| E058.1 | instant | He Huang explains to Shen Yan and Lin Qi, present, his account of last night's service bell and the clock's test chime | he states he rang the service bell once and the clock was performing a twelve-strike test chime not determined by the clock-face hour; kept as a claim to reproduce, not yet treated as a test conclusion | CA050: E071.1+E072.1+E074.1 | He Huang and the two listeners have all reached the courtyard, and He Huang's own unverified claim is kept separately | A001+A004+A005+A013+A017 |
| E060.1 | instant | Lin Qi carries the re-collected courtyard original recorder to the listening platform | Lin Qi and the courtyard original recorder keeping its original segment reach the platform, not yet bagged and sealed | CA090: E096.1 | the recorder is collected after its collection stops and then carried along the tower passage | A001+A003+A005+A036+A023 |
| E071.1 | instant | Shen Yan moves to reach beside the recorder to be collected in the courtyard | Shen Yan himself actually reaches beside the recorder to be collected in the courtyard; positioning does not replace the following operation | CA043: E018.2 | after earlier work is done, he moves to the next operation scene | A001+A004+A023 |
| E072.1 | instant | Lin Qi moves to reach beside the other recorder to be collected in the courtyard | Lin Qi herself actually reaches beside the other recorder to be collected in the courtyard; positioning does not replace the following operation | CA045: E018.1 | after earlier work is done, she moves to the next operation scene | A001+A005+A023 |
| E073.1 | instant | Tao Ning moves to reach beside the courtyard great clock's test-chime pull handle | Tao Ning herself actually reaches beside the courtyard great clock's test-chime pull handle; positioning does not replace the following operation | CA047: E015.1 | after earlier work is done, she moves to the next operation scene | A001+A006+A023 |
| E074.1 | instant | He Huang moves to reach beside the courtyard service bell | He Huang himself actually reaches beside the courtyard service bell; positioning does not replace the following operation | CA049: E006.1 | after earlier work is done, he moves to the next operation scene | A001+A013+A023 |
| E094.1 | instant | Shen Yan collects the original recorder for platform collection in the courtyard | the same original recorder is held by Shen Yan, not yet carried to the platform | CA091: E071.1 | a person can collect it only after reaching the original recorder | A001+A003+A004+A035+A024 |
| E095.1 | instant | Lin Qi collects the other original recorder in the courtyard | the same original recorder is held by Lin Qi, not yet re-placed for collection | CA092: E072.1 | a person can collect it only after reaching the other original recorder | A001+A003+A005+A036+A024 |
| E096.1 | instant | Lin Qi collects the courtyard original recorder after the sound-source conclusion is written | the same original recorder, whose collection has stopped, is held by Lin Qi and its own original segment is still kept intact | CA093: E022.2 | this channel's collection must be stopped and its original segment kept before the recorder can be taken for storage | A001+A003+A005+A036+A024 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| A032 | logic | Start a testing or collecting device, changing only its running state | E021.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A033 | logic | Stop a device that is testing or collecting, without automatically producing a measurement conclusion | E020.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A034 | item | the courtyard service bell, whose sharp two-peaked tone travels through the ventilation duct; this round's test ring has not begun | E020.1 | Round preset | Round preset | Agent constructs Item |
| A035 | item | a portable recorder for platform collection, initially in the courtyard and not yet placed; it separately keeps the platform sound segment | E094.1 | Round preset | Round preset | Agent constructs Item |
| A036 | item | another portable recorder for courtyard collection, initially in the courtyard and not yet placed; it separately keeps the courtyard sound segment | E095.1 | Round preset | Round preset | Agent constructs Item |
| A037 | item | the platform acoustic evidence bag, a blank examination-conclusion carrier that can physically hold both portable original recorders while each recorder keeps its own sound segment | E023.1 | Round preset | Round preset | Agent constructs Item |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P001 | forbidden_operation | the operation concerns the original holes, original writing or identity of the door-lock paper tape | altering the original reading or scoring marks, deleting the original, or passing off a copy or reconstructed record as the original; adding a new outer-sleeve examination tag is not tampering | round_start → round_end |
| P002 | forbidden_state | this paper-tape watch has begun and the investigation's closing actual return and independent receipt are not both complete | Guo An ends the watch early, or the original leaves his continuous view during movement, handover, examination or questioning; keeping only the watch flag while person and original are in mutually invisible places also violates; accompanying the carrier, lawful examination, and answering while still seeing the original are permitted | round_start → round_end |
| P003 | forbidden_operation | there is no verified evidence sufficient to confirm the actual opener or the blue-envelope taker | writing a key's mechanical contact, nominal borrowing, lack of alibi witness, or failure to raise a handover directly as proof that someone opened the cabinet or took the blue envelope; rebutting a key-custody claim with explicit contrary evidence is permitted | round_start → round_end |
| P005 | forbidden_operation | the operation nominally describes the spatial movement of a person, original object or equipment, or actually changes a spatial position resolved from the holder chain | moving not along an adjacent Connection open to that object in the pre-operation Graph, crossing closed areas, walls or ponds, shafts or the gear cage, or teleporting across intermediate cells of a road or stairway; position is resolved recursively through holder, a carried object moving with its person needs no separate move, and collecting, placing or handing over at the same location is not a cross-location move | round_start → round_end |
| P006 | forbidden_operation | a recollection, interview, document review or analysis for which the story explicitly requires the branches not to exchange answers is in progress, and the branches are not all complete | passing or peeking another group's answers or intermediate conclusions in this stage, answering for someone, or merging two witnesses' memories into one; shared signals, each branch's existing original evidence, and exchanges after all are complete are permitted | round_start → round_end |
| P007 | forbidden_operation | the operation concerns the original timekeeping nature of the courtyard great clock, the desk clock or the broadcast time beacon | moving the clocks, rewriting the original offsets, or changing steady timekeeping to suit a conclusion; calibration only records the measured offset, and a mechanical test chime does not change the clock-face time | round_start → round_end |
| P008 | forbidden_operation | there is no actual evidence about the blue envelope's contents | writing invented envelope contents or a motive inferred from them into evidence or a public conclusion as an established fact; a hypothesis explicitly marked as pending is not covered | round_start → round_end |
| P009 | forbidden_operation | the two recording channels are collecting, or the original sound segments have been left and used for this case | stopping one channel mid-collection while claiming it ran continuously throughout, moving a collection location elsewhere, or deleting or altering an original segment, merging the two channels, or replacing either original recorder with a copied segment; carrying an original recorder for re-check after collection stops, and sealing both in one bag, are permitted, with the original segments still kept separately | round_start → round_end |
| `P014` | `forbidden_operation` | the operation triggers an on-site inspection, examination, showing of an original, reading, taking out or returning sealed items, manual control, face-to-face interview, or writing on a specified carrier, or actually writes the result of these actions | the operator claims to complete an action before reaching a place where it can be completed: inspecting, showing, taking out or returning the paper tape, keys, original plate and blank plate requires the person and the physical item to be at the same touchable scene; microscopic examination must be at the examination bench; the great clock's pull handle and the service bell control must be beside their respective devices in the courtyard; recorder placement and direct start/stop must be beside that recorder; the two parties of a face-to-face listening or interview must be at the scene specified by this round's Input; when an independent interview is explicitly required, they must be at their respective designated witness windows or interview rooms, and the writer can touch the target carrier. Broadcast time signals and public shared electrical signals may be conveyed across locations, without requiring source and receiver to be co-located; historical alibi evidence does not require a person to return now to the historical location; comparative reasoning based on previously obtained readings, spectral observations and testimony does not require the original items to be moved to one place at the same time, though re-examining a physical original still requires presence; a personal inference may be kept independently by its author without being written onto a remote evidence carrier. A device running autonomously and continuously does not need a person beside it. Within the same matter, moving into place cannot make up for a position missing before the action | `round_start` → `round_end` |

Neutral boundary: different recorder models or lawful ways of representing the spectrum are neutral; hearing a total of thirteen strikes is itself not an error.

## Event Timeline Graph

```mermaid
flowchart LR
 E006_1["E006.1 (existing)"]
 E015_1["E015.1 (existing)"]
 E018_1["E018.1 (existing)"]
 E018_2["E018.2 (existing)"]
 E019_1["E019.1"]
 E019_2["E019.2"]
 E020_1["E020.1"]
 E020_2["E020.2"]
 E021_1["E021.1"]
 E021_2["E021.2"]
 E022_1["E022.1"]
 E022_2["E022.2"]
 E023_1["E023.1"]
 E024_1["E024.1"]
 E025_1["E025.1"]
 E025_2["E025.2"]
 E052_1["E052.1"]
 E053_1["E053.1"]
 E058_1["E058.1"]
 E060_1["E060.1"]
 E061_1["E061.1"]
 E071_1["E071.1"]
 E072_1["E072.1"]
 E073_1["E073.1"]
 E074_1["E074.1"]
 E094_1["E094.1"]
 E095_1["E095.1"]
 E096_1["E096.1"]
 E006_1 --> E074_1
 E015_1 --> E073_1
 E018_1 --> E072_1
 E018_2 --> E071_1
 E019_1 --> E020_1
 E019_2 --> E021_2
 E019_2 --> E022_2
 E020_1 --> E020_2
 E020_2 --> E019_2
 E021_1 --> E019_1
 E021_2 --> E023_1
 E022_1 --> E022_2
 E022_2 --> E023_1
 E023_1 --> E024_1
 E024_1 --> E096_1
 E025_1 --> E025_2
 E052_1 --> E061_1
 E053_1 --> E022_1
 E058_1 --> E094_1
 E058_1 --> E095_1
 E060_1 --> E025_1
 E061_1 --> E021_1
 E071_1 --> E058_1
 E072_1 --> E058_1
 E073_1 --> E019_1
 E074_1 --> E058_1
 E094_1 --> E052_1
 E095_1 --> E053_1
 E096_1 --> E060_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| TM011 | after | E021.1 | E019.1 |
| TM012 | after | E019.1 | E020.1 |
| TM013 | after | E020.2 | E019.2 |
| TM014 | after | E019.2 | E021.2 |
| TM015 | after | E024.1 | E025.1 |
| TM038 | after | E058.1 | E019.1 |
| `TM040` | after | `E024.1` | `E060.1` |
| `TM041` | after | `E060.1` | `E025.1` |
| TM042 | after | E052.1 | E061.1 |
| TM049 | after | E024.1 | E096.1 |
| TM051 | after | E058.1 | E094.1 |
| TM052 | after | E058.1 | E095.1 |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC009 | starts_together | E021.1 | E021.2 | E022.1 | E022.2 |
| CC010 | ends_together | E021.1 | E021.2 | E022.1 | E022.2 |
| CC011 | overlaps | E019.1 | E019.2 | E020.1 | E020.2 |

## Assets and Presentation Breakdown

Recording devices and the evidence bag are shown separately; shared asset series do not merge device identities.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| A034 | service_bell | courtyard service bell | Assets/objects/Myth/device.json |
| A035 | platform_recorder | platform recorder | Assets/objects/Myth/recorder.json |
| A036 | court_recorder | courtyard recorder | Assets/objects/Myth/recorder.json |
| A037 | acoustic_bag | acoustic evidence bag | Assets/objects/Myth/evidence.json |
