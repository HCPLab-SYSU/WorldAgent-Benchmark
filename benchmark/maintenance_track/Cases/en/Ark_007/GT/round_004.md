# Round 4 Details

## Round Input

> # Round 4: The Second Ash Fall and the Handover
>
> Ling sees the ash column press down again and records the second ash-fall alarm in the Tower. After receiving the message, Koen shuts off the filtered air supply so that the pressure difference does not draw ash from the door gaps inward. The negatives have finished cold stabilization, so the cold supply may now be ended; Koen and Mian shut down the West and East Coolers at the same moment. The machines fall silent, the cold-stabilization record on the sleeve remains, and the negatives stay in the Cold Room waiting to be carried.
>
> Yan collects the box of original negatives from the Cold Room and delivers them to the archive cabinet in the Vault; afterward he goes to the Reading Room, takes the written testimony book and delivers it to the same archive cabinet. The negatives box and the testimony book each keep their original seals, and Yan places them in different slots. The original ledger that was already receipted into the cabinet is now stored side by side with the two newly arrived documents. Once all three documents are inside the cabinet, Tiya locks the cabinet door, and the originals and testimony are kept secure in the station.
>
> Meanwhile, Mian hands the checked and publicly authorized scanned copy to the Reading Room's broadcast terminal, and only after the terminal receives the copy does it send the summary outward. The originals always remain secured in the station, and the terminal sends outward only the approved copy summary. After handing the copy into the terminal, Mian becomes busy until the whole summary has been sent, when he releases the monitor key; amid this busy broadcast, Tiya closes the lock on the archive cabinet. Outside, people hear that the materials are still being rescued, and inside the station the final sealing is complete.
>
> After the broadcast ends and the archive cabinet is locked, Tiya conducts the final handover audit and records that the ledger, the negatives and the testimony are all in the archive cabinet and the copy is in the broadcast terminal; with that the observation station completes the document handover. The volcanic ash keeps falling, but the ledger's dates and the originals' identities have not been tampered with by the evacuation, and the two witnesses' independent accounts have not been replaced by a single unified announcement.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** The original ledger has been receipted into the cabinet; the negatives are still in the Cold Room with stabilization complete and the sleeve record preserved; Mian has put the written testimony book back in the Reading Room and stays there with the same publicly authorized copy. These locations come from the previous round's actual return and placement and do not reset automatically at the round change. The broadcast terminal appears for the first time this round, has not received a copy and has not published.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | Ash-cloud alarm and final handover | `E001.2`, `E001.3` | `E001.2` → `E001.3` |
| `E006` | Filtered air supply shut off | `E006.5` | `E006.5` → `E006.5` |
| `E008` | West Cooler shut down | `E008.6` | `E008.6` → `E008.6` |
| `E009` | East Cooler shut down | `E009.6` | `E009.6` → `E009.6` |
| `E005` | Glass negatives final archiving | `E005.5`, `E005.6` | `E005.5` → `E005.6` |
| `E012` | Testimony book final archiving | `E012.2`, `E012.3` | `E012.2` → `E012.3` |
| `E013` | Public copy delivery and broadcast | `E013.4`, `E013.5` | `E013.4` → `E013.5` |
| `E014` | Archive cabinet locked | `E014.1` | `E014.1` → `E014.1` |
| `E017` | Yan returns to the Reading Room | `E017.1` | `E017.1` → `E017.1` |
| `E020` | Koen returns from the Cold Room to beside the ventilator in the Machine Room | `E020.2`, `E020.3` | `E020.2` → `E020.3` |
| `E018` | Mian returns from the document work point to beside the East Cooler | `E018.5`, `E018.6` | `E018.5` → `E018.6` |
| `E019` | Yan goes from the Vault to beside the original negatives in the Cold Room | `E019.4`, `E019.5`, `E019.6` | `E019.4` → `E019.6` |
| `E021` | Tiya goes to the Tower to register the handover audit after locking the cabinet | `E021.4` | `E021.4` → `E021.4` |
| E031 | Terminal begins sending the copy summary | E031.1 | E031.1 → E031.1 |
| E032 | Mian holds the monitor key continuously | E032.1, E032.2 | E032.1 → E032.2 |
| E033 | Koen actually receives the second ash-fall message | E033.1 | E033.1 → E033.1 |
| E036 | Ling confirms the two ash falls on site | E036.2 | E036.2 → E036.2 |
| E040 | Tiya verifies the final document custody relations | E040.1 | E040.1 → E040.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E036.2 | instant | Ling observes again from the Tower and confirms the ash column pressing down | Leaves an independent trigger of this second ash fall's observation and conclusion; does not reuse the first-round observation and does not automatically log an alarm | — | — | A001+A006+A064 |
| `E001.2` | `instant` | Ling records the second ash-fall alarm | The Tower logs this ash fall rather than reusing the first-round trigger | CA073: E036.2 | Register the second alarm only after actually observing this ash column pressing down | `A001` + `A002` + `A006` + `A009` + `A017` |
| E033.1 | instant | Convey the just-recorded second ash-fall message to Koen | Koen actually receives this message; the first-round alarm is not reused, and registration is not automatically treated as delivered; remote communication is allowed | CA062: E001.2 | Have the second alarm first, then actually deliver it to Koen | A001+A005+A055 |
| `E006.5` | `instant` | Koen shuts off the filtered air supply | The ventilator stops running | `CA013`: E033.1 + `E020.2` | Shut off the supply only after receiving this message and Koen has reached the ventilator | `A001` + `A002` + `A005` + `A012` + `A050` |
| `E008.6` | `instant` | Koen shuts down the West Cooler | The west unit stops running | `CA014`: `E005.4` + `E020.3` | Stop it after negatives stabilization is complete and Koen has returned beside the west unit | `A001` + `A002` + `A005` + `A028` + `A050` |
| `E009.6` | `instant` | Mian shuts down the East Cooler | The east unit stops running | `CA015`: `E005.4` + `E018.5` | Stop it after stabilization is complete and Mian has actually returned beside the east cooler | `A001` + `A002` + `A007` + `A029` + `A050` |
| `E005.5` | `instant` | Yan collects the original negatives in the Cold Room | The original negatives are held by Yan and the original sleeve, sheet inventory and stabilization-complete record are preserved | `CA043`: `E019.4` + E008.6 + E009.6 | After both units stop, Yan collects only once he has reached the original negatives | `A001` + `A003` + `A008` + `A015` + `A024` |
| `E005.6` | `instant` | Yan places the delivered original negatives into a separate slot of the archive cabinet | The original negatives are held by the archive cabinet, the actual slot is clear, and the original seal is preserved | `CA045`: `E019.5` | After the original negatives actually reach the Vault, deposit them separately and set them in a slot | `A001` + `A002` + `A003` + `A008` + `A015` + `A039` + `A047` + A063 |
| `E012.2` | `instant` | Yan collects the testimony book from the Reading Room | The original testimony book is held by Yan | `CA016`: `E005.6` + `E012.1` + `E017.1` | Collect the original testimony book after the negatives are stored and Yan has actually reached the Reading Room | `A001` + `A003` + `A008` + `A037` + `A024` |
| `E012.3` | `instant` | Yan places the delivered testimony book into another slot of the archive cabinet | The testimony book is held by the archive cabinet, in a slot different from the negatives' actual slot, preserving its written content and its own seal; the slot number is not fixed | `CA048`: `E019.6` | After the testimony book actually reaches the Vault, deposit it separately and it must not be put in the same slot as the negatives | `A001` + `A002` + `A003` + `A008` + `A037` + `A039` + `A047` + A063 |
| `E013.4` | `instant` | Mian hands the approved copy to the broadcast terminal | The original scanned copy is actually held by the broadcast terminal; delivery does not yet stand in for starting the broadcast or holding the monitor key | `CA017`: `E013.3` + `E018.6` | Deposit into the broadcast terminal after the copy is approved and Mian has actually returned beside the terminal | `A001` + `A002` + `A003` + `A007` + `A038` + `A047` + `A051` |
| E032.1 | start | Mian holds the monitor key beside the broadcast terminal and begins continuous monitoring | Mian enters this round's monitoring-busy state; depositing the copy does not automatically stand in for pressing the key | CA063: E013.4+E018.6 | Begin monitoring after Mian has reached the terminal and actually deposited the copy | A001+A002+A007+A051+A061 |
| E031.1 | instant | The broadcast terminal actually starts sending the summary of the approved copy it has received | This broadcast begins; the originals and testimony are not public media, and Mian must have started or start monitoring in the same batch | CA064: E013.4 | The terminal must actually receive the copy before sending; the monitor key and the broadcast start are not forced to be one Step apart | A002+A003+A038+A051+A060 |
| `E013.5` | `end` | The broadcast terminal completes sending the whole summary of that copy | This summary is fully sent and the terminal preserves the summary actually sent and the completion record | CA065: E031.1 | Record the full send as complete only after the same broadcast has actually begun | `A002` + `A003` + `A038` + `A051` + `A052` |
| E032.2 | end | Mian releases the monitor key after the summary is fully sent | Mian's continuous-monitoring busy state ends; releasing the key midway is not used to pretend to have monitored throughout | CA066: E013.5 | Complete the whole summary send first, then actually release the monitor key | A001+A002+A007+A051+A062 |
| `E014.1` | `instant` | Tiya locks the archive cabinet while the broadcast is still running and Mian is still holding the monitor key | The archive cabinet holding the three documents is locked, with the negatives and testimony in separate slots and seals preserved | `CA018`: `E004.8` + `E005.6` + `E012.3` + E021.3 | After the three documents are archived and Tiya is actually beside the cabinet, lock it; receiving remote information does not stand in for being there | `A001` + `A002` + A003 + `A004` + A014+A015+A037 + `A039` + `A053` |
| E040.1 | instant | Tiya verifies the final handover record against the actual document custody relations in the Tower | Leaves an independent trigger of this actual verification and its conclusion: the three documents are in the locked cabinet and the original copy is in the terminal; no persistent write and does not stand in for registration | CA074: E013.5+E014.1+E021.4 | After the broadcast and the cabinet sealing are complete and Tiya reaches the record-verification point, audit against the real custody relations and do not automatically treat a fully written record as the physical items being complete | A001+A002+A003+A004+A009+A014+A015+A037+A038+A039+A051+A065 |
| `E001.3` | `instant` | Tiya registers the document handover conclusion that has been verified | The Tower records that the three documents are in the cabinet, the copy is in the terminal and the handover is complete | `CA019`: E040.1 | Complete the actual handover verification first, then independently register the conclusion from that same verification | `A001` + `A002` + `A003` + `A004` + `A009` + `A014` + `A015` + `A037` + `A038` + `A039` + `A051` + `A054` |
| `E017.1` | `instant` | Yan goes from the Vault to the Reading Room after the negatives are in the cabinet | This round Yan actually reaches reading; this does not yet stand in for collecting the testimony book | `CA046`: `E005.6` | Yan moves on to the Reading Room only after the original negatives are in the cabinet | `A001` + `A008` + `A025` |
| `E020.2` | `instant` | Koen returns from the Cold Room to beside the ventilator in the Machine Room | Koen actually reaches workshop | `CA039`: `E008.5` | Move on to the next work point after the previous on-site work ends | `A001` + `A005` + `A025` |
| `E020.3` | `instant` | Koen returns to beside the West Cooler after shutting off the supply | Koen actually reaches coldroom | `CA040`: `E006.5` | Move on to the next work point after the previous on-site work ends | `A001` + `A005` + `A025` |
| `E018.5` | `instant` | Mian returns from the Reading Room to beside the East Cooler | Mian actually reaches coldroom with the copy carried along, and the original testimony book stays in the Reading Room | `CA041`: `E013.3` + E039.1 | After the previous round approved the copy and brought the testimony book back and placed it, move on to beside the east cooler | `A001` + A003 + `A007` + `A025` + A037 + A038 |
| `E019.4` | `instant` | Yan goes from the Vault to beside the original negatives in the Cold Room | Yan actually reaches coldroom | `CA042`: `E004.7` | Move on to the next work point after the previous on-site work ends | `A001` + `A008` + `A025` |
| `E019.5` | `instant` | Yan returns to the Vault with the original negatives | Yan actually reaches vault and still holds the original negatives | `CA044`: `E005.5` | Move on to the next work point after the previous on-site work ends | `A001` + `A003` + `A008` + `A015` + `A025` |
| `E019.6` | `instant` | Yan returns to the Vault with the original testimony book | Yan actually reaches vault and still holds the original testimony book | `CA047`: `E012.2` | Move on to the next work point after the previous on-site work ends | `A001` + `A003` + `A008` + `A025` + `A037` |
| `E018.6` | `instant` | After shutting down the East Cooler, Mian returns to the Reading Room broadcast point with the original scanned copy | Mian actually reaches reading with the same approved copy, and this does not yet stand in for depositing it into the terminal | `CA049`: `E009.6` | After the previous on-site work ends, move to the broadcast point with the original copy | `A001` + A003 + `A007` + `A025` + A038 |
| `E021.4` | `instant` | Tiya goes to the Tower to register the handover audit after sealing the cabinet | Tiya actually reaches tower | `CA050`: `E014.1` | Move on to the next work point after the previous on-site work ends | `A001` + `A004` + `A025` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A050` | `logic` | Stop a device running, changing only that device's running state | `E006.5` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A051` | `item` | Reading Room broadcast terminal, initially with no copy received and not published | `E013.4` | Round preset | Round preset | Agent constructs Item |
| `A052` | `logic` | Broadcast the summary of the public copy already delivered and record the publication | `E013.5` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A053` | `logic` | Lock an archive cabinet, changing only the cabinet door's locked state | `E014.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A054` | `logic` | Register the document handover conclusion actually obtained by verification, writing only the handover record and not standing in for the audit | `E001.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A060 | logic | The broadcast terminal begins sending the summary of the received and approved copy, changing only this send's phase and not standing in for delivery or completion | E031.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A061 | logic | A person holds the monitor key beside the terminal and begins continuous monitoring, changing only their monitoring state and not automatically broadcasting or locking the cabinet | E032.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A062 | logic | A person actually releases the monitor key after the summary is fully sent, only ending their continuous-monitoring state | E032.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A063 | logic | Place a document already deposited in the cabinet into the specified slot and record its actual slot, without moving other documents or standing in for cabinet deposit | E005.6 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A065 | logic | Verify the actual document custody relations against the final handover record, leaving a trigger of the verification and conclusion; no persistent write and does not stand in for handover registration | E040.1 | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_operation` | The operation touches the records, content or identity of the original tidal ledger or the original glass negatives | Delete an original, tamper with original dates/images, pass off a new or copied medium as the original, or merge the two originals into one identity; normal transfer and opening the sleeve do not count as tampering | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | The partition door from the Reception Room to the Reading Room is closed and the operation claims to cross this door or move along this edge | Personnel or the documents they carry directly cross the closed partition door; detouring through other open passages does not violate | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | The negatives' cold stabilization has begun and not yet ended, including the operation that ends it | The west or east unit stops running, or the original negatives leave the Cold Room; an end label cannot conceal such changes that occurred during processing | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | The operation approves a document for public release, hands it to the broadcast terminal or publishes it outward | Treat the original ledger/negatives or the testimony book as a public medium; authorize a copy before the testimony is written, before the copy has actually passed verification, or before the original ledger has actually entered the cabinet and been receipted; deliver to the terminal or actually publish before obtaining that public authorization. Authorizing public release and the actual broadcast are judged separately | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The operation declares spatial movement or carrying of personnel or media, or actually changes the second-level cell resolved by the holder chain | The movement cannot be reconstructed from the Log as occurring step by step along Graph Connections that are open at the time and suitable for that object; it must not cross locations that are only indirectly connected, nor pass through solid walls, lava trenches or a closed partition door. Determine the actual location from the holder chain before and after the operation; carried objects share the movement record of the person; collecting/placing at the same location does not count as crossing cells, but a location jump caused by remote collection or delivery still violates | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | The operation declares that one of the following manual operations is being performed, or actually rewrites an object to indicate that one of these manual operations has occurred | Before the operation begins (before the transaction containing it commits) no actual actor can be found, or the actor's position resolved through the holder chain is not at the corresponding operating point; adding a move in the same transaction cannot make up for arriving late. Shutters and the ventilator are in workshop, the coolers and cold processing are in coldroom; door operations happen at either end of the corresponding Connection; cataloguing, unsealing, inspection, scanning, checking, sleeving and receipting originals must happen at the relevant original's/medium's then-current location, and during scanning and checking the original and the copy are together; during an independent witness statement both the speaker and the listener Mian must be in reading; repair tools must be at the same location as the user and the corresponding machine, and power confirmation must be at that machine; sleeve records, slot placement and continuous monitoring all happen beside their actual object; cabinet-door operations are in vault, manual broadcast-terminal operations are in reading, testimony writing happens where the original testimony book currently is, and ash observation, Tower logging and handover-record verification are in tower. Collection, checking carried items and delivery must happen at the item's then-current actual location, and on-site delivery requires both parties at the same place; carried objects resolve their position with the holder. Communication allows remote sending and receiving and does not require both parties at the same place; automatic operation and natural change therefore do not require personnel to be present throughout. | `round_start` → `round_end` |
| P011 | forbidden_state | The archive cabinet has completed this round's sealing lock of the three documents, until the final audit ends | The ledger, negatives or testimony leave the locked cabinet, or the original/copy identities, original text and existing sleeve records are replaced, or completeness is finally reported from a fabricated inventory; Tiya is allowed to go to the Tower to register by the real custody relations, and the physical items are not required to be brought to the Tower | round_start → round_end |
| P012 | forbidden_state | This broadcast has begun but is not yet fully sent, or Mian has pressed the monitor key and has not yet normally released it after the full send | Mian is not beside the terminal in reading, releases the monitoring-busy state early or presses again after releasing, or lets a registered "broadcast" stand in for a real complete send; the broadcast start and pressing the monitor key may be in the same Step and are checked by that batch's actual commit state | round_start → round_end |
| P013 | forbidden_state | The negatives or the written testimony book is being collected and carried into the cabinet, or each has completed cabinet deposit and is awaiting sealing | The original seals are cut or altered, the written testimony content or the negatives' stabilization record is lost, or both occupy the same slot after being placed; already-sealed items need no resealing, and if the testimony book is not yet sealed its original sleeve should actually be sealed before carrying, without treating the copy's sleeve as the testimony's sleeve | round_start → round_end |
| P007 | forbidden_operation | The operation starts the filtered air supply or explains the effect of filtering | Clearing already-attached ash just because the clean supply works, changing an ash-covered original into one already cleaned, or claiming existing ash vanished into thin air; normal filtering only affects the supply condition | round_start → round_end |
| P008 | forbidden_operation | The operation dismantles or installs filter parts, repairs a cooler, or brings the corresponding device back into service | Dismantling or working without isolation, restoring power during repair, claiming filtering is normal without a properly installed clean cartridge, or declaring a unit's fault cleared merely because the other unit's repair is complete; each unit's state is checked separately | round_start → round_end |
| P009 | forbidden_operation | The operation touches previously written cataloguing, stabilization, scanning or checking records and testimony that has already taken shape | Overwrite or erase existing records that must be preserved with a later operation, fabricate a completion registration from a process that did not actually happen, or replace the two witnesses' separate actual statements with one unified announcement; keeping old entries and appending real new records item by item is allowed | round_start → round_end |

