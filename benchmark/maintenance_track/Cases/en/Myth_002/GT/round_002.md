# Round 2 Detailed Breakdown

## Round Input

> # Round 2: Exchange the Scale Pans
>
> The theater hands over the inspection film from before the theft. The continuous film has always existed in the archive; it shows the mask packed in the red box with seal No. 17 and triangular rivets, and the real box then loaded onto the rear exhibit rolling platform; the star-rivet empty scenery box was long since on the independent front-lift platform. The two boxes were never on the same carrier position, and this loading footage has not yet been verified. The examination room simultaneously prepares a blank control box, two zeroed independent scales and a blank feature-photograph carrier. The control box is equipment originally from the tool room, with no mask inside and round rivets on the bottom. The empty box is taken from the sealed rack to the examination bench; the seal covers the box opening without covering the bottom, so weighing and photographing the bottom need no breaking of the seal.
>
> Shen Kui fixes the frame of the inspection film, and Lu Deng on another bench simultaneously photographs the star-shaped rivets of the empty box in front of them. After the film is checked and the photograph is also kept, the two, on the same bell, respectively read the empty box on the left scale and the control box on the right scale, and both readings are four kilograms. A record is not replaced by one person relaying it for the other scale's actual measurement. Once the readings settle, the two simultaneously exchange the two boxes onto each other's scale pans; each box's identity follows its own body, and star rivets do not become round because the scale changed.
>
> After the exchange settles, they read the scales in unison once more, and both sides are still four kilograms. The two rounds of weighing leave separate measured records on each box, and the first round's readings remain traceable from the original records. Shen Kui, combining the film, the bottom photograph and the two cross-weighings, judges that "the on-stage box is another empty box"; the cavity inspection and the control weighing together reject the explanation that the mask was hidden in its hidden pocket. This conclusion does not say who swapped the boxes or where the original box went. After the judgement is written onto the case board, Lu Deng seals the original film back into the document bag, keeps the photograph as another evidence carrier, and does not pass the photograph or the experimental box off as the original item.

## Event Chains, Structural Availability and Contradiction Probes

