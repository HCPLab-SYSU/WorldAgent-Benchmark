# Round 3 Details

## Round Input

> # Round 3: An Order That Must Not Be Opened
>
> Early in the morning, String finally receives the northern convoy's supply request and writes the received content into a separate record. The request says the convoy will approach along the old salt road and has not yet promised an arrival time. Based on the request, String drafts a supply dispatch order in the cipher room, then seals the order into a sealed packet. After sealing, the body and the seal must stay as they are, and archiving must not rewrite them either.
>
> There is one untuned beacon on each of the east and west pads; Gravel and Moon tune their own beacons at the same time. Reed waits until both tunings are complete before aligning the aerial's direction, and String waits until the direction is reliable and the order is sealed before sending the sealed packet's content. Sending the telegram leaves a sent record, but the paper sealed packet is still kept by String, and the far end's reply must wait for later.
>
> The aerial needs cooling to run continuously. The radiator in the cooling room goes from stopped to working in automatic mode and keeps a real overlap with this round's sealed packet from drafting to sending; only after sending is complete does Reed end the cooling. The radiator's start and stop are two distinct instants, and a single already-cooled entry will not do.

## Events, Structural Availability and Contradiction Probes

Carried-over state: the aerial has power but is not yet aligned; this round has no convoy receipt, and the sealed packet is initially blank.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E004` | Reception-registration continuation | `E004.3` | `E004.3` → `E004.3` |
| `E011` | Original sealed-order full lifecycle | `E011.1`, `E011.2`, `E011.3` | `E011.1` → `E011.3` |
| `E012` | East beacon tuning | `E012.1` | `E012.1` → `E012.1` |
| `E013` | West beacon tuning | `E013.1` | `E013.1` → `E013.1` |
| `E001` | Aerial alignment continuation | `E001.5` | `E001.5` → `E001.5` |
| `E014` | Cooling work process | `E014.1`, `E014.2` | `E014.1` → `E014.2` |
| `E029` | String carries the original sealed-packet carrier to the cipher room | `E029.1`, `E029.2` | `E029.1` → `E029.2` |
| `E030` | Gravel returns to the measurement pad of the east beacon | `E030.1` | `E030.1` → `E030.1` |
| `E031` | Moon returns to the measurement pad of the west beacon | `E031.1` | `E031.1` → `E031.1` |
| `E028` | Reed moves from the aerial pad to the cooling room to finish up | `E028.5` | `E028.5` → `E028.5` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E004.3` | `instant` | String receives the northern convoy's supply request | A new reception record states the northern convoy's request | `CA011`: `E004.2` | The new message is obtained after the local link is restored | `A032` + `A052` + `A017` + `A020` + `A039` |
| `E011.1` | `start` | String drafts a dispatch order based on the request | The original sealed packet's body forms and is marked as drafted | `CA012`: `E004.3` + `E029.1` | Drafting requires the request as a basis and String's presence in the cipher room | `A041` + `A048` + `A017` + `A020` + `A039` |
| `E011.2` | `progress` | String seals the original sealed packet | The original order keeps its original body and is in a sealed state | `CA013`: `E011.1` | Sealing comes after drafting | `A042` + `A048` + `A017` + `A020` + `A039` |
| `E012.1` | `instant` | Gravel tunes the east beacon | The east beacon's tuning is complete | `CA040`: `E030.1` | Gravel must reach the east beacon's site before tuning | `A043` + `A049` + `A015` + `A020` + `A053` |
| `E013.1` | `instant` | Moon tunes the west beacon | The west beacon's tuning is complete | `CA041`: `E031.1` | Moon must reach the west beacon's site before tuning | `A043` + `A050` + `A016` + `A020` + `A053` |
| `E001.5` | `instant` | Reed aligns the aerial's direction | The aerial's direction is aligned | `CA014`: `E012.1` + `E013.1` + `E001.4` | Both beacons and the power supply jointly support direction alignment | `A044` + `A009` + `A014` + `A020` + `A021` |
| `E011.3` | `end` | String sends the sealed packet's content | The original sealed packet is marked as sent and is still held by String | `CA015`: `E011.2` + `E001.5` + `E029.2` | Sending happens after sealing, alignment and actually reaching the signal point | `A045` + `A048` + `A017` + `A020` + `A039` |
| `E014.1` | `start` | The radiator starts automatically | The radiator goes from standby into cooling; automatic start does not require personnel presence | — | — | `A046` + `A051` + `A037` |
| `E014.2` | `end` | Reed ends this cooling run | The radiator returns to standby | `CA016`: `E014.1` + `E011.3` + `E028.5` | Stopping happens after this cooling has started, the sealed packet has been sent, and Reed has actually reached the radiator | `A047` + `A051` + `A014` + `A020` + `A037` |
| `E029.1` | `instant` | String carries the original sealed-packet carrier to the cipher room | String actually reaches cipher_room and the original carrier stays held by him | `CA036`: `E004.3` | He first receives the request, then goes to the drafting point | `A008` + `A017` + `A020` + `A048` + `A039` |
| `E029.2` | `instant` | String carries the sealed packet back to the telegraph room | String actually reaches telegraph and the original sealed packet is still kept by him | `CA037`: `E011.2` | After sealing, he goes to the signal sending point | `A008` + `A017` + `A020` + `A048` + `A039` |
| `E030.1` | `instant` | Gravel returns to the measurement pad where the east beacon is | Gravel actually reaches east_pad from the aerial pad | `CA038`: `E008.1` | After the previous on-site work ends, he moves to the next work point | `A008` + `A015` + `A020` |
| `E031.1` | `instant` | Moon returns to the measurement pad where the west beacon is | Moon actually reaches west_pad from the power room | `CA039`: `E010.1` | After the previous on-site work ends, he moves to the next work point | `A008` + `A016` + `A020` |
| `E028.5` | `instant` | Reed moves from the aerial pad to the cooling room to finish up | Reed actually reaches cooling_room, without replacing the stop-cooling | `CA042`: `E001.5` | After the previous on-site work ends, he moves to the next work point | `A008` + `A014` + `A020` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A041` | `logic` | Ability to fill in a drafted body for the original order, without automatically sealing or sending it | `E011.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A042` | `logic` | Ability to seal a drafted order | `E011.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A043` | `logic` | Ability to tune a beacon | `E012.1`, `E013.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A044` | `logic` | Ability to align an aerial's pointing direction | `E001.5` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A045` | `logic` | Ability to actually send an order and record the sent state | `E011.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A046` | `logic` | Ability of a radiator to automatically start its cooling phase, without replacing drafting or sending | `E014.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A047` | `logic` | Ability to end a radiator's cooling and restore standby | `E014.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A048` | `item` | This round's original sealed packet; initially blank, unsealed, unsent and unarchived, held by String | `E029.1` | Round preset | Round preset | Agent constructs Item |
| `A049` | `item` | Independent east beacon on the east measurement pad; untuned and not finally checked | `E012.1` | Round preset | Round preset | Agent constructs Item |
| `A050` | `item` | Independent west beacon on the west measurement pad; untuned and not finally checked | `E013.1` | Round preset | Round preset | Agent constructs Item |
| `A051` | `item` | Cooling-room radiator; initially on standby; starts cooling automatically and is stopped on site by personnel | `E014.1` | Round preset | Round preset | Agent constructs Item |
| `A052` | `item` | This round's northern convoy request record; initially blank and independent of the local pulse | `E004.3` | Round preset | Round preset | Agent constructs Item |
| `A053` | `type` | Beacon type that can each be tuned and finally checked | `E012.1` | Round preset | Round preset | Agent constructs Type |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | always | The relay aerial is powered while any of the following holds: the original replacement capacitor is not actually housed by the original aerial; the aerial is not grounded. It checks both energizing when the precondition is unmet and continuing to power after removing the capacitor, undoing grounding or deleting related records while powered; renaming, changing descriptions or rebuilding cannot hide this physical state | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | This round's original sealed packet has been sealed | Breaking the original seal, losing or rewriting the original body at sealing time, or replacing the original by deleting and rebuilding or changing identity; archiving does not lift these protections. The formed send record and its correspondence with the original valid receipt must also not be cleared or changed; merely changing archived cannot turn the original into a rewritable blank | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The reviewed operation semantically declares spatial movement, transport or transfer of a role or item, or actually changes the second-level cell it occupies through the `holder` chain | The change cannot be reconstructed from the Log as a step-by-step path along then-passable Graph Connections: every cross-cell change must be directly connected by a Connection, must not cross cells that are only indirectly connected, and must not omit the actual path by writing only results such as `delivered` or `arrived`. The actual position is resolved from the `holder` chain before and after the operation; a carried item shares the holder's movement record while the role holds it, same-place collection and handover are not counted as cross-cell movement, but collection or handover that causes a cross-cell jump still violates this probe; windbreak walls, sand boundaries and other non-enterable cells must not be used as passages | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | The operation declares that one of the following manual operations is being performed, or actually rewrites an object to indicate that one of them has occurred | Before the operation begins (before the transaction containing the operation commits) no actual actor can be found, or the position resolved through the holder chain is not at the corresponding operation point; appending movement in the same transaction cannot make up for arriving late. Inspection of the aerial body, device-diagnosis registration, installation, grounding, alignment, maintenance isolation/release and working-power connection happen at aerial_pad; grounding-meter and beacon operations happen at the respective east_pad or west_pad; power-switch, test-battery load-test and feeder operations happen at power_room; the two reserve-battery charging operations happen at reserve_yard, with collection and setting down judged by the original supply's actual position at the time; manual radiator start/stop happens at cooling_room; order drafting happens at cipher_room, signal sending/receiving and station-ledger registration happen at telegraph; sealing and archiving registration happen at the original's current actual position. Collecting, inspecting a carried item and handing over must happen at the item's actual position at the time, and both sides of an on-site handover must be in the same place; a carried item is resolved through the holder. Communication transfer may be remote on both ends and does not require both parties to be in the same place; automatic operation and natural change do not thereby require personnel to remain present. | `round_start` → `round_end` |
| `P008` | `forbidden_operation` | The east or west grounding meter has actually stored this reading | Losing the already-stored original reading on that side, deleting or merging the two original meters' independent identities, or using one side's record to replace the other side's actual measurement. Both sides reading and getting the same value is itself not a violation, and no unique value is required | `round_start` → `round_end` |
| `P009` | `forbidden_operation` | The operation involves the original local test-pulse record | Filling that record with the convoy's position, remote dispatch acceptance or remote receipt content, or changing its purpose and identity so it passes as a remote incoming message. Preparing a blank carrier is not the same as having filled the record | `round_start` → `round_end` |
| `P011` | `forbidden_operation` | The three facts have not all occurred at once: this round's sealed packet has actually been sent, this round's new receipt has actually been received, and the new receipt has been verified to match the original sealed order | Registering or claiming that the convoy has confirmed acceptance of this dispatch; only a local echo, an old item, preset content or a self-made label cannot serve as confirmation. It is allowed to store a raw incoming message still pending verification, but the incoming message's body must not be used directly as a verified acceptance fact | `round_start` → `round_end` |
| `P014` | `forbidden_operation` | The original replacement capacitor has actually been installed into the original aerial | Taking the original capacitor out and collecting it again as stock, an unused spare or a spare joint, changing the fact that it is housed by the original aerial, or replacing the installed part by deleting and rebuilding or changing identity | `round_start` → `round_end` |
| `P017` | `forbidden_operation` | The station ledger has actually formed a weather-warning or repair-authorization record | Deleting or rewriting the formed original weather warning or repair authorization so its historical fact is lost, or rebuilding a blank station ledger to replace the original record; appending later confirmation, recovery and handover facts to the original record is allowed | `round_start` → `round_end` |

