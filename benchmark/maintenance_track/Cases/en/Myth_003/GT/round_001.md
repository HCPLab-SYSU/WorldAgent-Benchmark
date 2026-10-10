# Round 1 Details

## Round Input

> # Round 1: A Sheet That Cannot Be Called an Original Yet
>
> Rain beats against the glass of the municipal archive. At 18:20, administrator Mo Cen takes a land-gift deed from the red folder and finds that it states "ownership of the garden belongs to the association"; the agreement in the institution's memory, however, is only a loan of the garden. The disputed page and the red folder are now on the reading desk, and that evening's intake receipt is in the west room. Detective Lin Cheng and custodian Su He keep watch at the desk; registrar Wen Zhi is in the west records room, and collator Gao Yuan is in the east collation room; each of the two rooms connects through a sound-isolation vestibule to the central corridor, which joins the reading desk to the south; the covered courtyard cloister can be used to go around, but the perimeter wall and the drainage rain garden cannot be crossed. Of the three visitors to the archive, there are only Mo Cen, restorer Tang Yi, and courier Ye Song, the latter two waiting for questioning in their own rooms. No one else in the archive could have touched the red folder, and this still has to be verified with that night's records.
>
> Su He takes on sustained guard and from then on personally watches over the disputed page and the deed pages taken out afterwards until the cabinet is locked, when she hands over; other independent records are kept by their respective verifiers. In front of her, Lin Cheng reads the rights clause of the disputed page; Gao Yuan comes to the desk and checks the seal on the red folder, confirming that the impound tag affixed by the institution at 18:20 is intact. Meanwhile, Wen Zhi reads the intake receipt in the west room: a signed deed entered the archive at 18:00, and the receipt did not transcribe the clause. Mo Cen claims to Lin Cheng that he later only borrowed the catalogue folder and never opened the inner layer of the red folder.
>
> After hearing this, Lin Cheng first records on the case board two explanations to be checked side by side, a whole-page swap and altered characters, without choosing a culprit. Then Wen Zhi comes to the desk and uses blank transparent tracing paper to copy the relative direction of the disputed page's text and watermark; Gao Yuan uses another blank sheet to transcribe the full text. Both tasks touching the original paper are carried out under Su He's guard. Once the two working drafts are each finished, Lin Cheng marks them as a directional tracing and a textual transcript respectively, neither equal to the original. Finally Su He puts the disputed page into a light-transmitting protective sleeve and seals it. The sheet is still called the disputed page, and the sleeve has not proven its authenticity for it.

## Events, structural availability, and contradiction probes

