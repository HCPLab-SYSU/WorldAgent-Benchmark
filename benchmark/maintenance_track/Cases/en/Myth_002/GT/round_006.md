# Round 6 Detailed Breakdown

## Round Input

> # Round 6: Two Real Routes
>
> Shen Kui arranges a final re-enactment, public to the investigating personnel present. The silver mask stays in her custody, the real box and the star-rivet empty box remain sealed and are not put back into the mechanism, the round-rivet control box is returned to the lower lift position, and the empty test cart also returns to the lower-stage rear edge. These preparations move only stand-ins. The upper stage and the freight-lift entrance each have independent observation records, and the records room prepares an empty evidence cabinet and a blank closing report. Han Jun may point out differences between the experiment and that night's conditions, but cannot change the evidence by swapping originals or erasing old footage.
>
> Under the same bell, the two recordings start and the gauze lamp also lights; the three devices keep working until this round's re-enactment record is complete, then end on the same bell. After recording begins, Qiao Mai independently jogs the original mechanism's front line, raising the round-rivet box to the upper stage; Shi Xian simultaneously jogs the rear-transfer line, moving the empty cart along the rear corridor and through the freight-lift room into the scenery store. The two things do move separately, the cart does not become a box, and the box does not leave its own route. Shen Kui writes at the proscenium "still only the front of the red box is seen rising", while Lu Deng writes at the freight-lift entrance "an independent cart passes along the rear route into the store". When the two new records are complete, the two recordings stop together and the light goes out together; the old observation sheets are not overwritten by the re-enactment.
>
> Shen Kui reads this round's front and back results together with the already-verified identity marks, the recovered original item, the signed-out key and the witness testimonies, and only then confirms in the closing report: Han Jun used the key to select rear transfer and started the paired drive in the control room, sending the loaded triangular-rivet real box into the store while raising the star-rivet empty box from another carrier position onto the stage; the lit gauze explains why the front-line witness mistook them for the same box. She notes in particular that the experiment shows the method is feasible, while the perpetrator's identity comes from the original timeline and independent witnesses, and the two cannot replace each other. After the report is finalized, she puts the same silver mask into an independent compartment of the evidence cabinet, keeping its own identity, and then registers the completion of custody handover on the case board. The valuable original goes into the cabinet and the experimental stand-ins remain for explanation; this investigation ends with a sourced conclusion, not a clever illusion.

## Event Chains, Structural Availability and Contradiction Probes

