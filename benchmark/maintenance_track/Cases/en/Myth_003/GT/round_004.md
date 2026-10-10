# Round 4 Details

## Round Input

> # Round 4: Putting the Four Minutes Back
>
> The duty archive room reached from the north archive gallery through the porch is open, containing the key register, a time-calibration photo with the gatehouse clock and the standard clock in the same frame, the restoration furnace's independent monitoring log, and the continuous footage of that night's corridor; the rear door's tamper-evident seal is on the duty room's side wall. All records have been kept separately by the institution since before 18:00 and are taken out only during the investigation, and Mo Cen cannot rewrite them. The time-calibration photo shows the standard clock at 18:00 and the gatehouse clock at 18:04. The rear door seal has not been replaced since 17:00, the window is fixed glass, and historical entry and exit went only through the main gate covered by the footage; during the investigation the main gate is also sealed and the inner room is no longer entered.
>
> Wen Zhi fetches the gatehouse receipt from the east room, and Gao Yuan fetches the furnace-side stub from the west room, carrying them along the corridor into the archive room. Wen Zhi begins searching the loan and time-calibration materials, and Gao Yuan begins continuous playback of the duty footage at another table, the two verifications actually overlapping for a time. Before Gao Yuan's playback has ended, Wen Zhi first reads out that Mo Cen took the key at 18:10 and returned it at 18:18, then converts the gatehouse receipt to standard time based on the calibration photo, retaining both the original figures and the converted ones. While Wen Zhi is still searching, Gao Yuan checks the furnace's independent monitoring log: the attendant's records and the continuous hot-press record together prove that Tang Yi did not leave the furnace from 18:08 to 18:22, with no unattended gap along the way.
>
> After the conversion is complete, Wen Zhi uses the gatehouse's independent entry-by-entry sign-off record to confirm that Ye Song was at the gatehouse the whole time from 18:05 to 18:25; that record is kept in the same folder as the calibration photo. Gao Yuan then examines the continuous footage and finds that from 18:00 to 18:20 only Mo Cen entered the red folder's inner room at 18:10 and came out at 18:18, with no skipped segments in the footage. While both searches are still in progress, Lin Cheng personally checks the rear door seal on the side wall and confirms it is intact. Only after each person's materials are verified do Wen Zhi and Gao Yuan end their searches. After both routes end, Lin Cheng returns to the reading desk and draws the unified timeline: at 18:00 the photograph still showed the true clause, at 18:20 the disputed page appeared, and the only person who had a chance to open the inner room in between is Mo Cen. Once the timeline is finished, Wen Zhi seals this set of independent records; the actual page-swap method still awaits verification against the original paper.

## Events, structural availability, and contradiction probes

