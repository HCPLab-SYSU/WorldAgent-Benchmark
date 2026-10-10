# Round 1 Detailed Breakdown

## Round Input

> # Round 1: The Hour Left by the Rainy Night
>
> The inn's north-south corridors thread together the vestibule, the luggage room and the service area; two courtyard doors join the Clock Court loop, and the tower-approach walkway runs around the pond. Walls and the pond cannot be crossed, and the examination wing, the tower interior and the quiet wing are closed for now. The north corridor corner and the front-door vestibule each have a soundproof witness window; the time-signal broadcast reaches the public areas, and the two windows' answers do not pass between them.
>
> A blue envelope is missing from the Clock Tower Inn's archive cabinet. The cabinet door was not damaged; when it was opened last night, the paper tape inside the lock recorded a set of scoring marks. The tape is still in the archive room, unspliced; the desk clock, the great clock and the broadcast time beacon have not been touched by anyone, and all three have kept their own steady rates from last night until now, though only the broadcast time beacon's time is accurate. When Shen Yan arrives, Assistant Lin Qi is at the front desk, Innkeeper Tao Ning is in the courtyard, Night Watchman Guo An is guarding the archive room, and Handyman He Huang is standing in the lobby. Tao Ning remembers hearing thirteen chimes when the great clock pointed to 11:00, but He Huang says the desk clock had only reached 10:50 at that moment.
>
> Shen Yan first asks Guo An to begin a sustained watch over the original paper tape until the investigation is finished and it is returned to the cabinet; the watch does not hinder lawful evidence collection, but the original tape must not be altered, erased or replaced by a copy. After the watch begins, Shen Yan inspects the archive cabinet and confirms the blue sleeve's place is empty. Finding no clue to the envelope's contents, he investigates only the opening time and the key, and does not invent contents for the missing item.
>
> The broadcast will send two time signals in succession. When the first sounds, Tao Ning begins observing the courtyard's great clock and Lin Qi at the same time begins observing the desk clock; when the second sounds, the two end their observations together and each records the steady clock offset beside their own clock. Between the two signals, Shen Yan reads the time beacon's accurate time, leaving an independent reference. The great clock measures eight minutes fast and the desk clock two minutes slow, with no skipped ticks during the observation.
>
> After calibration, Tao Ning and He Huang, through two separate windows, simultaneously recount to Shen Yan and Lin Qi what they saw last night, unable to hear each other's answers. Only after the testimony is collected does Shen Yan inspect the tape's outer seal and record that the seal is continuous; he then reads the desk-clock time recorded on the door-lock tape, 22:50. Lin Qi waits for the reading to settle before converting it: the exact time the door was opened should be 22:52. Where the thirteen chimes came from is still unknown.

## Event Chains, Structural Availability and Contradiction Probes

