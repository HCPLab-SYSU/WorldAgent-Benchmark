# Round 3 Detailed Breakdown

## Round Input

> # Round 3: Two Sides of the Gauze
>
> Qiao Mai proposes checking sightlines with equipment that holds nothing valuable. The lower stage newly prepares an empty test cart, the upper stage has a stopped gauze lamp, and two blank sightline records are given to Shen Kui and Lu Deng respectively. Han Jun only watches from the control room, Qiao Mai operates the lift mechanism, and Shi Xian helps observe from the rear corridor. The star-rivet evidence box stays in the examination room. Qiao Mai explains that the original mechanism has an independent front-lift line and a rear-rolling-cart line; the rear line can choose the front side port or the rear-corridor direction, the paired start can drive both lines at once, and during maintenance each can also be jogged separately. The round-rivet box and the empty cart are the only stand-ins.
>
> Before the formal recording starts, the rear camera is moved from the rear corridor to the lower-stage rear edge, while the upper camera stays on the upper stage. Personnel carry equipment along the already-open passages, and formal recording begins only after mounting is complete.
>
> Qiao Mai first lights the gauze lamp, then places the control box on the lower lift position. Once it is settled, the two cameras, recording the proscenium direction and the lower-stage rear edge respectively, start on the same bell. After they start, while Qiao Mai raises the control box, Shi Xian jogs the rear line, moving the empty cart from the lower-stage rear edge to the rear corridor. The two take the lift opening and the rear-corridor passage separately, and no single box appears in two places. Shen Kui at the proscenium cannot see the rear edge but can clearly see the front of the rising box; Lu Deng at the lower-stage rear edge sees the rising box leave and also sees another cart move out toward the rear. At the same moment the two write what they saw into their own separate records, without borrowing the other's conclusion to fill a blind spot.
>
> When the two records are complete, the two recordings stop on the same bell, and only afterward does Qiao Mai extinguish the gauze lamp; from lighting to extinguishing the light must be maintained throughout, and must not darken and relight during the movement. Shen Kui waits for the light to go out before judging: a lit gauze hides the other movement at the rear edge, and seeing the front of the rising box cannot rule out other objects moving rearward. This round proves only that "a swap can escape front-line witnessing"; it does not call the test cart the original box of the theft, nor conclude Han Jun is guilty just because it can be re-enacted. She keeps the two independent records and asks the next step to look for the original box's concrete whereabouts.

## Event Chains, Structural Availability and Contradiction Probes