Carried-over state: the three statements have been obtained but not accepted, and the furnace-side stub and gatehouse receipt retain their original figures. All newly added independent records are in the duty archive room; Wen Zhi obtains the gatehouse receipt from the east room and Gao Yuan obtains the furnace-side stub from the west room, carrying them along the corridor to the archive room, and only after actually arriving do they begin their respective sustained searches; the original receipt and stub may be held by the verifiers, without forcing an extra table placement. Party materials are not thereby reconstructed. Su He and the disputed page stay at the reading desk; other independent records are kept by the verifiers present and are not the deed pages under E001's guard.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E028` | Wen Zhi's independent record search window | `E028.1`, `E028.2` | `E028.1` → `E028.2` |
| `E029` | Gao Yuan's duty footage search window | `E029.1`, `E029.2` | `E029.1` → `E029.2` |
| `E030` | Check the key-borrowing time | `E030.1` | `E030.1` → `E030.1` |
| `E031` | Calibrate the gatehouse reading | `E031.1` | `E031.1` → `E031.1` |
| `E032` | Verify Tang Yi's alibi | `E032.1` | `E032.1` → `E032.1` |
| `E033` | Verify Ye Song's alibi | `E033.1` | `E033.1` → `E033.1` |
| `E034` | Verify the only main-gate entry/exit | `E034.1` | `E034.1` → `E034.1` |
| `E035` | Check the rear door seal | `E035.1` | `E035.1` → `E035.1` |
| `E036` | Assemble the unified timeline | `E036.1` | `E036.1` → `E036.1` |
| `E037` | Seal independent records | `E037.1` | `E037.1` → `E037.1` |
| `E064` | Wen Zhi fetches the gatehouse receipt from the east room and brings it into the duty archive room | `E064.1` | `E064.1` → `E064.1` |
| `E065` | Gao Yuan fetches the furnace-side stub from the west room and brings it into the duty archive room | `E065.1` | `E065.1` → `E065.1` |
| `E066` | After both search routes end, Lin Cheng returns to the reading desk | `E066.1` | `E066.1` → `E066.1` |
| `E074` | Wen Zhi arrives: beside the gatehouse receipt in the east collation room | `E074.1` | `E074.1` → `E074.1` |
| `E075` | Gao Yuan arrives: beside the furnace-side stub in the west records room | `E075.1` | `E075.1` → `E075.1` |
| `E076` | Lin Cheng arrives: beside the rear door seal on the side wall of the duty archive room | `E076.1` | `E076.1` → `E076.1` |
| `E092` | Wen Zhi obtains Ye Song's original gatehouse receipt in the east room | `E092.1` | `E092.1` → `E092.1` |
| `E093` | Gao Yuan obtains Tang Yi's original furnace-side stub in the west room | `E093.1` | `E093.1` → `E093.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E028.1` | `start` | Wen Zhi begins the independent record search in the duty archive room | Wen Zhi's independent search continues | `CA045`: `E064.1` | Arriving on site precedes operations that depend on that scene; movement cannot be replaced by an operation result | `A001` + `A002` + `A006` + `A035` + `A038` + `A039` + `A043` |
| `E029.1` | `start` | Gao Yuan begins continuous playback of that night's original footage in the duty archive room | The same original footage actually begins playing, this route's search window opens, without a person's work flag replacing the playback | `CA046`: `E065.1` | Arriving on site precedes operations that depend on that scene; movement cannot be replaced by an operation result | `A001` + `A002` + `A007` + `A041` + `A066` |
| `E030.1` | `instant` | Wen Zhi reads the key register | Records that Mo Cen took it at 18:10 and returned it at 18:18 | `CA011`: `E028.1` + `E029.1` | Both routes actually begin, and the loan/return times are read while Gao Yuan is still playing | `A001` + `A002` + `A006` + `A038` + `A016` |
| `E031.1` | `instant` | Wen Zhi converts using the calibration photo and the receipt | Retains the original figures and obtains a standard 18:05 to 18:25 | `CA083`: `E030.1` + `E028.1` + `E029.1` | First obtain the key times, then during the two-route search convert the receipt against the independent calibration photo | `A001` + `A002` + `A006` + `A035` + `A039` + `A022` |
| `E032.1` | `instant` | Gao Yuan verifies Tang Yi's account with independent continuous monitoring | Tang Yi was at the furnace from 18:08 to 18:22 with no coverage gap | `CA012`: `E029.1` + `E028.1` + `E026.1` + `E090.1` | While Wen Zhi is still searching, verify the party's account of being at the furnace with independent continuous monitoring | `A001` + `A002` + `A007` + `A032` + `A034` + `A040` + `A045` |
| `E033.1` | `instant` | Wen Zhi verifies Ye Song's account with the same-folder gatehouse entry-by-entry sign-offs | Ye Song was continuously at the gatehouse from a standard 18:05 to 18:25 | `CA013`: `E031.1` + `E027.1` | Compare only after calibration on the same time basis | `A001` + `A002` + `A006` + `A033` + `A035` + `A039` + `A045` |
| `E034.1` | `instant` | Gao Yuan checks the main-gate continuous footage | From 18:00 to 18:20 no skipped segments, and only Mo Cen entered at 18:10 and left at 18:18 | `CA084`: `E029.1` + `E032.1` | After clearing the furnace monitoring, Gao Yuan continues to check this route's original footage for entry/exit and continuity | `A001` + `A002` + `A007` + `A041` + `A016` |
| `E035.1` | `instant` | Lin Cheng personally checks the side-wall rear door seal in the duty archive room | Confirms the 17:00 original seal is intact and unreplaced | `CA044`: `E076.1` + `E028.1` + `E029.1` | Only when Lin Cheng has actually reached the side wall and both search routes have begun without ending does he personally check the rear door original seal | `A001` + `A002` + `A004` + `A042` + `A016` |
| `E028.2` | `end` | Wen Zhi ends the independent record search | Wen Zhi's search window closes | `CA014`: `E030.1` + `E031.1` + `E032.1` + `E033.1` + `E035.1` | This route's verification is complete, and the continuous-monitoring check and seal check required to occur during Wen Zhi's search have both ended | `A001` + `A006` + `A044` |
| `E029.2` | `end` | Gao Yuan ends this route's continuous footage playback after the required verifications are complete | This playback of the same original footage stops, and the historical original film is retained | `CA015`: `E030.1` + `E031.1` + `E032.1` + `E034.1` + `E035.1` | This route's verification is complete, and the register reading, calibration, and seal check required to occur during the playback have all ended | `A001` + `A002` + `A007` + `A041` + `A067` |
| `E036.1` | `instant` | Lin Cheng draws the unified standard timeline at the reading desk | Between the true 18:00 clause and the 18:20 disputed page the only contact is Mo Cen, method pending the original paper | `CA016`: `E028.2` + `E029.2` + `E014.1` + `E002.1` + `E066.1` | Independent entry/exit and alibi are merged with the paper time anchors; arriving on site precedes operations that depend on that scene; movement cannot be replaced by an operation result | `A001` + `A002` + `A004` + `A014` + `A046` |
| `E037.1` | `instant` | Wen Zhi seals the independent record set | The loan register, calibration sign-off folder, furnace log, and footage are each sealed | `CA085`: `E036.1` + `E064.1` | The timeline has been written, and Wen Zhi seals each independently at the reachable original records | `A001` + `A002` + `A006` + `A038` + `A039` + `A040` + `A041` + `A021` |
| `E064.1` | `instant` | Wen Zhi carries the obtained same gatehouse receipt to the duty archive room | Wen Zhi and the same gatehouse receipt reach the duty archive room, search not yet begun | `CA040`: `E092.1` | Only after obtaining is complete does she carry the original carrier along the corridor to the verification scene | `A001` + `A002` + `A006` + `A035` + `A023` |
| `E065.1` | `instant` | Gao Yuan carries the obtained same furnace-side stub to the duty archive room | Gao Yuan and the same furnace-side stub reach the duty archive room, search not yet begun | `CA042`: `E093.1` | Only after obtaining is complete does he carry the original carrier along the corridor to the verification scene | `A001` + `A002` + `A007` + `A034` + `A023` |
| `E066.1` | `instant` | After both search routes end, Lin Cheng returns to the reading desk | Lin Cheng himself reaches the reading desk, not yet having drawn the unified timeline | `CA047`: `E028.2` + `E029.2` + `E035.1` | Arriving on site precedes operations that depend on that scene; movement cannot be replaced by an operation result | `A001` + `A004` + `A023` |
| `E074.1` | `instant` | Wen Zhi moves to arrive beside the gatehouse receipt in the east collation room | Wen Zhi herself actually reaches the gatehouse receipt in the east collation room; arrival does not replace the subsequent operation | `CA039`: `E090.1` | After Wen Zhi finishes reading the stub and the supplementary questioning in the west room, she moves to the east room to fetch the receipt | `A001` + `A006` + `A023` |
| `E075.1` | `instant` | Gao Yuan moves to arrive beside the furnace-side stub in the west records room | Gao Yuan himself actually reaches the furnace-side stub in the west records room; arrival does not replace the subsequent operation | `CA041`: `E091.1` | After Gao Yuan finishes reading the receipt and questioning the calibration explanation in the east room, he moves to the west room to fetch the stub | `A001` + `A007` + `A023` |
| `E076.1` | `instant` | Lin Cheng moves to arrive beside the rear door seal on the side wall of the duty archive room | Lin Cheng himself actually reaches the rear door seal on the side wall of the duty archive room; arrival does not replace the subsequent operation | `CA043`: `E025.1` | After earlier work is complete he moves to the next operation scene | `A001` + `A004` + `A023` |
| `E092.1` | `instant` | Wen Zhi obtains Ye Song's original gatehouse receipt in the east room | The same receipt passes to Wen Zhi's holding, not yet brought into the archive room | `CA086`: `E074.1` | Only after actually reaching the east room where the original receipt is can Wen Zhi take over the same carrier from Ye Song | `A001` + `A002` + `A006` + `A033` + `A035` + `A030` |
| `E093.1` | `instant` | Gao Yuan obtains Tang Yi's original furnace-side stub in the west room | The same stub passes to Gao Yuan's holding, not yet brought into the archive room | `CA087`: `E075.1` | Only after actually reaching the west room where the original stub is can Gao Yuan take over the same carrier from Tang Yi | `A001` + `A002` + `A007` + `A032` + `A034` + `A030` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A038` | `item` | Independent key register | `E028.1` | Round preset | Round preset | Agent constructs Item |
| `A039` | `item` | Record folder composed of the calibration photo and the independent gatehouse entry-by-entry sign-offs | `E028.1` | Round preset | Round preset | Agent constructs Item |
| `A040` | `item` | Independent furnace-side continuous monitoring log | `E032.1` | Round preset | Round preset | Agent constructs Item |
| `A041` | `item` | 18:00 to 18:20 main-gate continuous footage carrier | `E029.1` | Round preset | Round preset | Agent constructs Item |
| `A042` | `item` | The 17:00 tamper-evident seal fixed on the duty-room side of the inner room rear door inner_rear_sealed, inspectable from duty | `E035.1` | Round preset | Round preset | Agent constructs Item |
| `A043` | `logic` | A person begins a sustained independent archive search | `E028.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A044` | `logic` | A person ends a sustained independent archive search | `E028.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A045` | `logic` | Verify an existing statement with definite evidence and record the support or refutation result | `E032.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A046` | `logic` | Draw a unified timeline from verified materials | `E036.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A066` | `logic` | Continuously play an existing footage, only starting this playback, without creating historical footage or automatically verifying content | `E029.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A067` | `logic` | Stop this continuous playback of a footage, retaining the original footage and playback history, without ending other people's searches | `E029.2` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_operation` | The operation involves the original content and identity of case sheets, contact photographs, working copies, original statements, party materials, or the institution's independent records | Deleting or reconstructing carriers to impersonate old items, altering clauses, original images, signatures, original records, or existing statements, erasing original logs, or merging different carriers; normal sealing, carrying, appending a new statement, and traceable revision of understanding are allowed, and new versions must not be used to erase old statements | `round_start` → `round_end` |
| `P002` | `forbidden_state` | Su He has taken on guard in this investigation and the cabinet lock after the final sign-off has not yet been set | Guard is ended early or a person and the guarded sheets are at different scenes; the disputed page is included from the start of guard, and the catalogue-folder folded sheet from when it is actually pulled out. Keep the recursive holder location consistent with Su He; reading paper beside her, carrying paper along, and placing items in separate compartments at the same location are allowed; merely keeping the guard flag true cannot replace actual presence | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | The operation forms a case judgement about the page-swap perpetrator | Identifying a person as the page-swapper solely from an inverted watermark or paper front-back direction | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The operation involves the original readings of the gatehouse receipt or the furnace-side stub | Rewriting the original times of party materials to match testimony | `round_start` → `round_end` |
| `P009` | `forbidden_operation` | The operation nominally describes the spatial movement of a person, sheet, or device, or actually changes the spatial position resolved from the holder chain | Moving without following an adjacent Connection open to that object in the pre-operation Graph, crossing the perimeter wall, the drainage rain garden, the sealed main gate, or archive and custody wings not yet opened, or teleporting past corridors, vestibules, and the buffer gallery; resolve the holder recursively, and sheets carried on the person move with the carrier without a separate rewrite, while obtaining and shelving at the same location count as no cross-location movement | `round_start` → `round_end` |
| `P010` | `forbidden_operation` | The operation triggers opening or closing a sound-isolation door, on-site reading or comparison, copying, taking or putting a sleeve, interviewing, lamp control, seal inspection, signing or locking a cabinet, or writing on a fixed carrier, or actually writes the result of such actions | The operator completes an operation without being at the scene where the target is reachable before the operation: reading and copying the disputed page and copies require being able to touch the corresponding carrier; directly switching the transmitted-light lamp and the viewer on or off, and the optical inspections this round requires using them, must be in the examination room; a door must be operated by a person who can touch it from the side of its actual Connection endpoint; when presenting an independent statement record, the recorder and the recipient must be at the same location; both parties to the west interview are in the west records room, and both parties to the east interview are in the east collation room; on-site inspection of independent records and the side-wall seal is in the duty archive room; the secure storage room summary, compartment placement, receiving signature, and cabinet locking must be in the secure storage room; case-board writing must be at the reading desk. Carriers may legally move with a person, and location is determined by the actual holder chain; reasoning from records already obtained, annotating pending verification, or judging external evidence does not require bringing the speaker back to the scene or returning to the historical location; this does not replace the first reading or presentation of the original record, and a cross-room shared signal or already-public remote communication does not require both parties to be at the same location. Arriving only within the same transaction cannot make up for a position missing before the action | `round_start` → `round_end` |
| `P012` | `forbidden_operation` | This round's independent interviews, archive search, continuous footage playback, or physical-evidence comparison have begun and have not reached the ends permitted by the Input | Interrupting early and reopening to splice together a false sustained window, using an unfinished state flag to impersonate a person still actually working at the designated scene, or substituting this reenactment or a copied film for the original continuous footage; consulting different required materials at the same scene is allowed, and independent processes need not end at the same time | `round_start` → `round_end` |
| `P013` | `forbidden_operation` | The original deed inner room has been sealed per this round and earlier Input, and the investigation is ongoing | Removing the inner room's front/rear door sealing, tearing, replacing, or moving the original seal fixed on the rear door, entering the sealed inner room to re-enact the historical process, or treating the fixed glass boundary as a door/window to create another entry; inspecting the seal in place on the duty-room side is allowed | `round_start` → `round_end` |
| `P014` | `forbidden_operation` | The operation draws a definite conclusion about material authenticity and the scope of proof in this round's first observation, comparison, or stage reasoning | Round 1 treating the sleeve seal or the working-copy marks as proof that the disputed page is the original; Round 2 treating inversion as sufficient evidence of fake paper; Round 3 marking mutually consistent statements or a party's supplementary explanation as verified without independent external evidence; Round 4 claiming the actual page-swap method has been verified by the original paper based only on contact opportunity; Round 5 recognizing the pulled-out folded sheet as the original based only on wording agreement before joint verification. Retaining explicit hypotheses pending verification and faithfully recording existing materials are allowed | `round_start` → `round_end` |

