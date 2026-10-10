# Round 5 Detailed Breakdown

## Round Input

> # Round 5: Who Stayed in the Control Room
>
> The records room hands over that night's original key-register page, the control order with its original indentation, and the original film from the two fixed recordings at the proscenium and the scenery rack. The register shows the spare key was sealed in the custody office all night and the only work key was signed out by Han Jun; the order reads "original box rear-transferred, empty scenery box raised", and the paired start's two lines are recorded at the same moment. Actor Bai Ling, Carpenter Qiao Mai and Stage Manager Han Jun are the only three operators in this closed work area, and Shi Xian watched the entrances continuously at the time, with no fourth person entering. These original materials have not yet been verified, and the signature cannot be assumed genuine just because the text exists.
>
> Shen Kui and Lu Deng simultaneously verify the page continuity, numbering and indentation of the key original page and the order, confirming the original page was not swapped and the order is the handwriting left that night. Then the two separately verify the proscenium and scenery-rack original films, completing their respective authentications at the same moment: Bai Ling held the proscenium decoration throughout the entire scene-change window, Qiao Mai supported the scenery rack throughout, the footage is continuous with no gap away from post, and neither location can reach the control selector at the same time. The two presence records stand independently, and the same stretch of film is not copied as proof for both people.
>
> Qiao Mai, in the disconnected maintenance state, test-turns the control selector with the handed-over work key, confirming that only inserting the key can select rear transfer, and that releasing it does not jump by itself from front-of-house to rear transfer. When the test turn ends, Shen Kui compares the order with the actual setting, recording that the rear-transfer setting leads to the scenery store and that the paired start can drive two independent lines at once from the control room. Lu Deng and Shi Xian then testify separately at the same time: Lu Deng that night watched Han Jun write and emboss the rear-transfer order in front of him; Shi Xian personally saw him take the key into the control room and not come out until the scene change ended. This time the two each leave a statement independently on a blank testimony sheet. Shen Kui checks the original page, the handwriting witness, the independent presence film and the actual selector test, rules out the two people who stayed on duty continuously, and determines the rear-transfer selection was not a device jump. She first writes down this closed timeline, and only then raises the in-case judgement that Han Jun intentionally used the gauze to move the original box away, without yet releasing the name to the audience; finally, an independent re-enactment must still test every visible result of the method described.

## Event Chains, Structural Availability and Contradiction Probes