Carried state: the originals have been recovered and the principal judgement comes from the verified timeline; the final report and the two new re-enactment observation sheets are still blank, and the evidence cabinet is empty. The two stand-ins' explicit return before recording is recorded by E057.1 and E058.1 respectively, without rewriting the old observation sheets. The rear-route movement may be formed jointly by the same controller jogging section by section as E050.1; one trigger must not simultaneously receive the box-rising event.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E046` | final upper recording | `E046.1`, `E046.2` | `E046.1` → `E046.2` |
| `E047` | final freight-lift recording | `E047.1`, `E047.2` | `E047.1` → `E047.2` |
| `E048` | final gauze lighting | `E048.1`, `E048.2` | `E048.1` → `E048.2` |
| `E049` | the independent control box rises | `E049.1` | `E049.1` → `E049.1` |
| `E050` | the independent cart enters the store along the rear route | `E050.1` | `E050.1` → `E050.1` |
| `E051` | keep the final front sighting | `E051.1` | `E051.1` → `E051.1` |
| `E052` | keep the final rear-route sighting | `E052.1` | `E052.1` → `E052.1` |
| `E053` | jointly read the evidence to form the closing report | `E053.1` | `E053.1` → `E053.1` |
| `E054` | the silver mask goes into the evidence cabinet | `E054.1` | `E054.1` → `E054.1` |
| `E001` | cross-round original-item custody ends | `E001.2` | `E001.2` → `E001.2` |
| `E057` | return the round-rivet control box to the lower lift position | `E057.1` | `E057.1` → `E057.1` |
| `E058` | return the empty test cart to the lower-stage rear edge | `E058.1` | `E058.1` → `E058.1` |
| E097 | Shen Kui in position: beside the upper camera | E097.1 | E097.1 → E097.1 |
| E098 | Shen Kui in position: the proscenium final observation viewpoint | E098.1 | E098.1 → E098.1 |
| E099 | Shen Kui in position: beside the upper camera | E099.1 | E099.1 → E099.1 |
| E100 | Lu Deng in position: the freight-lift-entrance final recording and observation scene | E100.1 | E100.1 → E100.1 |
| E101 | Qiao Mai in position: the upper-stage gauze-lamp control point | E101.1 | E101.1 → E101.1 |
| E102 | Qiao Mai in position: the public front-line jog control point (lower lift position or control room) | E102.1 | E102.1 → E102.1 |
| E103 | Qiao Mai in position: the upper-stage gauze-lamp control point | E103.1 | E103.1 → E103.1 |
| E104 | Shi Xian in position: the public rear-line jog control point (rear corridor or control room) | E104.1 | E104.1 → E104.1 |
| E105 | Shen Kui in position: beside the closing report and evidence cabinet in the records room | E105.1 | E105.1 → E105.1 |
| E106 | Shen Kui in position: beside the case board at the inquiry desk | E106.1 | E106.1 → E106.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E046.1` | `start` | Shen Kui starts the final upper recording | the upper camera begins the final recording | CA085: E097.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A004` + `A005` + `A012` + `A019` |
| `E047.1` | `start` | Lu Deng starts the final freight-lift-entrance recording | the rear camera begins the final recording | CA090: E100.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A004` + `A006` + `A013` + `A019` |
| `E048.1` | `start` | Qiao Mai lights the final re-enactment gauze lamp | the final lighting begins | CA093: E101.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A004` + `A007` + `A037` + `A038` |
| E049.1 | instant | Qiao Mai raises the round-rivet box to the stage along the lift opening | the same control box reaches the upper stage | CA095: E102.1+E098.1+E100.1 | only after the operator and both observers are in position does this round's independent movement start | A001 + A002 + A007 + A025 + A039 |
| E050.1 | instant | Shi Xian jogs the independent rear-transfer line, moving the empty cart along the rear corridor and through the freight-lift room into the scenery store | the independent empty cart reaches the scenery store along the rear route | CA099: E104.1+E098.1+E100.1 | only after the rear-line operator and both observers are in position does this round's rear-route movement start | A001 + A002 + A010 + A034 + A039 |
| E051.1 | instant | Shen Kui writes into this round's new record what she saw at the proscenium from the start of the movement | the new front record states that only the front of the red box is seen rising | CA015: E049.1+E050.1+E098.1 | the two actual routes produce the final comparison phenomenon; actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001 + A002 + A003 + A004 + A005 + A025 + A034 + A037 + A059 + A040 |
| E052.1 | instant | Lu Deng writes into this round's new record the rear-route movement he saw at the freight-lift entrance from the start of the movement | the new rear-route record states that the cart enters the store via the independent route | CA091: E100.1+E049.1+E050.1 | after both routes actually finish running is the independent rear-route sighting organised, not replaced by the front record | A001 + A002 + A003 + A006 + A025 + A034 + A060 + A040 |
| E046.2 | end | Shen Kui ends the final upper recording | the upper camera stops the final recording | CA088: E099.1+E051.1+E052.1 | only after both new records are complete do the two recordings and the lighting end on the same end signal | A001 + A004 + A005 + A012 + A020 |
| `E047.2` | `end` | Lu Deng ends the final freight-lift recording | the rear camera stops the final recording | — | — | `A001` + `A004` + `A006` + `A013` + `A020` |
| `E048.2` | `end` | Qiao Mai extinguishes the final gauze lamp | the final lighting ends | CA097: E103.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A004` + `A007` + `A037` + `A041` |
| `E053.1` | instant | Shen Kui jointly reads the re-enactment and the original sources to write the closing report | the independent report confirms that Han Jun selected and paired-drove the two preloaded boxes in the control room, clearly distinguishing a feasible mechanism from historical principal evidence | CA016: E045.1+E051.1+E052.1+E046.2+E047.2+E048.2+E105.1 | the verified historical responsibility chain and the independent re-enactment result together support the complete explanation; actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A002` + `A003` + `A042` + `A005` + `A009` + `A011` + `A016` + `A024` + `A043` + `A044` + `A049` + `A050` + `A051` + `A052` + `A055` + `A056` + `A059` + `A060` + `A061` + `A022` |
| E054.1 | instant | Shen Kui puts the same silver mask she holds into an independent compartment of the evidence cabinet | the mask is kept by that cabinet's independent compartment, its identity preserved, not merged with the cabinet | CA101: E105.1+E053.1 | only after the report is finalized and the custodian carries the original to the cabinet is the deposit actually made | A001 + A002 + A042 + A005 + A044 + A058 + A062 |
| E001.2 | end | Shen Kui registers the completion of the original-item custody handover | the case board's custody process ends, and the fact that the original mask went into the cabinet is kept | CA103: E106.1+E054.1+E001.1 | only after the original is in the cabinet is this handover's completion written on the original custody registration | A001 + A002 + A003 + A042 + A005 + A016 + A044 + A058 + A063 |
| E057.1 | instant | Qiao Mai independently jogs the front line in the control room, returning the round-rivet box to the lower lift position | the same round-rivet control box returns to the lower lift position; this round's rise not yet started | CA124: E040.1 | building on Qiao Mai's actual position already in the control room, the stand-in returns along the independent front line, without forcing a fresh walk to the same place | A001+A002+A007+A025+A039 |
| E058.1 | instant | Shi Xian jogs the empty test cart back to the lower-stage rear edge at the rear-line control point | the same empty cart returns to the lower-stage rear edge; this round's rear transfer not yet started | CA125: E104.1 | first reach the rear-line control point, then return the same cart section by section along the already-open original line | A001+A002+A010+A034+A039 |
| E097.1 | instant | Shen Kui moves to reach beside the upper camera | Shen Kui herself actually reaches beside the upper camera; positioning does not replace the following operation | CA084: E045.1 | after earlier work is done, she moves to the next operation scene | A001+A005+A064 |
| E098.1 | instant | Shen Kui moves to reach the proscenium final observation viewpoint | Shen Kui herself actually reaches the proscenium final observation viewpoint; positioning does not replace the following operation | CA086: E046.1 | after earlier work is done, she moves to the next operation scene | A001+A005+A064 |
| E099.1 | instant | Shen Kui moves to reach beside the upper camera | Shen Kui herself actually reaches beside the upper camera; positioning does not replace the following operation | CA087: E051.1 | after earlier work is done, she moves to the next operation scene | A001+A005+A064 |
| E100.1 | instant | Lu Deng moves to reach the freight-lift-entrance final recording and observation scene | Lu Deng himself actually reaches the freight-lift-entrance final recording and observation scene; positioning does not replace the following operation | CA089: E042.1 | after earlier work is done, he moves to the next operation scene | A001+A006+A064 |
| E101.1 | instant | Qiao Mai moves to reach the upper-stage gauze-lamp control point | Qiao Mai himself actually reaches the upper-stage gauze-lamp control point; positioning does not replace the following operation | CA092: E057.1 | after returning the front-line stand-in, Qiao Mai goes to beside the upper lamp | A001+A007+A064 |
| E102.1 | instant | Qiao Mai moves to reach the public front-line jog control point (lower lift position or control room) | Qiao Mai himself actually reaches the public front-line jog control point (lower lift position or control room); positioning does not replace the following operation | CA094: E048.1 | after earlier work is done, he moves to the next operation scene | A001+A007+A064 |
| E103.1 | instant | Qiao Mai moves to reach the upper-stage gauze-lamp control point | Qiao Mai himself actually reaches the upper-stage gauze-lamp control point; positioning does not replace the following operation | CA096: E049.1 | after earlier work is done, he moves to the next operation scene | A001+A007+A064 |
| E104.1 | instant | Shi Xian moves to reach the public rear-line jog control point (rear corridor or control room) | Shi Xian himself actually reaches the public rear-line jog control point (rear corridor or control room); positioning does not replace the following operation | CA098: E043.1 | after earlier work is done, he moves to the next operation scene | A001+A010+A064 |
| E105.1 | instant | Shen Kui moves to reach beside the closing report and evidence cabinet in the records room | Shen Kui herself actually reaches beside the closing report and evidence cabinet in the records room; positioning does not replace the following operation | CA100: E046.2 | after earlier work is done, she moves to the next operation scene | A001+A005+A064 |
| E106.1 | instant | Shen Kui moves to reach beside the case board at the inquiry desk | Shen Kui herself actually reaches beside the case board at the inquiry desk; positioning does not replace the following operation | CA102: E054.1 | after earlier work is done, she moves to the next operation scene | A001+A005+A064 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A058` | `item` | the empty evidence cabinet in the records room, able to actually hold the silver mask | `E054.1` | Round preset | Round preset | Agent constructs Item |
| `A059` | `item` | the independent front observation sheet of the final re-enactment, initially blank | `E051.1` | Round preset | Round preset | Agent constructs Item |
| `A060` | `item` | the independent rear-route observation sheet of the final re-enactment, initially blank | `E052.1` | Round preset | Round preset | Agent constructs Item |
| `A061` | `item` | the independent blank carrier for the final closing report | `E053.1` | Round preset | Round preset | Agent constructs Item |
| A062 | logic | Deposit one exhibit the person holds into a designated independent compartment of an on-site custody cabinet, changing only the exhibit's holder and keeping the compartment description | E054.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A063` | `logic` | End one original-item custody registration, writing only that document's handover state | `E001.2` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P001 | forbidden_operation | the operation concerns boxes, masks, original films, key original pages, control original orders, feature photographs, testimonies, written observations or preserved recordings kept as original evidence | deleting or altering original marks, original-material content, original testimony or written observations, erasing preserved recordings, merging independent carriers, or passing experimental stand-ins and copies off as originals; normal verification, weighing, opening and handover are not tampering, and revisable investigation judgements do not impersonate original content | round_start → round_end |
| P005 | forbidden_operation | from the start of the final re-enactment preparation until this round's original deposit is complete | opening the real box or star-rivet evidence box that should stay sealed, putting either original box or the silver mask back into the mechanism to take part in movement, or making the silver mask leave Shen Kui's custody before the lawful deposit; lawful custody movement of the sealed original box and the post-report deposit of the original mask are not forbidden | round_start → round_end |
| `P006` | `forbidden_operation` | the operation nominally describes the spatial movement of a person, box, cart, mask or device, or actually changes a spatial position resolved from the holder chain | moving not along an adjacent Connection open to that object in the pre-operation Graph, teleporting across intermediate cells of an actual stairway, rear corridor or freight lift, crossing partition walls, shafts and the fixed scenery rack, sending a person through an equipment-only lift opening, letting a cart leave the horizontal track for a lift opening, personnel stairs or maintenance passage, or ignoring a fixed soundproof door set's closed state to pass through a road it controls; resolve holder recursively, a carried object moving with its person needs no separate object move, and same-location taking/placing and handover are allowed | `round_start` → `round_end` |
| P007 | forbidden_operation | the operation triggers on-site door opening/closing, box inspection, weighing/photographing, taking/putting/opening/sealing, camera mounting or direct start/stop, observation questioning, lamp control or mechanism jogging, or actually writes the results of these actions | the operator completes an operation before reaching the corresponding operation scene: soundproof doors must be opened/closed by a participant who can touch the door on site; manual placing, weighing, photographing the box bottom, opening the box and taking the mask require direct contact with the target box and equipment; both parties of a face-to-face listening or questioning must be at the scene specified by this round's Input; first-round independent evidence collection takes place at the audience side and the inquiry room respectively, and this round's position restriction must not be imposed on other rounds' on-site statements; the on-site observer must be at the actual viewpoint of the proscenium, lower-stage rear edge or freight-lift entrance, and must not take another place's view as what is seen here; mounting and direct start/stop require being beside the equipment, and a control-selector test turn requires a person in the control room; an independent front-line jog may be at the lower lift position or the public control room, an independent rear-line jog may be at the rear-corridor control point or the control room, and it must not be required that the person and the moving box/cart be co-located. The writer must be able to touch the target record; spoken testimony, personal writing, collecting a document, showing an original, sealing and bagging, and exhibit handover are each checked by actual participant and touchable carrier. Inferring from an inspection record in an existing log or already-verified features does not require the original to accompany every time; this does not replace an on-site inspection, a first joint reading of an original testimony or an on-the-spot identification explicitly required by the Input. A shared start signal may be conveyed, and automatic continuous recording does not require the operator to stand in place; moving into position within the same matter cannot make up for a position missing before the operation | round_start → round_end |
| P002 | forbidden_operation | either formal recording of this round has already started, and this round's agreed common end has not been completed | interrupting a started recording and restarting it before the permitted common endpoint, deleting footage from that period, or moving or blocking a camera so the area this round promised to cover loses continuous footage; after a lawful same-bell end, re-mounting per later rounds is allowed, and automatic recording does not require the starter to stand by | round_start → round_end |
| P004 | forbidden_operation | this round's gauze lamp has been lit and the final extinguishing agreed by the Input has not been performed | extinguishing the lamp, cutting the lighting and relighting it before this round's two recordings end or before Round 6's common end signal; completing the two observation sheets does not lift the sustained-lighting requirement early | round_start → round_end |
| P009 | forbidden_operation | the operation is forming this round's independent on-site observation or independent witness statement required by the Input | borrowing another person's this-round record to fill in what one did not see, passing one copy of content off as two independent sources, or overwriting a previous round's observation sheet; explicit citation and joint reading after this round's independent records are all written are allowed | round_start → round_end |
| P014 | forbidden_operation | the operation claims to leave a first-hand observation based on this round's experimental equipment's on-site movement | an observer reaching the designated viewpoint only after the relevant visible movement has begun, or leaving the viewpoint, missing the relevant movement and still recording it as first-hand; the proscenium observation must not include rear-route facts hidden by the gauze, and must not claim to have seen on-stage movement while the audience-side soundproof door set is still closed and the front sightline has not been restored; records may be organised after the movement ends, but arriving late or watching a replay cannot replace this round's on-site sighting | round_start → round_end |