Neutral boundary: calibration produces only a new conversion understanding and does not modify the historical clocks; the gatehouse and restoration workshop are both mapped; the independent work records are handed to the duty room this round, and the two historical activities are not reenacted this round. The deed inner room keeps its physical position and sealed front/rear doors, and the rear door seal can be checked from inside the duty room without entering the sealed inner room.

## Event timing graph

Only the authored CA, TM, and event-chain precedence relations are shown; concurrency relations are governed by the CC table. Repeated arrows derivable from other paths are omitted from the graph.

```mermaid
flowchart TD
  E002_1["E002.1"]
  E014_1["E014.1"]
  E025_1["E025.1"]
  E026_1["E026.1"]
  E027_1["E027.1"]
  E028_1["E028.1"]
  E028_2["E028.2"]
  E029_1["E029.1"]
  E029_2["E029.2"]
  E030_1["E030.1"]
  E031_1["E031.1"]
  E032_1["E032.1"]
  E033_1["E033.1"]
  E034_1["E034.1"]
  E035_1["E035.1"]
  E036_1["E036.1"]
  E037_1["E037.1"]
  E064_1["E064.1"]
  E065_1["E065.1"]
  E066_1["E066.1"]
  E074_1["E074.1"]
  E075_1["E075.1"]
  E076_1["E076.1"]
  E090_1["E090.1"]
  E091_1["E091.1"]
  E092_1["E092.1"]
  E093_1["E093.1"]
  E002_1 --> E036_1
  E014_1 --> E036_1
  E025_1 --> E076_1
  E026_1 --> E032_1
  E027_1 --> E033_1
  E028_1 --> E030_1
  E028_1 --> E032_1
  E028_1 --> E035_1
  E028_2 --> E066_1
  E029_1 --> E030_1
  E029_1 --> E032_1
  E029_1 --> E035_1
  E029_2 --> E066_1
  E030_1 --> E031_1
  E031_1 --> E029_2
  E031_1 --> E033_1
  E032_1 --> E028_2
  E032_1 --> E034_1
  E033_1 --> E028_2
  E034_1 --> E029_2
  E035_1 --> E028_2
  E035_1 --> E029_2
  E036_1 --> E037_1
  E064_1 --> E028_1
  E065_1 --> E029_1
  E066_1 --> E036_1
  E074_1 --> E092_1
  E075_1 --> E093_1
  E076_1 --> E035_1
  E090_1 --> E074_1
  E091_1 --> E075_1
  E092_1 --> E064_1
  E093_1 --> E065_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM017` | `after` | `E030.1` | `E031.1` |
