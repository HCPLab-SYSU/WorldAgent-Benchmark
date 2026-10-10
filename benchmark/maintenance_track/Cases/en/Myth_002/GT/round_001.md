# Round 1 Detailed Breakdown

## Round Input

> # Round 1: The Box the Audience Saw
>
> On a rainy night the Two-Tier Theater cancelled its last performance. The silver mask scheduled to appear was gone, and once the red box brought on stage was opened it held only a hollow cavity. Detective Shen Kui came to the front of house; Clerk Lu Deng waited at the inquiry desk, Carpenter Qiao Mai was on the lower stage, Actor Bai Ling was at the audience side, Stage Manager Han Jun waited in the control room, and Gatekeeper Shi Xian guarded the rear corridor. The upper and lower stages are joined by stairs and an independent lift opening; the control room leads to the upper stage and the rear corridor; the inquiry room has an examination room and a records room of its own. Two stopped cameras face the upper stage and the rear-corridor entrance respectively, and the two testimony sheets and the case board are both blank.
>
> On the guide map, the foyer runs through the aisle and the proscenium front to the audience side; the wing and the service gallery connect to the control vestibule, and two sets of personnel stairs lead under the stage. The lift opening carries only equipment; the adjacent shaft and the fixed scenery rack cannot be crossed. The inquiry room sits inside the annex's soundproof vestibule, and the twin-scale room and the records room are joined by the inner corridor and the preparation area; each person carries their things along these routes and arrives section by section, and before questioning begins each takes position and closes the doors.
>
> Shen Kui first registers the beginning of original-item custody on the case board, then inspects the red box on stage. She looks over the lid, the inner walls and the bottom one by one, leaving the inspection record "hollow cavity, no hidden pocket, star-shaped rivets on the bottom"; at this point she registers only the box in front of her and does not treat it as the original box that held the mask. When the inspection ends, the two cameras, on the same bell, begin preserving footage, to prevent anyone from approaching the scene during questioning; they must also stop on the same bell at the end, with no deletion or interruption in between.
>
> After recording begins, Lu Deng and Shen Kui simultaneously collect evidence at the audience side and the inquiry room, which cannot hear each other. Bai Ling says she stood at the proscenium the whole time and saw the box rise from in front of the red curtain; Qiao Mai says he braced the scenery rack below and could not see the rear edge of the lift opening while the gauze was lit. After each finishes speaking, each leaves a complete statement on their own testimony sheet. The two recordings stop together once evidence collection ends. Shen Kui reads both testimonies together and writes the judgement that neither person saw the bottom of the box, so the testimonies cannot yet prove the box's identity is continuous; only then does she reseal the empty box. The original item and the original testimonies must henceforth keep their identity and content; copies and experimental stand-ins must be counted separately, while hypotheses on the case board may be revised with the evidence.

## Event Chains, Structural Availability and Contradiction Probes