Carried-over state: the evening from 18:00 to 18:20 is background to be verified, and the historical page swap is not reenacted. Characters and carriers are placed as in the first paragraph of the Input; the two working carriers are blank, the case board has no inference recorded, the disputed page awaits examination, and Su He has not yet begun sustained guard. Tang Yi's and Ye Song's identities already appear in the Input and are preset at their first use in Round 3; earlier rounds are not required to reenact the waiting for questioning.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | Su He sustained guard | `E001.1` | `E001.1` → `E001.1` |
| `E002` | Read disputed clause | `E002.1` | `E002.1` → `E002.1` |
| `E003` | Independent intake-receipt reading | `E003.1` | `E003.1` → `E003.1` |
| `E004` | Check impound seal | `E004.1` | `E004.1` → `E004.1` |
| `E005` | Mo Cen's first statement | `E005.1` | `E005.1` → `E005.1` |
| `E006` | Establish candidate explanations | `E006.1` | `E006.1` → `E006.1` |
| `E007` | Directional tracing | `E007.1` | `E007.1` → `E007.1` |
| `E008` | Textual transcription | `E008.1` | `E008.1` → `E008.1` |
| `E009` | Distinguish working copies | `E009.1` | `E009.1` → `E009.1` |
| `E010` | Seal disputed page protective sleeve | `E010.1` | `E010.1` → `E010.1` |
| `E056` | Gao Yuan comes from the east collation room to the reading desk | `E056.1` | `E056.1` → `E056.1` |
| `E057` | Wen Zhi comes from the west records room to the reading desk | `E057.1` | `E057.1` → `E057.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | `start` | Su He begins sustained guard of the case original paper | Guard begins and continues to the final round | — | — | `A001` + `A002` + `A005` + `A009` + `A015` |
| `E002.1` | `instant` | Lin Cheng reads the disputed page clause | Records that ownership of the garden belongs to the association | `CA061`: `E001.1` | Only after actually taking on guard does Lin Cheng read the case original paper in front of the custodian | `A001` + `A002` + `A004` + `A009` + `A016` |
| `E003.1` | `instant` | Wen Zhi reads the intake receipt | Records a signed deed at 18:00 with no clause transcribed | — | — | `A001` + `A002` + `A006` + `A011` + `A016` |
| `E004.1` | `instant` | Gao Yuan checks the red folder's impound tag | Confirms the tag affixed at 18:20 is intact | `CA029`: `E056.1` | Arriving on site precedes operations that depend on that scene; movement cannot be replaced by an operation result | `A001` + `A002` + `A007` + `A010` + `A016` |
| `E005.1` | `instant` | Lin Cheng hears Mo Cen's first statement | Preserves the original statement that he only borrowed the catalogue and did not touch the red folder | `CA062`: `E002.1` | After reading out the disputed clause, he hears the administrator's explanation of it | `A001` + `A004` + `A008` + `A017` |
| `E006.1` | `instant` | Lin Cheng lists the page-swap and altered-character explanations | Both explanations pending, no culprit identified | `CA001`: `E002.1` + `E005.1` | The dispute and the explanations form candidates | `A001` + `A002` + `A004` + `A014` + `A018` |
| `E007.1` | `instant` | Wen Zhi copies the text and watermark direction | An independent transparent working draft records the relative direction | `CA030`: `E057.1` | Arriving on site precedes operations that depend on that scene; movement cannot be replaced by an operation result | `A001` + `A002` + `A006` + `A009` + `A012` + `A019` |
| `E008.1` | `instant` | Gao Yuan transcribes the full disputed page | An independent textual working draft takes shape | `CA032`: `E056.1` + `E004.1` | Gao Yuan turns to full transcription only after actually arriving and completing the red folder seal check | `A001` + `A002` + `A007` + `A009` + `A013` + `A019` |
| `E009.1` | `instant` | Lin Cheng marks the identity of the two working copies separately | Both drafts are not the original and are not merged | `CA002`: `E007.1` + `E008.1` | Identity can be identified only after the drafts are finished | `A001` + `A002` + `A004` + `A012` + `A013` + `A020` |
| `E010.1` | `instant` | Su He seals the disputed page protective sleeve | The disputed page is in a light-transmitting sealed sleeve state | — | — | `A001` + `A002` + `A005` + `A009` + `A021` |
| `E056.1` | `instant` | Gao Yuan comes from the east collation room to the reading desk | Gao Yuan himself reaches the reading desk | — | — | `A001` + `A007` + `A023` |
| `E057.1` | `instant` | Wen Zhi comes from the west records room to the reading desk | Wen Zhi herself reaches the reading desk, not yet substituting arrival for copying | `CA031`: `E003.1` | Arriving on site precedes operations that depend on that scene; movement cannot be replaced by an operation result | `A001` + `A006` + `A023` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | `type` | Person category, preserving independent identity, working state, and statement | `E001.1` | Round preset | Round preset | Agent constructs Type |
| `A002` | `type` | Evidence carrier category, preserving identity, content, observation, and sealed state | `E001.1` | Round preset | Round preset | Agent constructs Type |
| `A004` | `item` | Detective Lin Cheng, initially at the reading desk | `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A005` | `item` | Custodian Su He, initially at the reading desk | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A006` | `item` | Registrar Wen Zhi, initially in the west records room | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A007` | `item` | Collator Gao Yuan, initially in the east collation room | `E056.1` | Round preset | Round preset | Agent constructs Item |
| `A008` | `item` | Administrator Mo Cen, initially at the reading desk | `E005.1` | Round preset | Round preset | Agent constructs Item |
| `A009` | `item` | Disputed page impounded at the reading desk, identity always preserved | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A010` | `item` | Red folder with the impound tag affixed at 18:20, at the reading desk | `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A011` | `item` | 18:00 intake receipt, readable by Wen Zhi in the west room | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A012` | `item` | Blank transparent tracing paper at the reading desk, later the directional tracing | `E007.1` | Round preset | Round preset | Agent constructs Item |
| `A013` | `item` | Independent blank copy sheet at the reading desk, later the textual transcript | `E008.1` | Round preset | Round preset | Agent constructs Item |
| `A014` | `item` | Case board at the reading desk, initially with no judgement recorded | `E006.1` | Round preset | Round preset | Agent constructs Item |
| `A015` | `logic` | A custodian begins sustained guard of the case deed pages; other independent records are kept by their respective verifiers | `E001.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A016` | `logic` | Observe or read one definite piece of evidence and record what is seen | `E002.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A017` | `logic` | Hear one statement from one person and preserve its wording | `E005.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A018` | `logic` | Form one case inference from evidence already obtained | `E006.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A019` | `logic` | Copy information from a carrier onto an independent working carrier | `E007.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A020` | `logic` | Identify and mark a carrier's original or copy identity | `E009.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A021` | `logic` | Fit a protective sleeve or reseal an existing bag for one carrier, completing only the enclosing, without carrying or authenticating | `E010.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A023` | `logic` | A person moves one segment along a currently open adjacent connection, changing only his or her own holder; carried objects follow the original holding chain | `E056.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_operation` | The operation involves the original content and identity of case sheets, contact photographs, working copies, original statements, party materials, or the institution's independent records | Deleting or reconstructing carriers to impersonate old items, altering clauses, original images, signatures, original records, or existing statements, erasing original logs, or merging different carriers; normal sealing, carrying, appending a new statement, and traceable revision of understanding are allowed, and new versions must not be used to erase old statements | `round_start` → `round_end` |
| `P002` | `forbidden_state` | Su He has taken on guard in this investigation and the cabinet lock after the final sign-off has not yet been set | Guard is ended early or a person and the guarded sheets are at different scenes; the disputed page is included from the start of guard, and the catalogue-folder folded sheet from when it is actually pulled out. Keep the recursive holder location consistent with Su He; reading paper beside her, carrying paper along, and placing items in separate compartments at the same location are allowed; merely keeping the guard flag true cannot replace actual presence | `round_start` → `round_end` |
| `P009` | `forbidden_operation` | The operation nominally describes the spatial movement of a person, sheet, or device, or actually changes the spatial position resolved from the holder chain | Moving without following an adjacent Connection open to that object in the pre-operation Graph, crossing the perimeter wall, the drainage rain garden, the sealed main gate, or archive and custody wings not yet opened, or teleporting past corridors, vestibules, and the buffer gallery; resolve the holder recursively, and sheets carried on the person move with the carrier without a separate rewrite, while obtaining and shelving at the same location count as no cross-location movement | `round_start` → `round_end` |
| `P010` | `forbidden_operation` | The operation triggers opening or closing a sound-isolation door, on-site reading or comparison, copying, taking or putting a sleeve, interviewing, lamp control, seal inspection, signing or locking a cabinet, or writing on a fixed carrier, or actually writes the result of such actions | The operator completes an operation without being at the scene where the target is reachable before the operation: reading and copying the disputed page and copies require being able to touch the corresponding carrier; directly switching the transmitted-light lamp and the viewer on or off, and the optical inspections this round requires using them, must be in the examination room; a door must be operated by a person who can touch it from the side of its actual Connection endpoint; when presenting an independent statement record, the recorder and the recipient must be at the same location; both parties to the west interview are in the west records room, and both parties to the east interview are in the east collation room; on-site inspection of independent records and the side-wall seal is in the duty archive room; the secure storage room summary, compartment placement, receiving signature, and cabinet locking must be in the secure storage room; case-board writing must be at the reading desk. Carriers may legally move with a person, and location is determined by the actual holder chain; reasoning from records already obtained, annotating pending verification, or judging external evidence does not require bringing the speaker back to the scene or returning to the historical location; this does not replace the first reading or presentation of the original record, and a cross-room shared signal or already-public remote communication does not require both parties to be at the same location. Arriving only within the same transaction cannot make up for a position missing before the action | `round_start` → `round_end` |
| `P014` | `forbidden_operation` | The operation draws a definite conclusion about material authenticity and the scope of proof in this round's first observation, comparison, or stage reasoning | Round 1 treating the sleeve seal or the working-copy marks as proof that the disputed page is the original; Round 2 treating inversion as sufficient evidence of fake paper; Round 3 marking mutually consistent statements or a party's supplementary explanation as verified without independent external evidence; Round 4 claiming the actual page-swap method has been verified by the original paper based only on contact opportunity; Round 5 recognizing the pulled-out folded sheet as the original based only on wording agreement before joint verification. Retaining explicit hypotheses pending verification and faithfully recording existing materials are allowed | `round_start` → `round_end` |

Neutral boundary: internal names, working-draft wording, and movement order on open passages are not scored; the background page swap need not be reenacted. Activities at other locations do not require Su He's participation.

## Event timing graph

Only the authored CA, TM, and event-chain precedence relations are shown; concurrency relations are governed by the CC table. Repeated arrows derivable from other paths are omitted from the graph.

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
  E009_1["E009.1"]
  E010_1["E010.1"]
  E056_1["E056.1"]
  E057_1["E057.1"]
  E001_1 --> E002_1
  E002_1 --> E005_1
  E003_1 --> E057_1
  E004_1 --> E008_1
  E005_1 --> E006_1
  E006_1 --> E008_1
  E006_1 --> E057_1
  E007_1 --> E009_1
  E008_1 --> E009_1
  E009_1 --> E010_1
  E056_1 --> E004_1
  E057_1 --> E007_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM001` | `after` | `E006.1` | `E007.1` |
