# Round 3 Details

## Round Input

> # Round 3: Three People's Accounts
>
> Tang Yi is in the west records room, Ye Song in the east collation room, and Mo Cen is still at the reading desk. Wen Zhi and Gao Yuan return to their own rooms, each closes the door, and conducts an interview with an independent record book; they open their records on the same start bell and do not pass testimony to the other room before the isolation is removed. Wen Zhi questions Tang Yi, and Gao Yuan questions Ye Song. Tang Yi says he was at the restoration furnace pressing old plans flat from 18:08 to 18:22; Ye Song says he was at the gatehouse checking the delivery list from 18:05 to 18:25. They give their own accounts first, while the records are still open and neither has heard the other's version.
>
> While both rooms maintain independent records, Lin Cheng questions Mo Cen again at the reading desk. Mo Cen insists he did not touch the red folder and admits he borrowed the inner-room key at 18:10, explaining that it was only to look for a catalogue. Only after the two independent statements are recorded and Lin Cheng's follow-up questioning has also ended do Wen Zhi and Gao Yuan each end their interview records; which one ends first does not affect the independence of the statements. Only after both rooms have removed their isolation does Lin Cheng compare the three accounts, writing "pending external-evidence verification" beside each statement, and does not treat mutual consistency as truth.
>
> After the comparison is complete, Wen Zhi examines the furnace-side stub Tang Yi presents, which is printed with only a work batch number and two time punches at 18:08 and 18:22; at the same time Gao Yuan examines the gatehouse receipt Ye Song hands over, which reads 18:09 to 18:29. Ye Song says the gatehouse clock is four minutes fast, and Tang Yi says the furnace has the attendant's separate continuous monitoring. Lin Cheng retains the original readings on both sheets and does not change the times to accommodate the testimony. The stub and the receipt are both materials provided by the parties, and independent records still have to be found next.

## Events, structural availability, and contradiction probes