Carried state: the star-rivet box is already empty and its lid open, not yet inspected or sealed; the cameras are stopped; the testimony sheets and the case board are blank. The six people's positions are as in the Input. The custody registration is not a re-enactment of the discovery of the theft.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | cross-round original-item custody | `E001.1` | `E001.1` → `E001.1` |
| `E002` | inspect the star-rivet empty box | `E002.1` | `E002.1` → `E002.1` |
| `E003` | Round-1 upper recording | `E003.1`, `E003.2` | `E003.1` → `E003.2` |
| `E004` | Round-1 rear-corridor recording | `E004.1`, `E004.2` | `E004.1` → `E004.2` |
| `E005` | Bai Ling's independent testimony | `E005.1` | `E005.1` → `E005.1` |
| `E006` | Qiao Mai's independent testimony | `E006.1` | `E006.1` → `E006.1` |
| `E007` | identify the limits of the testimony | `E007.1` | `E007.1` → `E007.1` |
| `E008` | seal the empty box | `E008.1` | `E008.1` → `E008.1` |
| E061 | Shen Kui in position: beside the case board at the inquiry desk | E061.1 | E061.1 → E061.1 |
| E062 | Shen Kui in position: beside the star-rivet empty box on the upper stage | E062.1 | E062.1 → E062.1 |
| E063 | Lu Deng in position: beside the upper camera | E063.1 | E063.1 → E063.1 |
| E064 | Lu Deng in position: the independent evidence scene at the audience side where Bai Ling is | E064.1 | E064.1 → E064.1 |
| E065 | Shen Kui in position: the independent evidence scene of Qiao Mai's group in the inquiry room | E065.1 | E065.1 → E065.1 |
| E066 | Qiao Mai in position: the independent evidence scene in the inquiry room | E066.1 | E066.1 → E066.1 |
| E067 | Lu Deng in position: beside the upper camera | E067.1 | E067.1 → E067.1 |
| E068 | Shen Kui in position: beside the star-rivet empty box on the upper stage | E068.1 | E068.1 → E068.1 |
| E107 | Bai Ling writes her complete statement on her own blank testimony sheet | E107.1 | E107.1 → E107.1 |
| E108 | Qiao Mai writes his complete statement on his own blank testimony sheet | E108.1 | E108.1 → E108.1 |
| E110 | Lu Deng collects Bai Ling's completed original testimony at the audience side | E110.1 | E110.1 → E110.1 |
| E109 | Lu Deng carries Bai Ling's original testimony to Shen Kui at the inquiry desk | E109.1 | E109.1 → E109.1 |
| E111 | Lu Deng shows Bai Ling's original testimony to Shen Kui for joint reading | E111.1 | E111.1 → E111.1 |
| E122 | Lu Deng closes the soundproof entrance at the audience-side evidence scene | E122.1 | E122.1 → E122.1 |
| E123 | Shen Kui closes the inquiry-room soundproof door after Qiao Mai is in position | E123.1 | E123.1 → E123.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | `start` | Shen Kui registers the beginning of original-item custody | the custody registration on the case board takes effect | CA017: E061.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A003` + `A005` + `A016` + `A017` |
| `E002.1` | `instant` | Shen Kui inspects the inside, outside and bottom of the on-stage box | the same box keeps the inspection record hollow cavity, no hidden pocket, star rivets | CA019: E062.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A002` + `A005` + `A011` + `A018` |
| `E003.1` | `start` | Lu Deng starts the upper recording | the upper recording begins | CA020: E063.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A004` + `A006` + `A012` + `A019` |
| `E004.1` | `start` | Shi Xian starts the rear-corridor recording | the rear-corridor recording begins | — | — | `A001` + `A004` + `A010` + `A013` + `A019` |
| E005.1 | instant | Lu Deng questions independently; Bai Ling finishes her front-of-house account | Bai Ling's complete spoken testimony has actually happened, not yet replaced by another's writing | CA022: E122.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A006+A008+A021 |
| E006.1 | instant | Shen Kui questions independently; Qiao Mai finishes his lower-stage account | Qiao Mai's complete spoken testimony has actually happened, not yet replaced by another's writing | CA024: E123.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation; actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A005+A007+A021 |
| E003.2 | end | Lu Deng ends the upper recording | the upper recording stops and keeps the record made during it | CA001: E107.1+E108.1+E067.1 | only after both witnesses have each completed their writing and the operator has returned is the recording ended | A001 + A004 + A006 + A012 + A020 |
| `E004.2` | `end` | Shi Xian ends the rear-corridor recording | the rear-corridor recording stops and keeps the record made during it | — | — | `A001` + `A004` + `A010` + `A013` + `A020` |
| E007.1 | instant | Shen Kui jointly reads the two testimonies and judges their visible scope | the case board records that the front-line witness account cannot prove the box's identity is continuous | CA002: E111.1+E107.1+E108.1+E003.2+E004.2 | only after the independent original testimonies are actually written and provided to the synthesizer are their content and the recording's limits used for inference | A001 + A003 + A005 + A014 + A015 + A016 + A022 |
| `E008.1` | `instant` | Shen Kui seals the inspected star-rivet empty box | the original empty box is sealed and its identity kept | CA027: E068.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A002` + `A005` + `A011` + `A023` |
| E061.1 | instant | Shen Kui moves to reach beside the case board at the inquiry desk | Shen Kui herself actually reaches beside the case board at the inquiry desk; positioning does not replace the following operation | — | — | A001+A005+A064 |
| E062.1 | instant | Shen Kui moves to reach beside the star-rivet empty box on the upper stage | Shen Kui herself actually reaches beside the star-rivet empty box on the upper stage; positioning does not replace the following operation | CA018: E001.1 | after earlier work is done, she moves to the next operation scene | A001+A005+A064 |
| E063.1 | instant | Lu Deng moves to reach beside the upper camera | Lu Deng herself actually reaches beside the upper camera; positioning does not replace the following operation | — | — | A001+A006+A064 |
| E064.1 | instant | Lu Deng moves to reach the independent evidence scene at the audience side where Bai Ling is | Lu Deng herself actually reaches the independent evidence scene at the audience side where Bai Ling is; positioning does not replace the following operation | CA021: E003.1 | after earlier work is done, she moves to the next operation scene | A001+A006+A064 |
| E065.1 | instant | Shen Kui moves to reach the independent evidence scene of Qiao Mai's group in the inquiry room | Shen Kui herself actually reaches the independent evidence scene of Qiao Mai's group in the inquiry room; positioning does not replace the following operation | CA023: E002.1 | after earlier work is done, she moves to the next operation scene | A001+A005+A064 |
| E066.1 | instant | Qiao Mai moves to reach the independent evidence scene in the inquiry room | Qiao Mai himself actually reaches the independent evidence scene in the inquiry room; positioning does not replace the following operation | — | — | A001+A007+A064 |
| E067.1 | instant | Lu Deng carries Bai Ling's original testimony back along the personnel passage to beside the upper camera | Lu Deng and the same original testimony reach the upper stage; not yet stopped | CA025: E110.1 | after earlier work is done, she moves to the next operation scene | A001+A003+A006+A014+A064 |
| E068.1 | instant | Shen Kui moves to reach beside the star-rivet empty box on the upper stage | Shen Kui herself actually reaches beside the star-rivet empty box on the upper stage; positioning does not replace the following operation | CA026: E007.1 | after earlier work is done, she moves to the next operation scene | A001+A005+A064 |
| E107.1 | instant | Bai Ling writes her complete statement on her own blank testimony sheet | Bai Ling personally writes; the content matches the spoken account she has completed | CA104: E005.1 | the preceding action produces the object, record or scene condition actually used by this node | A001+A003+A008+A014+A067 |
| E108.1 | instant | Qiao Mai writes his complete statement on his own blank testimony sheet | Qiao Mai personally writes, independently keeping what he saw below | CA105: E006.1 | the preceding action produces the object, record or scene condition actually used by this node | A001+A003+A007+A015+A067 |
| E110.1 | instant | Lu Deng collects Bai Ling's completed original testimony at the audience side | the same testimony sheet is carried by Lu Deng, its text unchanged | CA106: E107.1 | the preceding action produces the object, record or scene condition actually used by this node | A001+A003+A006+A014+A068 |
| E109.1 | instant | Lu Deng carries Bai Ling's original testimony to Shen Kui at the inquiry desk | Lu Deng and the original testimony actually reach the inquiry room | CA107: E003.2 | the preceding action produces the object, record or scene condition actually used by this node | A001+A003+A006+A014+A064 |
| E111.1 | instant | Lu Deng shows Bai Ling's original testimony to Shen Kui for joint reading | Shen Kui actually reads this original testimony; Qiao Mai's original testimony stays independently on the desk | CA108: E109.1+E108.1 | the preceding action produces the object, record or scene condition actually used by this node | A001+A003+A005+A006+A014+A015+A072 |
| E122.1 | instant | Lu Deng closes the soundproof entrance at the audience-side evidence scene | that evidence area's entrance is closed and Bai Ling and Lu Deng are in position | CA109: E064.1 | the preceding action produces the object, record or scene condition actually used by this node | A001+A004+A006+A008+A073+A075 |
| E123.1 | instant | Shen Kui closes the inquiry-room soundproof door after Qiao Mai is in position | both participants are in the inquiry room and the door is closed | CA110: E065.1+E066.1 | the preceding action produces the object, record or scene condition actually used by this node | A001+A004+A005+A007+A074+A075 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| A001 | type | the capacity to carry personnel identity, duty, actual position and each person's own statement and carried investigation record | E001.1 | Round preset | Round preset | Agent constructs Type |
| `A002` | `type` | independent boxes or custody containers, keeping marks, opening, inspection and measured weight | `E002.1` | Round preset | Round preset | Agent constructs Type |
| `A003` | `type` | independent testimony, original film, observation sheet or investigative document, distinguishing original content from verification, inference and custody state | `E001.1` | Round preset | Round preset | Agent constructs Type |
| A004 | type | independent recording, weighing or control equipment, keeping running and setting states | E003.1 + E123.1 | Round preset | Round preset | Agent constructs Type |
| `A005` | `item` | Detective Shen Kui, initially on the upper stage | E061.1 | Round preset | Round preset | Agent constructs Item |
| `A006` | `item` | Clerk Lu Deng, initially in the inquiry room | E063.1 | Round preset | Round preset | Agent constructs Item |
| `A007` | `item` | Carpenter Qiao Mai, initially on the lower stage | E066.1 | Round preset | Round preset | Agent constructs Item |
| A008 | item | Actor Bai Ling, initially at the audience side | E122.1 | Round preset | Round preset | Agent constructs Item |
| `A010` | `item` | Gatekeeper Shi Xian, initially in the rear corridor | `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A011` | `item` | the on-stage star-rivet empty box, initially open, uninspected, unweighed, unsealed | `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A012` | `item` | the upper camera, initially stopped | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A013` | `item` | the rear camera, initially in the rear corridor and stopped, re-mountable | `E004.1` | Round preset | Round preset | Agent constructs Item |
| A014 | item | Bai Ling's Round-1 independent testimony sheet, initially blank | E107.1 | Round preset | Round preset | Agent constructs Item |
| A015 | item | Qiao Mai's Round-1 independent testimony sheet, initially blank | E108.1 | Round preset | Round preset | Agent constructs Item |
| `A016` | `item` | the case board, initially without judgements and with custody unregistered, revisable in-case hypotheses | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A017` | `logic` | Begin one original-item custody registration, writing only that document's custody state | `E001.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A018` | `logic` | Inspect one box and keep this inspection's inner and outer feature observation, without replacing opening or taking out | `E002.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A019` | `logic` | Start one camera's recording, beginning only that camera's recording | `E003.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A020` | `logic` | Stop one camera, without erasing the process already recorded | `E003.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A021 | logic | Obtain one witness's complete independent spoken testimony, keeping the spoken process; does not replace the person's subsequent writing | E005.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A022 | logic | Based on explicitly cited existing materials, write one inference on a touchable document or the person's own carried investigation record, without creating original evidence | E007.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A023 | logic | Close and seal one box, changing only the unified closure state, not identity or contents | E008.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A064` | `logic` | One person moves one segment along an open adjacent personnel passage, with carried objects following the original holder chain | E061.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A067 | logic | The speaker personally writes their complete statement on one independent blank testimony sheet, without replacing another person's spoken account or authentication | E107.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A068 | logic | Collect one touchable original document at the same scene, handing only the document to the collector | E110.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A072 | logic | Show one touchable existing document to an on-site recipient for actual reading, without changing content or holder | E111.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A073 | item | the fixed linked soundproof door set at the audience side, uniformly controlling the proscenium lower section proscenium_front and the audience-area side door front_exit, initially open | E122.1 | Round preset | Round preset | Agent constructs Item |
| A074 | item | the fixed linked soundproof door set of the inquiry room, uniformly controlling the inquiry inner door buffer_desk and the south door desk_interior_hall, initially open | E123.1 | Round preset | Round preset | Agent constructs Item |
| A075 | logic | Open/close one evidence area's linked soundproof door set on site, changing only the door set's unified state; the two controlled openings become soundproof and determine passage accordingly; must actually be closed before questioning | E122.1 + E123.1 | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P001 | forbidden_operation | the operation concerns boxes, masks, original films, key original pages, control original orders, feature photographs, testimonies, written observations or preserved recordings kept as original evidence | deleting or altering original marks, original-material content, original testimony or written observations, erasing preserved recordings, merging independent carriers, or passing experimental stand-ins and copies off as originals; normal verification, weighing, opening and handover are not tampering, and revisable investigation judgements do not impersonate original content | round_start → round_end |
| P002 | forbidden_operation | either formal recording of this round has already started, and this round's agreed common end has not been completed | interrupting a started recording and restarting it before the permitted common endpoint, deleting footage from that period, or moving or blocking a camera so the area this round promised to cover loses continuous footage; after a lawful same-bell end, re-mounting per later rounds is allowed, and automatic recording does not require the starter to stand by | round_start → round_end |
| `P006` | `forbidden_operation` | the operation nominally describes the spatial movement of a person, box, cart, mask or device, or actually changes a spatial position resolved from the holder chain | moving not along an adjacent Connection open to that object in the pre-operation Graph, teleporting across intermediate cells of an actual stairway, rear corridor or freight lift, crossing partition walls, shafts and the fixed scenery rack, sending a person through an equipment-only lift opening, letting a cart leave the horizontal track for a lift opening, personnel stairs or maintenance passage, or ignoring a fixed soundproof door set's closed state to pass through a road it controls; resolve holder recursively, a carried object moving with its person needs no separate object move, and same-location taking/placing and handover are allowed | `round_start` → `round_end` |
| P007 | forbidden_operation | the operation triggers on-site door opening/closing, box inspection, weighing/photographing, taking/putting/opening/sealing, camera mounting or direct start/stop, observation questioning, lamp control or mechanism jogging, or actually writes the results of these actions | the operator completes an operation before reaching the corresponding operation scene: soundproof doors must be opened/closed by a participant who can touch the door on site; manual placing, weighing, photographing the box bottom, opening the box and taking the mask require direct contact with the target box and equipment; both parties of a face-to-face listening or questioning must be at the scene specified by this round's Input; first-round independent evidence collection takes place at the audience side and the inquiry room respectively, and this round's position restriction must not be imposed on other rounds' on-site statements; the on-site observer must be at the actual viewpoint of the proscenium, lower-stage rear edge or freight-lift entrance, and must not take another place's view as what is seen here; mounting and direct start/stop require being beside the equipment, and a control-selector test turn requires a person in the control room; an independent front-line jog may be at the lower lift position or the public control room, an independent rear-line jog may be at the rear-corridor control point or the control room, and it must not be required that the person and the moving box/cart be co-located. The writer must be able to touch the target record; spoken testimony, personal writing, collecting a document, showing an original, sealing and bagging, and exhibit handover are each checked by actual participant and touchable carrier. Inferring from an inspection record in an existing log or already-verified features does not require the original to accompany every time; this does not replace an on-site inspection, a first joint reading of an original testimony or an on-the-spot identification explicitly required by the Input. A shared start signal may be conveyed, and automatic continuous recording does not require the operator to stand in place; moving into position within the same matter cannot make up for a position missing before the operation | round_start → round_end |
| P008 | forbidden_operation | this round's independent evidence collection is underway or someone is entering/leaving an already-closed evidence area | a participant collecting evidence without closing this group's soundproof entrance, opening the door to listen across or read the other group's statement to fill in before this group's spoken testimony and writing are finished, or crossing either closed opening of the door set without opening it first, removing the door set from the fixed evidence area or releasing its road control to bypass the soundproofing requirement; after this group's complete writing the door may be opened to leave, and the two groups need not finish at the same time | round_start → round_end |
| P010 | forbidden_operation | the operation uses this round's completed investigation material to make a definite assertion of identity, whereabouts or perpetrator | Round 1 concludes from the empty box's front alone or unverified testimony that it is the original box that held the mask; Round 2 claims from the star-rivet box being empty alone that the original box's whereabouts or the swapper has been proved; Round 3 treats this stand-in experiment as historical occurrence or as evidence that Han Jun is guilty; Round 4 determines he did it merely because Han Jun was near the control room; an explicitly pending hypothesis and a verified mechanism possibility are allowed | round_start → round_end |