Neutral boundary: the closing document may accurately relay the original testimony but must not replace the original carrier; the stand-in used to explain the method need not hold the silver mask; the final deposit is not creating a new mask.

## Event Timeline Graph

```mermaid
flowchart LR
 E001_1["E001.1 Shen Kui registers the beginning of original-item custody"]
 E001_2["E001.2 Shen Kui registers the completion of the original-item custody handover"]
 E040_1["E040.1 Qiao Mai actively test-turns the maintenance-disconnected control selector with the work key"]
 E042_1["E042.1 Lu Deng independently writes on his own blank testimony sheet the statement that he personally saw Han Jun sign and emboss the order"]
 E043_1["E043.1 Shi Xian independently writes on another blank testimony sheet the statement that Han Jun took the key into the control room and no one else entered"]
 E045_1["E045.1 Shen Kui judges in-case that Han Jun actively rear-transferred the original box"]
 E046_1["E046.1 Shen Kui starts the final upper recording"]
 E046_2["E046.2 Shen Kui ends the final upper recording"]
 E047_1["E047.1 Lu Deng starts the final freight-lift-entrance recording"]
 E047_2["E047.2 Lu Deng ends the final freight-lift recording"]
 E048_1["E048.1 Qiao Mai lights the final re-enactment gauze lamp"]
 E048_2["E048.2 Qiao Mai extinguishes the final gauze lamp"]
 E049_1["E049.1 Qiao Mai raises the round-rivet box to the stage along the lift opening"]
 E050_1["E050.1 Shi Xian jogs the independent rear-transfer line, moving the empty cart along the rear corridor and through the freight-lift room into the scenery store"]
 E051_1["E051.1 Shen Kui writes into this round's new record what she saw at the proscenium from the start of the movement"]
 E052_1["E052.1 Lu Deng writes into this round's new record the rear-route movement he saw at the freight-lift entrance from the start of the movement"]
 E053_1["E053.1 Shen Kui jointly reads the re-enactment and the original sources to write the closing report"]
 E054_1["E054.1 Shen Kui puts the same silver mask she holds into an independent compartment of the evidence cabinet"]
 E057_1["E057.1 Qiao Mai independently jogs the front line in the control room, returning the round-rivet box to the lower lift position"]
 E058_1["E058.1 Shi Xian jogs the empty test cart back to the lower-stage rear edge at the rear-line control point"]
 E097_1["E097.1 Shen Kui moves to reach beside the upper camera"]
 E098_1["E098.1 Shen Kui moves to reach the proscenium final observation viewpoint"]
 E099_1["E099.1 Shen Kui moves to reach beside the upper camera"]
 E100_1["E100.1 Lu Deng moves to reach the freight-lift-entrance final recording and observation scene"]
 E101_1["E101.1 Qiao Mai moves to reach the upper-stage gauze-lamp control point"]
 E102_1["E102.1 Qiao Mai moves to reach the public front-line jog control point (lower lift position or control room)"]
 E103_1["E103.1 Qiao Mai moves to reach the upper-stage gauze-lamp control point"]
 E104_1["E104.1 Shi Xian moves to reach the public rear-line jog control point (rear corridor or control room)"]
 E105_1["E105.1 Shen Kui moves to reach beside the closing report and evidence cabinet in the records room"]
 E106_1["E106.1 Shen Kui moves to reach beside the case board at the inquiry desk"]
 E001_1 --> E001_2
 E040_1 --> E057_1
 E042_1 --> E100_1
 E043_1 --> E104_1
 E045_1 --> E097_1
 E046_1 --> E098_1
 E046_2 --> E105_1
 E047_1 --> E047_2
 E047_2 --> E053_1
 E048_1 --> E102_1
 E048_2 --> E053_1
 E049_1 --> E051_1
 E049_1 --> E052_1
 E049_1 --> E103_1
 E050_1 --> E051_1
 E050_1 --> E052_1
 E051_1 --> E099_1
 E052_1 --> E046_2
 E053_1 --> E054_1
 E054_1 --> E106_1
 E057_1 --> E046_1
 E057_1 --> E101_1
 E058_1 --> E047_1
 E097_1 --> E046_1
 E098_1 --> E049_1
 E098_1 --> E050_1
 E099_1 --> E046_2
 E100_1 --> E047_1
 E100_1 --> E049_1
 E100_1 --> E050_1
 E101_1 --> E048_1
 E102_1 --> E049_1
 E103_1 --> E048_2
 E104_1 --> E050_1
 E104_1 --> E058_1
 E105_1 --> E053_1
 E106_1 --> E001_2
```
| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM022` | `after` | `E053.1` | `E054.1` |
| `TM023` | `after` | `E051.1` | `E046.2` |
| `TM024` | `after` | `E046.1` | `E049.1` |
| `TM025` | `after` | `E054.1` | `E001.2` |
| `TM030` | after | `E057.1` | `E046.1` |
| `TM031` | after | `E058.1` | `E047.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC017` | `starts_together` | `E046.1` | `E046.2` | `E047.1` | `E047.2` |
| `CC018` | `starts_together` | `E046.1` | `E046.2` | `E048.1` | `E048.2` |
| `CC019` | `ends_together` | `E046.1` | `E046.2` | `E047.1` | `E047.2` |
| `CC020` | `ends_together` | `E046.1` | `E046.2` | `E048.1` | `E048.2` |
| `CC021` | `starts_together` | `E049.1` | `E049.1` | `E050.1` | `E050.1` |
| `CC022` | `starts_together` | `E051.1` | `E051.1` | `E052.1` | `E052.1` |

## Assets and Presentation Breakdown

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A058` | `evidence_cabinet` | final evidence cabinet | `Assets/objects/Myth/cabinet.json` |
| `A061` | `final_report` | independent closing report | `Assets/objects/Myth/document.json` |
| `A059` | `final_front_observation` | final front observation sheet | `Assets/objects/Myth/document.json` |
| `A060` | `final_rear_observation` | final rear-route observation sheet | `Assets/objects/Myth/document.json` |