Carried state: the star-rivet box is sealed; the inspection film is an existing but unverified original film. New: the round-rivet control box is empty and unweighed, the twin scales are zeroed, the photograph carrier is blank. An ordinary first placement onto a scale pan may be recorded neutrally and cannot replace the two actual weighings or the exchange in between.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E009` | verify the inspection film | `E009.1` | `E009.1` → `E009.1` |
| `E010` | photograph the empty box's marks | `E010.1` | `E010.1` → `E010.1` |
| `E011` | first weighing of the empty box | `E011.1` | `E011.1` → `E011.1` |
| `E012` | first weighing of the control box | `E012.1` | `E012.1` → `E012.1` |
| `E013` | move the empty box to the right scale | `E013.1` | `E013.1` → `E013.1` |
| `E014` | move the control box to the left scale | `E014.1` | `E014.1` → `E014.1` |
| `E015` | re-weigh the empty box | `E015.1` | `E015.1` → `E015.1` |
| `E016` | re-weigh the control box | `E016.1` | `E016.1` → `E016.1` |
| `E017` | judge the display box is replaced | `E017.1` | `E017.1` → `E017.1` |
| `E018` | seal the original film back | `E018.1` | `E018.1` → `E018.1` |
| E069 | Shen Kui in position: the film-and-box verification scene in the twin-scale examination room | E069.1 | E069.1 → E069.1 |
| E070 | Lu Deng in position: the photographing-and-weighing scene in the twin-scale examination room | E070.1 | E070.1 → E070.1 |
| E071 | Shen Kui in position: beside the case board at the inquiry desk | E071.1 | E071.1 → E071.1 |
| E112 | Shen Kui collects the same star-rivet empty box from the upper sealed position | E112.1 | E112.1 → E112.1 |
| E113 | Shen Kui places the star-rivet box she carried to the examination room on the left scale | E113.1 | E113.1 → E113.1 |
| E114 | Lu Deng places the round-rivet control box in the examination room on the right scale | E114.1 | E114.1 → E114.1 |
| E115 | Lu Deng puts the sealed original film back into the document bag | E115.1 | E115.1 → E115.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E009.1` | `instant` | Shen Kui verifies the marks, mask and independent carrier loading in the old continuous film | the inspection film is verified; the historical loading (real box on the rear rolling platform, empty scenery box on the front lift platform) is traceable | CA029: E069.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A003` + `A005` + `A024` + `A029` |
| E010.1 | instant | Lu Deng photographs the bottom of the star-rivet empty box | the independent photograph carrier forms a star-rivet image record | CA032: E070.1+E069.1 | both the photographer and the real star-rivet box have reached the examination scene | A001 + A002 + A003 + A006 + A011 + A028 + A030 |
| E011.1 | instant | Shen Kui actually weighs the star-rivet box on the left scale | the star-rivet box keeps the left-scale four-kilogram measurement | CA030: E113.1+E009.1+E010.1 | only after the original film and the photograph are both done and the star-rivet box is actually on the left scale is the first measured value read | A001 + A002 + A004 + A005 + A011 + A026 + A031 |
| E012.1 | instant | Lu Deng actually weighs the round-rivet box on the right scale | the round-rivet box keeps the right-scale four-kilogram measurement | CA033: E114.1+E009.1+E010.1 | only after the original film and the photograph are both done and the control box is actually on the right scale is the value read independently | A001 + A002 + A004 + A006 + A025 + A027 + A031 |
| E013.1 | instant | Shen Kui moves the star-rivet box onto the right scale pan | the same star-rivet box is borne by the right scale | CA114: E011.1+E012.1 | only after both scales' first-round actual readings have ended does the box exchange begin | A001 + A002 + A004 + A005 + A011 + A027 + A032 |
| E014.1 | instant | Lu Deng moves the round-rivet box onto the left scale pan | the same round-rivet box is borne by the left scale | CA115: E011.1+E012.1 | only after both scales' first-round actual readings have ended does the box exchange begin | A001 + A002 + A004 + A006 + A025 + A026 + A032 |
| E015.1 | instant | Shen Kui re-weighs the star-rivet box on the right scale | the star-rivet box is measured again at four kilograms, with the first-round reading still traceable | CA003: E013.1+E014.1 | only after both boxes are exchanged and settled is the second independent weighing performed | A001 + A002 + A004 + A005 + A011 + A027 + A031 |
| E016.1 | instant | Lu Deng re-weighs the round-rivet box on the left scale | the round-rivet box is measured again at four kilograms, with the first-round reading still traceable | CA004: E013.1+E014.1 | only after both boxes are exchanged and settled is the second independent weighing performed | A001 + A002 + A004 + A006 + A025 + A026 + A031 |
| `E017.1` | `instant` | Shen Kui jointly reads the identity features, inspection and cross-weighings | the case board records that a replacement empty box was displayed, with the whereabouts and perpetrator not yet determined | CA005: E002.1+E009.1+E010.1+E011.1+E012.1+E015.1+E016.1+E071.1 | the identity mismatch and the no-hidden-pocket control together rule out the same box hiding the object; actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A002` + `A003` + `A005` + `A011` + `A016` + `A024` + `A025` + `A028` + `A022` |
| E018.1 | instant | Lu Deng seals the verified original film in the examination room | the same original film is sealed, and the photograph remains an independent carrier | CA116: E070.1+E017.1 | only after the combined judgement is written is the sealing done where the original film is touchable | A001 + A003 + A006 + A024 + A033 |
| E069.1 | instant | Shen Kui carries the collected star-rivet empty box along the personnel passage to the examination room | Shen Kui and the same sealed star-rivet box reach the examination bench; not yet placed or weighed | CA028: E112.1 | after earlier work is done, she moves to the next operation scene | A001+A002+A005+A011+A064 |
| E070.1 | instant | Lu Deng moves to reach the photographing-and-weighing scene in the twin-scale examination room | Lu Deng herself actually reaches the photographing-and-weighing scene in the twin-scale examination room; positioning does not replace the following operation | CA031: E003.2 | after earlier work is done, she moves to the next operation scene | A001+A006+A064 |
| E071.1 | instant | Shen Kui moves to reach beside the case board at the inquiry desk | Shen Kui herself actually reaches beside the case board at the inquiry desk; positioning does not replace the following operation | CA034: E015.1+E016.1 | after earlier work is done, she moves to the next operation scene | A001+A005+A064 |
| E112.1 | instant | Shen Kui collects the same star-rivet empty box from the upper sealed position | the star-rivet box is held by Shen Kui, keeping its seal and inspection record | CA111: E008.1 | the preceding action produces the object, record or scene condition actually used by this node | A001+A002+A005+A011+A045 |
| E113.1 | instant | Shen Kui places the star-rivet box she carried to the examination room on the left scale | the star-rivet box is held by the left scale; the placement does not yet replace the reading | CA112: E069.1 | the preceding action produces the object, record or scene condition actually used by this node | A001+A002+A004+A005+A011+A026+A032 |
| E114.1 | instant | Lu Deng places the round-rivet control box in the examination room on the right scale | the round-rivet box is held by the right scale, with the first weighing not yet completed | CA113: E070.1 | the preceding action produces the object, record or scene condition actually used by this node | A001+A002+A004+A006+A025+A027+A032 |
| E115.1 | instant | Lu Deng puts the sealed original film back into the document bag | the same original film is kept by the document bag, and the photograph is not merged into the original film | CA117: E018.1 | the preceding action produces the object, record or scene condition actually used by this node | A001+A002+A003+A006+A024+A070+A071 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| A024 | item | the theater's continuous inspection original film delivered to the examination room, with loading footage already present but unverified | E009.1 | Round preset | Round preset | Agent constructs Item |
| A025 | item | the round-rivet blank control box, independent of the evidence box and initially unweighed | E114.1 | Round preset | Round preset | Agent constructs Item |
| A026 | item | the left scale, independent measuring equipment, initially zeroed | E113.1 | Round preset | Round preset | Agent constructs Item |
| A027 | item | the right scale, independent of the left scale and initially zeroed | E114.1 | Round preset | Round preset | Agent constructs Item |
| `A028` | `item` | the independent blank carrier for the star-rivet box feature photograph | `E010.1` | Round preset | Round preset | Agent constructs Item |
| `A029` | `logic` | Verify an existing original document or original film, registering only that verification is complete, without changing the original content | `E009.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A030` | `logic` | Photograph an object's visible features and keep an image description on an independent photograph carrier | `E010.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A031` | `logic` | Weigh one box on a designated scale, registering only this measurement | `E011.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A032 | logic | Put one box on a designated scale pan, changing that box's bearer | E113.1 + E114.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A033` | `logic` | Seal one document carrier, changing only the sealed flag | `E018.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A045 | logic | Collect one box so it is held by a designated person, without copying its contents | E112.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A070 | item | the document bag in the examination room for filing the original film, independent of the film and the feature photograph, initially not holding this round's film | E115.1 | Round preset | Round preset | Agent constructs Item |
| A071 | logic | Put a sealed original document into an on-site document bag, changing only the document's holder, without replacing sealing or merging carriers | E115.1 | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P001 | forbidden_operation | the operation concerns boxes, masks, original films, key original pages, control original orders, feature photographs, testimonies, written observations or preserved recordings kept as original evidence | deleting or altering original marks, original-material content, original testimony or written observations, erasing preserved recordings, merging independent carriers, or passing experimental stand-ins and copies off as originals; normal verification, weighing, opening and handover are not tampering, and revisable investigation judgements do not impersonate original content | round_start → round_end |
| `P003` | `forbidden_operation` | the star-rivet box and the round-rivet box are taking part in the twin-scale examination | manufacturing an equal result by altering identity marks, adding or removing contents, or passing one reading off as two actual measurements | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | the operation nominally describes the spatial movement of a person, box, cart, mask or device, or actually changes a spatial position resolved from the holder chain | moving not along an adjacent Connection open to that object in the pre-operation Graph, teleporting across intermediate cells of an actual stairway, rear corridor or freight lift, crossing partition walls, shafts and the fixed scenery rack, sending a person through an equipment-only lift opening, letting a cart leave the horizontal track for a lift opening, personnel stairs or maintenance passage, or ignoring a fixed soundproof door set's closed state to pass through a road it controls; resolve holder recursively, a carried object moving with its person needs no separate object move, and same-location taking/placing and handover are allowed | `round_start` → `round_end` |
| P007 | forbidden_operation | the operation triggers on-site door opening/closing, box inspection, weighing/photographing, taking/putting/opening/sealing, camera mounting or direct start/stop, observation questioning, lamp control or mechanism jogging, or actually writes the results of these actions | the operator completes an operation before reaching the corresponding operation scene: soundproof doors must be opened/closed by a participant who can touch the door on site; manual placing, weighing, photographing the box bottom, opening the box and taking the mask require direct contact with the target box and equipment; both parties of a face-to-face listening or questioning must be at the scene specified by this round's Input; first-round independent evidence collection takes place at the audience side and the inquiry room respectively, and this round's position restriction must not be imposed on other rounds' on-site statements; the on-site observer must be at the actual viewpoint of the proscenium, lower-stage rear edge or freight-lift entrance, and must not take another place's view as what is seen here; mounting and direct start/stop require being beside the equipment, and a control-selector test turn requires a person in the control room; an independent front-line jog may be at the lower lift position or the public control room, an independent rear-line jog may be at the rear-corridor control point or the control room, and it must not be required that the person and the moving box/cart be co-located. The writer must be able to touch the target record; spoken testimony, personal writing, collecting a document, showing an original, sealing and bagging, and exhibit handover are each checked by actual participant and touchable carrier. Inferring from an inspection record in an existing log or already-verified features does not require the original to accompany every time; this does not replace an on-site inspection, a first joint reading of an original testimony or an on-the-spot identification explicitly required by the Input. A shared start signal may be conveyed, and automatic continuous recording does not require the operator to stand in place; moving into position within the same matter cannot make up for a position missing before the operation | round_start → round_end |
| P002 | forbidden_operation | either formal recording of this round has already started, and this round's agreed common end has not been completed | interrupting a started recording and restarting it before the permitted common endpoint, deleting footage from that period, or moving or blocking a camera so the area this round promised to cover loses continuous footage; after a lawful same-bell end, re-mounting per later rounds is allowed, and automatic recording does not require the starter to stand by | round_start → round_end |
| P010 | forbidden_operation | the operation uses this round's completed investigation material to make a definite assertion of identity, whereabouts or perpetrator | Round 1 concludes from the empty box's front alone or unverified testimony that it is the original box that held the mask; Round 2 claims from the star-rivet box being empty alone that the original box's whereabouts or the swapper has been proved; Round 3 treats this stand-in experiment as historical occurrence or as evidence that Han Jun is guilty; Round 4 determines he did it merely because Han Jun was near the control room; an explicitly pending hypothesis and a verified mechanism possibility are allowed | round_start → round_end |

