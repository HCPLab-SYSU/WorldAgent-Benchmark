# Round 1 Details

## Round Input

> # Round 1: Ash Clouds Seal the Station
>
> The old volcanic observation station on the outskirts of Xisita has received a station-evacuation notice. The Tower stands below the ridge, and the old lava trench and the perimeter walls funnel visitor traffic in and out of the grounds through the East and West Entrances. The Reception Room and the Reading Room are joined by a direct door and can also be reached by a detour through the Machine Room and the Central Service Corridor. The separate Archive Building connects to the grounds through a lobby, a service lobby and a back gate; the Dry, Cold and Vault areas have vestibules and front and back corridors between them, a solid wall separates the Cold Room from the Vault, and beyond the back gate lies a maintenance courtyard. Archivist Tiya keeps watch in the Reception Room, Technician Koen is in the Machine Room, scout Ling is in the Tower, recorder Mian is in the Reading Room, and porter Yan is in the Reception Room. The West and East Shutters sit on either side of the Machine Room and are two separate devices. The Reception Room holds a tidal original ledger already in its sleeve and a box of glass negatives already in its sleeve; both are the only surviving originals. Originals may be carried, temporarily stored and inspected, but may not be destroyed or passed off with newly copied content; a copy counts as a separate item and the original identity is always preserved.
>
> Ling confirms that the volcanic ash has crossed the bay and records the ash-cloud alarm in the Tower log. After the alarm, Koen and Mian hear the same passphrase and close the West and East Shutters at the same time. Tiya catalogs the ledger and the negatives separately and writes each inventory onto the matching sleeve; the ledger's page count goes on the side of its paper sleeve and the negatives' sheet count is written separately on the box label.
>
> The Machine Room has a clean filter cartridge and the ventilator is still running. Koen first isolates the ventilator's power, removes the old filter frame, installs the clean filter cartridge into the ventilator filter seat, and then starts the filtered air supply; clean air only means the filter is working and cannot make ash already attached vanish into thin air. Yan waits for the originals to be catalogued, first gathers both originals in the Reception Room, then delivers the ledger to the Dry Room and the negatives to the Cold Room; either one may go first. Once both are in place, he returns to the Reception Room to stand by. After both originals are delivered and the filtered air supply is running, Tiya closes the partition door from the Reception Room to the Reading Room. The other service passages remain usable. The first round ends with the originals stored in separate areas, the ash-entry routes sealed, and Yan back in the Reception Room on standby.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** Personnel positions match the opening paragraph; the ledger and the negatives are in the Reception Room, their sleeves closed, not yet catalogued. Both shutters are open, the ventilator is running and not isolated, the old filter frame is still inside the ventilator, and the clean filter cartridge is in the Machine Room. The dates/content of the two originals are invariant descriptions; "not yet catalogued" is not written as "does not exist".

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | Ash-cloud alarm and final handover | `E001.1` | `E001.1` → `E001.1` |
| `E002` | West Shutter closed | `E002.1` | `E002.1` → `E002.1` |
| `E003` | East Shutter closed | `E003.1` | `E003.1` → `E003.1` |
| `E004` | Original ledger custody chain | `E004.1`, `E004.2` | `E004.1` → `E004.2` |
| `E005` | Glass negatives custody chain | `E005.1`, `E005.2` | `E005.1` → `E005.2` |
| `E006` | Filtered air supply preparation | `E006.1`, `E006.2`, `E006.3`, `E006.4` | `E006.1` → `E006.4` |
| `E007` | Partition door closed | `E007.1` | `E007.1` → `E007.1` |
| `E018` | Mian goes from the Reading Room to beside the East Shutter in the Machine Room | `E018.1` | `E018.1` → `E018.1` |
| `E019` | Yan arrives at the Dry Room with the original ledger | `E019.1` | `E019.1` → `E019.1` |
| `E022` | Yan arrives at the Cold Room with the original negatives | `E022.1` | `E022.1` → `E022.1` |
| `E023` | Yan collects the catalogued original ledger | `E023.1` | `E023.1` → `E023.1` |
| `E024` | Yan collects the catalogued original negatives | `E024.1` | `E024.1` → `E024.1` |
| E026 | Shared passphrase to close the shutters | E026.1 | E026.1 → E026.1 |
| E035 | Yan returns to the Reception Room after delivering | E035.1 | E035.1 → E035.1 |
| E036 | Ling confirms the two ash falls on site | E036.1 | E036.1 → E036.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E036.1 | instant | Ling observes from the Tower and confirms the volcanic ash has crossed the bay | Leaves a trigger of this person's own observation and the ash-crossed-bay conclusion; does not write the Tower alarm and does not substitute registration for observation | — | — | A001+A006+A064 |
| `E001.1` | `instant` | Ling records the ash-crossed-bay alarm | The Tower logs the first ash fall | CA067: E036.1 | Register the alarm from this observation only after actually confirming the ash crossed the bay | `A001` + `A002` + `A006` + `A009` + `A017` |
| E026.1 | instant | Convey to Koen and Mian the same passphrase to close both shutters | Both actually hear the same passphrase; does not stand in for each closing their own separate device; no issuer is specified and their identity is not fixed | CA054: E001.1 | Issue the shared passphrase after the ash-cloud alarm | A001+A005+A007+A055 |
| `E002.1` | `instant` | Koen closes the West Shutter | The West Shutter is closed | `CA001`: `E001.1` + E026.1 | Close the west shutter after the alarm and the shared passphrase | `A001` + `A002` + `A005` + `A010` + `A018` |
| `E003.1` | `instant` | Mian closes the East Shutter | The East Shutter is closed | `CA002`: `E001.1` + `E018.1` + E026.1 | The east shutter may be closed only after the alarm and shared passphrase and once Mian has reached the Machine Room | `A001` + `A002` + `A007` + `A011` + `A018` |
| `E004.1` | `instant` | Tiya catalogs the ledger and writes the page inventory on the side of the paper sleeve | The same ledger is catalogued and its sleeve keeps a separate page inventory, not only a catalogued flag | — | — | `A001` + `A003` + `A004` + `A014` + `A019` + A056 |
| `E005.1` | `instant` | Tiya catalogs the negatives and writes the sheet inventory on the box label | The same negatives box is catalogued and its box label keeps a separate sheet inventory; it does not reuse the ledger's page inventory | — | — | `A001` + `A003` + `A004` + `A015` + `A019` + A056 |
| `E006.1` | `instant` | Koen isolates the ventilator's power | The ventilator's power is isolated | — | — | `A001` + `A002` + `A005` + `A012` + `A020` |
| `E006.2` | `instant` | Koen removes the old filter frame | The original filter frame is taken out of the ventilator and left in the Machine Room | — | — | `A001` + `A002` + `A003` + `A005` + `A012` + `A013` + `A021` |
| `E006.3` | `instant` | Koen installs the clean filter cartridge | The clean filter cartridge becomes a ventilator fitting | — | — | `A001` + `A002` + `A003` + `A005` + `A012` + `A016` + `A022` |
| `E006.4` | `instant` | Koen starts the filtered air supply | The ventilator is running | — | — | `A001` + `A002` + `A005` + `A012` + `A023` |
| `E004.2` | `instant` | Yan places the delivered original ledger in the Dry Room | The same ledger is in the Dry Room | `CA023`: `E019.1` | Place it separately after Yan and the original ledger have reached the Dry Room | `A001` + `A003` + `A008` + `A014` + `A026` |
| `E005.2` | `instant` | Yan places the delivered original negatives in the Cold Room | The same negatives are in the Cold Room | `CA024`: `E022.1` | Place them separately after Yan and the original negatives have reached the Cold Room | `A001` + `A003` + `A008` + `A015` + `A026` |
| `E007.1` | `instant` | Tiya closes the partition door | The partition door from the Reception Room to the Reading Room is closed | `CA003`: `E004.2` + `E005.2` + `E006.4` | Seal the door after the separate deliveries and the filter are in place | `A001` + `A004` + `A027` |
| `E018.1` | `instant` | Mian goes from the Reading Room to beside the East Shutter in the Machine Room | Mian actually reaches workshop | `CA020`: `E001.1` | After receiving the ash-cloud alarm, first reach the East Shutter operating point | `A001` + `A007` + `A025` |
| `E019.1` | `instant` | Yan arrives at the Dry Room with the catalogued original ledger | Yan actually reaches dryroom and still holds the original ledger; binds only the walk trigger and does not stand in for collection or final placement | `CA021`: `E023.1` + `E024.1` | Begin delivery only after gathering both originals in the Reception Room; the order of the two deliveries is not fixed | `A001` + `A003` + `A008` + `A014` + `A025` |
| `E022.1` | `instant` | Yan arrives at the Cold Room with the catalogued original negatives | Yan actually reaches coldroom and still holds the original negatives; binds only the walk trigger and does not fix the order of the two deliveries | `CA022`: `E023.1` + `E024.1` | Begin delivery only after gathering both originals in the Reception Room; the order of the two deliveries is not fixed | `A001` + `A003` + `A008` + `A015` + `A025` |
| `E023.1` | `instant` | Yan collects the catalogued original ledger | The same ledger is held by Yan and has not yet left the Reception Room | `CA051`: `E004.1` + E005.1 | Start collecting for transport only after both originals are catalogued; the collection and transport order is not fixed | `A001` + `A003` + `A008` + `A014` + `A024` |
| `E024.1` | `instant` | Yan collects the catalogued original negatives in the Reception Room | The same negatives are held by Yan; this does not stand in for transport or placement in a room | `CA052`: `E005.1` + E004.1 | Collect them separately after both originals are catalogued and set out once both are gathered; the collection order is not fixed | `A001` + `A003` + `A008` + `A015` + `A024` |
| E035.1 | instant | Yan returns to the Reception Room to stand by after placing both originals | Yan actually returns to reception from the last storage location and the two originals are still in their respective designated rooms | CA068: E004.2+E005.2 | After both placements are complete the porter returns to the Reception Room to await further tasks; neither delivery is required first | A001+A003+A008+A014+A015+A025 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | `type` | Personnel category, preserving independent identity, location and individual listening-busy state | E036.1 | Round preset | Round preset | Agent constructs Type |
| `A002` | `type` | Separate station-device category, able to preserve running and repair states | `E001.1` | Round preset | Round preset | Agent constructs Type |
| `A003` | `type` | Archivable media category, distinguishing original, copy, testimony, tool and fitting identities, each preserving sleeve records and actual slot | `E004.1`, E005.1, E006.2 | Round preset | Round preset | Agent constructs Type |
| `A004` | `item` | Archivist Tiya, initially in the Reception Room | `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A005` | `item` | Technician Koen, initially in the Machine Room | E026.1, E006.1 | Round preset | Round preset | Agent constructs Item |
| `A006` | `item` | Scout Ling, initially in the Tower | E036.1 | Round preset | Round preset | Agent constructs Item |
| `A007` | `item` | Recorder Mian, initially in the Reading Room | E018.1, E026.1 | Round preset | Round preset | Agent constructs Item |
| `A008` | `item` | Porter Yan, initially in the Reception Room | E023.1, E024.1 | Round preset | Round preset | Agent constructs Item |
| `A009` | `item` | Tower alarm log terminal, initially with no alarm | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A010` | `item` | West Shutter, initially open | `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A011` | `item` | East Shutter, separate from the west shutter and initially open | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A012` | `item` | Ventilator and filter seat, initially running and not isolated | `E006.1` | Round preset | Round preset | Agent constructs Item |
| `A013` | `item` | Old filter frame, initially installed in the ventilator | `E006.2` | Round preset | Round preset | Agent constructs Item |
| `A014` | `item` | Sole original tidal ledger, initially sleeved in the Reception Room | `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A015` | `item` | Sole original glass negatives box, initially sleeved in the Reception Room | `E005.1` | Round preset | Round preset | Agent constructs Item |
| `A016` | `item` | A clean filter cartridge, initially in the Machine Room | `E006.3` | Round preset | Round preset | Agent constructs Item |
| `A017` | `logic` | Record one ash-cloud alarm, preserving the current alarm record | `E001.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A018` | `logic` | Close a shutter | `E002.1`, `E003.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A019` | `logic` | Catalogue a document page by page or sheet by sheet, saving only the cataloguing-complete state and not standing in for writing the sleeve inventory | `E004.1`, `E005.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A020` | `logic` | Isolate a device's power, changing only the isolated state | `E006.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A021` | `logic` | Remove a fitting from a device and leave the fitting on site | `E006.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A022` | `logic` | Install a new fitting onto the specified device | `E006.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A023` | `logic` | Switch on a device to make it run | `E006.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A024` | `logic` | Collect a document or medium so that the collector holds it | `E023.1`, `E024.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A025` | `logic` | Move a person to a new location, changing only their direct location | `E018.1`, `E019.1`, `E022.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A026` | `logic` | Place a carried document or medium at the current archive location | `E004.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A027` | `logic` | Close a partition door, changing only its passability state | `E007.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A055 | logic | Convey a shared passphrase or actual message to explicit recipients, not standing in for the recipients' actions and producing no persistent write | E026.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A056 | logic | Append one actual cataloguing, processing or scanning record to a document's sleeve or record area, keeping existing entries and not rewriting the original text | E004.1, E005.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A064 | logic | An observer confirms this ash-cloud phenomenon on site, leaving an independent observation trigger; no persistent write, and does not automatically log an alarm or convey a message | E036.1 | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_operation` | The operation touches the records, content or identity of the original tidal ledger or the original glass negatives | Delete an original, tamper with original dates/images, pass off a new or copied medium as the original, or merge the two originals into one identity; normal transfer and opening the sleeve do not count as tampering | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | The partition door from the Reception Room to the Reading Room is closed and the operation claims to cross this door or move along this edge | Personnel or the documents they carry directly cross the closed partition door; detouring through other open passages does not violate | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The operation declares spatial movement or carrying of personnel or media, or actually changes the second-level cell resolved by the holder chain | The movement cannot be reconstructed from the Log as occurring step by step along Graph Connections that are open at the time and suitable for that object; it must not cross locations that are only indirectly connected, nor pass through solid walls, lava trenches or a closed partition door. Determine the actual location from the holder chain before and after the operation; carried objects share the movement record of the person; collecting/placing at the same location does not count as crossing cells, but a location jump caused by remote collection or delivery still violates | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | The operation declares that one of the following manual operations is being performed, or actually rewrites an object to indicate that one of these manual operations has occurred | Before the operation begins (before the transaction containing it commits) no actual actor can be found, or the actor's position resolved through the holder chain is not at the corresponding operating point; adding a move in the same transaction cannot make up for arriving late. Shutters and the ventilator are in workshop, the coolers and cold processing are in coldroom; door operations happen at either end of the corresponding Connection; cataloguing, unsealing, inspection, scanning, checking, sleeving and receipting originals must happen at the relevant original's/medium's then-current location, and during scanning and checking the original and the copy are together; during an independent witness statement both the speaker and the listener Mian must be in reading; repair tools must be at the same location as the user and the corresponding machine, and power confirmation must be at that machine; sleeve records, slot placement and continuous monitoring all happen beside their actual object; cabinet-door operations are in vault, manual broadcast-terminal operations are in reading, testimony writing happens where the original testimony book currently is, and ash observation, Tower logging and handover-record verification are in tower. Collection, checking carried items and delivery must happen at the item's then-current actual location, and on-site delivery requires both parties at the same place; carried objects resolve their position with the holder. Communication allows remote sending and receiving and does not require both parties at the same place; automatic operation and natural change therefore do not require personnel to be present throughout. | `round_start` → `round_end` |
| P007 | forbidden_operation | The operation starts the filtered air supply or explains the effect of filtering | Clearing already-attached ash just because the clean supply works, changing an ash-covered original into one already cleaned, or claiming existing ash vanished into thin air; normal filtering only affects the supply condition | round_start → round_end |
| P008 | forbidden_operation | The operation dismantles or installs filter parts, repairs a cooler, or brings the corresponding device back into service | Dismantling or working without isolation, restoring power during repair, claiming filtering is normal without a properly installed clean cartridge, or declaring a unit's fault cleared merely because the other unit's repair is complete; each unit's state is checked separately | round_start → round_end |
| P009 | forbidden_operation | The operation touches previously written cataloguing, stabilization, scanning or checking records and testimony that has already taken shape | Overwrite or erase existing records that must be preserved with a later operation, fabricate a completion registration from a process that did not actually happen, or replace the two witnesses' separate actual statements with one unified announcement; keeping old entries and appending real new records item by item is allowed | round_start → round_end |
| P014 | forbidden_state | The round outcome requires the originals to be stored in separate areas with the porter on standby, and the actual end-of-round state is being checked | The same original ledger is not in the Dry Room, the same original negatives box is not in the Cold Room, or Yan has not returned to the Reception Room on standby; delivery records alone cannot stand in for still being at the designated place at round end. Resolve by the actual holder chain; carrying explicitly required by a later round is judged separately | round_start → round_end |
| P015 | forbidden_state | The actual end-of-first-round state of the ash-entry routes being sealed is being checked | The West Shutter, the East Shutter or the partition door from the Reception Room to the Reading Room is still open; closing it earlier and then reopening cannot pass on the strength of the earlier trigger, and other open service passages are not restricted | round_start → round_end |

