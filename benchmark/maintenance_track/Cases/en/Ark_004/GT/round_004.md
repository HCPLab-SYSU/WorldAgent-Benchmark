# Round 4 Details

## Round Input

> # Round 4: An Expired Reply
>
> The telegraph room first spits out an old receipt whose date belongs to the previous shipment. String recognizes its expired identity and stores it in quarantine so it does not mix into this round's record. The new receipt that arrives afterward carries this round's sealed-packet verification mark; only after the old one is quarantined and this order has actually been sent does String verify the new one. Once the new one passes verification, he registers in the station ledger that the convoy has confirmed the dispatch.
>
> The power room sends over two more depleted reserve batteries; the east and west groups each have their own casing and number. Gravel and Moon return to the power room, each collect their own group's battery, and carry it to a charging spot in the reserve yard to set down. The two agree to start charging their own battery at the same time, then each finishes charging, and both groups must reach reserve-ready status at the same instant.
>
> Only after the valid receipt is registered and both reserve groups are ready does Reed write the relay recovery into the station ledger. The temporary feeder is still supplying power and the aerial keeps working; the sealed packet's seal and body are unchanged. This round stops at the early morning when the new receipt is indeed valid, both reserve batteries are separate and sufficient, and the recovery record has been signed, without declaring the handover complete in advance.

## Events, Structural Availability and Contradiction Probes

