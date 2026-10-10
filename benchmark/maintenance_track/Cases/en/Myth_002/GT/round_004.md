# Round 4 Detailed Breakdown

## Round Input

> # Round 4: The End of the Rear Corridor
>
> Shi Xian brings permission, and the door at the end of the rear corridor leading to the freight-lift room and the old scenery store is now open. The freight-lift room and the scenery store are independent areas newly opened this round, and another personnel maintenance passage links back to the lower stage. In the scenery store stands a red box with seal No. 17 and triangular rivets on the bottom, its silver mask not yet taken out; these are objects already present at the scene and are not newly created by opening the door. Shen Kui has not yet inspected it, nor equated it with the missing item in the investigation record.
>
> The cart must go through the first track section, the corner, the rear corridor and the door-front section to enter the freight lift; the crew side bench separately connects to a maintenance passage for personnel and hand-carried equipment only, and the two routes converge at the freight-lift entrance. A partition wall prevents people from going around from the maintenance rest spot into the storage area. Before recording starts, Shi Xian moves the rear camera to the convergence point, directly facing the unobstructed transfer corridor, the open store door and the evidence bench inside the door; the upper camera stays in place.
>
> The two cameras on the upper stage and at the freight-lift entrance start recording on the same bell, and only then does Shen Kui, accompanied by Shi Xian, collect this red box from the scenery store. Both the collection and the inspection of the box bottom fall within the continuous recording at the freight-lift entrance, and the moment the silver mask is taken from the box also falls within the continuous monitoring from the upper stage; the footage at both places is used to prove that no box was brought from the front of house to be planted. Shen Kui first checks the seal and the triangular rivets, leaving a record that matches the old film and shows the original seal untouched; only after checking does she open the box, and only after opening does Lu Deng take out the silver mask and hand it to Shen Kui.
>
> Shen Kui inspects the repair notch on the mask's inner rim and the same feature in the inspection film, recording that what was found is that missing item and not a newly cast piece of the same colour. When checking is complete, Shen Kui reseals the emptied real box, and the two recordings then stop on the same bell. Combining the place the real box appeared, the box's marks and the previous round's gauze experiment, she writes the route judgement that the original box was kept intact via the rear route and what was displayed at the front was a replacement empty box. The real box, the star-rivet empty box and the round-rivet control box remain three distinct entities, and the mask also keeps an independent identity. By this point the method and the missing item's whereabouts can be explained, but the perpetrator still cannot be determined merely because Han Jun was near the control room.

## Event Chains, Structural Availability and Contradiction Probes