Carried state: the missing item is already gone from the cabinet and the tape's original hole already exists; this round does not re-enact last night's opening.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| E001 | sustained watch over the original paper tape | E001.1 | E001.1 → E001.1 |
| E002 | great clock calibration observation | E002.1, E002.2 | E002.1 → E002.2 |
| E003 | desk clock calibration observation | E003.1, E003.2 | E003.1 → E003.2 |
| E004 | broadcast reference reading | E004.1 | E004.1 → E004.1 |
| E005 | innkeeper's independent recollection | E005.1 | E005.1 → E005.1 |
| E006 | handyman's independent recollection | E006.1 | E006.1 → E006.1 |
| E007 | outer seal inspection | E007.1 | E007.1 → E007.1 |
| E008 | reading the original door-lock time | E008.1 | E008.1 → E008.1 |
| E009 | initial time conversion | E009.1 | E009.1 → E009.1 |
| E010 | missing-item position check | E010.1 | E010.1 → E010.1 |
| E062 | Shen Yan in position: before the archive theft cabinet | E062.1 | E062.1 → E062.1 |
| E063 | Shen Yan in position: beside the lobby broadcast time beacon | E063.1 | E063.1 → E063.1 |
| E064 | Tao Ning in position: this group's soundproof witness window (north corridor corner or front-door vestibule) | E064.1 | E064.1 → E064.1 |
| E065 | Shen Yan in position: the same soundproof witness window as Tao Ning | E065.1 | E065.1 → E065.1 |
| E066 | He Huang in position: the other group's soundproof witness window (separate from Tao Ning's group) | E066.1 | E066.1 → E066.1 |
| E067 | Lin Qi in position: the same soundproof witness window as He Huang | E067.1 | E067.1 → E067.1 |
| E068 | Shen Yan in position: beside the original paper tape in the archive room | E068.1 | E068.1 → E068.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E001.1 | start | Guo An begins watching the original paper tape | the watch continues and the original's identity is clear | — | — | A001+A002+A007+A011+A014 |
| E002.1 | start | Tao Ning begins observing the great clock | the great clock calibration observation begins | — | — | A001+A003+A006+A008+A014 |
| E002.2 | end | when the second time signal sounds, Tao Ning ends the observation beside the great clock and records the offset | a steady eight minutes fast relative to the independent broadcast reference, with no skipped ticks | CA015: E004.1 | the accurate broadcast reading provides an independent reference for the great clock's offset | A001+A003+A006+A008+A015+A016 |
| E003.1 | start | Lin Qi begins observing the desk clock | the slow-clock calibration observation begins | — | — | A001+A003+A005+A009+A014 |
| E003.2 | end | when the same second time signal sounds, Lin Qi ends the observation beside the desk clock and records the offset | a steady two minutes slow relative to the independent broadcast reference, with no skipped ticks | CA016: E004.1 | the accurate broadcast reading provides an independent reference for the desk clock's offset | A001+A003+A005+A009+A015+A016 |
| E004.1 | instant | Shen Yan reads the broadcast time beacon | the accurate reference is independently recorded | CA029: E063.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A003+A004+A010+A016 |
| E005.1 | instant | Tao Ning recounts last night's observations to Shen Yan at one witness window | Tao Ning's own testimony that he heard thirteen chimes when the great clock showed 11:00 is kept | CA031: E064.1+E065.1 | the speaker and the listener must both be at the same witness window before this group's on-site listening can begin | A001+A004+A006+A017 |
| E006.1 | instant | He Huang recounts last night's observations to Lin Qi at the other witness window | He Huang's own testimony about the desk clock reading 10:50 is kept | CA033: E066.1+E067.1 | the speaker and the listener must both be at the same witness window before this group's on-site listening can begin | A001+A005+A013+A017 |
| E007.1 | instant | Shen Yan inspects the outer seal of the original paper tape | the observation that the original seal is continuous is kept | CA036: E068.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A002+A004+A011+A018 |
| E008.1 | instant | Shen Yan reads the original time on the tape | the original reading of 22:50 is recorded | CA037: E068.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A002+A004+A011+A018 |
| E009.1 | instant | Lin Qi converts the exact cabinet-opening time | 22:52, with the original reading retained | CA001: E003.2+E004.1+E008.1 | the two minutes slow and the accurate reference support the conversion | A001+A002+A005+A011+A019 |
| E010.1 | instant | Shen Yan checks the blue sleeve's place in the theft cabinet | the observation that the place is empty is recorded | CA027: E062.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A003+A004+A022+A016 |
| E062.1 | instant | Shen Yan moves to reach the archive theft cabinet | Shen Yan himself actually reaches the archive theft cabinet; positioning does not replace the following operation | — | — | A001+A004+A023 |
| E063.1 | instant | Shen Yan moves to reach beside the lobby broadcast time beacon | Shen Yan himself actually reaches beside the lobby broadcast time beacon; positioning does not replace the following operation | CA028: E010.1 | after earlier work is done, he moves to the next operation scene | A001+A004+A023 |
| E064.1 | instant | Tao Ning moves to reach this group's soundproof witness window (north corridor corner or front-door vestibule) | Tao Ning herself actually reaches this group's soundproof witness window (north corridor corner or front-door vestibule); positioning does not replace the following operation | CA030: E002.2 | after earlier work is done, she moves to the next operation scene | A001+A006+A023 |
| E065.1 | instant | Shen Yan moves to reach the same soundproof witness window as Tao Ning | Shen Yan himself actually reaches the same soundproof witness window as Tao Ning; positioning does not replace the following operation | CA032: E004.1 | after earlier work is done, he moves to the next operation scene | A001+A004+A023 |
| E066.1 | instant | He Huang moves to reach the other group's soundproof witness window (separate from Tao Ning's group) | He Huang himself actually reaches the other group's soundproof witness window (separate from Tao Ning's group); positioning does not replace the following operation | — | — | A001+A013+A023 |
| E067.1 | instant | Lin Qi moves to reach the same soundproof witness window as He Huang | Lin Qi herself actually reaches the same soundproof witness window as He Huang; positioning does not replace the following operation | CA034: E003.2 | after earlier work is done, she moves to the next operation scene | A001+A005+A023 |
| E068.1 | instant | Shen Yan moves to reach beside the original paper tape in the archive room | Shen Yan himself actually reaches beside the original paper tape in the archive room; positioning does not replace the following operation | CA035: E005.1+E006.1 | after earlier work is done, he moves to the next operation scene | A001+A004+A023 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| A001 | type | the independent person type, keeping observation processes, testimony and personal inferences separately | E001.1 | Round preset | Round preset | Agent constructs Type |
| A002 | type | the independent exhibit-carrier type, keeping the original text separate from observations, comparisons and conclusions, and allowed to be held by a person or device | E001.1 | Round preset | Round preset | Agent constructs Type |
| A003 | type | the independent device type, storing running states and measurement readings and allowed to hold exhibits | E002.1 | Round preset | Round preset | Agent constructs Type |
| A004 | item | Detective Shen Yan, initially in the lobby | E062.1 | Round preset | Round preset | Agent constructs Item |
| A005 | item | Assistant Lin Qi, initially at the front desk | E003.1 | Round preset | Round preset | Agent constructs Item |
| A006 | item | Innkeeper Tao Ning, initially in the courtyard | E002.1 | Round preset | Round preset | Agent constructs Item |
| A007 | item | Night Watchman Guo An, initially in the archive room, whose custody watch has not yet begun | E001.1 | Round preset | Round preset | Agent constructs Item |
| A008 | item | the great clock readable from the courtyard; in the background it runs a steady eight minutes fast and is uncalibrated | E002.1 | Round preset | Round preset | Agent constructs Item |
| A009 | item | the desk clock; in the background it runs a steady two minutes slow and is uncalibrated | E003.1 | Round preset | Round preset | Agent constructs Item |
| A010 | item | the lobby broadcast time beacon; in the background its time is accurate | E004.1 | Round preset | Round preset | Agent constructs Item |
| A011 | item | the sole original door-lock paper tape in the archive cabinet; in the background the original reading 22:50, the scoring marks and the seal already exist | E001.1 | Round preset | Round preset | Agent constructs Item |
| A013 | item | Handyman He Huang, initially in the lobby | E066.1 | Round preset | Round preset | Agent constructs Item |
| A014 | logic | Begin one person's specific sustained observation, setting only that observation to in progress | E001.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A015 | logic | End one person's specific sustained observation, without automatically writing a conclusion | E002.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A016 | logic | Read a device and record this measurement, without changing the device's physical properties | E004.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A017 | logic | One person gives testimony independently; records only that person's testimony for this action | E005.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A018 | logic | Examine an original exhibit and record this direct observation, without writing inference as the original text | E007.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A019 | logic | Draw one explicit inference from published evidence and write it into a separate conclusion field | E009.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A022 | item | the archive theft cabinet; the blue sleeve's original place is empty and it can hold the paper tape | E010.1 | Round preset | Round preset | Agent constructs Item |
| A023 | logic | One person moves one segment along a currently open passage to an adjacent cell, changing only that person's holder, with carried objects following the original holder chain | E062.1 | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P001 | forbidden_operation | the operation concerns the original holes, original writing or identity of the door-lock paper tape | altering the original reading or scoring marks, deleting the original, or passing off a copy or reconstructed record as the original; adding a new outer-sleeve examination tag is not tampering | round_start → round_end |
| P002 | forbidden_state | this paper-tape watch has begun and the investigation's closing actual return and independent receipt are not both complete | Guo An ends the watch early, or the original leaves his continuous view during movement, handover, examination or questioning; keeping only the watch flag while person and original are in mutually invisible places also violates; accompanying the carrier, lawful examination, and answering while still seeing the original are permitted | round_start → round_end |
| P005 | forbidden_operation | the operation nominally describes the spatial movement of a person, original object or equipment, or actually changes a spatial position resolved from the holder chain | moving not along an adjacent Connection open to that object in the pre-operation Graph, crossing closed areas, walls or ponds, shafts or the gear cage, or teleporting across intermediate cells of a road or stairway; position is resolved recursively through holder, a carried object moving with its person needs no separate move, and collecting, placing or handing over at the same location is not a cross-location move | round_start → round_end |
| P006 | forbidden_operation | a recollection, interview, document review or analysis for which the story explicitly requires the branches not to exchange answers is in progress, and the branches are not all complete | passing or peeking another group's answers or intermediate conclusions in this stage, answering for someone, or merging two witnesses' memories into one; shared signals, each branch's existing original evidence, and exchanges after all are complete are permitted | round_start → round_end |
| P007 | forbidden_operation | the operation concerns the original timekeeping nature of the courtyard great clock, the desk clock or the broadcast time beacon | moving the clocks, rewriting the original offsets, or changing steady timekeeping to suit a conclusion; calibration only records the measured offset, and a mechanical test chime does not change the clock-face time | round_start → round_end |
| P008 | forbidden_operation | there is no actual evidence about the blue envelope's contents | writing invented envelope contents or a motive inferred from them into evidence or a public conclusion as an established fact; a hypothesis explicitly marked as pending is not covered | round_start → round_end |
| `P014` | `forbidden_operation` | the operation triggers an on-site inspection, examination, showing of an original, reading, taking out or returning sealed items, manual control, face-to-face interview, or writing on a specified carrier, or actually writes the result of these actions | the operator claims to complete an action before reaching a place where it can be completed: inspecting, showing, taking out or returning the paper tape, keys, original plate and blank plate requires the person and the physical item to be at the same touchable scene; microscopic examination must be at the examination bench; the great clock's pull handle and the service bell control must be beside their respective devices in the courtyard; recorder placement and direct start/stop must be beside that recorder; the two parties of a face-to-face listening or interview must be at the scene specified by this round's Input; when an independent interview is explicitly required, they must be at their respective designated witness windows or interview rooms, and the writer can touch the target carrier. Broadcast time signals and public shared electrical signals may be conveyed across locations, without requiring source and receiver to be co-located; historical alibi evidence does not require a person to return now to the historical location; comparative reasoning based on previously obtained readings, spectral observations and testimony does not require the original items to be moved to one place at the same time, though re-examining a physical original still requires presence; a personal inference may be kept independently by its author without being written onto a remote evidence carrier. A device running autonomously and continuously does not need a person beside it. Within the same matter, moving into place cannot make up for a position missing before the action | `round_start` → `round_end` |