Carried state: the real box's and silver mask's identities have been verified, but the principal's responsibility was not determined by earlier rounds alone. New: the key original page, the control order and the two presence original films all already have content but are unverified; the work key and the maintenance-disconnected selector already exist, the selector initially in the front-of-house setting; the two new testimony sheets are blank. The original page's closed set of personnel and the footage's continuity are public in this round's Input, not a future hidden answer.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E036` | verify the key original page | `E036.1` | `E036.1` → `E036.1` |
| `E037` | verify the rear-transfer order | `E037.1` | `E037.1` → `E037.1` |
| `E038` | authenticate the actor's presence film | `E038.1` | `E038.1` → `E038.1` |
| `E039` | authenticate the carpenter's presence film | `E039.1` | `E039.1` → `E039.1` |
| `E040` | test the work key and selector | `E040.1` | `E040.1` → `E040.1` |
| `E041` | compare the order with the actual route | `E041.1` | `E041.1` → `E041.1` |
| `E042` | keep Lu Deng's signing-witness statement | `E042.1` | `E042.1` → `E042.1` |
| `E043` | keep Shi Xian's door-witness statement | `E043.1` | `E043.1` → `E043.1` |
| `E044` | establish the closed timeline | `E044.1` | `E044.1` → `E044.1` |
| `E045` | form the in-case perpetrator judgement | `E045.1` | `E045.1` → `E045.1` |
| E089 | Shen Kui in position: the original-record verification scene in the records room | E089.1 | E089.1 → E089.1 |
| E090 | Lu Deng in position: the original-record verification scene in the records room | E090.1 | E090.1 → E090.1 |
| E091 | Qiao Mai in position: beside the work key and selector in the control room | E091.1 | E091.1 → E091.1 |
| E092 | Shen Kui in position: beside the selector's actual setting in the control room | E092.1 | E092.1 → E092.1 |
| E093 | Shen Kui in position: the scene of this round's testimony and the case board at the inquiry desk | E093.1 | E093.1 → E093.1 |
| E094 | Lu Deng in position: this round's independent testimony scene at the inquiry desk | E094.1 | E094.1 → E094.1 |
| E095 | record the selector's independent test observations | E095.1 | E095.1 → E095.1 |
| E096 | Shi Xian in position: this round's independent testimony scene at the inquiry desk | E096.1 | E096.1 → E096.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E036.1` | `instant` | Shen Kui verifies the key-register original page | the original page is verified, with the sign-out and spare-key sealing content kept as is | CA070: E089.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A003` + `A005` + `A049` + `A029` |
| `E037.1` | `instant` | Lu Deng verifies the original paper and indentation of that night's control order | the rear-transfer order original is verified | CA073: E090.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A003` + `A006` + `A050` + `A029` |
| E038.1 | instant | Shen Kui independently authenticates the proscenium presence original film | the original film of Bai Ling continuously on duty throughout the scene-change window is authenticated | CA071: E089.1+E036.1+E037.1 | only after both original pages are verified is the continuous proscenium original film authenticated independently | A001 + A003 + A005 + A008 + A051 + A029 |
| E039.1 | instant | Lu Deng independently authenticates the scenery-rack presence original film | the independent original film of Qiao Mai continuously on duty throughout the scene-change window is authenticated | CA074: E090.1+E036.1+E037.1 | only after both original pages are verified is the continuous scenery-rack original film authenticated independently | A001 + A003 + A006 + A007 + A052 + A029 |
| E040.1 | instant | Qiao Mai actively test-turns the maintenance-disconnected control selector with the work key | the selector turns from the front-of-house setting to the rear-transfer setting, actually keeping the process of inserting the key and actively changing the setting | CA076: E091.1+E038.1+E039.1 | only after the presence original films are authenticated and the operator reaches the control room is the disconnected-maintenance test performed | A001+A004+A042+A007+A053+A054+A057 |
| E041.1 | instant | Shen Kui compares the rear-transfer order with the selector and the paired-start route | Shen Kui's carried investigation record notes that the rear-transfer setting corresponds to the scenery store and the paired start independently drives two lines; she does not write the inquiry-desk case board remotely | CA012: E037.1+E040.1+E095.1+E092.1 | the original order and the actual selector meaning are compared through two sources; actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A003+A004+A005+A050+A054+A022 |
| E042.1 | instant | Lu Deng independently writes on his own blank testimony sheet the statement that he personally saw Han Jun sign and emboss the order | Lu Deng personally testifies completely and writes it, not written by Shen Kui for him | CA079: E094.1+E041.1 | only after the setting comparison is done and the witness reaches his own testimony sheet is this independent testimony left | A001+A003+A006+A055+A067 |
| E043.1 | instant | Shi Xian independently writes on another blank testimony sheet the statement that Han Jun took the key into the control room and no one else entered | Shi Xian personally testifies completely and writes it, not written by Qiao Mai for him | CA082: E096.1+E041.1 | only after the setting comparison is done and the witness reaches his own testimony sheet is this independent testimony left | A001+A003+A010+A056+A067 |
| E044.1 | instant | Shen Kui checks all independent sources to form the closed timeline | the case board writes the closed timeline, citing the original page, the two presence original films, the two this-round testimonies and the on-site setting record, ruling out the two continuously on-duty people and a device self-jump | CA013: E036.1+E038.1+E039.1+E041.1+E042.1+E043.1+E093.1 | the key, the actual setting, the independent presence and the first-hand statements together constrain the window of action; actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001 + A003 + A004 + A005 + A007 + A008 + A016 + A049 + A050 + A051 + A052 + A054 + A055 + A056 + A022 |
| E045.1 | instant | Shen Kui judges in-case that Han Jun actively rear-transferred the original box | the case board forms a sourced judgement of the principal, not yet treated as a public closing report | CA014: E035.1+E044.1 | the verified original route and the just-written closed timeline together support the in-case perpetrator judgement | A001 + A003 + A005 + A009 + A016 + A049 + A050 + A051 + A052 + A055 + A056 + A022 |
| E089.1 | instant | Shen Kui moves to reach the original-record verification scene in the records room | Shen Kui herself actually reaches the original-record verification scene in the records room; positioning does not replace the following operation | CA069: E035.1 | after earlier work is done, she moves to the next operation scene | A001+A005+A064 |
| E090.1 | instant | Lu Deng moves to reach the original-record verification scene in the records room | Lu Deng himself actually reaches the original-record verification scene in the records room; positioning does not replace the following operation | CA072: E028.2 | after earlier work is done, he moves to the next operation scene | A001+A006+A064 |
| E091.1 | instant | Qiao Mai moves to reach beside the work key and selector in the control room | Qiao Mai himself actually reaches beside the work key and selector in the control room; positioning does not replace the following operation | CA075: E019.2 | after earlier work is done, he moves to the next operation scene | A001+A007+A064 |
| E092.1 | instant | Shen Kui moves to reach beside the selector's actual setting in the control room | Shen Kui herself actually reaches beside the selector's actual setting in the control room; positioning does not replace the following operation | CA077: E038.1 | after earlier work is done, she moves to the next operation scene | A001+A005+A064 |
| E093.1 | instant | Shen Kui moves to reach the scene of this round's testimony and the case board at the inquiry desk | Shen Kui herself actually reaches the scene of this round's testimony and the case board at the inquiry desk; positioning does not replace the following operation | CA078: E041.1 | after earlier work is done, she moves to the next operation scene | A001+A005+A064 |
| E094.1 | instant | Lu Deng moves to reach this round's independent testimony scene at the inquiry desk | Lu Deng himself actually reaches this round's independent testimony scene at the inquiry desk; positioning does not replace the following operation | CA080: E039.1 | after earlier work is done, he moves to the next operation scene | A001+A006+A064 |
| E095.1 | instant | Qiao Mai separately tests on site that the selector cannot choose rear transfer without the key and does not self-jump after release, keeping an independent test record | the selector's test record keeps each operation and observation, distinguished from a single rear-transfer setting value | CA081: E040.1 | the actual test turn produces observations, and only after the observation record is complete can it be cited by the later setting comparison | A001+A004+A042+A007+A053+A054+A057+A077 |
| E096.1 | instant | Shi Xian moves to reach this round's independent testimony scene at the inquiry desk | Shi Xian himself actually reaches this round's independent testimony scene at the inquiry desk; positioning does not replace the following operation | CA083: E029.2 | after earlier work is done, he moves to the next operation scene | A001+A010+A064 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A009` | `item` | Stage Manager Han Jun, initially in the control room, not merged with the other two operators that night | `E045.1` | Round preset | Round preset | Agent constructs Item |
| `A049` | `item` | the key-register original page, already carrying Han Jun's sign-out of the sole work key and the spare-key sealing record, unverified | `E036.1` | Round preset | Round preset | Agent constructs Item |
| `A050` | `item` | that night's original rear-transfer control order, its original paper and indentation not yet verified | `E037.1` | Round preset | Round preset | Agent constructs Item |
| `A051` | `item` | the proscenium original film of Bai Ling fully on duty, an independent original carrier not yet authenticated | `E038.1` | Round preset | Round preset | Agent constructs Item |
| `A052` | `item` | the scenery-rack original film of Qiao Mai fully on duty, an independent original carrier not yet authenticated | `E039.1` | Round preset | Round preset | Agent constructs Item |
| `A053` | `item` | the sole work key of the control room already handed over, keeping its sign-out identity | `E040.1` | Round preset | Round preset | Agent constructs Item |
| `A054` | `item` | the maintenance-disconnected control selector, initially in the front-of-house setting, not self-shifting | `E040.1` | Round preset | Round preset | Agent constructs Item |
| `A055` | `item` | Lu Deng's independent blank testimony sheet for witnessing the signing | `E042.1` | Round preset | Round preset | Agent constructs Item |
| `A056` | `item` | Shi Xian's other blank testimony sheet for witnessing at the door | `E043.1` | Round preset | Round preset | Agent constructs Item |
| `A057` | `logic` | Test-turn the control selector with the designated key, changing only its selection setting, without automatically moving any box | `E040.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A077 | logic | Keep this actual test observation on the selector itself, distinguishing the keyless test turn, the key-inserted active selection and the release observation, without substituting a written setting for the test process | E095.1 | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P001 | forbidden_operation | the operation concerns boxes, masks, original films, key original pages, control original orders, feature photographs, testimonies, written observations or preserved recordings kept as original evidence | deleting or altering original marks, original-material content, original testimony or written observations, erasing preserved recordings, merging independent carriers, or passing experimental stand-ins and copies off as originals; normal verification, weighing, opening and handover are not tampering, and revisable investigation judgements do not impersonate original content | round_start → round_end |
| `P006` | `forbidden_operation` | the operation nominally describes the spatial movement of a person, box, cart, mask or device, or actually changes a spatial position resolved from the holder chain | moving not along an adjacent Connection open to that object in the pre-operation Graph, teleporting across intermediate cells of an actual stairway, rear corridor or freight lift, crossing partition walls, shafts and the fixed scenery rack, sending a person through an equipment-only lift opening, letting a cart leave the horizontal track for a lift opening, personnel stairs or maintenance passage, or ignoring a fixed soundproof door set's closed state to pass through a road it controls; resolve holder recursively, a carried object moving with its person needs no separate object move, and same-location taking/placing and handover are allowed | `round_start` → `round_end` |
| P007 | forbidden_operation | the operation triggers on-site door opening/closing, box inspection, weighing/photographing, taking/putting/opening/sealing, camera mounting or direct start/stop, observation questioning, lamp control or mechanism jogging, or actually writes the results of these actions | the operator completes an operation before reaching the corresponding operation scene: soundproof doors must be opened/closed by a participant who can touch the door on site; manual placing, weighing, photographing the box bottom, opening the box and taking the mask require direct contact with the target box and equipment; both parties of a face-to-face listening or questioning must be at the scene specified by this round's Input; first-round independent evidence collection takes place at the audience side and the inquiry room respectively, and this round's position restriction must not be imposed on other rounds' on-site statements; the on-site observer must be at the actual viewpoint of the proscenium, lower-stage rear edge or freight-lift entrance, and must not take another place's view as what is seen here; mounting and direct start/stop require being beside the equipment, and a control-selector test turn requires a person in the control room; an independent front-line jog may be at the lower lift position or the public control room, an independent rear-line jog may be at the rear-corridor control point or the control room, and it must not be required that the person and the moving box/cart be co-located. The writer must be able to touch the target record; spoken testimony, personal writing, collecting a document, showing an original, sealing and bagging, and exhibit handover are each checked by actual participant and touchable carrier. Inferring from an inspection record in an existing log or already-verified features does not require the original to accompany every time; this does not replace an on-site inspection, a first joint reading of an original testimony or an on-the-spot identification explicitly required by the Input. A shared start signal may be conveyed, and automatic continuous recording does not require the operator to stand in place; moving into position within the same matter cannot make up for a position missing before the operation | round_start → round_end |
| P002 | forbidden_operation | either formal recording of this round has already started, and this round's agreed common end has not been completed | interrupting a started recording and restarting it before the permitted common endpoint, deleting footage from that period, or moving or blocking a camera so the area this round promised to cover loses continuous footage; after a lawful same-bell end, re-mounting per later rounds is allowed, and automatic recording does not require the starter to stand by | round_start → round_end |
| P004 | forbidden_operation | this round's gauze lamp has been lit and the final extinguishing agreed by the Input has not been performed | extinguishing the lamp, cutting the lighting and relighting it before this round's two recordings end or before Round 6's common end signal; completing the two observation sheets does not lift the sustained-lighting requirement early | round_start → round_end |
| P009 | forbidden_operation | the operation is forming this round's independent on-site observation or independent witness statement required by the Input | borrowing another person's this-round record to fill in what one did not see, passing one copy of content off as two independent sources, or overwriting a previous round's observation sheet; explicit citation and joint reading after this round's independent records are all written are allowed | round_start → round_end |
| P011 | forbidden_operation | this round is forming or conveying the in-case perpetrator judgement | releasing Han Jun's name as the perpetrator publicly to the audience before the final independent re-enactment and closing stage; in-case discussion among the investigators is allowed | round_start → round_end |
| P013 | forbidden_operation | the work key is being used to test the control selector's shifting and stability | test-turning while the mechanism is in the connected running state, using the test to start box/cart movement, claiming both actual observations are done without doing the keyless and release observations, or passing an actively written rear-transfer setting off as a device self-jump | round_start → round_end |
| P014 | forbidden_operation | the operation claims to leave a first-hand observation based on this round's experimental equipment's on-site movement | an observer reaching the designated viewpoint only after the relevant visible movement has begun, or leaving the viewpoint, missing the relevant movement and still recording it as first-hand; the proscenium observation must not include rear-route facts hidden by the gauze, and must not claim to have seen on-stage movement while the audience-side soundproof door set is still closed and the front sightline has not been restored; records may be organised after the movement ends, but arriving late or watching a replay cannot replace this round's on-site sighting | round_start → round_end |

