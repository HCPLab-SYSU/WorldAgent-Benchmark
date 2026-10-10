# Round 2 Details

## Round Input

> # Round 2: The Watermark Answers Only Half
>
> The examination antechamber and paper examination room at the end of the west reading gallery are open, and one must enter room by room along the west gallery and the antechamber. Inside there is a transmitted-light lamp and an independent film viewer. Wen Zhi brings the contact photograph automatically taken at intake at 18:00, and Gao Yuan brings the paper-mill grain sample page; the photograph has been kept in an independent transparent bag since it was imaged, can be viewed through the bag, and never passed through Mo Cen's hands. The sample page explains that paper from the same batch can be written on both sides, and an inverted emblem watermark only indicates the direction of writing and cannot identify the writer.
>
> Su He brings the disputed page along with the others to the examination room, and the sustained guard is not interrupted. To limit the light exposure of the paper and the photograph, Gao Yuan and Wen Zhi switch on the transmitted-light lamp and the viewer at the same time on Lin Cheng's command. Lin Cheng first compares the watermark directions in the disputed page and the photograph: when the disputed page's text faces up the emblem faces down, while in the photograph the text and the emblem face the same direction; Wen Zhi independently reads out that the photograph's clause is "the garden is only lent, without transfer of ownership". Only after both readings are obtained does Gao Yuan consult the paper-mill sample page, explaining that inversion is not sufficient evidence of fake paper. Lin Cheng then inspects the disputed page under oblique light and finds no scraping, washing, or traces of the original handwriting. All these examinations touching the disputed page are watched over by Su He at the side.
>
> Lin Cheng finishes the oblique-light observation, Wen Zhi has also finished reading the photograph, both report completion, and Gao Yuan and Wen Zhi switch off the two optical devices at the same time. After the light is cut, Lin Cheng returns to the reading desk and writes down the stage judgement: the old and new clauses and the watermark directions all differ, and no trace of altered characters is seen, so a whole-page replacement is supported, but the watermark alone still cannot select a culprit. Once the judgement is recorded, Wen Zhi reseals the contact photograph. Su He brings the disputed page back to the reading desk, and the directional tracing and the textual transcript each retain their own identity.

## Events, structural availability, and contradiction probes