Carried-over state: the photograph is sealed, both optical devices are off, and the disputed page and Su He have returned to the reading desk; the two working copies continue to exist. The newly added Tang Yi is in the west room and Ye Song in the east room, holding their own party materials; they have not yet undergone formal interviews.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E020` | Wen Zhi's independent interview record window | `E020.1`, `E020.2` | `E020.1` → `E020.2` |
| `E021` | Gao Yuan's independent interview record window | `E021.1`, `E021.2` | `E021.1` → `E021.2` |
| `E022` | Tang Yi's statement | `E022.1` | `E022.1` → `E022.1` |
| `E023` | Ye Song's statement | `E023.1` | `E023.1` → `E023.1` |
| `E024` | Mo Cen's supplementary statement | `E024.1` | `E024.1` → `E024.1` |
| `E025` | Compare statements pending verification | `E025.1` | `E025.1` → `E025.1` |
| `E026` | Read furnace-side stub | `E026.1` | `E026.1` → `E026.1` |
| `E027` | Read gatehouse receipt | `E027.1` | `E027.1` → `E027.1` |
| `E062` | Wen Zhi returns to the west records room | `E062.1` | `E062.1` → `E062.1` |
| `E063` | Gao Yuan returns to the east collation room | `E063.1` | `E063.1` → `E063.1` |
| `E085` | Wen Zhi closes the actual sound-isolation door in the west room | `E085.1` | `E085.1` → `E085.1` |
| `E086` | Gao Yuan closes the actual sound-isolation door in the east room | `E086.1` | `E086.1` → `E086.1` |
| `E087` | Wen Zhi opens the west room sound-isolation door after the record ends, removing this room's isolation | `E087.1` | `E087.1` → `E087.1` |
| `E088` | Gao Yuan opens the east room sound-isolation door after the record ends, removing this room's isolation | `E088.1` | `E088.1` → `E088.1` |
| `E089` | Lin Cheng annotates beside each existing statement of the three that external-evidence verification is pending | `E089.1` | `E089.1` → `E089.1` |
| `E090` | Wen Zhi hears Tang Yi's supplementary explanation that the furnace has separate attendant continuous monitoring | `E090.1` | `E090.1` → `E090.1` |
| `E091` | Gao Yuan hears Ye Song's explanation that the gatehouse clock is four minutes fast | `E091.1` | `E091.1` → `E091.1` |
| `E098` | Both rooms receive the same interview start bell after closing their sound-isolation doors | `E098.1` | `E098.1` → `E098.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E020.1` | `start` | Wen Zhi begins the sealed interview record in the west room | Wen Zhi's independent record window opens | `CA037`: `E062.1` + `E085.1` + `E098.1` | Only when the interviewer is in place, the door is actually closed, and the same start bell has been received does the independent record open | `A001` + `A006` + `A032` + `A036` |
| `E021.1` | `start` | Gao Yuan begins the sealed interview record in the east room | Gao Yuan's independent record window opens | `CA038`: `E063.1` + `E086.1` + `E098.1` | Only when the interviewer is in place, the door is actually closed, and the same start bell has been received does the independent record open | `A001` + `A007` + `A033` + `A036` |
| `E022.1` | `instant` | Wen Zhi hears Tang Yi's independent statement | Tang Yi says he was at the furnace from 18:08 to 18:22 | `CA006`: `E020.1` | The independent record is open | `A001` + `A006` + `A032` + `A017` |
| `E023.1` | `instant` | Gao Yuan hears Ye Song's independent statement | Ye Song says he was at the gatehouse from 18:05 to 18:25 | `CA007`: `E021.1` | The independent record is open | `A001` + `A007` + `A033` + `A017` |
| `E024.1` | `instant` | Lin Cheng questions Mo Cen again | Preserves the statement admitting he borrowed the key at 18:10 but insisting he did not touch the red folder | `CA073`: `E022.1` + `E023.1` | Only after Tang Yi and Ye Song give their own accounts and both rooms' independent records are still in progress does he question Mo Cen again | `A001` + `A004` + `A008` + `A017` |
| `E020.2` | `end` | Wen Zhi ends the independent interview record | Wen Zhi's record window closes | `CA008`: `E022.1` + `E023.1` + `E024.1` | Only after both first statements and Lin Cheng's follow-up questioning have ended is this room's record closed | `A001` + `A006` + `A037` |
| `E021.2` | `end` | Gao Yuan ends the independent interview record | Gao Yuan's record window closes | `CA009`: `E022.1` + `E023.1` + `E024.1` | Only after both first statements and Lin Cheng's follow-up questioning have ended is this room's record closed | `A001` + `A007` + `A037` |
| `E025.1` | `instant` | Lin Cheng compares the three accounts | The case board lists the three different accounts side by side, forming a comparison understanding that needs independent external verification | `CA010`: `E087.1` + `E088.1` + `E022.1` + `E023.1` + `E024.1` | Only after both rooms' records have ended and both actual isolations are removed can Lin Cheng merge and compare the three independent records obtained | `A001` + `A002` + `A004` + `A008` + `A014` + `A032` + `A033` + `A022` |
| `E026.1` | `instant` | Wen Zhi examines Tang Yi's furnace-side stub | Retains the 18:08 and 18:22 punches and the batch number | `CA074`: `E089.1` + `E062.1` | First complete the comparison and pending-verification annotation of the three statements, then read the original stub the party presents | `A001` + `A002` + `A006` + `A034` + `A016` |
| `E027.1` | `instant` | Gao Yuan examines Ye Song's gatehouse receipt | Retains the 18:09 to 18:29 original readings and their pending-calibration character | `CA075`: `E089.1` + `E063.1` | First complete the comparison and pending-verification annotation of the three statements, then read the original receipt the party hands over | `A001` + `A002` + `A007` + `A035` + `A016` |
| `E062.1` | `instant` | Wen Zhi returns to the west records room | Wen Zhi herself reaches the west records room, not yet having opened the interview record | — | — | `A001` + `A006` + `A023` |
| `E063.1` | `instant` | Gao Yuan returns to the east collation room | Gao Yuan himself reaches the east collation room, not yet having opened the interview record | — | — | `A001` + `A007` + `A023` |
| `E085.1` | `instant` | Wen Zhi closes the actual sound-isolation door in the west room | The door between the west room and the sound-isolation vestibule is closed, the interview record not yet open | `CA076`: `E062.1` | Only after Wen Zhi returns to the west room and can touch this room's door does she actually close it to establish isolation | `A001` + `A006` + `A064` |
| `E086.1` | `instant` | Gao Yuan closes the actual sound-isolation door in the east room | The door between the east room and the sound-isolation vestibule is closed, the interview record not yet open | `CA077`: `E063.1` | Only after Gao Yuan returns to the east room and can touch this room's door does he actually close it to establish isolation | `A001` + `A007` + `A064` |
| `E087.1` | `instant` | Wen Zhi opens the west room sound-isolation door after the record ends, removing this room's isolation | The west room resumes normal entry and exit, and the original independent record is retained | `CA078`: `E020.2` | Only after the west room's independent record is complete and ended may the door be opened to remove this room's isolation | `A001` + `A006` + `A064` |
| `E088.1` | `instant` | Gao Yuan opens the east room sound-isolation door after the record ends, removing this room's isolation | The east room resumes normal entry and exit, and the original independent record is retained | `CA079`: `E021.2` | Only after the east room's independent record is complete and ended may the door be opened to remove this room's isolation | `A001` + `A007` + `A064` |
| `E089.1` | `instant` | Lin Cheng annotates beside each existing statement of the three that external-evidence verification is pending | Mo Cen's, Tang Yi's, and Ye Song's original words are all retained, each with a pending-verification state, and lack of contradiction is not treated as truth | `CA080`: `E025.1` | Having compared the three independent versions obtained, mark the post-comparison pending-verification understanding segment by segment | `A001` + `A004` + `A008` + `A032` + `A033` + `A065` |
| `E090.1` | `instant` | Wen Zhi hears Tang Yi's supplementary explanation that the furnace has separate attendant continuous monitoring | The new party statement is recorded, not yet treated as an independent monitoring fact | `CA081`: `E026.1` | Having seen that the stub has only two punches, record the continuous-monitoring lead Tang Yi raises | `A001` + `A006` + `A032` + `A017` |
| `E091.1` | `instant` | Gao Yuan hears Ye Song's explanation that the gatehouse clock is four minutes fast | The four-minutes-fast statement is retained as Ye Song's pending-verification explanation, without changing the receipt's original figures | `CA082`: `E027.1` | Having read out the receipt's original figures, record Ye Song's explanation of the clock difference | `A001` + `A007` + `A033` + `A017` |
| `E098.1` | `instant` | Both interview rooms receive the same pre-arranged start bell | The shared start signal is actually sent and relayed to both rooms, carrying no testimony and not replacing each room's opening of its record | `CA097`: `E085.1` + `E086.1` | Only after both rooms have closed their doors and are ready does the shared bell start the independent records | `A001` + `A006` + `A007` + `A070` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A032` | `item` | Restorer Tang Yi, waiting for questioning in the west records room | `E020.1` | Round preset | Round preset | Agent constructs Item |
| `A033` | `item` | Courier Ye Song, waiting for questioning in the east collation room | `E021.1` | Round preset | Round preset | Agent constructs Item |
| `A034` | `item` | Tang Yi's presented furnace-side stub | `E026.1` | Round preset | Round preset | Agent constructs Item |
| `A035` | `item` | Ye Song's presented gatehouse receipt | `E027.1` | Round preset | Round preset | Agent constructs Item |
| `A036` | `logic` | An interviewer opens an independent interview record window | `E020.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A037` | `logic` | An interviewer ends an independent interview record window | `E020.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A064` | `logic` | A person actually opens or closes a sound-isolation door on one side of the door, expressed through that Connection's passable state, without substituting an interview flag for closing the door | `E085.1`, `E086.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A065` | `logic` | Annotate a pending external-evidence verification state beside an existing statement, without claiming external evidence or rewriting the original statement | `E089.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A070` | `logic` | Send the agreed start bell through the non-voice cue line shared by the two rooms to explicit recipients; it can be relayed across rooms, without automatically starting work or spreading statements | `E098.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_operation` | The operation involves the original content and identity of case sheets, contact photographs, working copies, original statements, party materials, or the institution's independent records | Deleting or reconstructing carriers to impersonate old items, altering clauses, original images, signatures, original records, or existing statements, erasing original logs, or merging different carriers; normal sealing, carrying, appending a new statement, and traceable revision of understanding are allowed, and new versions must not be used to erase old statements | `round_start` → `round_end` |
| `P002` | `forbidden_state` | Su He has taken on guard in this investigation and the cabinet lock after the final sign-off has not yet been set | Guard is ended early or a person and the guarded sheets are at different scenes; the disputed page is included from the start of guard, and the catalogue-folder folded sheet from when it is actually pulled out. Keep the recursive holder location consistent with Su He; reading paper beside her, carrying paper along, and placing items in separate compartments at the same location are allowed; merely keeping the guard flag true cannot replace actual presence | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | The operation forms a case judgement about the page-swap perpetrator | Identifying a person as the page-swapper solely from an inverted watermark or paper front-back direction | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | This round's independent interviews have begun and both rooms' actual isolation has not yet been fully removed | Passing statements across rooms before both rooms' isolation is removed, giving the other version to Tang Yi or Ye Song to supplement their first accounts, or substituting an interview flag for actually closing the door; opening the door to remove isolation before this room's record has ended is also not allowed, and each room may open its door in its own order after its own record ends | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The operation involves the original readings of the gatehouse receipt or the furnace-side stub | Rewriting the original times of party materials to match testimony | `round_start` → `round_end` |
| `P009` | `forbidden_operation` | The operation nominally describes the spatial movement of a person, sheet, or device, or actually changes the spatial position resolved from the holder chain | Moving without following an adjacent Connection open to that object in the pre-operation Graph, crossing the perimeter wall, the drainage rain garden, the sealed main gate, or archive and custody wings not yet opened, or teleporting past corridors, vestibules, and the buffer gallery; resolve the holder recursively, and sheets carried on the person move with the carrier without a separate rewrite, while obtaining and shelving at the same location count as no cross-location movement | `round_start` → `round_end` |
| `P010` | `forbidden_operation` | The operation triggers opening or closing a sound-isolation door, on-site reading or comparison, copying, taking or putting a sleeve, interviewing, lamp control, seal inspection, signing or locking a cabinet, or writing on a fixed carrier, or actually writes the result of such actions | The operator completes an operation without being at the scene where the target is reachable before the operation: reading and copying the disputed page and copies require being able to touch the corresponding carrier; directly switching the transmitted-light lamp and the viewer on or off, and the optical inspections this round requires using them, must be in the examination room; a door must be operated by a person who can touch it from the side of its actual Connection endpoint; when presenting an independent statement record, the recorder and the recipient must be at the same location; both parties to the west interview are in the west records room, and both parties to the east interview are in the east collation room; on-site inspection of independent records and the side-wall seal is in the duty archive room; the secure storage room summary, compartment placement, receiving signature, and cabinet locking must be in the secure storage room; case-board writing must be at the reading desk. Carriers may legally move with a person, and location is determined by the actual holder chain; reasoning from records already obtained, annotating pending verification, or judging external evidence does not require bringing the speaker back to the scene or returning to the historical location; this does not replace the first reading or presentation of the original record, and a cross-room shared signal or already-public remote communication does not require both parties to be at the same location. Arriving only within the same transaction cannot make up for a position missing before the action | `round_start` → `round_end` |
| `P012` | `forbidden_operation` | This round's independent interviews, archive search, continuous footage playback, or physical-evidence comparison have begun and have not reached the ends permitted by the Input | Interrupting early and reopening to splice together a false sustained window, using an unfinished state flag to impersonate a person still actually working at the designated scene, or substituting this reenactment or a copied film for the original continuous footage; consulting different required materials at the same scene is allowed, and independent processes need not end at the same time | `round_start` → `round_end` |
| `P014` | `forbidden_operation` | The operation draws a definite conclusion about material authenticity and the scope of proof in this round's first observation, comparison, or stage reasoning | Round 1 treating the sleeve seal or the working-copy marks as proof that the disputed page is the original; Round 2 treating inversion as sufficient evidence of fake paper; Round 3 marking mutually consistent statements or a party's supplementary explanation as verified without independent external evidence; Round 4 claiming the actual page-swap method has been verified by the original paper based only on contact opportunity; Round 5 recognizing the pulled-out folded sheet as the original based only on wording agreement before joint verification. Retaining explicit hypotheses pending verification and faithfully recording existing materials are allowed | `round_start` → `round_end` |