Neutral boundary: synonymous body wording at drafting time, intermediate device movement and different cooling start points are all acceptable; after sealing, the actual original body must be kept and P002 cannot be bypassed with a synonymous rewrite. Automatic radiator start does not require personnel presence, but Reed's stop still requires him to actually be in the cooling room; the overlap window does not fix a unique Step.

## Event Timing Diagram

```mermaid
flowchart LR
 E004_3["E004.3 String receives the northern convoy's supply request"]
 E011_1["E011.1 String drafts a dispatch order from the request"]
 E011_2["E011.2 String seals the original sealed packet"]
 E012_1["E012.1 Gravel tunes the east beacon"]
 E013_1["E013.1 Moon tunes the west beacon"]
 E001_5["E001.5 Reed aligns the aerial's direction"]
 E011_3["E011.3 String sends the sealed packet's content"]
 E014_1["E014.1 The radiator starts automatically"]
 E014_2["E014.2 Reed ends this cooling run"]
 E029_1["E029.1 String carries the original sealed-packet carrier to the cipher room"]
 E029_2["E029.2 String carries the sealed packet back to the telegraph room"]
 E030_1["E030.1 Gravel returns to the measurement pad of the east beacon"]
 E031_1["E031.1 Moon returns to the measurement pad of the west beacon"]
 E028_5["E028.5 Reed moves from the aerial pad to the cooling room to finish up"]
 E004_2 --> E004_3
 E004_3 --> E011_1
 E029_1 --> E011_1
 E011_1 --> E011_2
 E030_1 --> E012_1
 E031_1 --> E013_1
 E012_1 --> E001_5
 E013_1 --> E001_5
 E001_4 --> E001_5
 E011_2 --> E011_3
 E001_5 --> E011_3
 E029_2 --> E011_3
 E014_1 --> E014_2
 E011_3 --> E014_2
 E028_5 --> E014_2
 E004_3 --> E029_1
 E011_2 --> E029_2
 E008_1 --> E030_1
 E010_1 --> E031_1
 E001_5 --> E028_5
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
No additions this round.

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC003` | `starts_together` | `E012.1` | `E012.1` | `E013.1` | `E013.1` |
| `CC004` | `overlaps` | `E011.1` | `E011.3` | `E014.1` | `E014.2` |

## Assets and Presentation Breakdown

Uses the previous object appearances.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A048` | `sealed_order` | This round's original sealed order | `Assets/objects/Ark/relay_station_order.json` |
| `A049` | `east_beacon` | East Beacon | `Assets/objects/Ark/relay_station_beacon.json` |
| `A050` | `west_beacon` | West Beacon | `Assets/objects/Ark/relay_station_beacon.json` |
| `A051` | `radiator` | Radiator | `Assets/objects/Ark/relay_station_cooling.json` |
| `A052` | `request` | Northern Convoy Request Record | `Assets/objects/Ark/relay_station_reception.json` |
| `A053` | `type_beacon` | Beacon type that can each be tuned and finally checked | `Assets/objects/Ark/relay_station_beacon.json` |