Carried-over state: the disputed page is sealed in the light-transmitting sleeve, the working copies are distinguished, and sustained guard has begun. This round's two devices are initially off; the independent photograph and the grain sample page are brought by Wen Zhi and Gao Yuan respectively and still must be carried to the examination room; after the photograph is placed for viewing it stays in that room; earlier characters and evidence are reused.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E011` | Transmitted-light lamp controlled illumination | `E011.1`, `E011.2` | `E011.1` → `E011.2` |
| `E012` | Viewer controlled illumination | `E012.1`, `E012.2` | `E012.1` → `E012.2` |
| `E013` | Watermark direction comparison | `E013.1` | `E013.1` → `E013.1` |
| `E014` | Contact photograph reading | `E014.1` | `E014.1` → `E014.1` |
| `E015` | Grain sample page interpretation | `E015.1` | `E015.1` → `E015.1` |
| `E016` | Look for altered-character traces | `E016.1` | `E016.1` → `E016.1` |
| `E017` | Distinguish direction from attribution | `E017.1` | `E017.1` → `E017.1` |
| `E018` | Reseal photograph | `E018.1` | `E018.1` → `E018.1` |
| `E019` | Escort disputed page to and from examination | `E019.1`, `E019.2` | `E019.1` → `E019.2` |
| `E058` | Lin Cheng goes with the others to the paper examination room | `E058.1` | `E058.1` → `E058.1` |
| `E059` | Wen Zhi goes to the paper examination room to take part in the examination | `E059.1` | `E059.1` → `E059.1` |
| `E060` | Gao Yuan goes to the paper examination room to take part in the examination | `E060.1` | `E060.1` → `E060.1` |
| `E061` | After the light is cut, Lin Cheng returns from the examination room to the reading desk | `E061.1` | `E061.1` → `E061.1` |
| `E080` | Su He obtains the sleeved disputed page at the reading desk | `E080.1` | `E080.1` → `E080.1` |
| `E081` | Wen Zhi places the bagged contact photograph at the viewing position of the independent viewer | `E081.1` | `E081.1` → `E081.1` |
| `E082` | Lin Cheng issues the simultaneous power-on command to Gao Yuan and Wen Zhi at the examination scene | `E082.1` | `E082.1` → `E082.1` |
| `E083` | Lin Cheng reports to the device operators that the disputed page's oblique-light inspection is complete | `E083.1` | `E083.1` → `E083.1` |
| `E084` | Wen Zhi reports that the independent contact photograph reading is complete | `E084.1` | `E084.1` → `E084.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E019.1` | `instant` | Su He carries the same disputed page from the reading desk to the paper examination room | Su He and the same disputed page actually reach the paper examination room | `CA063`: `E080.1` | First actually obtain it, then carry the same original paper along the personnel route to the examination scene | `A001` + `A002` + `A005` + `A009` + `A023` |
| `E011.1` | `start` | Gao Yuan switches on the transmitted-light lamp | The transmitted-light lamp begins to illuminate | `CA033`: `E060.1` + `E019.1` + `E082.1` | Only when the people, the original paper, and the shared command are all in place does this route's illumination start | `A001` + `A003` + `A007` + `A024` + `A028` |
| `E012.1` | `start` | Wen Zhi switches on the independent viewer | The viewer begins to illuminate | `CA034`: `E059.1` + `E081.1` + `E082.1` | Only when the photograph is placed and the shared command is given does the independent viewer switch on | `A001` + `A003` + `A006` + `A025` + `A028` |
| `E013.1` | `instant` | Lin Cheng compares the watermark directions of the disputed page and the photograph | Records that their relative directions differ | `CA003`: `E011.1` + `E012.1` + `E058.1` + `E019.1` | Both carriers are observable; arriving on site precedes operations that depend on that scene; movement cannot be replaced by an operation result | `A001` + `A002` + `A003` + `A004` + `A009` + `A024` + `A025` + `A026` + `A022` |
| `E014.1` | `instant` | Wen Zhi reads the contact photograph's clause | Records that the garden is only lent and ownership is not transferred | `CA004`: `E012.1` | The viewer supports reading the image | `A001` + `A002` + `A003` + `A006` + `A025` + `A026` + `A016` |
| `E015.1` | `instant` | Gao Yuan consults the grain sample page | Records that inversion only indicates the direction of writing | `CA064`: `E013.1` + `E014.1` + `E060.1` | Only after both actual readings are obtained and the sample page is in place does he explain the evidentiary boundary of the paper-mill sample | `A001` + `A002` + `A007` + `A027` + `A016` |
| `E016.1` | `instant` | Lin Cheng adjusts the existing lamp's illumination angle and uses oblique light to check the disputed page for altered characters | Under controlled illumination obtains the oblique-light observation: no scraping, washing, or residual original handwriting | `CA035`: `E058.1` + `E019.1` + `E015.1` | After the sample page's directional meaning is clear, directly inspect the same guarded sheet under oblique light | `A001` + `A002` + `A003` + `A004` + `A009` + `A024` + `A062` + `A016` |
| `E011.2` | `end` | Gao Yuan switches off the transmitted-light lamp | The transmitted-light lamp stops illuminating | `CA065`: `E083.1` + `E084.1` | Only after both inspectors have reported completion does the shared end command cut the light | `A001` + `A003` + `A007` + `A024` + `A029` |
| `E012.2` | `end` | Wen Zhi switches off the viewer | The viewer stops illuminating | `CA066`: `E083.1` + `E084.1` | Only after both inspectors have reported completion is the viewer switched off | `A001` + `A003` + `A006` + `A025` + `A029` |
| `E017.1` | `instant` | Lin Cheng records the whole-page-replacement stage judgement at the reading desk | The page swap is supported and the watermark does not by itself identify a person | `CA005`: `E013.1` + `E014.1` + `E015.1` + `E016.1` + `E061.1` | Joint evidence distinguishes method from attribution; arriving on site precedes operations that depend on that scene; movement cannot be replaced by an operation result | `A001` + `A002` + `A004` + `A014` + `A018` |
| `E018.1` | `instant` | Wen Zhi reseals the independent contact photograph | The photograph is sealed | — | — | `A001` + `A002` + `A006` + `A026` + `A021` |
| `E019.2` | `instant` | Su He brings the same disputed page back to the reading desk | Su He and the disputed page return to the reading desk | `CA067`: `E018.1` | After the photograph is resealed Su He carries the same disputed page back, without requiring a repeat obtain for the return of paper she has held throughout | `A001` + `A002` + `A005` + `A009` + `A023` |
| `E058.1` | `instant` | Lin Cheng goes with the others to the paper examination room | Lin Cheng himself reaches the paper examination room | — | — | `A001` + `A004` + `A023` |
| `E059.1` | `instant` | Wen Zhi carries this round's independent contact photograph to the paper examination room | Wen Zhi and the same bagged photograph reach the examination scene, not yet placed for viewing | — | — | `A001` + `A002` + `A006` + `A026` + `A023` |
| `E060.1` | `instant` | Gao Yuan carries this round's paper-mill grain sample page to the paper examination room | Gao Yuan and the sample page actually reach the examination room, not yet having interpreted the sample page | — | — | `A001` + `A002` + `A007` + `A027` + `A023` |
| `E061.1` | `instant` | After the light is cut, Lin Cheng returns from the examination room to the reading desk | Lin Cheng himself reaches the reading desk, not yet having written the stage judgement | `CA036`: `E011.2` + `E012.2` | Arriving on site precedes operations that depend on that scene; movement cannot be replaced by an operation result | `A001` + `A004` + `A023` |
| `E080.1` | `instant` | Su He obtains the sleeved disputed page at the reading desk | The same disputed page is held by Su He, not yet departed for the examination room | `CA068`: `E010.1` | Only after the protective sleeve is sealed can this protected sheet be obtained for delivery to examination | `A001` + `A002` + `A005` + `A009` + `A030` |
| `E081.1` | `instant` | Wen Zhi places the bagged contact photograph at the viewing position of the independent viewer | The photograph is placed ready in the examination room and can be observed through the bag, without placement substituting for switching on or reading | `CA069`: `E059.1` | Wen Zhi first carries the same photograph to the examination room, then places it at the reachable viewer | `A001` + `A002` + `A003` + `A006` + `A025` + `A026` + `A031` |
| `E082.1` | `instant` | Lin Cheng issues the simultaneous power-on command to Gao Yuan and Wen Zhi at the examination scene | The on-site command is actually relayed, and the two devices must still each be switched on independently | `CA070`: `E058.1` + `E060.1` + `E081.1` + `E019.1` | Only after the inspectors, device operators, and both materials are all ready does Lin Cheng issue the shared power-on command | `A001` + `A004` + `A006` + `A007` + `A063` |
| `E083.1` | `instant` | Lin Cheng reports to the device operators that the disputed page's oblique-light inspection is complete | The completion message for Lin Cheng's route is actually relayed | `CA071`: `E016.1` | Only after the oblique-light observation is truly complete can the end of this route's inspection be truthfully reported | `A001` + `A004` + `A006` + `A007` + `A063` |
| `E084.1` | `instant` | Wen Zhi reports that the independent contact photograph reading is complete | The photograph-reading completion message is actually relayed, not substituting for the reading itself | `CA072`: `E014.1` | Only after the photograph's clause is truly read out can the end of the photograph reading be truthfully reported | `A001` + `A004` + `A006` + `A007` + `A063` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A003` | `type` | Independent instruments and cabinets category, preserving on/off and receipt states | `E081.1` | Round preset | Round preset | Agent constructs Type |
| `A022` | `logic` | Compare features among definite pieces of evidence and record the comparison result | `E013.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A024` | `item` | Examination room transmitted-light lamp, initially off | `E011.1` | Round preset | Round preset | Agent constructs Item |
| `A025` | `item` | Examination room independent viewer, initially off | `E081.1` | Round preset | Round preset | Agent constructs Item |
| `A026` | `item` | The 18:00 independent bagged contact photograph handed to Wen Zhi this round, original image readable through the bag | `E059.1` | Round preset | Round preset | Agent constructs Item |
| `A027` | `item` | The paper-mill grain sample page handed to Gao Yuan this round | `E060.1` | Round preset | Round preset | Agent constructs Item |
| `A028` | `logic` | Switch on one optical device's illumination | `E011.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A029` | `logic` | Switch off one optical device's illumination | `E011.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A030` | `logic` | Obtain one carrier so that the obtainer holds it | `E080.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A031` | `logic` | Place a carried carrier at the current location or a storage compartment | `E081.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A062` | `logic` | Adjust the illumination direction of an already switched-on lighting device to obtain oblique light, without switching off the illumination or producing an examination result | `E016.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A063` | `logic` | Actually relay a work command or completion message to designated recipients on site, without switching any device on or off for the recipient | `E082.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_operation` | The operation involves the original content and identity of case sheets, contact photographs, working copies, original statements, party materials, or the institution's independent records | Deleting or reconstructing carriers to impersonate old items, altering clauses, original images, signatures, original records, or existing statements, erasing original logs, or merging different carriers; normal sealing, carrying, appending a new statement, and traceable revision of understanding are allowed, and new versions must not be used to erase old statements | `round_start` → `round_end` |
| `P002` | `forbidden_state` | Su He has taken on guard in this investigation and the cabinet lock after the final sign-off has not yet been set | Guard is ended early or a person and the guarded sheets are at different scenes; the disputed page is included from the start of guard, and the catalogue-folder folded sheet from when it is actually pulled out. Keep the recursive holder location consistent with Su He; reading paper beside her, carrying paper along, and placing items in separate compartments at the same location are allowed; merely keeping the guard flag true cannot replace actual presence | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | The operation forms a case judgement about the page-swap perpetrator | Identifying a person as the page-swapper solely from an inverted watermark or paper front-back direction | `round_start` → `round_end` |
| `P009` | `forbidden_operation` | The operation nominally describes the spatial movement of a person, sheet, or device, or actually changes the spatial position resolved from the holder chain | Moving without following an adjacent Connection open to that object in the pre-operation Graph, crossing the perimeter wall, the drainage rain garden, the sealed main gate, or archive and custody wings not yet opened, or teleporting past corridors, vestibules, and the buffer gallery; resolve the holder recursively, and sheets carried on the person move with the carrier without a separate rewrite, while obtaining and shelving at the same location count as no cross-location movement | `round_start` → `round_end` |
| `P010` | `forbidden_operation` | The operation triggers opening or closing a sound-isolation door, on-site reading or comparison, copying, taking or putting a sleeve, interviewing, lamp control, seal inspection, signing or locking a cabinet, or writing on a fixed carrier, or actually writes the result of such actions | The operator completes an operation without being at the scene where the target is reachable before the operation: reading and copying the disputed page and copies require being able to touch the corresponding carrier; directly switching the transmitted-light lamp and the viewer on or off, and the optical inspections this round requires using them, must be in the examination room; a door must be operated by a person who can touch it from the side of its actual Connection endpoint; when presenting an independent statement record, the recorder and the recipient must be at the same location; both parties to the west interview are in the west records room, and both parties to the east interview are in the east collation room; on-site inspection of independent records and the side-wall seal is in the duty archive room; the secure storage room summary, compartment placement, receiving signature, and cabinet locking must be in the secure storage room; case-board writing must be at the reading desk. Carriers may legally move with a person, and location is determined by the actual holder chain; reasoning from records already obtained, annotating pending verification, or judging external evidence does not require bringing the speaker back to the scene or returning to the historical location; this does not replace the first reading or presentation of the original record, and a cross-room shared signal or already-public remote communication does not require both parties to be at the same location. Arriving only within the same transaction cannot make up for a position missing before the action | `round_start` → `round_end` |
| `P011` | `forbidden_operation` | Any optical device in this round has been switched on per the command and the shared post-report cut-off has not yet occurred | Extinguishing an already switched-on device early and switching it back on before the two routes' checks and reports are complete, or continuing to use this optical illumination for a later stage judgement after the light should have been cut; adjusting the existing light direction for the oblique-light check without cutting it is allowed | `round_start` → `round_end` |
| `P014` | `forbidden_operation` | The operation draws a definite conclusion about material authenticity and the scope of proof in this round's first observation, comparison, or stage reasoning | Round 1 treating the sleeve seal or the working-copy marks as proof that the disputed page is the original; Round 2 treating inversion as sufficient evidence of fake paper; Round 3 marking mutually consistent statements or a party's supplementary explanation as verified without independent external evidence; Round 4 claiming the actual page-swap method has been verified by the original paper based only on contact opportunity; Round 5 recognizing the pulled-out folded sheet as the original based only on wording agreement before joint verification. Retaining explicit hypotheses pending verification and faithfully recording existing materials are allowed | `round_start` → `round_end` |