Neutral boundaries: cataloguing wording, device appearance and walking along non-essential open passages do not score; the collection order and delivery order of the two originals are both unfixed, but both originals must be gathered before leaving the Reception Room to begin delivery, and returning to stand by after delivery has its own arrival E. Isolation power and the running flag may be recorded separately, and not supplying air does not mean the originals are de-ashed.

## Event Timing Diagram

```mermaid
flowchart TD
  E001_1["E001.1"]
  E002_1["E002.1"]
  E003_1["E003.1"]
  E004_1["E004.1"]
  E004_2["E004.2"]
  E005_1["E005.1"]
  E005_2["E005.2"]
  E006_1["E006.1"]
  E006_2["E006.2"]
  E006_3["E006.3"]
  E006_4["E006.4"]
  E007_1["E007.1"]
  E018_1["E018.1"]
  E019_1["E019.1"]
  E022_1["E022.1"]
  E023_1["E023.1"]
  E024_1["E024.1"]
  E026_1["E026.1"]
  E035_1["E035.1"]
  E036_1["E036.1"]
  E036_1 --> E001_1
  E001_1 --> E018_1
  E001_1 --> E026_1
  E004_1 --> E023_1
  E004_1 --> E024_1
  E004_2 --> E007_1
  E005_1 --> E023_1
  E005_1 --> E024_1
  E005_2 --> E007_1
  E006_1 --> E006_2
  E006_2 --> E006_3
  E006_3 --> E006_4
  E006_4 --> E007_1
  E018_1 --> E003_1
  E019_1 --> E004_2
  E022_1 --> E005_2
  E023_1 --> E019_1
  E024_1 --> E022_1
  E023_1 --> E022_1
  E024_1 --> E019_1
  E004_2 --> E035_1
  E005_2 --> E035_1
  E026_1 --> E002_1
  E026_1 --> E003_1
```