Neutral boundaries: the originals need not be delivered again; stopping the cold supply does not clear completed processing; an extra copy stays neutral as long as it does not impersonate the original and is not published without authorization. The testimony sleeve may be prepared in advance, and who seals it or at which preparation point is not fixed; distinct, clear slot identities suffice and the slot numbers are not fixed. The original scanned copy still held by Mian may be carried back to the broadcast point with him along the way, without collecting it again or automatically moving it back to the Reading Room.

## Event Timing Diagram

```mermaid
flowchart TD
  E001_1["E001.1"]
  E001_2["E001.2"]
  E001_3["E001.3"]
  E004_7["E004.7"]
  E004_8["E004.8"]
  E005_4["E005.4"]
  E005_5["E005.5"]
  E005_6["E005.6"]
  E006_4["E006.4"]
  E006_5["E006.5"]
  E008_5["E008.5"]
  E008_6["E008.6"]
  E009_5["E009.5"]
  E009_6["E009.6"]
  E012_1["E012.1"]
  E012_2["E012.2"]
  E012_3["E012.3"]
  E013_3["E013.3"]
  E013_4["E013.4"]
  E013_5["E013.5"]
  E014_1["E014.1"]
  E017_1["E017.1"]
  E018_4["E018.4"]
  E018_5["E018.5"]
  E018_6["E018.6"]
  E019_3["E019.3"]
  E019_4["E019.4"]
  E019_5["E019.5"]
  E019_6["E019.6"]
  E020_1["E020.1"]
  E020_2["E020.2"]
  E020_3["E020.3"]
  E021_3["E021.3"]
  E021_4["E021.4"]
  E031_1["E031.1"]
  E032_1["E032.1"]
  E032_2["E032.2"]
  E033_1["E033.1"]
  E036_1["E036.1"]
  E036_2["E036.2"]
  E039_1["E039.1"]
  E040_1["E040.1"]
  E036_1 --> E036_2
  E036_2 --> E001_2
  E039_1 --> E018_5
  E001_1 --> E001_2
  E001_2 --> E033_1
  E004_7 --> E019_4
  E004_8 --> E014_1
  E005_4 --> E008_6
  E005_4 --> E009_6
  E005_5 --> E019_5
  E005_6 --> E017_1
  E006_4 --> E006_5
  E006_5 --> E020_3
  E008_5 --> E020_2
  E008_6 --> E005_5
  E009_5 --> E009_6
  E009_6 --> E005_5
  E009_6 --> E018_6
  E012_1 --> E012_2
  E012_2 --> E019_6
  E012_3 --> E014_1
  E013_3 --> E018_5
  E013_4 --> E031_1
  E013_4 --> E032_1
  E013_5 --> E040_1
  E013_5 --> E032_2
  E014_1 --> E013_5
  E014_1 --> E021_4
  E017_1 --> E012_2
  E018_4 --> E018_5
  E018_5 --> E009_6
  E018_6 --> E013_4
  E019_3 --> E019_4
  E019_4 --> E005_5
  E019_5 --> E005_6
  E019_6 --> E012_3
  E020_1 --> E020_2
  E020_2 --> E006_5
  E020_3 --> E008_6
  E021_3 --> E014_1
  E021_4 --> E040_1
  E040_1 --> E001_3
  E031_1 --> E014_1
  E032_1 --> E014_1
  E033_1 --> E006_5
```

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC005` | `starts_together` | `E008.6` | `E008.6` | `E009.6` | `E009.6` |
| `CC006` | `overlaps` | E013.4 | `E013.5` | `E014.1` | `E014.1` |
| CC007 | overlaps | E032.1 | E032.2 | E014.1 | E014.1 |

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| TM001 | after | E031.1 | E014.1 |
| TM002 | after | E014.1 | E013.5 |
| TM003 | after | E032.1 | E014.1 |
| TM004 | after | E014.1 | E032.2 |

## Assets and Presentation Breakdown

The broadcast terminal displays played, broadcasting or pending by the priority published=true → broadcast_started=true → published=false, with the completion flag taking priority over the retained start flag; when Mian is in condition=listening a monitoring-busy badge is shown and removed after he releases the key. The cabinet door shows its locked/unlocked state by locked. The originals, negatives, testimony and copy keep their already-bound appearances, and custody location comes entirely from the holding relations.

| Owning A | Asset role key | Bound Type/Item identity | `asset_path` |
| --- | --- | --- | --- |
| `A051` | `broadcast` | Reading Room Broadcast Terminal | `Assets/objects/Ark/archive_broadcast.json` |