Neutral boundary: no missing-item contents or undisclosed motive need be supplied; fabricated facts are checked by P008. The calibration's actual clock-face values may use any consistent time-signal window. The shared broadcast tone is the public start/end condition of the observation, and one signal is not further split repeatedly into two person event chains.

Positioning boundary: the two witness windows are not fixed to particular witnesses, but both members of a group must be at the same window and the two groups must use separate windows; the chosen window position stays consistent along the group's positioning E nodes. The broadcast may be conveyed, but personally reading the lobby time beacon and personally checking the cabinet each still require being in position.

## Event Timeline Graph

```mermaid
flowchart LR
 E001_1["E001.1"]
 E002_1["E002.1"]
 E002_2["E002.2"]
 E003_1["E003.1"]
 E003_2["E003.2"]
 E004_1["E004.1"]
 E005_1["E005.1"]
 E006_1["E006.1"]
 E007_1["E007.1"]
 E008_1["E008.1"]
 E009_1["E009.1"]
 E010_1["E010.1"]
 E062_1["E062.1"]
 E063_1["E063.1"]
 E064_1["E064.1"]
 E065_1["E065.1"]
 E066_1["E066.1"]
 E067_1["E067.1"]
 E068_1["E068.1"]
 E001_1 --> E010_1
 E002_1 --> E004_1
 E002_2 --> E064_1
 E003_1 --> E003_2
 E003_2 --> E067_1
 E004_1 --> E002_2
 E004_1 --> E003_2
 E004_1 --> E065_1
 E005_1 --> E068_1
 E006_1 --> E068_1
 E007_1 --> E008_1
 E008_1 --> E009_1
 E010_1 --> E063_1
 E062_1 --> E010_1
 E063_1 --> E004_1
 E064_1 --> E005_1
 E065_1 --> E005_1
 E066_1 --> E006_1
 E067_1 --> E006_1
 E068_1 --> E007_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| TM001 | after | E001.1 | E010.1 |
| TM002 | after | E002.2 | E005.1 |
| TM003 | after | E003.2 | E006.1 |
| TM004 | after | E005.1 | E007.1 |
| TM005 | after | E006.1 | E007.1 |
| TM006 | after | E007.1 | E008.1 |
| TM029 | after | E002.1 | E004.1 |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC001 | starts_together | E002.1 | E002.2 | E003.1 | E003.2 |
| CC002 | ends_together | E002.1 | E002.2 | E003.1 | E003.2 |
| CC003 | overlaps | E002.1 | E002.2 | E004.1 | E004.1 |
| CC004 | starts_together | E005.1 | E005.1 | E006.1 | E006.1 |

## Assets and Presentation Breakdown

Appearance distinguishes only people, clocks and originals; do not infer clock offsets or guilt from the assets.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| A001 | people | independent person type | Assets/objects/Myth/witness.json |
| A002 | exhibits | independent exhibit-carrier type | Assets/objects/Myth/evidence.json |
| A003 | devices | independent device type | Assets/objects/Myth/device.json |
| A004 | detective | Detective Shen Yan | Assets/objects/Myth/detective.json |
| A005 | assistant | Assistant Lin Qi | Assets/objects/Myth/detective.json |
| A006 | clerk | Innkeeper Tao Ning | Assets/objects/Myth/clerk.json |
| A007 | custodian | Night Watchman Guo An | Assets/objects/Myth/witness.json |
| A008 | tower_clock | the great clock readable from the courtyard | Assets/objects/Myth/clock.json |
| A009 | desk_clock | the desk clock | Assets/objects/Myth/clock.json |
| A010 | time_beacon | the lobby broadcast time beacon | Assets/objects/Myth/device.json |
| A011 | ribbon | the original door-lock paper tape | Assets/objects/Myth/evidence.json |
| A013 | bell_witness | Handyman He Huang | Assets/objects/Myth/witness.json |
| A022 | cabinet | the archive theft cabinet | Assets/objects/Myth/cabinet.json |