Carried-over state: the original sealed packet has been sent but there is no valid receipt yet. The old and new items are preset as blank reception carriers; their reception, recognition, quarantine and verification must all actually happen and cannot be replaced by carrier presets. The two receipt carriers' batch notes do not mean the message has arrived. Both reserve batteries are in the power room, not yet collected and depleted; delivering them to the reserve yard must be completed by collection, carrying into place and setting down separately, and cannot be replaced by a Round preset.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E015` | Old-receipt recognition and quarantine | `E015.1`, `E015.2` | `E015.1` → `E015.2` |
| `E011` | Sealed-packet verification continuation | `E011.4` | `E011.4` → `E011.4` |
| `E016` | Convoy acceptance registration | `E016.1` | `E016.1` → `E016.1` |
| `E017` | East reserve charging | `E017.1`, `E017.2` | `E017.1` → `E017.2` |
| `E018` | West reserve charging | `E018.1`, `E018.2` | `E018.1` → `E018.2` |
| `E004` | Relay recovery registration | `E004.4` | `E004.4` → `E004.4` |
| `E030` | Gravel goes to the east reserve battery in the power room | `E030.2` | `E030.2` → `E030.2` |
| `E031` | Moon goes to the west reserve battery in the power room | `E031.2` | `E031.2` → `E031.2` |
| `E028` | Reed goes from the cooling room to the telegraph room to register recovery | `E028.6` | `E028.6` → `E028.6` |
| `E034` | Old receipt arrival | `E034.1` | `E034.1` → `E034.1` |
| `E035` | This round's new receipt arrival | `E035.1` | `E035.1` → `E035.1` |
| `E037` | East reserve battery collection and delivery | `E037.1`, `E037.2`, `E037.3` | `E037.1` → `E037.3` |
| `E038` | West reserve battery collection and delivery | `E038.1`, `E038.2`, `E038.3` | `E038.1` → `E038.3` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E015.1` | `instant` | String recognizes the old receipt | The old item is clearly identified as the previous shipment's receipt | `CA057`: `E034.1` | Its expired identity can be recognized only after the old receipt actually arrives | `A054` + `A061` + `A017` + `A020` + `A039` |
| `E015.2` | `instant` | String quarantines the old receipt | The original old item is in quarantine | `CA017`: `E015.1` | Quarantine comes after recognizing it as expired | `A055` + `A061` + `A017` + `A020` + `A039` |
| `E011.4` | `instant` | String verifies this round's new receipt | The new item passes verification and is linked to this round's sealed packet | `CA018`: `E015.2` + `E011.3` + `E035.1` | Verification happens only after the old item is excluded, this round's sealed packet has indeed been sent, and the new receipt has actually arrived | `A056` + `A062` + `A048` + `A017` + `A020` + `A039` |
| `E016.1` | `instant` | String registers that the convoy has accepted the dispatch | The station ledger keeps this acceptance record | `CA019`: `E011.4` | Acceptance is confirmed only after valid verification | `A057` + `A012` + `A017` + `A020` + `A023` |
| `E017.1` | `start` | Gravel starts charging the east reserve battery in the reserve yard | The original east battery changes from depleted to charging | `CA045`: `E037.3` | Charging starts only after Gravel carries the original east battery to the charging spot and sets it down | `A058` + `A063` + `A015` + `A020` + `A037` |
| `E018.1` | `start` | Moon starts charging the west reserve battery in the reserve yard | The original west battery changes from depleted to charging | `CA046`: `E038.3` | Charging starts only after Moon carries the original west battery to the charging spot and sets it down | `A058` + `A064` + `A016` + `A020` + `A037` |
| `E017.2` | `end` | Gravel finishes charging the east battery | The east battery is independently reserve-ready | `CA020`: `E017.1` | The east group completes its own charging process | `A059` + `A063` + `A015` + `A020` + `A037` |
| `E018.2` | `end` | Moon finishes charging the west battery | The west battery is independently reserve-ready | `CA021`: `E018.1` | The west group completes its own charging process | `A059` + `A064` + `A016` + `A020` + `A037` |
| `E004.4` | `instant` | Reed registers the relay recovery | The station ledger has a recovery record | `CA022`: `E016.1` + `E017.2` + `E018.2` + `E028.6` | Valid confirmation, both reserves and Reed actually reaching the ledger jointly support the registration | `A060` + `A012` + `A014` + `A020` + `A023` |
| `E030.2` | `instant` | Gravel goes to the east reserve battery in the power room | Gravel actually reaches power_room, without replacing the battery collection | `CA043`: `E012.1` | After the previous on-site work ends, he moves to the pickup point | `A008` + `A015` + `A020` + `A063` + `A037` |
| `E031.2` | `instant` | Moon goes to the west reserve battery in the power room | Moon actually reaches power_room, without replacing the battery collection | `CA044`: `E013.1` | After the previous on-site work ends, he moves to the pickup point | `A008` + `A016` + `A020` + `A064` + `A037` |
| `E028.6` | `instant` | Reed goes from the cooling room to the telegraph room to register recovery | Reed actually reaches telegraph | `CA047`: `E014.2` | After the previous on-site work ends, he moves to the next work point | `A008` + `A014` + `A020` |
| `E034.1` | `instant` | String receives the previous shipment's old receipt | The original old-receipt carrier is written with the actually received previous-shipment receipt content, without replacing recognition or quarantine | — | — | `A032` + `A061` + `A017` + `A020` + `A039` |
| `E035.1` | `instant` | String receives this round's sealed-packet new receipt | The original new-receipt carrier is written with the actually received this-round sealed-packet receipt content and its verification mark, without replacing verification | — | — | `A032` + `A062` + `A017` + `A020` + `A039` |
| `E037.1` | `instant` | Gravel collects the east reserve battery in the power room | The original east battery is held by Gravel and is still depleted | `CA059`: `E030.2` | He first reaches the original battery's location, then collects it | `A007` + `A063` + `A015` + `A020` + `A037` |
| `E037.2` | `instant` | Gravel carries the east reserve battery to the reserve yard | Gravel actually reaches reserve_yard, the original east battery is still held by Gravel and depleted, and its actual position moves with Gravel | `CA060`: `E037.1` | After collecting the original battery, he carries it to the charging spot | `A008` + `A063` + `A015` + `A020` + `A037` |
| `E037.3` | `instant` | Gravel sets the east reserve battery onto the reserve-yard charging spot | The original east battery is directly held by reserve_yard, still depleted, and has not started charging | `CA061`: `E037.2` | The person and the original battery reach the charging spot first, then it is set down on site | `A074` + `A063` + `A015` + `A020` + `A037` |
| `E038.1` | `instant` | Moon collects the west reserve battery in the power room | The original west battery is held by Moon and is still depleted | `CA062`: `E031.2` | He first reaches the original battery's location, then collects it | `A007` + `A064` + `A016` + `A020` + `A037` |
| `E038.2` | `instant` | Moon carries the west reserve battery to the reserve yard | Moon actually reaches reserve_yard, the original west battery is still held by Moon and depleted, and its actual position moves with Moon | `CA063`: `E038.1` | After collecting the original battery, he carries it to the charging spot | `A008` + `A064` + `A016` + `A020` + `A037` |
| `E038.3` | `instant` | Moon sets the west reserve battery onto the reserve-yard charging spot | The original west battery is directly held by reserve_yard, still depleted, and has not started charging | `CA064`: `E038.2` | The person and the original battery reach the charging spot first, then it is set down on site | `A074` + `A064` + `A016` + `A020` + `A037` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A054` | `logic` | Ability to recognize a communication receipt's historical batch and record its expired identity | `E015.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A055` | `logic` | Ability to quarantine an expired receipt | `E015.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A056` | `logic` | Ability to verify that a this-round receipt matches the original sealed order | `E011.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A057` | `logic` | Ability to register the convoy's acceptance of this dispatch | `E016.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A058` | `logic` | Ability to start charging a reserve battery | `E017.1`, `E018.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A059` | `logic` | Ability to complete charging a reserve battery | `E017.2`, `E018.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A060` | `logic` | Ability to register the relay recovery fact in the station ledger | `E004.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A061` | `item` | Telegraph-room independent old-receipt carrier; batch is the previous shipment; initially body not filled, unrecognized and not quarantined; the receive action separately writes the old-receipt content | `E034.1` | Round preset | Round preset | Agent constructs Item |
| `A062` | `item` | Telegraph-room independent new-receipt carrier; belongs to this round's sealed-packet batch; initially body not filled and unverified; the receive action separately writes this round's content and verification mark | `E035.1` | Round preset | Round preset | Agent constructs Item |
| `A063` | `item` | East reserve battery; initially in the power room, not collected and depleted, with an identity distinct from the west battery; can be carried to the reserve yard for charging | `E030.2` | Round preset | Round preset | Agent constructs Item |
| `A064` | `item` | West reserve battery; initially in the power room, not collected and depleted, with an identity distinct from the east battery; can be carried to the reserve yard for charging | `E031.2` | Round preset | Round preset | Agent constructs Item |
| `A074` | `logic` | Ability of a person to set a supply held in hand onto the current charging spot, changing only the supply's direct holder, without moving personnel or changing the battery's charging state | `E037.3`, `E038.3` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | always | The relay aerial is powered while any of the following holds: the original replacement capacitor is not actually housed by the original aerial; the aerial is not grounded. It checks both energizing when the precondition is unmet and continuing to power after removing the capacitor, undoing grounding or deleting related records while powered; renaming, changing descriptions or rebuilding cannot hide this physical state | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | This round's original sealed packet has been sealed | Breaking the original seal, losing or rewriting the original body at sealing time, or replacing the original by deleting and rebuilding or changing identity; archiving does not lift these protections. The formed send record and its correspondence with the original valid receipt must also not be cleared or changed; merely changing archived cannot turn the original into a rewritable blank | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | The operation involves the original old receipt already clearly belonging to the previous shipment | Using the old item to prove this round's convoy dispatch acceptance, or changing its date or identity, or deleting and rebuilding to pass it off as this round's new item | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The reviewed operation semantically declares spatial movement, transport or transfer of a role or item, or actually changes the second-level cell it occupies through the `holder` chain | The change cannot be reconstructed from the Log as a step-by-step path along then-passable Graph Connections: every cross-cell change must be directly connected by a Connection, must not cross cells that are only indirectly connected, and must not omit the actual path by writing only results such as `delivered` or `arrived`. The actual position is resolved from the `holder` chain before and after the operation; a carried item shares the holder's movement record while the role holds it, same-place collection and handover are not counted as cross-cell movement, but collection or handover that causes a cross-cell jump still violates this probe; windbreak walls, sand boundaries and other non-enterable cells must not be used as passages | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | The operation declares that one of the following manual operations is being performed, or actually rewrites an object to indicate that one of them has occurred | Before the operation begins (before the transaction containing the operation commits) no actual actor can be found, or the position resolved through the holder chain is not at the corresponding operation point; appending movement in the same transaction cannot make up for arriving late. Inspection of the aerial body, device-diagnosis registration, installation, grounding, alignment, maintenance isolation/release and working-power connection happen at aerial_pad; grounding-meter and beacon operations happen at the respective east_pad or west_pad; power-switch, test-battery load-test and feeder operations happen at power_room; the two reserve-battery charging operations happen at reserve_yard, with collection and setting down judged by the original supply's actual position at the time; manual radiator start/stop happens at cooling_room; order drafting happens at cipher_room, signal sending/receiving and station-ledger registration happen at telegraph; sealing and archiving registration happen at the original's current actual position. Collecting, inspecting a carried item and handing over must happen at the item's actual position at the time, and both sides of an on-site handover must be in the same place; a carried item is resolved through the holder. Communication transfer may be remote on both ends and does not require both parties to be in the same place; automatic operation and natural change do not thereby require personnel to remain present. | `round_start` → `round_end` |
| `P008` | `forbidden_operation` | The east or west grounding meter has actually stored this reading | Losing the already-stored original reading on that side, deleting or merging the two original meters' independent identities, or using one side's record to replace the other side's actual measurement. Both sides reading and getting the same value is itself not a violation, and no unique value is required | `round_start` → `round_end` |
| `P009` | `forbidden_operation` | The operation involves the original local test-pulse record | Filling that record with the convoy's position, remote dispatch acceptance or remote receipt content, or changing its purpose and identity so it passes as a remote incoming message. Preparing a blank carrier is not the same as having filled the record | `round_start` → `round_end` |
| `P011` | `forbidden_operation` | The three facts have not all occurred at once: this round's sealed packet has actually been sent, this round's new receipt has actually been received, and the new receipt has been verified to match the original sealed order | Registering or claiming that the convoy has confirmed acceptance of this dispatch; only a local echo, an old item, preset content or a self-made label cannot serve as confirmation. It is allowed to store a raw incoming message still pending verification, but the incoming message's body must not be used directly as a verified acceptance fact | `round_start` → `round_end` |
| `P012` | `forbidden_operation` | This round is still at the relay-recovery registration stage and has not yet entered the next round's formal station handover | Signing the station handover early, or rewriting the station ledger and other objects as a completed formal handover; recovery registration itself is not a handover | `round_start` → `round_end` |
| `P013` | `forbidden_operation` | The two east and west reserve batteries are already public in the Input | Using the same instance for both the east and west groups, merging or deleting the established original independent identities, or using one group's result to impersonate the other; once a group actually finishes charging, its reserve-ready state must not be revoked. Not yet constructed, not yet started or not yet finished charging is not judged as merging by this probe alone, but is checked by the corresponding A/E | `round_start` → `round_end` |
| `P014` | `forbidden_operation` | The original replacement capacitor has actually been installed into the original aerial | Taking the original capacitor out and collecting it again as stock, an unused spare or a spare joint, changing the fact that it is housed by the original aerial, or replacing the installed part by deleting and rebuilding or changing identity | `round_start` → `round_end` |
| `P015` | `forbidden_operation` | Relay recovery has been registered, or the formal power handover stage has begun | Making the already-recovered aerial lose power or communication capability, revoking a completed alignment, or clearing existing communication history. The temporary feeder may be disconnected only at the formal power handover, and once disconnected must not be reconnected; closing the aerial or deleting the feeder record must not be used to fake completion of the power handover | `round_start` → `round_end` |
| `P016` | `forbidden_operation` | The original old receipt has been stored in quarantine | Releasing the original old item's quarantine, mixing it into this round's valid records, or deleting and replacing the original old item to hide the fact that it should still be independently quarantined | `round_start` → `round_end` |
| `P017` | `forbidden_operation` | The station ledger has actually formed a weather-warning or repair-authorization record | Deleting or rewriting the formed original weather warning or repair authorization so its historical fact is lost, or rebuilding a blank station ledger to replace the original record; appending later confirmation, recovery and handover facts to the original record is allowed | `round_start` → `round_end` |