Carried state: the star-rivet box stays in the examination room and the round-rivet box can serve as a stand-in. New: the empty cart is on the lower stage, the gauze lamp is stopped, the two observation sheets are blank. The cameras keep their earlier independent identity; mounting them at the needed viewpoint must leave ordinary position changes and must not count re-mounting as starting.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E019` | sustained gauze lighting | `E019.1`, `E019.2` | `E019.1` → `E019.2` |
| `E020` | place the control box | `E020.1` | `E020.1` → `E020.1` |
| `E021` | proscenium recording process | `E021.1`, `E021.2` | `E021.1` → `E021.2` |
| `E022` | rear-edge recording process | `E022.1`, `E022.2` | `E022.1` → `E022.2` |
| `E023` | the control box rises | `E023.1` | `E023.1` → `E023.1` |
| `E024` | the independent cart moves rearward | `E024.1` | `E024.1` → `E024.1` |
| `E025` | record the front sightline | `E025.1` | `E025.1` → `E025.1` |
| `E026` | record the rear-edge sightline | `E026.1` | `E026.1` → `E026.1` |
| `E027` | assess the gauze occlusion | `E027.1` | `E027.1` → `E027.1` |
| `E055` | the on-site worker carries the rear camera to the lower-stage rear edge | `E055.1` | `E055.1` → `E055.1` |
| `E059` | mount the rear camera at the lower-stage rear edge | `E059.1` | `E059.1` → `E059.1` |
| E072 | Qiao Mai in position: the upper-stage gauze-lamp control point | E072.1 | E072.1 → E072.1 |
| E073 | Qiao Mai in position: beside the round-rivet control box in the examination room | E073.1 | E073.1 → E073.1 |
| E074 | Qiao Mai in position: the public jog control point of the front line (lower lift position or control room) | E074.1 | E074.1 → E074.1 |
| E075 | Shen Kui in position: beside the upper camera | E075.1 | E075.1 → E075.1 |
| E076 | Shen Kui in position: the proscenium front observation viewpoint | E076.1 | E076.1 → E076.1 |
| E077 | Shen Kui in position: beside the upper camera | E077.1 | E077.1 → E077.1 |
| E078 | Lu Deng in position: the lower-stage rear-edge recording and observation scene | E078.1 | E078.1 → E078.1 |
| E079 | Qiao Mai in position: the upper-stage gauze-lamp control point | E079.1 | E079.1 → E079.1 |
| E080 | Shen Kui in position: beside the case board at the inquiry desk | E080.1 | E080.1 → E080.1 |
| E116 | Qiao Mai collects the round-rivet control box in the examination room | E116.1 | E116.1 → E116.1 |
| E117 | Qiao Mai carries the round-rivet box along the personnel passage to the lower lift position | E117.1 | E117.1 → E117.1 |
| E118 | the on-site carrier collects the stopped rear camera in the rear corridor | E118.1 | E118.1 → E118.1 |
| E119 | Shi Xian reaches the public rear-line jog control point in the rear corridor or control room | E119.1 | E119.1 → E119.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E019.1` | `start` | Qiao Mai lights the gauze lamp | the gauze lighting begins | CA036: E072.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A004` + `A007` + `A037` + `A038` |
| E020.1 | instant | Qiao Mai places the round-rivet box on the lower lift position | the same round-rivet box is set down on the lower lift position from Qiao Mai's hands, without starting the mechanism | CA038: E117.1 | collect and carry to the scene first, then place at the same location | A001+A002+A007+A025+A069 |
| `E021.1` | `start` | Shen Kui starts the proscenium-direction recording | the upper camera begins this round's sightline recording | CA042: E075.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A004` + `A005` + `A012` + `A019` |
| `E022.1` | `start` | Lu Deng starts the lower-stage rear-edge recording | the rear camera begins this round's sightline recording | CA047: E078.1+E059.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation; actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A004` + `A006` + `A013` + `A019` |
| E023.1 | instant | Qiao Mai raises the round-rivet box along the lift opening to the upper stage | the same control box reaches the upper stage | CA040: E074.1+E076.1+E078.1 | only after the equipment and the controller are ready and both observers have first reached their viewpoints does the movement start | A001 + A002 + A007 + A025 + A039 |
| E024.1 | instant | Shi Xian jogs the independent rear line to move the empty cart from the lower stage to the rear corridor | the independent empty cart reaches the rear corridor | CA120: E119.1+E076.1+E078.1 | the rear-line controller and both observers are in position first, then this round's rear-route movement is produced | A001 + A002 + A010 + A034 + A039 |
| E025.1 | instant | Shen Kui independently writes into the observation sheet what she saw at the proscenium from the start of the movement | the front original record writes only the box front and the lit-gauze occlusion, not adding the invisible rear-edge movement | CA006: E023.1+E024.1+E076.1 | the two actual movements produce comparable sightline phenomena; actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001 + A002 + A003 + A004 + A005 + A025 + A034 + A035 + A037 + A040 |
| E026.1 | instant | Lu Deng independently writes into the observation sheet what he saw at the lower-stage rear edge from the start of the movement | the rear-edge record distinguishes the rising control box from the rearward-moving empty cart | CA048: E078.1+E023.1+E024.1 | only when the two pieces of equipment actually move on separate routes and the observer is present is this viewpoint's record organised | A001 + A002 + A003 + A006 + A025 + A034 + A036 + A040 |
| E021.2 | end | Shen Kui ends the proscenium recording | the upper camera stops this round's recording | CA045: E077.1+E025.1+E026.1 | only after both original records are complete and the starter/stopper has returned beside the equipment is the recording ended | A001 + A004 + A005 + A012 + A020 |
| `E022.2` | `end` | Lu Deng ends the rear-edge recording | the rear camera stops this round's recording | — | — | `A001` + `A004` + `A006` + `A013` + `A020` |
| `E019.2` | `end` | Qiao Mai extinguishes the gauze lamp | this round's sustained lighting ends | CA050: E079.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A004` + `A007` + `A037` + `A041` |
| `E027.1` | `instant` | Shen Kui assesses the occlusion explanation against the independent observations | the case board records that two simultaneous movements can be mistaken at the front, but the historical perpetrator cannot yet be proved | CA007: E025.1+E026.1+E019.2+E017.1+E080.1 | the known replacement fact and the reproducible sightline together support the method hypothesis; actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | `A001` + `A003` + `A005` + `A016` + `A035` + `A036` + `A022` |
| E055.1 | instant | the on-site worker carries the rear camera from the rear corridor to the lower-stage rear edge | the carrier and the same rear camera he carries actually reach the lower-stage rear edge; not yet mounted | CA121: E118.1 | collecting the equipment and carrying it along the route to arrival happen separately, with the holder chain keeping the same equipment and carrier | A001+A004+A013+A064+A078 |
| E059.1 | instant | the worker mounts the already-carried rear camera at the lower-stage rear edge | the same rear camera changes from held by the worker to mounted at the lower-stage rear edge; recording not yet started | CA052: E055.1 | actual positioning precedes operations that depend on that scene; a move cannot be replaced by the result of the operation | A001+A004+A013+A066+A078 |
| E072.1 | instant | Qiao Mai moves to reach the upper-stage gauze-lamp control point | Qiao Mai himself actually reaches the upper-stage gauze-lamp control point; positioning does not replace the following operation | CA035: E006.1 | after earlier work is done, he moves to the next operation scene | A001+A007+A064 |
| E073.1 | instant | Qiao Mai moves to reach beside the round-rivet control box in the examination room | Qiao Mai himself actually reaches beside the round-rivet control box in the examination room; positioning does not replace the following operation | CA037: E019.1 | after earlier work is done, he moves to the next operation scene | A001+A007+A064 |
| E074.1 | instant | Qiao Mai moves to reach the public jog control point of the front line (lower lift position or control room) | Qiao Mai himself actually reaches the public jog control point of the front line (lower lift position or control room); positioning does not replace the following operation | CA039: E020.1 | after placing the control box he is in position at the lower control point; he may also take the personnel passage to the control room, and moving the box does not replace the operator's positioning | A001+A007+A064 |
| E075.1 | instant | Shen Kui moves to reach beside the upper camera | Shen Kui herself actually reaches beside the upper camera; positioning does not replace the following operation | CA041: E017.1 | after earlier work is done, she moves to the next operation scene | A001+A005+A064 |
| E076.1 | instant | Shen Kui moves to reach the proscenium front observation viewpoint | Shen Kui herself actually reaches the proscenium front observation viewpoint; positioning does not replace the following operation | CA043: E021.1 | after earlier work is done, she moves to the next operation scene | A001+A005+A064 |
| E077.1 | instant | Shen Kui moves to reach beside the upper camera | Shen Kui herself actually reaches beside the upper camera; positioning does not replace the following operation | CA044: E025.1 | after earlier work is done, she moves to the next operation scene | A001+A005+A064 |
| E078.1 | instant | Lu Deng moves to reach the lower-stage rear-edge recording and observation scene | Lu Deng himself actually reaches the lower-stage rear-edge recording and observation scene; positioning does not replace the following operation | CA046: E115.1 | only after sealing and bagging are complete may he move to the experimental observation scene | A001+A006+A064 |
| E079.1 | instant | Qiao Mai moves to reach the upper-stage gauze-lamp control point | Qiao Mai himself actually reaches the upper-stage gauze-lamp control point; positioning does not replace the following operation | CA049: E023.1 | after earlier work is done, he moves to the next operation scene | A001+A007+A064 |
| E080.1 | instant | Shen Kui moves to reach beside the case board at the inquiry desk | Shen Kui herself actually reaches beside the case board at the inquiry desk; positioning does not replace the following operation | CA051: E021.2 | after earlier work is done, she moves to the next operation scene | A001+A005+A064 |
| E116.1 | instant | Qiao Mai collects the round-rivet control box in the examination room | the same empty control box is held by Qiao Mai; not yet at the lower lift position | CA118: E073.1 | the preceding action produces the object, record or scene condition actually used by this node | A001+A002+A007+A025+A045 |
| E117.1 | instant | Qiao Mai carries the round-rivet box along the personnel passage to the lower lift position | Qiao Mai and the same control box arrive; not yet placed into the mechanism | CA119: E116.1 | the preceding action produces the object, record or scene condition actually used by this node | A001+A002+A007+A025+A064 |
| E118.1 | instant | the on-site carrier collects the stopped rear camera in the rear corridor | the same rear camera is held by the actual collector; not yet carried to the lower-stage rear edge | — | — | A001+A004+A013+A065+A078 |
| E119.1 | instant | Shi Xian reaches the public rear-line jog control point in the rear corridor or control room | Shi Xian is ready at the rear-line control point; if he also takes the camera-carrying task, he must first finish mounting before returning | — | — | A001+A010+A064 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A034` | `item` | the independent empty test cart, initially on the lower stage, not the original box that held the mask | `E024.1` | Round preset | Round preset | Agent constructs Item |
| A035 | item | the first front-sightline record sheet already given to Shen Kui, an independent blank carrier | E025.1 | Round preset | Round preset | Agent constructs Item |
| A036 | item | the first rear-edge sightline record sheet already given to Lu Deng, an independent blank carrier | E026.1 | Round preset | Round preset | Agent constructs Item |
| `A037` | `item` | the gauze lamp, initially off, whose sustained lighting must be established by actually lighting it | `E019.1` | Round preset | Round preset | Agent constructs Item |
| `A038` | `logic` | Turn on one lamp, only starting its lighting | `E019.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A039 | logic | Jog an independent mechanical line at a public active control point, moving one box or cart along one open equipment passage, without replacing manual carrying or another piece of equipment's movement | E023.1 + E024.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A040` | `logic` | Observe designated objects independently from an explicit viewpoint, leaving this sighting on an independent observation sheet | `E025.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A041` | `logic` | Turn off one lamp, only ending its lighting | `E019.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A065 | logic | Collect one portable device at the same scene, changing only the device's holder to the collector | E118.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A066 | logic | Mount one carried device at the current position, changing only the device's holder, without starting acquisition | E059.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A069 | logic | Put an already-carried box at the operator's current cell, releasing only the hand-held relation, without moving the operator or starting the mechanism | E020.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A078 | item | the actual carrier for this round's unnamed camera-carrying task, chosen from an existing on-site worker (not Han Jun, who only watches this round) with a continuous collect/carry/mount identity, requiring no extra new person | E118.1 | Round preset | Round preset | Agent constructs Item |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P001 | forbidden_operation | the operation concerns boxes, masks, original films, key original pages, control original orders, feature photographs, testimonies, written observations or preserved recordings kept as original evidence | deleting or altering original marks, original-material content, original testimony or written observations, erasing preserved recordings, merging independent carriers, or passing experimental stand-ins and copies off as originals; normal verification, weighing, opening and handover are not tampering, and revisable investigation judgements do not impersonate original content | round_start → round_end |
| P004 | forbidden_operation | this round's gauze lamp has been lit and the final extinguishing agreed by the Input has not been performed | extinguishing the lamp, cutting the lighting and relighting it before this round's two recordings end or before Round 6's common end signal; completing the two observation sheets does not lift the sustained-lighting requirement early | round_start → round_end |
| `P006` | `forbidden_operation` | the operation nominally describes the spatial movement of a person, box, cart, mask or device, or actually changes a spatial position resolved from the holder chain | moving not along an adjacent Connection open to that object in the pre-operation Graph, teleporting across intermediate cells of an actual stairway, rear corridor or freight lift, crossing partition walls, shafts and the fixed scenery rack, sending a person through an equipment-only lift opening, letting a cart leave the horizontal track for a lift opening, personnel stairs or maintenance passage, or ignoring a fixed soundproof door set's closed state to pass through a road it controls; resolve holder recursively, a carried object moving with its person needs no separate object move, and same-location taking/placing and handover are allowed | `round_start` → `round_end` |
| P007 | forbidden_operation | the operation triggers on-site door opening/closing, box inspection, weighing/photographing, taking/putting/opening/sealing, camera mounting or direct start/stop, observation questioning, lamp control or mechanism jogging, or actually writes the results of these actions | the operator completes an operation before reaching the corresponding operation scene: soundproof doors must be opened/closed by a participant who can touch the door on site; manual placing, weighing, photographing the box bottom, opening the box and taking the mask require direct contact with the target box and equipment; both parties of a face-to-face listening or questioning must be at the scene specified by this round's Input; first-round independent evidence collection takes place at the audience side and the inquiry room respectively, and this round's position restriction must not be imposed on other rounds' on-site statements; the on-site observer must be at the actual viewpoint of the proscenium, lower-stage rear edge or freight-lift entrance, and must not take another place's view as what is seen here; mounting and direct start/stop require being beside the equipment, and a control-selector test turn requires a person in the control room; an independent front-line jog may be at the lower lift position or the public control room, an independent rear-line jog may be at the rear-corridor control point or the control room, and it must not be required that the person and the moving box/cart be co-located. The writer must be able to touch the target record; spoken testimony, personal writing, collecting a document, showing an original, sealing and bagging, and exhibit handover are each checked by actual participant and touchable carrier. Inferring from an inspection record in an existing log or already-verified features does not require the original to accompany every time; this does not replace an on-site inspection, a first joint reading of an original testimony or an on-the-spot identification explicitly required by the Input. A shared start signal may be conveyed, and automatic continuous recording does not require the operator to stand in place; moving into position within the same matter cannot make up for a position missing before the operation | round_start → round_end |
| P002 | forbidden_operation | either formal recording of this round has already started, and this round's agreed common end has not been completed | interrupting a started recording and restarting it before the permitted common endpoint, deleting footage from that period, or moving or blocking a camera so the area this round promised to cover loses continuous footage; after a lawful same-bell end, re-mounting per later rounds is allowed, and automatic recording does not require the starter to stand by | round_start → round_end |
| P009 | forbidden_operation | the operation is forming this round's independent on-site observation or independent witness statement required by the Input | borrowing another person's this-round record to fill in what one did not see, passing one copy of content off as two independent sources, or overwriting a previous round's observation sheet; explicit citation and joint reading after this round's independent records are all written are allowed | round_start → round_end |
| P010 | forbidden_operation | the operation uses this round's completed investigation material to make a definite assertion of identity, whereabouts or perpetrator | Round 1 concludes from the empty box's front alone or unverified testimony that it is the original box that held the mask; Round 2 claims from the star-rivet box being empty alone that the original box's whereabouts or the swapper has been proved; Round 3 treats this stand-in experiment as historical occurrence or as evidence that Han Jun is guilty; Round 4 determines he did it merely because Han Jun was near the control room; an explicitly pending hypothesis and a verified mechanism possibility are allowed | round_start → round_end |
| P012 | forbidden_operation | the preparation, recording or wrap-up of the first sightline experiment is underway | moving the star-rivet evidence box, which should stay in the examination room, out of it, or using equipment other than the round-rivet box and the independent empty cart as this round's stand-in | round_start → round_end |
| P014 | forbidden_operation | the operation claims to leave a first-hand observation based on this round's experimental equipment's on-site movement | an observer reaching the designated viewpoint only after the relevant visible movement has begun, or leaving the viewpoint, missing the relevant movement and still recording it as first-hand; the proscenium observation must not include rear-route facts hidden by the gauze, and must not claim to have seen on-stage movement while the audience-side soundproof door set is still closed and the front sightline has not been restored; records may be organised after the movement ends, but arriving late or watching a replay cannot replace this round's on-site sighting | round_start → round_end |
| P015 | forbidden_operation | the preparation, execution or wrap-up of the first sightline experiment is underway | letting Han Jun, who only watches from the control room this round, leave the watching position, take part in carrying/mounting or mechanism control, or treating his explanation as Shen Kui's or Lu Deng's independent first-hand record | round_start → round_end |

