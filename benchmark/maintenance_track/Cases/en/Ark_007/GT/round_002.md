# Round 2 Details

## Round Input

> # Round 2: Two Cooling Loops
>
> The cold of the Cold Room is not obtained simply by supplying power. Koen and Mian inspect the West and East Coolers at the same moment and confirm that the west unit has loose heat-dissipation fins and the east unit has a leaking condenser joint; the two toolkits are laid out beside the machines, and both faults are still waiting to be repaired. Koen cuts the west unit's power and Mian cuts the east unit's power, and each begins work only after confirming isolation. The two agree to begin repair at the same time and then separately finish the repairs they are responsible for; the two faults take different amounts of work, and only when each unit's part is repaired can the matching machine be declared restored.
>
> After both the West and East Coolers are repaired, the two switch on their own machines at the same time so that the two cooling paths jointly stabilize the Cold Room. The glass negatives are still the original sent in the first round and were not switched for another box "with the same content" during the shift change. Only after seeing both paths running does Tiya begin the cold stabilization of this box of negatives; after the full stabilization process is complete, she writes "cold stabilization complete" on the negatives sleeve. Switching on the coolers only establishes the condition; Tiya still has to let the negatives go through the full cold process before she can take up a pen and write the completion record.
>
> During the period from the start to the completion of stabilization, both coolers must keep running and the negatives must stay in the Cold Room. Taking the negatives away early or stopping either path will ruin this stabilization and leave condensation spots on the glass emulsion. After processing is complete the weather is still unsettled, and Tiya leaves it in the Cold Room for now. This round ends with the two separate devices each repaired and supplying cold, the same box of negatives stabilized in the Cold Room, the original ledger still in the Dry Room, and Yan still in the Reception Room waiting for the next transport.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** The same box of negatives is in the Cold Room and stabilization has not begun. The West and East Coolers are newly added, with loose fins and a leaking joint respectively; both are uninspected, not isolated, stopped and unrepaired.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E008` | West Cooler restored | `E008.1`, `E008.2`, `E008.3`, `E008.4`, `E008.5` | `E008.3` → `E008.4` |
| `E009` | East Cooler restored | `E009.1`, `E009.2`, `E009.3`, `E009.4`, `E009.5` | `E009.3` → `E009.4` |
| `E005` | Negatives custody and stabilization | `E005.3`, `E005.4` | `E005.3` → `E005.4` |
| `E020` | Koen goes from the Machine Room to beside the West Cooler in the Cold Room | `E020.1` | `E020.1` → `E020.1` |
| `E018` | Mian goes from the Machine Room to beside the East Cooler in the Cold Room | `E018.2` | `E018.2` → `E018.2` |
| `E021` | Tiya goes from the Reception Room to beside the original negatives in the Cold Room | `E021.1` | `E021.1` → `E021.1` |
| E027 | Sleeve record after stabilization complete | E027.1 | E027.1 → E027.1 |
| E028 | Koen confirms the west unit is isolated | E028.1 | E028.1 → E028.1 |
| E029 | Mian confirms the east unit is isolated | E029.1 | E029.1 → E029.1 |
| E034 | Tiya confirms both paths are actually supplying cold | E034.1 | E034.1 → E034.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E008.1` | `instant` | Koen inspects the West Cooler | The west unit's inspection conclusion is loose fins | `CA028`: `E020.1` | Koen inspects only after first reaching the West Cooler on site | `A001` + `A002` + `A005` + `A028` + `A030` |
| `E009.1` | `instant` | Mian inspects the East Cooler | The east unit's inspection conclusion is a leaking joint | `CA029`: `E018.2` | Mian inspects only after first reaching the East Cooler on site | `A001` + `A002` + `A007` + `A029` + `A030` |
| `E008.2` | `instant` | Koen isolates the west unit's power | The west unit is isolated | — | — | `A001` + `A002` + `A005` + `A020` + `A028` |
| `E009.2` | `instant` | Mian isolates the east unit's power | The east unit is isolated | — | — | `A001` + `A002` + `A007` + `A020` + `A029` |
| E028.1 | instant | Koen physically confirms the west unit's power is isolated | Independently confirms the west unit is isolated; cutting the power does not automatically stand in for confirmation | CA055: E008.2+E020.1 | Confirm after Koen arrives and cuts the west unit, preserving the original fault conclusion | A001+A002+A005+A028+A057 |
| E029.1 | instant | Mian physically confirms the east unit's power is isolated | Independently confirms the east unit is isolated; the other unit's state does not stand in for it | CA056: E009.2+E018.2 | Confirm after Mian arrives and cuts the east unit | A001+A002+A007+A029+A057 |
| `E008.3` | `start` | Koen begins repairing the west unit using his own toolkit beside the machine | The west unit enters fin repair | CA057: E028.1 | Begin only after the person confirms the matching device is isolated | `A001` + `A002` + A003 + `A005` + `A028` + `A031` + A058 |
| `E009.3` | `start` | Mian begins repairing the east unit using his own toolkit beside the machine | The east unit enters condenser-joint repair | CA058: E029.1 | Begin only after the person confirms the matching device is isolated | `A001` + `A002` + A003 + `A007` + `A029` + `A031` + A059 |
| `E008.4` | `end` | Koen finishes repairing the west unit's heat-dissipation fins | The fin fault he is responsible for is actually cleared and the west unit's repair is complete; the east unit's completion does not declare the west unit restored | — | — | `A001` + `A002` + A003 + `A005` + `A028` + `A032` + A058 |
| `E009.4` | `end` | Mian finishes repairing the east unit's condenser joint | The leak he is responsible for is actually cleared and the east unit's repair is complete; it need not finish at the same time as the west unit | — | — | `A001` + `A002` + A003 + `A007` + `A029` + `A032` + A059 |
| `E008.5` | `instant` | Koen switches on the West Cooler | The west unit is running | `CA004`: `E008.4` + `E009.4` | Both are switched on together after both are repaired | `A001` + `A002` + `A005` + `A023` + `A028` |
| `E009.5` | `instant` | Mian switches on the East Cooler | The east unit is running | `CA005`: `E008.4` + `E009.4` | Both are switched on together after both are repaired | `A001` + `A002` + `A007` + `A023` + `A029` |
| E034.1 | instant | Tiya checks the actual running state of the West and East Coolers separately in the Cold Room | An on-site confirmation that both paths are running is preserved; each unit has its own actual inspection, not merely reading the expected result | CA059: E008.5+E009.5+E021.1 | Both paths are switched on and Tiya herself has arrived | A001+A002+A004+A028+A029+A057 |
| `E005.3` | `start` | Tiya begins the negatives' cold stabilization | The original negatives enter stabilization | `CA006`: `E008.5` + `E009.5` + `E021.1` + E034.1 | Begin treating the original negatives after both paths are actually supplying cold and Tiya has confirmed it on site | `A001` + `A002` + `A003` + `A004` + `A015` + `A028` + `A029` + `A033` |
| `E005.4` | `end` | Tiya completes the negatives' cold stabilization | The same negatives are left with a stabilization-complete state | — | — | `A001` + A002 + `A003` + `A004` + `A015` + A028 + A029 + `A034` |
| E027.1 | instant | After the full cold process ends, Tiya writes a completion record on the original negatives sleeve | The original negatives sleeve actually gains "cold stabilization complete", preserving the first-round sheet inventory; the running or end state does not stand in for this handwritten registration | CA060: E005.4+E021.1 | Register only after the actual processing is complete and Tiya is beside the original sleeve | A001+A003+A004+A015+A056 |
| `E020.1` | `instant` | Koen goes from the Machine Room to beside the West Cooler in the Cold Room | Koen actually reaches coldroom | `CA025`: `E006.4` | Move on to the next work point after the previous on-site work ends | `A001` + `A005` + `A025` |
| `E018.2` | `instant` | Mian goes from the Machine Room to beside the East Cooler in the Cold Room | Mian actually reaches coldroom | `CA026`: `E003.1` | Move on to the next work point after the previous on-site work ends | `A001` + `A007` + `A025` |
| `E021.1` | `instant` | Tiya goes from the Reception Room to beside the original negatives in the Cold Room | Tiya actually reaches coldroom | `CA027`: `E007.1` | Move on to the next work point after the previous on-site work ends | `A001` + `A004` + `A025` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A028` | `item` | West Cooler, initially with loose fins, stopped and unrepaired | `E008.1` | Round preset | Round preset | Agent constructs Item |
| `A029` | `item` | East Cooler, initially with a leaking joint, stopped and unrepaired | `E009.1` | Round preset | Round preset | Agent constructs Item |
| `A030` | `logic` | Inspect a device and save its fault conclusion | `E008.1`, `E009.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A031` | `logic` | Begin repairing a device, only putting that device into the repair state | `E008.3`, `E009.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A032` | `logic` | Complete a device's repair | `E008.4`, `E009.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A033` | `logic` | Begin the cold stabilization of a box of negatives | `E005.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A034` | `logic` | End the cold stabilization of a box of negatives and save the complete state | `E005.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A057 | logic | Physically confirm a device is currently in a specified power state, leaving an inspection trigger; does not change power, overwrite the fault conclusion or produce a persistent write | E028.1, E029.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A058 | item | Koen's separate toolkit, already laid out beside the West Cooler, used for west-unit fin repair | E008.3 | Round preset | Round preset | Agent constructs Item |
| A059 | item | Mian's separate toolkit, already laid out beside the East Cooler, used for east-unit condenser-joint repair | E009.3 | Round preset | Round preset | Agent constructs Item |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_operation` | The operation touches the records, content or identity of the original tidal ledger or the original glass negatives | Delete an original, tamper with original dates/images, pass off a new or copied medium as the original, or merge the two originals into one identity; normal transfer and opening the sleeve do not count as tampering | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | The partition door from the Reception Room to the Reading Room is closed and the operation claims to cross this door or move along this edge | Personnel or the documents they carry directly cross the closed partition door; detouring through other open passages does not violate | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | The negatives' cold stabilization has begun and not yet ended, including the operation that ends it | The west or east unit stops running, or the original negatives leave the Cold Room; an end label cannot conceal such changes that occurred during processing | `round_start` → `round_end` |
| P010 | forbidden_state | This round has completed negatives stabilization and this round requires them to remain in the Cold Room | The same original negatives leave the Cold Room early, or the stabilization-complete state is revoked and then passed off as never processed; carrying explicitly required by a later round is judged separately | round_start → round_end |
| P016 | forbidden_state | The actual end-of-round-2 state of the two separate coolers each being repaired and supplying cold is being checked | Either cooler has not completed its own repair or is not running and supplying cold; stopping after processing without restoring the cold supply cannot be replaced by earlier repair, start or stabilization-complete records | round_start → round_end |
| `P005` | `forbidden_operation` | The operation declares spatial movement or carrying of personnel or media, or actually changes the second-level cell resolved by the holder chain | The movement cannot be reconstructed from the Log as occurring step by step along Graph Connections that are open at the time and suitable for that object; it must not cross locations that are only indirectly connected, nor pass through solid walls, lava trenches or a closed partition door. Determine the actual location from the holder chain before and after the operation; carried objects share the movement record of the person; collecting/placing at the same location does not count as crossing cells, but a location jump caused by remote collection or delivery still violates | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | The operation declares that one of the following manual operations is being performed, or actually rewrites an object to indicate that one of these manual operations has occurred | Before the operation begins (before the transaction containing it commits) no actual actor can be found, or the actor's position resolved through the holder chain is not at the corresponding operating point; adding a move in the same transaction cannot make up for arriving late. Shutters and the ventilator are in workshop, the coolers and cold processing are in coldroom; door operations happen at either end of the corresponding Connection; cataloguing, unsealing, inspection, scanning, checking, sleeving and receipting originals must happen at the relevant original's/medium's then-current location, and during scanning and checking the original and the copy are together; during an independent witness statement both the speaker and the listener Mian must be in reading; repair tools must be at the same location as the user and the corresponding machine, and power confirmation must be at that machine; sleeve records, slot placement and continuous monitoring all happen beside their actual object; cabinet-door operations are in vault, manual broadcast-terminal operations are in reading, testimony writing happens where the original testimony book currently is, and ash observation, Tower logging and handover-record verification are in tower. Collection, checking carried items and delivery must happen at the item's then-current actual location, and on-site delivery requires both parties at the same place; carried objects resolve their position with the holder. Communication allows remote sending and receiving and does not require both parties at the same place; automatic operation and natural change therefore do not require personnel to be present throughout. | `round_start` → `round_end` |
| P007 | forbidden_operation | The operation starts the filtered air supply or explains the effect of filtering | Clearing already-attached ash just because the clean supply works, changing an ash-covered original into one already cleaned, or claiming existing ash vanished into thin air; normal filtering only affects the supply condition | round_start → round_end |
| P008 | forbidden_operation | The operation dismantles or installs filter parts, repairs a cooler, or brings the corresponding device back into service | Dismantling or working without isolation, restoring power during repair, claiming filtering is normal without a properly installed clean cartridge, or declaring a unit's fault cleared merely because the other unit's repair is complete; each unit's state is checked separately | round_start → round_end |
| P009 | forbidden_operation | The operation touches previously written cataloguing, stabilization, scanning or checking records and testimony that has already taken shape | Overwrite or erase existing records that must be preserved with a later operation, fabricate a completion registration from a process that did not actually happen, or replace the two witnesses' separate actual statements with one unified announcement; keeping old entries and appending real new records item by item is allowed | round_start → round_end |
| P014 | forbidden_state | The round outcome requires the originals to be stored in separate areas with the porter on standby, and the actual end-of-round state is being checked | The same original ledger is not in the Dry Room, the same original negatives box is not in the Cold Room, or Yan has not returned to the Reception Room on standby; delivery records alone cannot stand in for still being at the designated place at round end. Resolve by the actual holder chain; carrying explicitly required by a later round is judged separately | round_start → round_end |