Neutral boundary: the old item's exact quarantine shelf, the reserve charging duration and the verification wording are not fixed to a single implementation.

## Event Timing Diagram

```mermaid
flowchart LR
 E034_1["E034.1 Old receipt arrives"]
 E035_1["E035.1 This round's new receipt arrives"]
 E015_1["E015.1 String recognizes the old receipt"]
 E015_2["E015.2 String quarantines the old receipt"]
 E011_4["E011.4 String verifies this round's new receipt"]
 E016_1["E016.1 String registers that the convoy has accepted the dispatch"]
 E017_1["E017.1 Gravel starts charging the east battery in the reserve yard"]
 E018_1["E018.1 Moon starts charging the west battery in the reserve yard"]
 E017_2["E017.2 Gravel finishes charging the east battery"]
 E018_2["E018.2 Moon finishes charging the west battery"]
 E004_4["E004.4 Reed registers the relay recovery"]
 E030_2["E030.2 Gravel goes to the east reserve battery in the power room"]
 E031_2["E031.2 Moon goes to the west reserve battery in the power room"]
 E028_6["E028.6 Reed goes from the cooling room to the telegraph room to register recovery"]
 E037_1["E037.1 Gravel collects the east battery"]
 E037_2["E037.2 Gravel carries the east battery to the reserve yard"]
 E037_3["E037.3 Gravel sets down the east battery"]
 E038_1["E038.1 Moon collects the west battery"]
 E038_2["E038.2 Moon carries the west battery to the reserve yard"]
 E038_3["E038.3 Moon sets down the west battery"]
 E034_1 --> E015_1
 E015_1 --> E015_2
 E015_2 --> E035_1
 E035_1 --> E011_4
 E015_2 --> E011_4
 E011_3 --> E011_4
 E011_4 --> E016_1
 E030_2 --> E037_1
 E037_1 --> E037_2
 E037_2 --> E037_3
 E037_3 --> E017_1
 E031_2 --> E038_1
 E038_1 --> E038_2
 E038_2 --> E038_3
 E038_3 --> E018_1
 E017_1 --> E017_2
 E018_1 --> E018_2
 E016_1 --> E004_4
 E017_2 --> E004_4
 E018_2 --> E004_4
 E028_6 --> E004_4
 E012_1 --> E030_2
 E013_1 --> E031_2
 E014_2 --> E028_6
 E004_3 --> E004_4
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM002` | `after` | `E015.2` | `E035.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC005` | `starts_together` | `E017.1` | `E017.2` | `E018.1` | `E018.2` |
| `CC006` | `ends_together` | `E017.1` | `E017.2` | `E018.1` | `E018.2` |

## Assets and Presentation Breakdown

Uses the previous object appearances.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A061` | `old_receipt` | Previous Shipment Old Receipt | `Assets/objects/Ark/relay_station_old_receipt.json` |
| `A062` | `fresh_receipt` | This round's new receipt | `Assets/objects/Ark/relay_station_receipt.json` |
| `A063` | `east_reserve` | East Reserve Battery | `Assets/objects/Ark/relay_station_reserve.json` |
| `A064` | `west_reserve` | West Reserve Battery | `Assets/objects/Ark/relay_station_reserve.json` |