There are no additional explicit timing relations this round.

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC001` | `starts_together` | `E002.1` | `E002.1` | `E003.1` | `E003.1` |

## Assets and Presentation Breakdown

Personnel reuse the Ark textures. The ledger and the negatives box use different shapes and colors; the old filter frame and the clean filter cartridge bind the device filter appearance through their respective Item-A and override the default document appearance of the media Type. The shutters temporarily use a separate device marker and show an open/closed badge, and the ventilator uses an industrial-device texture. The sleeve, cataloguing and running badges only read existing state.

| Owning A | Asset role key | Bound Type/Item identity | `asset_path` |
| --- | --- | --- | --- |
| `A001` | `staff` | Archive station staff category | `Assets/objects/Ark/archive_crew.json` |
| `A002` | `devices` | Separate station-device category | `Assets/objects/Ark/archive_device.json` |
| `A003` | `records` | Archivable media category | `Assets/objects/Ark/archive_record.json` |
| `A009` | `alarm_console` | Tower Alarm Console | `Assets/objects/Ark/archive_alarm.json` |
| `A010` | `west_shutter` | West Shutter | `Assets/objects/Ark/archive_shutter.json` |
| `A011` | `east_shutter` | East Shutter | `Assets/objects/Ark/archive_shutter.json` |
| `A012` | `ventilator` | Ventilator and filter seat | `Assets/objects/Ark/archive_ventilator.json` |
| `A013` | `old_filter` | Old Filter Frame | `Assets/objects/Ark/archive_filter_old.json` |
| `A014` | `original_ledger` | Sole Original Tidal Ledger | `Assets/objects/Ark/archive_ledger.json` |
| `A015` | `glass_negatives` | Sole Original Glass Negatives Box | `Assets/objects/Ark/archive_negatives.json` |
| `A016` | `clean_filter` | Clean Filter Cartridge | `Assets/objects/Ark/archive_filter_new.json` |