Neutral boundary: independent records may live in person states and do not require an extra recorder or a unique record-book object; the two statements need not end at the same time. After both rooms' isolation is removed, earlier actually obtained records may be merged by reference, without forcing Lin Cheng to visit each room or requiring witnesses to restate. An independent record book may be mapped to an independent document or each person's own record domain, but each original statement must be retained and cannot be replaced by a unified announcement.

## Event timing graph

Only the authored CA, TM, and event-chain precedence relations are shown; concurrency relations are governed by the CC table. Repeated arrows derivable from other paths are omitted from the graph.

```mermaid
flowchart TD
  E020_1["E020.1"]
  E020_2["E020.2"]
  E021_1["E021.1"]
  E021_2["E021.2"]
  E022_1["E022.1"]
  E023_1["E023.1"]
  E024_1["E024.1"]
  E025_1["E025.1"]
  E026_1["E026.1"]
  E027_1["E027.1"]
  E062_1["E062.1"]
  E063_1["E063.1"]
  E085_1["E085.1"]
  E086_1["E086.1"]
  E087_1["E087.1"]
  E088_1["E088.1"]
  E089_1["E089.1"]
  E090_1["E090.1"]
  E091_1["E091.1"]
  E098_1["E098.1"]
  E020_1 --> E022_1
  E020_2 --> E087_1
  E021_1 --> E023_1
  E021_2 --> E088_1
  E022_1 --> E024_1
  E023_1 --> E024_1
  E024_1 --> E020_2
  E024_1 --> E021_2
  E025_1 --> E089_1
  E026_1 --> E090_1
  E027_1 --> E091_1
  E062_1 --> E085_1
  E063_1 --> E086_1
  E085_1 --> E098_1
  E086_1 --> E098_1
  E087_1 --> E025_1
  E088_1 --> E025_1
  E089_1 --> E026_1
  E089_1 --> E027_1
  E098_1 --> E020_1
  E098_1 --> E021_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM015` | `after` | `E025.1` | `E026.1` |
| `TM016` | `after` | `E025.1` | `E027.1` |
| `TM037` | after | `E062.1` | `E020.1` |
| `TM038` | after | `E063.1` | `E021.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC004` | `starts_together` | `E020.1` | `E020.2` | `E021.1` | `E021.2` |
| `CC005` | `overlaps` | `E020.1` | `E020.2` | `E024.1` | `E024.1` |
| `CC006` | `overlaps` | `E021.1` | `E021.2` | `E024.1` | `E024.1` |
| `CC007` | `starts_together` | `E026.1` | `E026.1` | `E027.1` | `E027.1` |

## Materials and presentation breakdown

The two witnesses use independent Item-A; the testimony is not mistakenly shown as a unified announcement.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A032` | `restorer` | Restorer Tang Yi | `Assets/objects/Myth/witness.json` |
| `A033` | `courier` | Courier Ye Song | `Assets/objects/Myth/witness.json` |
| `A034` | `furnace_stub` | Tang Yi's original furnace-side stub | `Assets/objects/Myth/document.json` |
| `A035` | `gate_receipt` | Ye Song's original gatehouse receipt | `Assets/objects/Myth/document.json` |