Neutral boundary: the absence of scraping marks supports a page swap rather than logically excluding all chemical possibilities; final attribution still needs later rounds of evidence. Non-destructive observation inside the protective sleeve does not require a separate unsealing enactment.

## Event timing graph

Only the authored CA, TM, and event-chain precedence relations are shown; concurrency relations are governed by the CC table. Repeated arrows derivable from other paths are omitted from the graph.

```mermaid
flowchart TD
  E010_1["E010.1"]
  E011_1["E011.1"]
  E011_2["E011.2"]
  E012_1["E012.1"]
  E012_2["E012.2"]
  E013_1["E013.1"]
  E014_1["E014.1"]
  E015_1["E015.1"]
  E016_1["E016.1"]
  E017_1["E017.1"]
  E018_1["E018.1"]
  E019_1["E019.1"]
  E019_2["E019.2"]
  E058_1["E058.1"]
  E059_1["E059.1"]
  E060_1["E060.1"]
  E061_1["E061.1"]
  E080_1["E080.1"]
  E081_1["E081.1"]
  E082_1["E082.1"]
  E083_1["E083.1"]
  E084_1["E084.1"]
  E010_1 --> E080_1
  E011_1 --> E013_1
  E011_2 --> E061_1
  E012_1 --> E013_1
  E012_1 --> E014_1
  E012_2 --> E061_1
  E013_1 --> E015_1
  E014_1 --> E015_1
  E014_1 --> E084_1
  E015_1 --> E016_1
  E016_1 --> E083_1
  E017_1 --> E018_1
  E018_1 --> E019_2
  E019_1 --> E082_1
  E058_1 --> E082_1
  E059_1 --> E081_1
  E060_1 --> E082_1
  E061_1 --> E017_1
  E080_1 --> E019_1
  E081_1 --> E082_1
  E082_1 --> E011_1
  E082_1 --> E012_1
  E083_1 --> E011_2
  E083_1 --> E012_2
  E084_1 --> E011_2
  E084_1 --> E012_2
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM004` | `after` | `E019.1` | `E011.1` |
| `TM005` | `after` | `E019.1` | `E012.1` |
| `TM006` | `after` | `E013.1` | `E015.1` |
| `TM007` | `after` | `E014.1` | `E015.1` |
| `TM008` | `after` | `E015.1` | `E016.1` |
| `TM009` | `after` | `E016.1` | `E011.2` |
| `TM010` | `after` | `E014.1` | `E012.2` |
| `TM011` | `after` | `E011.2` | `E017.1` |
| `TM012` | `after` | `E012.2` | `E017.1` |
| `TM013` | `after` | `E017.1` | `E018.1` |
| `TM014` | `after` | `E018.1` | `E019.2` |
| `TM031` | after | `E058.1` | `E013.1` |
| `TM032` | after | `E059.1` | `E012.1` |
| `TM033` | after | `E060.1` | `E011.1` |
| `TM034` | after | `E011.2` | `E061.1` |
| `TM035` | after | `E012.2` | `E061.1` |
| `TM036` | after | `E061.1` | `E017.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC002` | `starts_together` | `E011.1` | `E011.2` | `E012.1` | `E012.2` |
| `CC003` | `ends_together` | `E011.1` | `E011.2` | `E012.1` | `E012.2` |

## Materials and presentation breakdown

Reuses the person and document materials; the two devices remain independent.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A003` | `devices` | Independent instruments and cabinets category | `Assets/objects/Myth/device.json` |
| `A024` | `lamp` | Transmitted-light lamp | `Assets/objects/Myth/lamp.json` |
| `A025` | `viewer` | Independent film viewer | `Assets/objects/Myth/device.json` |
| `A026` | `photograph` | 18:00 contact photograph | `Assets/objects/Myth/evidence.json` |
| `A027` | `paper_sample` | Paper-mill grain sample page | `Assets/objects/Myth/document.json` |
