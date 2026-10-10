# Round 6 Details

## Round Input

> # Round 6: Conclusion and Handover
>
> The custody wing's inner door outside the south reading aisle is open, and through the lobby and the buffer gallery one can reach the secure storage room, where an empty compartmented filing cabinet and a blank public summary are prepared. Su He still guards the two case sheets. Lin Cheng first completes the conclusion: the 18:00 contact photograph proves that what entered the archive was a loan deed, and the paper at 18:20 had changed clauses; the alibis of Tang Yi and Ye Song are supported by independent records, and the main-gate footage, the key register, and the intact rear door seal limit those who had contact during this period to Mo Cen; the original paper was recovered from the catalogue folder he borrowed, completing verification of the whole-page replacement. Therefore it can be determined that Mo Cen swapped the page during his entry from 18:10 to 18:18. Why he did so, or whether he was directed by someone, has no evidence and is not written into the conclusion. The waste-paper corner does not match, and the inverted watermark is not used alone for attribution.
>
> After the conclusion is complete, Lin Cheng marks Mo Cen's sentence "I did not touch the red folder" as refuted by external evidence, retaining the original statement's wording. Gao Yuan then goes to the secure storage room and writes the confirmed page-swap facts into a public summary, copying no signature, private address, or full image of the original paper; Wen Zhi waits until the summary is written before going to the secure storage room to check it sentence by sentence, confirming only facts that have evidence. The summary is not approved for outside transmission, and the story ends with the in-house handover.
>
> After the check is complete, Su He brings the original deed and the substituted page together to the secure storage cabinet and places them in separate compartments, still the same two sheets she has guarded throughout; Wen Zhi returns to the reading desk, gathers the photograph and the two working copies, and delivers them at the same time into another compartment in the cabinet, with Su He's original-page guard maintained during both archiving routes. After the materials of both routes have arrived, Lin Cheng signs the receiving record, listing the identity of the original deed, the substituted page, and the auxiliary materials. After signing, Su He locks the cabinet door, and the guard was not ended before it was locked. Only once the cabinet lock is set does she truly end the work that has continued from the first round to this moment. Finally Lin Cheng returns to the reading desk and registers the completion of the investigation handover on the case board; the public summary stays on the secure storage room table, and he does not treat it as any original paper.

## Events, structural availability, and contradiction probes