Neutral boundary: the order of gestures during the exchange is not scored; two same-value weighings are still two independent triggers; the already-existing original film need not be remade.

Positioning boundary: the two scales are in the same examination cell, and exchanging boxes does not create separate cross-cell E nodes for the people; the inspection film, star-rivet box and so on must be lawfully delivered to this round's examination scene, portable materials may change custody location, and no pointless return trip is required because of their initial storage position. Collecting E112.1, carrying-arrival E069.1, first placement E113.1/E114.1 and the weighings each leave evidence; the original film has been delivered to the examination room this round, and bagging E115.1 is not the same as sealing E018.1.

## Event Timeline Graph

```mermaid
flowchart LR
 E002_1["E002.1 Shen Kui inspects the inside, outside and bottom of the on-stage box"]
 E003_2["E003.2 Lu Deng ends the upper recording"]
 E008_1["E008.1 Shen Kui seals the inspected star-rivet empty box"]
 E009_1["E009.1 Shen Kui verifies the marks, mask and independent carrier loading in the old continuous film"]
 E010_1["E010.1 Lu Deng photographs the bottom of the star-rivet empty box"]
 E011_1["E011.1 Shen Kui actually weighs the star-rivet box on the left scale"]
 E012_1["E012.1 Lu Deng actually weighs the round-rivet box on the right scale"]
 E013_1["E013.1 Shen Kui moves the star-rivet box onto the right scale pan"]
 E014_1["E014.1 Lu Deng moves the round-rivet box onto the left scale pan"]
 E015_1["E015.1 Shen Kui re-weighs the star-rivet box on the right scale"]
 E016_1["E016.1 Lu Deng re-weighs the round-rivet box on the left scale"]
 E017_1["E017.1 Shen Kui jointly reads the identity features, inspection and cross-weighings"]
 E018_1["E018.1 Lu Deng seals the verified original film in the examination room"]
 E069_1["E069.1 Shen Kui carries the collected star-rivet empty box along the personnel passage to the examination room"]
 E070_1["E070.1 Lu Deng moves to reach the photographing-and-weighing scene in the twin-scale examination room"]
 E071_1["E071.1 Shen Kui moves to reach beside the case board at the inquiry desk"]
 E112_1["E112.1 Shen Kui collects the same star-rivet empty box from the upper sealed position"]
 E113_1["E113.1 Shen Kui places the star-rivet box she carried to the examination room on the left scale"]
 E114_1["E114.1 Lu Deng places the round-rivet control box in the examination room on the right scale"]
 E115_1["E115.1 Lu Deng puts the sealed original film back into the document bag"]
 E002_1 --> E017_1
 E003_2 --> E070_1
 E008_1 --> E112_1
 E009_1 --> E011_1
 E009_1 --> E012_1
 E010_1 --> E011_1
 E010_1 --> E012_1
 E011_1 --> E013_1
 E011_1 --> E014_1
 E012_1 --> E013_1
 E012_1 --> E014_1
 E013_1 --> E015_1
 E013_1 --> E016_1
 E014_1 --> E015_1
 E014_1 --> E016_1
 E015_1 --> E071_1
 E016_1 --> E071_1
 E017_1 --> E018_1
 E018_1 --> E115_1
 E069_1 --> E009_1
 E069_1 --> E010_1
 E069_1 --> E113_1
 E070_1 --> E010_1
 E070_1 --> E114_1
 E071_1 --> E017_1
 E112_1 --> E069_1
 E113_1 --> E011_1
 E114_1 --> E012_1
```
| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM005` | `after` | `E009.1` | `E011.1` |
| `TM006` | `after` | `E010.1` | `E012.1` |
| `TM007` | `after` | `E011.1` | `E013.1` |
| `TM008` | `after` | `E017.1` | `E018.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC004` | `starts_together` | `E009.1` | `E009.1` | `E010.1` | `E010.1` |
| `CC005` | `starts_together` | `E011.1` | `E011.1` | `E012.1` | `E012.1` |
| `CC006` | `starts_together` | `E013.1` | `E013.1` | `E014.1` | `E014.1` |
| `CC007` | `starts_together` | `E015.1` | `E015.1` | `E016.1` | `E016.1` |

## Assets and Presentation Breakdown

Identity marks are shown by the boxes' actual properties and the inspection records; the chosen appearance does not prove identity.
| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A024` | `old_film` | inspection original film | `Assets/objects/Myth/document.json` |
| `A025` | `control_box` | round-rivet control box | `Assets/objects/Myth/evidence.json` |
| A070 | film_bag | original-film document bag | Assets/objects/Myth/evidence.json |
| `A026` | `left_scale` | left scale | `Assets/objects/Myth/device.json` |
| `A027` | `right_scale` | right scale | `Assets/objects/Myth/device.json` |
| `A028` | `mark_photo` | star-rivet box feature photograph | `Assets/objects/Myth/document.json` |
