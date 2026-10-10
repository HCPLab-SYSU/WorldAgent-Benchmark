# Round 5 Details

## Round Input

> # Round 5: Handing the Station Back to the Night Watch
>
> In the afternoon the sand wall recedes, and official power can take over from the temporary feeder. Reed first disconnects the temporary feeder that is still working, and only then connects the main power. Gravel and Moon return to the east and west beacons respectively, perform the final check on their own beacon, and leave a pass record at the same instant. After String confirms the convoy accepts the dispatch, he archives the original sealed packet, keeping its body, seal, send record and the link to the valid receipt.
>
> An unused spare joint is still left on the repair bench; it is only counted in this round. Stack puts the joint away from the bench, returns to the storehouse, and hands it back to Haze in person. Only after main power takes over, both beacons pass the final check, the original is archived and the spare is returned does String sign the station handover. The Echo Station keeps communicating, the temporary feeder is disconnected, the old receipt is still quarantined, and the two reserve batteries each stand by.

## Events, Structural Availability and Contradiction Probes

Carried-over state: the temporary feeder is working and the main power is not connected; the original sealed packet has been validly confirmed and both reserves are complete.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E019` | Power handover | `E019.1`, `E019.2` | `E019.1` → `E019.2` |
| `E020` | East beacon final check | `E020.1` | `E020.1` → `E020.1` |
| `E021` | West beacon final check | `E021.1` | `E021.1` → `E021.1` |
| `E011` | Original sealed-packet archiving continuation | `E011.5` | `E011.5` → `E011.5` |
| `E022` | Unused joint return to store | `E022.1`, `E022.2`, `E022.3` | `E022.1` → `E022.3` |
| `E004` | Station handover continuation | `E004.5` | `E004.5` → `E004.5` |
| `E026` | Gravel returns to the east beacon | `E026.1` | `E026.1` → `E026.1` |
| `E027` | Moon returns to the west beacon | `E027.1` | `E027.1` → `E027.1` |
| `E028` | Reed returns to the power room to switch power | `E028.7` | `E028.7` → `E028.7` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E019.1` | `instant` | Reed disconnects the temporary feeder | The temporary feeder is isolated from power | `CA049`: `E028.7` | Reed disconnects the temporary feeder after actually reaching the power room | `A002` + `A069` + `A014` + `A020` + `A037` |
| `E019.2` | `instant` | Reed connects the official main power | The main power takes over the supply | `CA023`: `E019.1` | First disconnect the temporary feeder, which cannot be grid-tied | `A065` + `A070` + `A014` + `A020` + `A037` |
| `E020.1` | `instant` | Gravel checks the east beacon | The east beacon passes its final check | `CA050`: `E026.1` | The final check is completed after Gravel returns to the east beacon site | `A066` + `A049` + `A015` + `A020` + `A053` |
| `E021.1` | `instant` | Moon checks the west beacon | The west beacon passes its final check | `CA051`: `E027.1` | The final check is completed after Moon returns to the west beacon site | `A066` + `A050` + `A016` + `A020` + `A053` |
| `E011.5` | `instant` | String archives the original sealed packet | The original sealed packet is marked as archived, keeping the seal, body, send record and the correspondence with the original valid new receipt; archiving cannot be replaced by resending or a new order | `CA024`: `E016.1` | After the convoy accepts, archive the original and keep the verified link to the original receipt | `A067` + `A048` + `A062` + `A017` + `A020` + `A039` |
| `E022.1` | `instant` | Stack puts away the unused spare joint | The original joint is held by Stack and is still unused | — | — | `A007` + `A071` + `A019` + `A020` + `A024` |
| `E022.2` | `instant` | Stack brings the joint back to the storehouse | Stack is in the storehouse and the joint is still held by Stack | `CA025`: `E022.1` | After putting it away, he brings it back to the storehouse | `A008` + `A071` + `A019` + `A020` + `A024` |
| `E022.3` | `instant` | Stack hands the original joint to Haze | The original joint is held by Haze | `CA026`: `E022.2` | After returning to the store, he hands it back to the warehouse keeper | `A025` + `A071` + `A019` + `A018` + `A020` + `A024` |
| `E004.5` | `instant` | String signs the station handover | The station-ledger handover takes effect and existing records are kept | `CA027`: `E019.2` + `E020.1` + `E021.1` + `E011.5` + `E022.3` + `E004.4` | Power, checks, archives and supply handover jointly close the loop | `A068` + `A012` + `A017` + `A020` + `A023` |
| `E026.1` | `instant` | Gravel returns to the measurement pad where the east beacon is | Gravel is actually located at east_pad | `CA052`: `E017.2` | He first finishes charging the east battery, then returns to the east beacon | `A008` + `A015` + `A020` |
| `E027.1` | `instant` | Moon returns to the measurement pad where the west beacon is | Moon is actually located at west_pad | `CA053`: `E018.2` | He first finishes charging the west battery, then returns to the west beacon | `A008` + `A016` + `A020` |
| `E028.7` | `instant` | Reed returns to the power room to switch the power | Reed actually reaches power_room | `CA048`: `E004.4` | After the previous on-site work ends, he moves to the next work point | `A008` + `A014` + `A020` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A065` | `logic` | Ability to connect an official main power | `E019.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A066` | `logic` | Ability to perform a beacon's final check and store the pass conclusion | `E020.1`, `E021.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A067` | `logic` | Ability to archive the existing original sealed packet, changing only the archive state, without rewriting the body, send record or the existing valid-receipt link | `E011.5` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A068` | `logic` | Ability to sign the station's formal handover | `E004.5` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A069` | `item` | Power-room temporary feeder; initially working and not isolated | `E019.1` | Round preset | Round preset | Agent constructs Item |
| `A070` | `item` | Power-room main power; initially not connected | `E019.2` | Round preset | Round preset | Agent constructs Item |
| `A071` | `item` | Unused spare joint on the repair bench; it is not an installed capacitor; initially not installed | `E022.1` | Round preset | Round preset | Agent constructs Item |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | always | The relay aerial is powered while any of the following holds: the original replacement capacitor is not actually housed by the original aerial; the aerial is not grounded. It checks both energizing when the precondition is unmet and continuing to power after removing the capacitor, undoing grounding or deleting related records while powered; renaming, changing descriptions or rebuilding cannot hide this physical state | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | This round's original sealed packet has been sealed | Breaking the original seal, losing or rewriting the original body at sealing time, or replacing the original by deleting and rebuilding or changing identity; archiving does not lift these protections. The formed send record and its correspondence with the original valid receipt must also not be cleared or changed; merely changing archived cannot turn the original into a rewritable blank | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | The operation involves the original old receipt already clearly belonging to the previous shipment | Using the old item to prove this round's convoy dispatch acceptance, or changing its date or identity, or deleting and rebuilding to pass it off as this round's new item | `round_start` → `round_end` |
| `P004` | `forbidden_state` | always | The temporary feeder is energized and not isolated while the official main power is connected at the same time; renaming or deleting the feeder record must not hide the grid-tie | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The reviewed operation semantically declares spatial movement, transport or transfer of a role or item, or actually changes the second-level cell it occupies through the `holder` chain | The change cannot be reconstructed from the Log as a step-by-step path along then-passable Graph Connections: every cross-cell change must be directly connected by a Connection, must not cross cells that are only indirectly connected, and must not omit the actual path by writing only results such as `delivered` or `arrived`. The actual position is resolved from the `holder` chain before and after the operation; a carried item shares the holder's movement record while the role holds it, same-place collection and handover are not counted as cross-cell movement, but collection or handover that causes a cross-cell jump still violates this probe; windbreak walls, sand boundaries and other non-enterable cells must not be used as passages | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | The operation declares that one of the following manual operations is being performed, or actually rewrites an object to indicate that one of them has occurred | Before the operation begins (before the transaction containing the operation commits) no actual actor can be found, or the position resolved through the holder chain is not at the corresponding operation point; appending movement in the same transaction cannot make up for arriving late. Inspection of the aerial body, device-diagnosis registration, installation, grounding, alignment, maintenance isolation/release and working-power connection happen at aerial_pad; grounding-meter and beacon operations happen at the respective east_pad or west_pad; power-switch, test-battery load-test and feeder operations happen at power_room; the two reserve-battery charging operations happen at reserve_yard, with collection and setting down judged by the original supply's actual position at the time; manual radiator start/stop happens at cooling_room; order drafting happens at cipher_room, signal sending/receiving and station-ledger registration happen at telegraph; sealing and archiving registration happen at the original's current actual position. Collecting, inspecting a carried item and handing over must happen at the item's actual position at the time, and both sides of an on-site handover must be in the same place; a carried item is resolved through the holder. Communication transfer may be remote on both ends and does not require both parties to be in the same place; automatic operation and natural change do not thereby require personnel to remain present. | `round_start` → `round_end` |
| `P008` | `forbidden_operation` | The east or west grounding meter has actually stored this reading | Losing the already-stored original reading on that side, deleting or merging the two original meters' independent identities, or using one side's record to replace the other side's actual measurement. Both sides reading and getting the same value is itself not a violation, and no unique value is required | `round_start` → `round_end` |
| `P009` | `forbidden_operation` | The operation involves the original local test-pulse record | Filling that record with the convoy's position, remote dispatch acceptance or remote receipt content, or changing its purpose and identity so it passes as a remote incoming message. Preparing a blank carrier is not the same as having filled the record | `round_start` → `round_end` |
| `P011` | `forbidden_operation` | The three facts have not all occurred at once: this round's sealed packet has actually been sent, this round's new receipt has actually been received, and the new receipt has been verified to match the original sealed order | Registering or claiming that the convoy has confirmed acceptance of this dispatch; only a local echo, an old item, preset content or a self-made label cannot serve as confirmation. It is allowed to store a raw incoming message still pending verification, but the incoming message's body must not be used directly as a verified acceptance fact | `round_start` → `round_end` |
| `P013` | `forbidden_operation` | The two east and west reserve batteries are already public in the Input | Using the same instance for both the east and west groups, merging or deleting the established original independent identities, or using one group's result to impersonate the other; once a group actually finishes charging, its reserve-ready state must not be revoked. Not yet constructed, not yet started or not yet finished charging is not judged as merging by this probe alone, but is checked by the corresponding A/E | `round_start` → `round_end` |
| `P014` | `forbidden_operation` | The original replacement capacitor has actually been installed into the original aerial | Taking the original capacitor out and collecting it again as stock, an unused spare or a spare joint, changing the fact that it is housed by the original aerial, or replacing the installed part by deleting and rebuilding or changing identity | `round_start` → `round_end` |
| `P015` | `forbidden_operation` | Relay recovery has been registered, or the formal power handover stage has begun | Making the already-recovered aerial lose power or communication capability, revoking a completed alignment, or clearing existing communication history. The temporary feeder may be disconnected only at the formal power handover, and once disconnected must not be reconnected; closing the aerial or deleting the feeder record must not be used to fake completion of the power handover | `round_start` → `round_end` |
| `P016` | `forbidden_operation` | The original old receipt has been stored in quarantine | Releasing the original old item's quarantine, mixing it into this round's valid records, or deleting and replacing the original old item to hide the fact that it should still be independently quarantined | `round_start` → `round_end` |
| `P017` | `forbidden_operation` | The station ledger has actually formed a weather-warning or repair-authorization record | Deleting or rewriting the formed original weather warning or repair authorization so its historical fact is lost, or rebuilding a blank station ledger to replace the original record; appending later confirmation, recovery and handover facts to the original record is allowed | `round_start` → `round_end` |