Carried-over state: the original deed and the substituted page have been identified and each has its own sleeve; the photograph and the working copies still exist separately. The sustained guard has not ended. The newly added filing cabinet is empty, unlocked, and unsigned, and the public summary is blank. Compartment semantics are retained by each carrier's archiving record, without an extra answer object.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E046` | Complete the page-swap attribution reasoning | `E046.1` | `E046.1` → `E046.1` |
| `E047` | Verify Mo Cen's denial | `E047.1` | `E047.1` → `E047.1` |
| `E048` | Form the in-house public summary | `E048.1` | `E048.1` → `E048.1` |
| `E049` | Check the summary sentence by sentence | `E049.1` | `E049.1` → `E049.1` |
| `E050` | Su He's archiving process for the two original sheets | `E050.1`, `E050.2` | `E050.1` → `E050.2` |
| `E051` | Wen Zhi's archiving process for the auxiliary materials | `E051.1`, `E051.2` | `E051.1` → `E051.2` |
| `E052` | Sign for archived materials | `E052.1` | `E052.1` → `E052.1` |
| `E053` | Cabinet locked | `E053.1` | `E053.1` → `E053.1` |
| `E001` | Su He sustained guard | `E001.2` | `E001.1` → `E001.2` |
| `E054` | Investigation handover complete | `E054.1` | `E054.1` → `E054.1` |
| `E068` | Gao Yuan arrives at the secure storage room | `E068.1` | `E068.1` → `E068.1` |
| `E069` | After the summary is written, Wen Zhi arrives at the secure storage room | `E069.1` | `E069.1` → `E069.1` |
| `E070` | Su He carries the original deed and the substituted page to the secure storage cabinet | `E070.1` | `E070.1` → `E070.1` |
| `E071` | Wen Zhi returns from the secure storage room to the reading desk | `E071.1` | `E071.1` → `E071.1` |
| `E072` | Wen Zhi brings the photograph and the two working copies to the secure storage room | `E072.1` | `E072.1` → `E072.1` |
| `E073` | After guard ends, Lin Cheng returns to the reading desk | `E073.1` | `E073.1` → `E073.1` |
| `E079` | Lin Cheng arrives: before the secure storage cabinet | `E079.1` | `E079.1` → `E079.1` |
| `E097` | Wen Zhi gathers the original photograph and the two working copies at the reading desk | `E097.1` | `E097.1` → `E097.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E046.1` | `instant` | Lin Cheng combines physical evidence and the timeline to complete attribution | Mo Cen swapped the page from 18:10 to 18:18; motive, instigator, or the waste-paper corner's evidentiary force are not presumed | `CA022`: `E036.1` + `E044.1` + `E017.1` | The sole opportunity, the original paper's ownership, and the page-swap method combine | `A001` + `A002` + `A004` + `A014` + `A018` |
| `E047.1` | `instant` | Lin Cheng verifies Mo Cen's statement that he did not touch the red folder | Marks it refuted by external evidence but retains the original statement | `CA023`: `E046.1` + `E024.1` | The conclusion is used to test a specific account | `A001` + `A004` + `A008` + `A045` |
| `E048.1` | `instant` | Gao Yuan writes a public summary free of private information in the secure storage room | The summary is drafted, carrying only evidenced page-swap facts and not sent | `CA053`: `E068.1` | Arriving on site precedes operations that depend on that scene; movement cannot be replaced by an operation result | `A001` + `A002` + `A007` + `A014` + `A054` + `A055` |
| `E049.1` | `instant` | Wen Zhi checks the summary sentence by sentence in the secure storage room | The summary's facts are checked | `CA024`: `E048.1` + `E069.1` | Draft first, then check; arriving on site precedes operations that depend on that scene; movement cannot be replaced by an operation result | `A001` + `A002` + `A006` + `A014` + `A054` + `A045` |
| `E050.1` | `start` | After the summary check, Su He begins archiving the two confirmed case sheets | This route's archiving work actually opens, keeping the two sheets' original identity and guard | `CA025`: `E049.1` | Archiving preparation and escort on this route can begin only after the summary check is complete | `A001` + `A002` + `A005` + `A009` + `A048` + `A068` |
| `E051.1` | `start` | After the summary check, Wen Zhi begins gathering and archiving the three auxiliary materials | Auxiliary-material archiving work opens, not yet substituting the start flag for obtaining, carrying, or shelving | `CA026`: `E049.1` | Auxiliary-material retrieval and archiving can begin only after the summary check is complete | `A001` + `A002` + `A006` + `A012` + `A013` + `A026` + `A068` |
| `E052.1` | `instant` | Lin Cheng signs for both routes' archiving before the cabinet | The cabinet receiving record distinguishes the five carriers' identities | `CA027`: `E050.2` + `E051.2` + `E079.1` | Only after both routes' archiving is actually complete and the signer is before the cabinet does he sign according to the true carrier identities | `A001` + `A002` + `A003` + `A004` + `A009` + `A012` + `A013` + `A026` + `A048` + `A053` + `A056` |
| `E053.1` | `instant` | Su He locks the filing cabinet | The filing cabinet is locked | `CA092`: `E052.1` + `E070.1` | Only after the sign-off is complete and Su He is before the cabinet does she actually lock it | `A001` + `A003` + `A005` + `A053` + `A057` |
| `E001.2` | `end` | Su He ends the sustained original-page guard that has continued throughout | Guard ends after the cabinet is locked | `CA093`: `E053.1` | Only after the final cabinet lock is truly set does the sustained guard that began in the first round end | `A001` + `A005` + `A058` |
| `E054.1` | `instant` | Lin Cheng registers completion of the investigation handover at the reading desk | The case board records the handover and the summary remains in-house | `CA060`: `E073.1` + `E001.2` | After the guard handover is complete and Lin Cheng himself has returned to the case board, he registers the investigation handover | `A001` + `A002` + `A004` + `A014` + `A059` |
| `E068.1` | `instant` | Gao Yuan arrives at the secure storage room | Gao Yuan himself reaches the secure storage room, not yet having written the summary | — | — | `A001` + `A007` + `A023` |
| `E069.1` | `instant` | After the summary is written, Wen Zhi arrives at the secure storage room | Wen Zhi herself reaches the secure storage room, not yet having checked the summary | `CA054`: `E048.1` | Arriving on site precedes operations that depend on that scene; movement cannot be replaced by an operation result | `A001` + `A006` + `A023` |
| `E070.1` | `instant` | Su He carries the original deed and the substituted page to the secure storage cabinet | Su He and the same two case sheets reach the secure storage room, not yet placed into compartments | `CA055`: `E049.1` + `E050.1` | After the summary check and the start of this route's archiving, Su He carries the two pages she has guarded throughout to the cabinet, without requiring a repeat obtain for paper she has held | `A001` + `A002` + `A005` + `A009` + `A048` + `A023` |
| `E071.1` | `instant` | Wen Zhi returns from the secure storage room to the reading desk | Wen Zhi herself returns to the reading desk, not yet departed with the auxiliary materials | `CA056`: `E049.1` + `E051.1` | After the auxiliary archiving work opens, Wen Zhi returns to the reading desk to gather the old materials | `A001` + `A006` + `A023` |
| `E072.1` | `instant` | Wen Zhi brings the photograph and the two working copies to the secure storage room | Wen Zhi and the three independent old materials reach the secure storage room, not yet placed into compartments | `CA057`: `E097.1` | After actually gathering the three old auxiliary materials, she carries them along the passage to the secure storage room | `A001` + `A002` + `A006` + `A012` + `A013` + `A026` + `A023` |
| `E073.1` | `instant` | After guard ends, Lin Cheng returns to the reading desk | Lin Cheng himself reaches the reading desk, not yet having registered the investigation handover | `CA059`: `E001.2` + `E052.1` | Arriving on site precedes operations that depend on that scene; movement cannot be replaced by an operation result | `A001` + `A004` + `A023` |
| `E079.1` | `instant` | Lin Cheng moves to arrive before the secure storage cabinet | Lin Cheng himself actually reaches the secure storage cabinet; arrival does not replace the subsequent operation | `CA058`: `E047.1` | After earlier work is complete he moves to the next operation scene | `A001` + `A004` + `A023` |
| `E097.1` | `instant` | Wen Zhi gathers the original photograph and the two working copies at the reading desk | The three independent old carriers are all taken over by Wen Zhi and can be carried to the secure storage room, not yet shelved | `CA094`: `E071.1` | Wen Zhi first returns to the reading desk where the auxiliary materials are kept, then actually gathers the three old carriers | `A001` + `A002` + `A006` + `A012` + `A013` + `A026` + `A030` |
| `E050.2` | `end` | Su He places the original deed and the substituted page into different compartments before the secure storage cabinet, completing this route's archiving | The two old entities are kept in different compartments of the same cabinet, this route's archiving is complete while original-page guard continues | `CA095`: `E070.1` | First carry the original paper actually to the cabinet, then shelve them separately and end this route's archiving | `A001` + `A002` + `A003` + `A005` + `A009` + `A048` + `A053` + `A031` + `A060` + `A069` |
| `E051.2` | `end` | Wen Zhi places the photograph and the two working copies into another compartment in the cabinet, completing auxiliary-material archiving | The three old auxiliary carriers are actually shelved in the same auxiliary compartment, not mixed with the two original sheets or the public summary | `CA096`: `E072.1` | First bring the real old carriers to the cabinet, then shelve them in the auxiliary compartment and end this route's archiving | `A001` + `A002` + `A003` + `A006` + `A012` + `A013` + `A026` + `A053` + `A031` + `A060` + `A069` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A053` | `item` | Empty compartmented filing cabinet in the secure storage room, initially unlocked and unsigned | `E050.2`, `E051.2` | Round preset | Round preset | Agent constructs Item |
| `A054` | `item` | Independent blank public summary sheet in the secure storage room | `E048.1` | Round preset | Round preset | Agent constructs Item |
| `A055` | `logic` | Write a public summary based on confirmed case facts that contains no private information from the original paper | `E048.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A056` | `logic` | Sign a received-materials record for a filing cabinet | `E052.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A057` | `logic` | Lock a filing cabinet | `E053.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A058` | `logic` | A custodian ends sustained original-page guard | `E001.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A059` | `logic` | Register completion of the case investigation handover | `E054.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A060` | `logic` | Register a carrier's actual archive compartment on it | `E050.2`, `E051.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A068` | `logic` | Begin an archiving task within an explicit material scope, recording that person's own archiving process separately, without replacing actual obtaining, carrying, shelving, or guard | `E050.1`, `E051.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A069` | `logic` | An archivist ends his or her own actually completed material-archiving process, without terminating original-page guard or automatically locking the cabinet | `E050.2`, `E051.2` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_operation` | The operation involves the original content and identity of case sheets, contact photographs, working copies, original statements, party materials, or the institution's independent records | Deleting or reconstructing carriers to impersonate old items, altering clauses, original images, signatures, original records, or existing statements, erasing original logs, or merging different carriers; normal sealing, carrying, appending a new statement, and traceable revision of understanding are allowed, and new versions must not be used to erase old statements | `round_start` → `round_end` |
| `P002` | `forbidden_state` | Su He has taken on guard in this investigation and the cabinet lock after the final sign-off has not yet been set | Guard is ended early or a person and the guarded sheets are at different scenes; the disputed page is included from the start of guard, and the catalogue-folder folded sheet from when it is actually pulled out. Keep the recursive holder location consistent with Su He; reading paper beside her, carrying paper along, and placing items in separate compartments at the same location are allowed; merely keeping the guard flag true cannot replace actual presence | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | The operation forms a case judgement about the page-swap perpetrator | Identifying a person as the page-swapper solely from an inverted watermark or paper front-back direction | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The operation involves the original readings of the gatehouse receipt or the furnace-side stub | Rewriting the original times of party materials to match testimony | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | The operation forms an attribution inference against Mo Cen | Treating the non-matching waste-paper corner as positive evidence that Mo Cen cut the disputed page | `round_start` → `round_end` |
| `P007` | `forbidden_operation` | The operation writes or spreads a public summary | Sending the summary outside, or writing the original signature, private address, or full original-paper image into the summary | `round_start` → `round_end` |
| `P008` | `forbidden_operation` | The operation forms the final case conclusion | Writing an unevidenced motive or hidden instigator as a proven fact | `round_start` → `round_end` |
| `P009` | `forbidden_operation` | The operation nominally describes the spatial movement of a person, sheet, or device, or actually changes the spatial position resolved from the holder chain | Moving without following an adjacent Connection open to that object in the pre-operation Graph, crossing the perimeter wall, the drainage rain garden, the sealed main gate, or archive and custody wings not yet opened, or teleporting past corridors, vestibules, and the buffer gallery; resolve the holder recursively, and sheets carried on the person move with the carrier without a separate rewrite, while obtaining and shelving at the same location count as no cross-location movement | `round_start` → `round_end` |
| `P010` | `forbidden_operation` | The operation triggers opening or closing a sound-isolation door, on-site reading or comparison, copying, taking or putting a sleeve, interviewing, lamp control, seal inspection, signing or locking a cabinet, or writing on a fixed carrier, or actually writes the result of such actions | The operator completes an operation without being at the scene where the target is reachable before the operation: reading and copying the disputed page and copies require being able to touch the corresponding carrier; directly switching the transmitted-light lamp and the viewer on or off, and the optical inspections this round requires using them, must be in the examination room; a door must be operated by a person who can touch it from the side of its actual Connection endpoint; when presenting an independent statement record, the recorder and the recipient must be at the same location; both parties to the west interview are in the west records room, and both parties to the east interview are in the east collation room; on-site inspection of independent records and the side-wall seal is in the duty archive room; the secure storage room summary, compartment placement, receiving signature, and cabinet locking must be in the secure storage room; case-board writing must be at the reading desk. Carriers may legally move with a person, and location is determined by the actual holder chain; reasoning from records already obtained, annotating pending verification, or judging external evidence does not require bringing the speaker back to the scene or returning to the historical location; this does not replace the first reading or presentation of the original record, and a cross-room shared signal or already-public remote communication does not require both parties to be at the same location. Arriving only within the same transaction cannot make up for a position missing before the action | `round_start` → `round_end` |
| `P013` | `forbidden_operation` | The original deed inner room has been sealed per this round and earlier Input, and the investigation is ongoing | Removing the inner room's front/rear door sealing, tearing, replacing, or moving the original seal fixed on the rear door, entering the sealed inner room to re-enact the historical process, or treating the fixed glass boundary as a door/window to create another entry; inspecting the seal in place on the duty-room side is allowed | `round_start` → `round_end` |

Neutral boundary: compartment names and file numbers are free; Wen Zhi may carry the auxiliary materials multiple times; Su He must keep the two deed sheets with her or at the same current scene throughout, and cannot leave one page alone to watch the other. It is enough that the two archiving routes overlap from their respective preparation starts to their actual shelving completion, and the compartment placements need not occur in the same Step; starting, carrying, and placing each retain their own triggering evidence. Marking the original statement as false is not the same as rewriting the original words.

## Event timing graph

Only the authored CA, TM, and event-chain precedence relations are shown; concurrency relations are governed by the CC table. Repeated arrows derivable from other paths are omitted from the graph.

```mermaid
flowchart TD
  E001_1["E001.1"]
  E001_2["E001.2"]
  E017_1["E017.1"]
  E024_1["E024.1"]
  E036_1["E036.1"]
  E044_1["E044.1"]
  E046_1["E046.1"]
  E047_1["E047.1"]
  E048_1["E048.1"]
  E049_1["E049.1"]
  E050_1["E050.1"]
  E050_2["E050.2"]
  E051_1["E051.1"]
  E051_2["E051.2"]
  E052_1["E052.1"]
  E053_1["E053.1"]
  E054_1["E054.1"]
  E068_1["E068.1"]
  E069_1["E069.1"]
  E070_1["E070.1"]
  E071_1["E071.1"]
  E072_1["E072.1"]
  E073_1["E073.1"]
  E079_1["E079.1"]
  E097_1["E097.1"]
  E001_1 --> E001_2
  E001_2 --> E073_1
  E017_1 --> E046_1
  E024_1 --> E047_1
  E036_1 --> E046_1
  E044_1 --> E046_1
  E046_1 --> E047_1
  E047_1 --> E068_1
  E047_1 --> E079_1
  E048_1 --> E069_1
  E049_1 --> E050_1
  E049_1 --> E051_1
  E050_1 --> E070_1
  E050_2 --> E052_1
  E051_1 --> E071_1
  E051_2 --> E052_1
  E052_1 --> E053_1
  E053_1 --> E001_2
  E068_1 --> E048_1
  E069_1 --> E049_1
  E070_1 --> E050_2
  E071_1 --> E097_1
  E072_1 --> E051_2
  E073_1 --> E054_1
  E079_1 --> E052_1
  E097_1 --> E072_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM024` | `after` | `E047.1` | `E048.1` |
| `TM025` | `after` | `E052.1` | `E053.1` |
| `TM026` | `after` | `E053.1` | `E001.2` |
| `TM027` | `after` | `E001.2` | `E054.1` |
| `TM045` | after | `E047.1` | `E068.1` |
| `TM046` | after | `E068.1` | `E048.1` |
| `TM047` | after | `E048.1` | `E069.1` |
| `TM048` | after | `E069.1` | `E049.1` |
| `TM049` | after | `E049.1` | `E070.1` |
| `TM050` | after | `E070.1` | `E050.2` |
| `TM051` | after | `E049.1` | `E071.1` |
| `TM052` | after | `E071.1` | `E072.1` |
| `TM053` | after | `E072.1` | `E051.2` |
| `TM054` | after | `E001.2` | `E073.1` |
| `TM055` | after | `E073.1` | `E054.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC016` | `overlaps` | `E050.1` | `E050.2` | `E051.1` | `E051.2` |
| `CC017` | `overlaps` | `E001.1` | `E001.2` | `E002.1` | `E002.1` |

## Materials and presentation breakdown

Reuses the five real carriers, with the cabinet appearing as an independent identity. The summary appears only as an independent document.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A053` | `cabinet` | Secure storage room compartmented filing cabinet | `Assets/objects/Myth/cabinet.json` |
| `A054` | `summary` | Independent public summary sheet | `Assets/objects/Myth/document.json` |