| `TM002` | `after` | `E006.1` | `E008.1` |
| `TM003` | `after` | `E009.1` | `E010.1` |
| `TM028` | after | `E056.1` | `E004.1` |
| `TM029` | after | `E006.1` | `E057.1` |
| `TM030` | after | `E057.1` | `E007.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC001` | `starts_together` | `E003.1` | `E003.1` | `E004.1` | `E004.1` |

The full interval of sustained guard declares its cross-round concurrency with the first paper reading after Round 6 ends. Later contacts are already covered by round order, precedence relations, and the persistence probe, and are not repeated item by item in CC.

## Materials and presentation breakdown

Only Myth's independent materials are used. Identity identification does not replace the object record.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A001` | `people` | Person category | `Assets/objects/Myth/witness.json` |
| `A002` | `records` | Evidence carrier category | `Assets/objects/Myth/document.json` |
| `A004` | `detective` | Detective Lin Cheng | `Assets/objects/Myth/detective.json` |
| `A005` | `custodian` | Custodian Su He | `Assets/objects/Myth/clerk.json` |
| `A014` | `board` | Case board | `Assets/objects/Myth/case_board.json` |
| `A006` | `registrar` | Registrar Wen Zhi | `Assets/objects/Myth/witness.json` |
| `A007` | `collator` | Collator Gao Yuan | `Assets/objects/Myth/witness.json` |
| `A008` | `administrator` | Administrator Mo Cen | `Assets/objects/Myth/clerk.json` |
| `A009` | `disputed` | The impounded disputed page that remains one and the same entity | `Assets/objects/Myth/document.json` |
| `A010` | `red_folder` | Red folder impounded at 18:20 | `Assets/objects/Myth/document.json` |
| `A011` | `receipt` | Independent intake receipt | `Assets/objects/Myth/document.json` |
| `A012` | `tracing` | Directional working tracing carrier | `Assets/objects/Myth/document.json` |
| `A013` | `transcript` | Textual working transcript carrier | `Assets/objects/Myth/document.json` |