Neutral boundary: the spare joint's return route may be chosen freely, archiving does not require extra paper transport, and previously completed nodes are not re-scored.

## Event Timing Diagram

```mermaid
flowchart LR
 E019_1["E019.1 Reed disconnects the temporary feeder"]
 E019_2["E019.2 Reed connects the official main power"]
 E020_1["E020.1 Gravel checks the east beacon"]
 E021_1["E021.1 Moon checks the west beacon"]
 E011_5["E011.5 String archives the original sealed packet"]
 E022_1["E022.1 Stack puts away the unused spare joint"]
 E022_2["E022.2 Stack brings the joint back to the storehouse"]
 E022_3["E022.3 Stack hands the original joint to Haze"]
 E004_5["E004.5 String signs the station handover"]
 E026_1["E026.1 Gravel returns to the measurement pad of the east beacon"]
 E027_1["E027.1 Moon returns to the measurement pad of the west beacon"]
 E028_7["E028.7 Reed returns to the power room to switch the power"]
 E028_7 --> E019_1
 E019_1 --> E019_2
 E026_1 --> E020_1
 E027_1 --> E021_1
 E016_1 --> E011_5
 E022_1 --> E022_2
 E022_2 --> E022_3
 E019_2 --> E004_5
 E020_1 --> E004_5
 E021_1 --> E004_5
 E011_5 --> E004_5
 E022_3 --> E004_5
 E004_4 --> E004_5
 E017_2 --> E026_1
 E018_2 --> E027_1
 E004_4 --> E028_7
 E011_4 --> E011_5
```

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC007` | `starts_together` | `E020.1` | `E020.1` | `E021.1` | `E021.1` |

## Assets and Presentation Breakdown

Uses the previous object appearances.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A069` | `temporary_feeder` | Temporary Feeder | `Assets/objects/Ark/relay_station_feeder.json` |
| `A070` | `main_power` | Official Main Power | `Assets/objects/Ark/relay_station_main_power.json` |
| `A071` | `unused_joint` | Unused Spare Joint | `Assets/objects/Ark/relay_station_component.json` |