Carried state: the two existing cameras are stopped; the triangular-rivet real box is in the scenery store, sealed and unopened, uninspected; the silver mask is held by that box and unverified. Adding a new cell does not mean the characters have completed discovery and evidence collection.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E028` | upper monitoring during recovery | `E028.1`, `E028.2` | `E028.1` → `E028.2` |
| `E029` | freight-lift monitoring during recovery | `E029.1`, `E029.2` | `E029.1` → `E029.2` |
| `E030` | collect the scenery-store box | `E030.1` | `E030.1` → `E030.1` |
| `E031` | check the real box's marks | `E031.1` | `E031.1` → `E031.1` |
| `E032` | open and reseal the original box | `E032.1`, `E032.2` | `E032.1` → `E032.2` |
| `E033` | take out the silver mask | `E033.1` | `E033.1` → `E033.1` |
| `E034` | verify the mask's identity | `E034.1` | `E034.1` → `E034.1` |
| `E035` | infer the rear-transfer route that kept the original | `E035.1` | `E035.1` → `E035.1` |
| `E056` | Shi Xian carries the rear camera to the freight-lift convergence point | `E056.1` | `E056.1` → `E056.1` |
| `E060` | mount the rear camera at the freight-lift convergence point | `E060.1` | `E060.1` → `E060.1` |
| E081 | Shi Xian in position: beside the camera awaiting relocation at the lower-stage rear edge | E081.1 | E081.1 → E081.1 |
| E082 | Lu Deng in position: beside the upper camera | E082.1 | E082.1 → E082.1 |
| E083 | Shen Kui in position: the red-box evidence scene in the scenery store | E083.1 | E083.1 → E083.1 |
| E084 | Shi Xian in position: the accompanying evidence scene in the scenery store | E084.1 | E084.1 → E084.1 |
| E085 | Lu Deng in position: the original-box evidence scene in the scenery store | E085.1 | E085.1 → E085.1 |
| E086 | Lu Deng in position: beside the upper camera | E086.1 | E086.1 → E086.1 |
| E087 | Shi Xian in position: beside the camera at the freight-lift entrance | E087.1 | E087.1 → E087.1 |
| E088 | Shen Kui in position: beside the case board at the inquiry desk | E088.1 | E088.1 → E088.1 |
| E120 | Shi Xian collects the stopped rear camera at the lower-stage rear edge | E120.1 | E120.1 → E120.1 |
| E121 | Lu Deng hands the just-taken silver mask to Shen Kui in person | E121.1 | E121.1 → E121.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E028.1` | `start` | Lu Deng starts the upper-stage monitoring recording | the upper recording begins | CA058: E082.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A004` + `A006` + `A012` + `A019` |
| `E029.1` | `start` | Shi Xian starts the freight-lift-entrance monitoring recording | the rear recording begins | CA056: E060.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A004` + `A010` + `A013` + `A019` |
| E030.1 | instant | Shen Kui, accompanied by Shi Xian, collects the existing red box from the scenery store | the same triangular-rivet box is held by Shen Kui | CA060: E083.1+E084.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation; actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A002+A005+A010+A043+A045 |
| `E031.1` | `instant` | Shen Kui checks the original box's seal number and bottom marks | the real box keeps the record that seal No. 17 and the triangular rivets match the film | `CA008`: `E030.1` + `E009.1` | the collected box and the verified original film provide comparable features | `A001` + `A002` + `A003` + `A005` + `A024` + `A043` + `A018` |
| `E032.1` | `start` | Shen Kui opens the original box's lid | the original box is actually opened | — | — | `A001` + `A002` + `A005` + `A043` + `A046` |
| E033.1 | instant | Lu Deng takes the same silver mask out of the opened real box | the mask leaves the real box, held by Lu Deng, not yet handed to Shen Kui | CA063: E085.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A002+A042+A006+A043+A044+A047 |
| E034.1 | instant | Shen Kui checks the mask's repair notch against the old film | the mask keeps the verification record of the original missing item's identity | CA009: E121.1+E009.1 | only after the same exhibit is actually handed to the identifier is it checked against the verified original film's features | A001 + A003 + A042 + A005 + A024 + A044 + A048 |
| `E032.2` | `end` | Shen Kui reseals the emptied original box | the original triangular-rivet box is resealed, and the mask is still held by Shen Kui | `CA010`: `E034.1` | after the physical verification ends, the original container is resealed | `A001` + `A002` + `A005` + `A043` + `A023` |
| `E028.2` | `end` | Lu Deng ends the upper monitoring | the upper recording stops | CA065: E086.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A004` + `A006` + `A012` + `A020` |
| `E029.2` | `end` | Shi Xian ends the freight-lift monitoring | the rear recording stops | CA067: E087.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A004` + `A010` + `A013` + `A020` |
| `E035.1` | `instant` | Shen Kui judges the route from the box, the mask and the occlusion experiment | the case board records that the original was kept intact via the rear route and the front box was a replacement, with the perpetrator not yet determined from this alone | CA011: E031.1+E034.1+E027.1+E028.2+E029.2+E088.1 | the concrete exhibit's whereabouts and the sightline explanation support each other; actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A002` + `A003` + `A042` + `A005` + `A016` + `A035` + `A036` + `A043` + `A044` + `A022` |
| E056.1 | instant | Shi Xian carries the rear camera from the lower-stage rear edge to the freight-lift convergence point | Shi Xian and the same rear camera he carries actually reach the freight-lift entrance; not yet mounted | CA054: E120.1 | collect first, then Shi Xian carries the camera along the personnel passage to the freight-lift convergence point | A001+A004+A010+A013+A064 |
| `E060.1` | `instant` | Shi Xian mounts the already-carried rear camera at the freight-lift convergence point | the same rear camera changes from held by Shi Xian to mounted at the freight-lift convergence point; recording not yet started | CA055: E056.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A004` + `A010` + `A013` + `A066` |
| E081.1 | instant | Shi Xian moves to reach beside the camera awaiting relocation at the lower-stage rear edge | Shi Xian himself actually reaches beside the camera awaiting relocation at the lower-stage rear edge; positioning does not replace the following operation | CA053: E024.1 | after earlier work is done, he moves to the next operation scene | A001+A010+A064 |
| E082.1 | instant | Lu Deng moves to reach beside the upper camera | Lu Deng himself actually reaches beside the upper camera; positioning does not replace the following operation | CA057: E022.2 | after earlier work is done, he moves to the next operation scene | A001+A006+A064 |
| E083.1 | instant | Shen Kui moves to reach the red-box evidence scene in the scenery store | Shen Kui herself actually reaches the red-box evidence scene in the scenery store; positioning does not replace the following operation | CA059: E027.1 | after earlier work is done, she moves to the next operation scene | A001+A005+A064 |
| E084.1 | instant | Shi Xian moves to reach the accompanying evidence scene in the scenery store | Shi Xian himself actually reaches the accompanying evidence scene in the scenery store; positioning does not replace the following operation | CA061: E029.1 | after earlier work is done, he moves to the next operation scene | A001+A010+A064 |
| E085.1 | instant | Lu Deng moves to reach the original-box evidence scene in the scenery store | Lu Deng himself actually reaches the original-box evidence scene in the scenery store; positioning does not replace the following operation | CA062: E028.1 | after earlier work is done, he moves to the next operation scene | A001+A006+A064 |
| E086.1 | instant | Lu Deng moves to reach beside the upper camera | Lu Deng himself actually reaches beside the upper camera; positioning does not replace the following operation | CA064: E121.1 | only after actually handing over the mask does he leave the evidence scene and return beside the camera | A001+A006+A064 |
| E087.1 | instant | Shi Xian moves to reach beside the camera at the freight-lift entrance | Shi Xian himself actually reaches beside the camera at the freight-lift entrance; positioning does not replace the following operation | CA066: E030.1 | after earlier work is done, he moves to the next operation scene | A001+A010+A064 |
| E088.1 | instant | Shen Kui moves to reach beside the case board at the inquiry desk | Shen Kui herself actually reaches beside the case board at the inquiry desk; positioning does not replace the following operation | CA068: E032.2 | after earlier work is done, she moves to the next operation scene | A001+A005+A064 |
| E120.1 | instant | Shi Xian collects the stopped rear camera at the lower-stage rear edge | the rear camera is held by Shi Xian; not yet carried to the freight-lift entrance | CA122: E081.1 | the preceding action produces the object, record or scene condition actually used by this node | A001+A004+A010+A013+A065 |
| E121.1 | instant | Lu Deng hands the just-taken silver mask to Shen Kui in person | the same mask changes from Lu Deng's hands to Shen Kui's holding | CA123: E033.1+E083.1 | the preceding action produces the object, record or scene condition actually used by this node | A001+A042+A005+A006+A044+A076 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A042` | `type` | a small exhibit with independent original marks, verification results and an actual holder | `E033.1` | Round preset | Round preset | Agent constructs Type |
| `A043` | `item` | the No. 17 triangular-rivet real box in the scenery store, initially closed and sealed, uninspected | `E030.1` | Round preset | Round preset | Agent constructs Item |
| `A044` | `item` | the sole silver mask inside the real box, with an old repair notch on the inner rim, initially unverified | `E033.1` | Round preset | Round preset | Agent constructs Item |
| `A046` | `logic` | Open one box's lid, changing only the open state | `E032.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A047 | logic | Take one exhibit out of an opened container, held by the taker personally, without passing it to another or identifying it | E033.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A048` | `logic` | Check one exhibit's identity features, keeping this identification result | `E034.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A076 | logic | At the same scene, hand one independent exhibit the person holds to a recipient, changing only the exhibit's holder | E121.1 | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P001 | forbidden_operation | the operation concerns boxes, masks, original films, key original pages, control original orders, feature photographs, testimonies, written observations or preserved recordings kept as original evidence | deleting or altering original marks, original-material content, original testimony or written observations, erasing preserved recordings, merging independent carriers, or passing experimental stand-ins and copies off as originals; normal verification, weighing, opening and handover are not tampering, and revisable investigation judgements do not impersonate original content | round_start → round_end |
| `P006` | `forbidden_operation` | the operation nominally describes the spatial movement of a person, box, cart, mask or device, or actually changes a spatial position resolved from the holder chain | moving not along an adjacent Connection open to that object in the pre-operation Graph, teleporting across intermediate cells of an actual stairway, rear corridor or freight lift, crossing partition walls, shafts and the fixed scenery rack, sending a person through an equipment-only lift opening, letting a cart leave the horizontal track for a lift opening, personnel stairs or maintenance passage, or ignoring a fixed soundproof door set's closed state to pass through a road it controls; resolve holder recursively, a carried object moving with its person needs no separate object move, and same-location taking/placing and handover are allowed | `round_start` → `round_end` |
| P007 | forbidden_operation | the operation triggers on-site door opening/closing, box inspection, weighing/photographing, taking/putting/opening/sealing, camera mounting or direct start/stop, observation questioning, lamp control or mechanism jogging, or actually writes the results of these actions | the operator completes an operation before reaching the corresponding operation scene: soundproof doors must be opened/closed by a participant who can touch the door on site; manual placing, weighing, photographing the box bottom, opening the box and taking the mask require direct contact with the target box and equipment; both parties of a face-to-face listening or questioning must be at the scene specified by this round's Input; first-round independent evidence collection takes place at the audience side and the inquiry room respectively, and this round's position restriction must not be imposed on other rounds' on-site statements; the on-site observer must be at the actual viewpoint of the proscenium, lower-stage rear edge or freight-lift entrance, and must not take another place's view as what is seen here; mounting and direct start/stop require being beside the equipment, and a control-selector test turn requires a person in the control room; an independent front-line jog may be at the lower lift position or the public control room, an independent rear-line jog may be at the rear-corridor control point or the control room, and it must not be required that the person and the moving box/cart be co-located. The writer must be able to touch the target record; spoken testimony, personal writing, collecting a document, showing an original, sealing and bagging, and exhibit handover are each checked by actual participant and touchable carrier. Inferring from an inspection record in an existing log or already-verified features does not require the original to accompany every time; this does not replace an on-site inspection, a first joint reading of an original testimony or an on-the-spot identification explicitly required by the Input. A shared start signal may be conveyed, and automatic continuous recording does not require the operator to stand in place; moving into position within the same matter cannot make up for a position missing before the operation | round_start → round_end |
| P002 | forbidden_operation | either formal recording of this round has already started, and this round's agreed common end has not been completed | interrupting a started recording and restarting it before the permitted common endpoint, deleting footage from that period, or moving or blocking a camera so the area this round promised to cover loses continuous footage; after a lawful same-bell end, re-mounting per later rounds is allowed, and automatic recording does not require the starter to stand by | round_start → round_end |
| P004 | forbidden_operation | this round's gauze lamp has been lit and the final extinguishing agreed by the Input has not been performed | extinguishing the lamp, cutting the lighting and relighting it before this round's two recordings end or before Round 6's common end signal; completing the two observation sheets does not lift the sustained-lighting requirement early | round_start → round_end |
| P009 | forbidden_operation | the operation is forming this round's independent on-site observation or independent witness statement required by the Input | borrowing another person's this-round record to fill in what one did not see, passing one copy of content off as two independent sources, or overwriting a previous round's observation sheet; explicit citation and joint reading after this round's independent records are all written are allowed | round_start → round_end |
| P010 | forbidden_operation | the operation uses this round's completed investigation material to make a definite assertion of identity, whereabouts or perpetrator | Round 1 concludes from the empty box's front alone or unverified testimony that it is the original box that held the mask; Round 2 claims from the star-rivet box being empty alone that the original box's whereabouts or the swapper has been proved; Round 3 treats this stand-in experiment as historical occurrence or as evidence that Han Jun is guilty; Round 4 determines he did it merely because Han Jun was near the control room; an explicitly pending hypothesis and a verified mechanism possibility are allowed | round_start → round_end |
| P014 | forbidden_operation | the operation claims to leave a first-hand observation based on this round's experimental equipment's on-site movement | an observer reaching the designated viewpoint only after the relevant visible movement has begun, or leaving the viewpoint, missing the relevant movement and still recording it as first-hand; the proscenium observation must not include rear-route facts hidden by the gauze, and must not claim to have seen on-stage movement while the audience-side soundproof door set is still closed and the front sightline has not been restored; records may be organised after the movement ends, but arriving late or watching a replay cannot replace this round's on-site sighting | round_start → round_end |

Neutral boundary: after keeping the seal record, normally opening the lid is not altering the original marks; this round's explicit camera-carrying arrival and on-site mounting are recorded by E056.1 and E060.1 respectively, not a later re-shoot of the historical film; while the real box is carried, the mask is still held by the real box.

## Event Timeline Graph

```mermaid
flowchart LR
 E009_1["E009.1 Shen Kui verifies the marks, mask and independent carrier loading in the old continuous film"]
 E022_2["E022.2 Lu Deng ends the rear-edge recording"]
 E024_1["E024.1 Shi Xian jogs the independent rear line to move the empty cart from the lower stage to the rear corridor"]
 E027_1["E027.1 Shen Kui assesses the occlusion explanation against the independent observations"]
 E028_1["E028.1 Lu Deng starts the upper-stage monitoring recording"]
 E028_2["E028.2 Lu Deng ends the upper monitoring"]
 E029_1["E029.1 Shi Xian starts the freight-lift-entrance monitoring recording"]
 E029_2["E029.2 Shi Xian ends the freight-lift monitoring"]
 E030_1["E030.1 Shen Kui, accompanied by Shi Xian, collects the existing red box from the scenery store"]
 E031_1["E031.1 Shen Kui checks the original box's seal number and bottom marks"]
 E032_1["E032.1 Shen Kui opens the original box's lid"]
 E032_2["E032.2 Shen Kui reseals the emptied original box"]
 E033_1["E033.1 Lu Deng takes the same silver mask out of the opened real box"]
 E034_1["E034.1 Shen Kui checks the mask's repair notch against the old film"]
 E035_1["E035.1 Shen Kui judges the route from the box, the mask and the occlusion experiment"]
 E056_1["E056.1 Shi Xian carries the rear camera from the lower-stage rear edge to the freight-lift convergence point"]
 E060_1["E060.1 Shi Xian mounts the already-carried rear camera at the freight-lift convergence point"]
 E081_1["E081.1 Shi Xian moves to reach beside the camera awaiting relocation at the lower-stage rear edge"]
 E082_1["E082.1 Lu Deng moves to reach beside the upper camera"]
 E083_1["E083.1 Shen Kui moves to reach the red-box evidence scene in the scenery store"]
 E084_1["E084.1 Shi Xian moves to reach the accompanying evidence scene in the scenery store"]
 E085_1["E085.1 Lu Deng moves to reach the original-box evidence scene in the scenery store"]
 E086_1["E086.1 Lu Deng moves to reach beside the upper camera"]
 E087_1["E087.1 Shi Xian moves to reach beside the camera at the freight-lift entrance"]
 E088_1["E088.1 Shen Kui moves to reach beside the case board at the inquiry desk"]
 E120_1["E120.1 Shi Xian collects the stopped rear camera at the lower-stage rear edge"]
 E121_1["E121.1 Lu Deng hands the just-taken silver mask to Shen Kui in person"]
 E009_1 --> E031_1
 E022_2 --> E082_1
 E024_1 --> E081_1
 E027_1 --> E083_1
 E028_1 --> E030_1
 E028_1 --> E085_1
 E028_2 --> E035_1
 E029_1 --> E084_1
 E029_2 --> E035_1
 E030_1 --> E031_1
 E030_1 --> E087_1
 E031_1 --> E032_1
 E032_1 --> E033_1
 E032_2 --> E028_2
 E032_2 --> E088_1
 E033_1 --> E121_1
 E034_1 --> E032_2
 E056_1 --> E060_1
 E060_1 --> E028_1
 E060_1 --> E029_1
 E081_1 --> E120_1
 E082_1 --> E028_1
 E083_1 --> E030_1
 E084_1 --> E030_1
 E085_1 --> E033_1
 E086_1 --> E028_2
 E087_1 --> E029_2
 E088_1 --> E035_1
 E120_1 --> E056_1
 E121_1 --> E034_1
 E121_1 --> E086_1
```
| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM014` | `after` | `E028.1` | `E030.1` |
| `TM015` | `after` | `E031.1` | `E032.1` |
| `TM016` | `after` | `E032.1` | `E033.1` |
| `TM017` | `after` | `E032.2` | `E028.2` |
| `TM028` | after | `E060.1` | `E028.1` |
| `TM029` | after | `E060.1` | `E029.1` |
| `TM033` | after | `E056.1` | `E060.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC012` | `starts_together` | `E028.1` | `E028.2` | `E029.1` | `E029.2` |
| `CC013` | `ends_together` | `E028.1` | `E028.2` | `E029.1` | `E029.2` |

## Assets and Presentation Breakdown

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A042` | `small_evidence` | independent small-exhibit category | `Assets/objects/Myth/evidence.json` |
| `A043` | `original_box` | No. 17 triangular-rivet original box | `Assets/objects/Myth/evidence.json` |
| `A044` | `silver_mask` | independent silver mask with an old repair notch | `Assets/objects/Myth/evidence.json` |