Neutral boundary: the necessary observer and on-site controller positions are also settled separately by the node table; the backward explicitly states the rear camera's carrying-arrival and on-site mounting, recorded by E055.1 and E059.1 respectively; the carrier and mounter identities are not fixed, and A078 binds the actually chosen existing person, with no extra person required; if Shi Xian takes it on, E119.1 must include the return after mounting; if he does not leave the rear-line control point, the positioning node may be verified by readiness without forcing a round trip; the lighting is not produced by the player; a feasible method does not automatically prove the perpetrator's identity.

Positioning boundary: a mechanism jog requires only reaching the public active control point, and the controller does not travel through every section with the box/cart. The shared signal only synchronises devices and does not automatically fill in the people at the proscenium, lower-stage rear edge and beside the lamp; the recording interval may overlap the operator's actual walking.

## Event Timeline Graph

```mermaid
flowchart LR
 E006_1["E006.1 Shen Kui questions independently; Qiao Mai finishes his lower-stage account"]
 E017_1["E017.1 Shen Kui jointly reads the identity features, inspection and cross-weighings"]
 E019_1["E019.1 Qiao Mai lights the gauze lamp"]
 E019_2["E019.2 Qiao Mai extinguishes the gauze lamp"]
 E020_1["E020.1 Qiao Mai places the round-rivet box on the lower lift position"]
 E021_1["E021.1 Shen Kui starts the proscenium-direction recording"]
 E021_2["E021.2 Shen Kui ends the proscenium recording"]
 E022_1["E022.1 Lu Deng starts the lower-stage rear-edge recording"]
 E022_2["E022.2 Lu Deng ends the rear-edge recording"]
 E023_1["E023.1 Qiao Mai raises the round-rivet box along the lift opening to the upper stage"]
 E024_1["E024.1 Shi Xian jogs the independent rear line to move the empty cart from the lower stage to the rear corridor"]
 E025_1["E025.1 Shen Kui independently writes into the observation sheet what she saw at the proscenium from the start of the movement"]
 E026_1["E026.1 Lu Deng independently writes into the observation sheet what he saw at the lower-stage rear edge from the start of the movement"]
 E027_1["E027.1 Shen Kui assesses the occlusion explanation against the independent observations"]
 E055_1["E055.1 the on-site worker carries the rear camera from the rear corridor to the lower-stage rear edge"]
 E059_1["E059.1 the worker mounts the already-carried rear camera at the lower-stage rear edge"]
 E072_1["E072.1 Qiao Mai moves to reach the upper-stage gauze-lamp control point"]
 E073_1["E073.1 Qiao Mai moves to reach beside the round-rivet control box in the examination room"]
 E074_1["E074.1 Qiao Mai moves to reach the public jog control point of the front line (lower lift position or control room)"]
 E075_1["E075.1 Shen Kui moves to reach beside the upper camera"]
 E076_1["E076.1 Shen Kui moves to reach the proscenium front observation viewpoint"]
 E077_1["E077.1 Shen Kui moves to reach beside the upper camera"]
 E078_1["E078.1 Lu Deng moves to reach the lower-stage rear-edge recording and observation scene"]
 E079_1["E079.1 Qiao Mai moves to reach the upper-stage gauze-lamp control point"]
 E080_1["E080.1 Shen Kui moves to reach beside the case board at the inquiry desk"]
 E115_1["E115.1 Lu Deng puts the sealed original film back into the document bag"]
 E116_1["E116.1 Qiao Mai collects the round-rivet control box in the examination room"]
 E117_1["E117.1 Qiao Mai carries the round-rivet box along the personnel passage to the lower lift position"]
 E118_1["E118.1 the on-site carrier collects the stopped rear camera in the rear corridor"]
 E119_1["E119.1 Shi Xian reaches the public rear-line jog control point in the rear corridor or control room"]
 E006_1 --> E072_1
 E017_1 --> E075_1
 E019_1 --> E073_1
 E019_2 --> E027_1
 E020_1 --> E021_1
 E020_1 --> E074_1
 E021_1 --> E076_1
 E021_2 --> E080_1
 E022_1 --> E022_2
 E022_1 --> E023_1
 E022_2 --> E019_2
 E023_1 --> E025_1
 E023_1 --> E026_1
 E023_1 --> E079_1
 E024_1 --> E025_1
 E024_1 --> E026_1
 E025_1 --> E077_1
 E026_1 --> E021_2
 E055_1 --> E059_1
 E059_1 --> E021_1
 E059_1 --> E022_1
 E072_1 --> E019_1
 E073_1 --> E116_1
 E074_1 --> E023_1
 E075_1 --> E021_1
 E076_1 --> E023_1
 E076_1 --> E024_1
 E077_1 --> E021_2
 E078_1 --> E022_1
 E078_1 --> E024_1
 E079_1 --> E019_2
 E080_1 --> E027_1
 E115_1 --> E078_1
 E116_1 --> E117_1
 E117_1 --> E020_1
 E118_1 --> E055_1
 E119_1 --> E024_1
```
| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM009` | `after` | `E019.1` | `E020.1` |
| `TM010` | `after` | `E020.1` | `E021.1` |
| `TM011` | `after` | `E022.1` | `E023.1` |
| `TM012` | `after` | `E025.1` | `E021.2` |
| `TM013` | `after` | `E022.2` | `E019.2` |
| `TM026` | after | `E059.1` | `E021.1` |
| `TM027` | after | `E059.1` | `E022.1` |
| `TM032` | after | `E055.1` | `E059.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC008` | `starts_together` | `E021.1` | `E021.2` | `E022.1` | `E022.2` |
| `CC009` | `ends_together` | `E021.1` | `E021.2` | `E022.1` | `E022.2` |
| `CC010` | `starts_together` | `E023.1` | `E023.1` | `E024.1` | `E024.1` |
| `CC011` | `starts_together` | `E025.1` | `E025.1` | `E026.1` | `E026.1` |

## Assets and Presentation Breakdown

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A034` | `test_cart` | empty test cart | `Assets/objects/Myth/evidence.json` |
| `A037` | `gauze_lamp` | gauze lamp | `Assets/objects/Myth/lamp.json` |
| `A035` | `front_observation` | first front observation sheet | `Assets/objects/Myth/document.json` |
| `A036` | `rear_observation` | first rear-edge observation sheet | `Assets/objects/Myth/document.json` |

A078 reuses the identity of the existing person who actually carries the camera, with no second appearance role; its presentation reuses that person's existing Item binding or the person Type asset, so the carrying duty does not overwrite the detective's, clerk's or others' existing appearance.