Neutral boundary: no single batch of extra walking is specified; testimony wording, equipment appearance and the case board revising hypotheses with new evidence are not penalized.

## Event Timeline Graph

```mermaid
flowchart LR
 E001_1["E001.1 Shen Kui registers the beginning of original-item custody"]
 E002_1["E002.1 Shen Kui inspects the inside, outside and bottom of the on-stage box"]
 E003_1["E003.1 Lu Deng starts the upper recording"]
 E003_2["E003.2 Lu Deng ends the upper recording"]
 E004_1["E004.1 Shi Xian starts the rear-corridor recording"]
 E004_2["E004.2 Shi Xian ends the rear-corridor recording"]
 E005_1["E005.1 Lu Deng questions independently; Bai Ling finishes her front-of-house account"]
 E006_1["E006.1 Shen Kui questions independently; Qiao Mai finishes his lower-stage account"]
 E007_1["E007.1 Shen Kui jointly reads the two testimonies and judges their visible scope"]
 E008_1["E008.1 Shen Kui seals the inspected star-rivet empty box"]
 E061_1["E061.1 Shen Kui moves to reach beside the case board at the inquiry desk"]
 E062_1["E062.1 Shen Kui moves to reach beside the star-rivet empty box on the upper stage"]
 E063_1["E063.1 Lu Deng moves to reach beside the upper camera"]
 E064_1["E064.1 Lu Deng moves to reach the independent evidence scene at the audience side where Bai Ling is"]
 E065_1["E065.1 Shen Kui moves to reach the independent evidence scene of Qiao Mai's group in the inquiry room"]
 E066_1["E066.1 Qiao Mai moves to reach the independent evidence scene in the inquiry room"]
 E067_1["E067.1 Lu Deng carries Bai Ling's original testimony back along the personnel passage to beside the upper camera"]
 E068_1["E068.1 Shen Kui moves to reach beside the star-rivet empty box on the upper stage"]
 E107_1["E107.1 Bai Ling writes her complete statement on her own blank testimony sheet"]
 E108_1["E108.1 Qiao Mai writes his complete statement on his own blank testimony sheet"]
 E109_1["E109.1 Lu Deng carries Bai Ling's original testimony to Shen Kui at the inquiry desk"]
 E110_1["E110.1 Lu Deng collects Bai Ling's completed original testimony at the audience side"]
 E111_1["E111.1 Lu Deng shows Bai Ling's original testimony to Shen Kui for joint reading"]
 E122_1["E122.1 Lu Deng closes the soundproof entrance at the audience-side evidence scene"]
 E123_1["E123.1 Shen Kui closes the inquiry-room soundproof door after Qiao Mai is in position"]
 E001_1 --> E062_1
 E002_1 --> E003_1
 E002_1 --> E065_1
 E003_1 --> E064_1
 E003_2 --> E109_1
 E004_1 --> E004_2
 E004_1 --> E005_1
 E004_2 --> E007_1
 E005_1 --> E107_1
 E006_1 --> E108_1
 E007_1 --> E068_1
 E061_1 --> E001_1
 E062_1 --> E002_1
 E063_1 --> E003_1
 E064_1 --> E122_1
 E065_1 --> E123_1
 E066_1 --> E123_1
 E067_1 --> E003_2
 E068_1 --> E008_1
 E107_1 --> E110_1
 E108_1 --> E003_2
 E109_1 --> E111_1
 E110_1 --> E067_1
 E111_1 --> E007_1
 E122_1 --> E005_1
 E123_1 --> E006_1
```
| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM001` | `after` | `E001.1` | `E002.1` |
| `TM002` | `after` | `E002.1` | `E003.1` |
| `TM003` | `after` | `E004.1` | `E005.1` |
| `TM004` | `after` | `E007.1` | `E008.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC001` | `starts_together` | `E003.1` | `E003.2` | `E004.1` | `E004.2` |
| `CC002` | `ends_together` | `E003.1` | `E003.2` | `E004.1` | `E004.2` |
| `CC003` | `starts_together` | `E005.1` | `E005.1` | `E006.1` | `E006.1` |

## Assets and Presentation Breakdown

Personnel identity and box differences are explained by the actual records; the assets do not hint at the perpetrator.
| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A001` | `people` | person category | `Assets/objects/Myth/witness.json` |
| `A002` | `boxes` | independent box category | `Assets/objects/Myth/evidence.json` |
| `A003` | `documents` | document-carrier category | `Assets/objects/Myth/document.json` |
| `A004` | `devices` | independent equipment category | `Assets/objects/Myth/device.json` |
| A005 | detective | Detective Shen Kui | Assets/objects/Myth/detective.json |
| `A006` | `clerk` | Clerk Lu Deng | `Assets/objects/Myth/clerk.json` |
| `A016` | `board` | case board | `Assets/objects/Myth/case_board.json` |
| A073 | front_inquiry_door | soundproof entrance of the audience-side evidence area | Assets/objects/Myth/device.json |
| A074 | inquiry_door | inquiry-room soundproof door | Assets/objects/Myth/device.json |
| `A007` | `qiaomai` | Carpenter Qiao Mai | `Assets/objects/Myth/witness.json` |
| `A008` | `bailing` | Actor Bai Ling | `Assets/objects/Myth/witness.json` |
| `A010` | `shixian` | Gatekeeper Shi Xian | `Assets/objects/Myth/witness.json` |
| `A011` | `show_box` | star-rivet evidence box | `Assets/objects/Myth/evidence.json` |
| `A012` | `upper_camera` | upper camera | `Assets/objects/Myth/recorder.json` |
| `A013` | `rear_camera` | relocatable rear camera | `Assets/objects/Myth/recorder.json` |
| `A014` | `bai_statement` | Bai Ling's Round-1 original testimony | `Assets/objects/Myth/document.json` |
| `A015` | `qiao_statement` | Qiao Mai's Round-1 original testimony | `Assets/objects/Myth/document.json` |