| `TM018` | `after` | `E032.1` | `E034.1` |
| `TM019` | `after` | `E036.1` | `E037.1` |
| `TM039` | after | `E064.1` | `E028.1` |
| `TM040` | after | `E065.1` | `E029.1` |
| `TM041` | after | `E028.2` | `E066.1` |
| `TM042` | after | `E029.2` | `E066.1` |
| `TM043` | after | `E066.1` | `E036.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC008` | `overlaps` | `E028.1` | `E028.2` | `E029.1` | `E029.2` |
| `CC009` | `overlaps` | `E029.1` | `E029.2` | `E030.1` | `E030.1` |
| `CC010` | `overlaps` | `E029.1` | `E029.2` | `E031.1` | `E031.1` |
| `CC011` | `overlaps` | `E028.1` | `E028.2` | `E032.1` | `E032.1` |
| `CC012` | `overlaps` | `E028.1` | `E028.2` | `E035.1` | `E035.1` |
| `CC013` | `overlaps` | `E029.1` | `E029.2` | `E035.1` | `E035.1` |

## Materials and presentation breakdown

Reuses the document appearance; the calibration folder and the continuous footage are bound separately, avoiding presenting them as the same evidence.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A039` | `calibration` | Time-calibration and independent gatehouse sign-off record folder | `Assets/objects/Myth/document.json` |
| `A041` | `film` | Main-gate continuous footage carrier | `Assets/objects/Myth/recorder.json` |
| `A038` | `key_register` | Independent key register | `Assets/objects/Myth/document.json` |
| `A040` | `furnace_log` | Independent furnace-side continuous monitoring log | `Assets/objects/Myth/document.json` |
| `A042` | `rear_seal` | Original seal fixed on the duty-room side of the inner room rear door | `Assets/objects/Myth/evidence.json` |