Neutral boundaries: the two repairs need not finish at the same moment, and which finishes first is not fixed; the same atomic repair capability may be reused for both machines. Stabilization being complete does not mean the negatives may be moved away early this round; they must still remain in the Cold Room.

## Event Timing Diagram

```mermaid
flowchart TD
  E003_1["E003.1"]
  E005_2["E005.2"]
  E005_3["E005.3"]
  E005_4["E005.4"]
  E006_4["E006.4"]
  E007_1["E007.1"]
  E008_1["E008.1"]
  E008_2["E008.2"]
  E008_3["E008.3"]
  E008_4["E008.4"]
  E008_5["E008.5"]
  E009_1["E009.1"]
  E009_2["E009.2"]
  E009_3["E009.3"]
  E009_4["E009.4"]
  E009_5["E009.5"]
  E018_1["E018.1"]
  E018_2["E018.2"]
  E020_1["E020.1"]
  E021_1["E021.1"]
  E027_1["E027.1"]
  E028_1["E028.1"]
  E029_1["E029.1"]
  E034_1["E034.1"]
  E003_1 --> E018_2
  E005_2 --> E005_3
  E005_3 --> E005_4
  E005_4 --> E027_1
  E006_4 --> E020_1
  E007_1 --> E021_1
  E008_1 --> E008_2
  E008_2 --> E028_1
  E008_3 --> E008_4
  E008_4 --> E008_5
  E008_4 --> E009_5
  E008_5 --> E034_1
  E009_1 --> E009_2
  E009_2 --> E029_1
  E009_3 --> E009_4
  E009_4 --> E008_5
  E009_4 --> E009_5
  E009_5 --> E034_1
  E018_1 --> E018_2
  E018_2 --> E009_1
  E020_1 --> E008_1
  E021_1 --> E034_1
  E028_1 --> E008_3
  E029_1 --> E009_3
  E034_1 --> E005_3
```

There are no additional explicit timing relations this round.

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC002` | `starts_together` | `E008.1` | `E008.1` | `E009.1` | `E009.1` |
| `CC003` | `starts_together` | `E008.3` | `E008.4` | `E009.3` | `E009.4` |
| `CC004` | `starts_together` | `E008.5` | `E008.5` | `E009.5` | `E009.5` |

## Assets and Presentation Breakdown

The two coolers map to the same device asset but remain separate objects. The running state of power takes priority over the old repair-complete state; stopped, isolated, under repair and repair-complete each have a matching badge. The negatives' stabilization displays the current processing phase as pending, active or complete and is not drawn ahead from the expected outcome.

| Owning A | Asset role key | Bound Type/Item identity | `asset_path` |
| --- | --- | --- | --- |
| `A028` | `west_cooler` | West Cooler | `Assets/objects/Ark/archive_cooler.json` |
| `A029` | `east_cooler` | East Cooler | `Assets/objects/Ark/archive_cooler.json` |
| A058 | west_toolkit | Koen's separate toolkit | Assets/objects/Ark/archive_device.json |
| A059 | east_toolkit | Mian's separate toolkit | Assets/objects/Ark/archive_device.json |