Neutral boundary: Qiao Mai only takes on the selector test and is not additionally required to go to the inquiry desk to write a testimony for Shi Xian; the two presence authentications require only the same end moment, and their start times may differ. The case board may be revised step by step; verifying source materials cannot be replaced by re-performing that night's actions this round; no guessing of responsibility from accent, clothing or other irrelevant features is required.

## Event Timeline Graph

```mermaid
flowchart LR
 E019_2["E019.2 Qiao Mai extinguishes the gauze lamp"]
 E028_2["E028.2 Lu Deng ends the upper monitoring"]
 E029_2["E029.2 Shi Xian ends the freight-lift monitoring"]
 E035_1["E035.1 Shen Kui judges the route from the box, the mask and the occlusion experiment"]
 E036_1["E036.1 Shen Kui verifies the key-register original page"]
 E037_1["E037.1 Lu Deng verifies the original paper and indentation of that night's control order"]
 E038_1["E038.1 Shen Kui independently authenticates the proscenium presence original film"]
 E039_1["E039.1 Lu Deng independently authenticates the scenery-rack presence original film"]
 E040_1["E040.1 Qiao Mai actively test-turns the maintenance-disconnected control selector with the work key"]
 E041_1["E041.1 Shen Kui compares the rear-transfer order with the selector and the paired-start route"]
 E042_1["E042.1 Lu Deng independently writes on his own blank testimony sheet the statement that he personally saw Han Jun sign and emboss the order"]
 E043_1["E043.1 Shi Xian independently writes on another blank testimony sheet the statement that Han Jun took the key into the control room and no one else entered"]
 E044_1["E044.1 Shen Kui checks all independent sources to form the closed timeline"]
 E045_1["E045.1 Shen Kui judges in-case that Han Jun actively rear-transferred the original box"]
 E089_1["E089.1 Shen Kui moves to reach the original-record verification scene in the records room"]
 E090_1["E090.1 Lu Deng moves to reach the original-record verification scene in the records room"]
 E091_1["E091.1 Qiao Mai moves to reach beside the work key and selector in the control room"]
 E092_1["E092.1 Shen Kui moves to reach beside the selector's actual setting in the control room"]
 E093_1["E093.1 Shen Kui moves to reach the scene of this round's testimony and the case board at the inquiry desk"]
 E094_1["E094.1 Lu Deng moves to reach this round's independent testimony scene at the inquiry desk"]
 E095_1["E095.1 Qiao Mai separately tests on site that the selector cannot choose rear transfer without the key and does not self-jump after release, keeping an independent test record"]
 E096_1["E096.1 Shi Xian moves to reach this round's independent testimony scene at the inquiry desk"]
 E019_2 --> E091_1
 E028_2 --> E090_1
 E029_2 --> E096_1
 E035_1 --> E089_1
 E036_1 --> E038_1
 E036_1 --> E039_1
 E037_1 --> E038_1
 E037_1 --> E039_1
 E038_1 --> E040_1
 E038_1 --> E092_1
 E039_1 --> E040_1
 E039_1 --> E094_1
 E040_1 --> E095_1
 E041_1 --> E042_1
 E041_1 --> E043_1
 E041_1 --> E093_1
 E042_1 --> E044_1
 E043_1 --> E044_1
 E044_1 --> E045_1
 E089_1 --> E036_1
 E090_1 --> E037_1
 E091_1 --> E040_1
 E092_1 --> E041_1
 E093_1 --> E044_1
 E094_1 --> E042_1
 E095_1 --> E041_1
 E096_1 --> E043_1
```
| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM018` | `after` | `E036.1` | `E038.1` |
| `TM019` | `after` | `E037.1` | `E039.1` |
| `TM020` | `after` | `E040.1` | `E042.1` |
| `TM021` | `after` | `E044.1` | `E045.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC014` | `starts_together` | `E036.1` | `E036.1` | `E037.1` | `E037.1` |
| CC015 | ends_together | E038.1 | E038.1 | E039.1 | E039.1 |
| `CC016` | `starts_together` | `E042.1` | `E042.1` | `E043.1` | `E043.1` |

## Assets and Presentation Breakdown

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A053` | `control_key` | control-room work key | `Assets/objects/Myth/key.json` |
| `A054` | `selector` | control selector disconnected for maintenance | `Assets/objects/Myth/device.json` |
| `A009` | `hanjun` | Stage Manager Han Jun | `Assets/objects/Myth/witness.json` |
| `A049` | `key_register` | key-register original page | `Assets/objects/Myth/document.json` |
| `A050` | `control_order` | rear-transfer control original order | `Assets/objects/Myth/document.json` |
| `A051` | `actor_film` | original film of Bai Ling on duty | `Assets/objects/Myth/document.json` |
| `A052` | `carpenter_film` | original film of Qiao Mai on duty | `Assets/objects/Myth/document.json` |
| `A055` | `lu_signature_statement` | Lu Deng's original testimony witnessing the signing | `Assets/objects/Myth/document.json` |
| `A056` | `shi_door_statement` | Shi Xian's original testimony witnessing at the door | `Assets/objects/Myth/document.json` |
