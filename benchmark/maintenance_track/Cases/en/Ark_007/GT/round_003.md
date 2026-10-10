# Round 3 Details

## Round Input

> # Round 3: Testimony and Copies
>
> The volcanic ash weakens for a while, and the two witnesses who took part in the observations, Heri and Noan, come to the Reading Room through different entrances. Mian has also prepared a blank testimony book and a blank scan medium here; they carry no pre-written testimony or image. The route from the Dry Room through the sorting room and the vestibule to the Vault is still passable, and the Vault holds an empty archive cabinet. Tiya opens the original ledger's sleeve, reviews its pages and confirms that the date marks are continuous and that no page has been rewritten. Then Heri and Noan each give an account in the Reading Room of the tidal observations from those years. After hearing both, Mian picks up the blank testimony book and the scan medium and brings them together to the inspection point where the ledger is; there he organizes the facts he has just heard and writes them into testimony.
>
> After Tiya finishes inspecting, Mian must also scan the ledger onto that separate medium and then check the copy's page order and checksum against the original; writing the testimony and the scanning and checking may be done in either order. Passing the copy check cannot rewrite the dates in the original, nor mark the copy as the original. After both the inspection and the scanning are complete, Tiya reseals the original ledger; Yan, waiting in the Reception Room, comes to her side, takes the sealed ledger and delivers it to the archive cabinet in the Vault.
>
> Only after the archive cabinet receives this original does Tiya receipt it. Once the testimony is written and the copy check has passed, Mian brings these two media back to the Reading Room, leaves the testimony book there, and keeps the copy himself. Only when the testimony is written, the copy check has passed, and the original has entered the cabinet and been receipted does Mian mark the scanned copy as a version that may be made public; this authorization may be registered before or after returning to the Reading Room. At this point only the public version is determined, and nothing has been broadcast outward yet. The outcome is that the original is archived, the testimony and the public copy each take shape, Mian stays in the Reading Room with the copy, and the negatives remain in the Cold Room.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** The ledger is still in the Dry Room with its sleeve closed, the negatives' stabilization is complete, and Yan carries over from the previous round on standby in the Reception Room. Heri starts at the West Entrance and Noan at the East Entrance; both entering the Reading Room are movements that must actually be completed this round. The testimony book and the scan medium start blank and unverified, the archive cabinet starts in the Vault unlocked, and all receipt records are empty.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E004` | Original ledger custody chain | `E004.3`, `E004.4`, `E004.5`, `E004.6`, `E004.7`, `E004.8` | `E004.3` → `E004.8` |
| `E010` | Heri gives an independent statement | `E010.1` | `E010.1` → `E010.1` |
| `E011` | Noan gives an independent statement | `E011.1` | `E011.1` → `E011.1` |
| `E012` | Testimony book takes shape | `E012.1` | `E012.1` → `E012.1` |
| `E013` | Scanned copy formation and authorization | `E013.1`, `E013.2`, `E013.3` | `E013.1` → `E013.3` |
| `E015` | Heri enters the Reading Room | `E015.1` | `E015.1` → `E015.1` |
| `E016` | Noan enters the Reading Room | `E016.1` | `E016.1` → `E016.1` |
| `E021` | Tiya goes from the Cold Room to the original ledger's inspection point | `E021.2`, `E021.3` | `E021.2` → `E021.3` |
| `E018` | Mian returns from the Cold Room to the Reading Room to record the witness accounts | `E018.3`, `E018.4` | `E018.3` → `E018.4` |
| `E019` | Yan goes from the standby point to the original ledger's handover point and then carries it to the Vault | `E019.2`, `E019.3` | `E019.2` → `E019.3` |
| `E025` | Mian collects the original scan medium from the Reading Room | `E025.1` | `E025.1` → `E025.1` |
| E030 | Tiya physically takes hold of the ledger to be handed over | E030.1 | E030.1 → E030.1 |
| E037 | Mian collects the blank testimony book | E037.1 | E037.1 → E037.1 |
| E038 | Mian returns to the Reading Room with the two processed media | E038.1 | E038.1 → E038.1 |
| E039 | Mian leaves the written testimony book in the Reading Room | E039.1 | E039.1 → E039.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E004.3` | `instant` | Tiya opens the original ledger's sleeve | The original ledger's sleeve is opened | `CA031`: `E021.2` | Tiya opens the sleeve only after actually reaching the original ledger | `A001` + `A003` + `A004` + `A014` + `A040` |
| `E004.4` | `instant` | Tiya inspects the ledger pages' dates and integrity | The original ledger's inspection conclusion is continuous dates with no replaced pages | — | — | `A001` + `A003` + `A004` + `A014` + `A041` |
| `E010.1` | `instant` | Heri gives Mian an independent account in the Reading Room of the tidal observations from those years | Actually leaves a trigger of his own statement and of Mian hearing it in person; no additional persistent write is required | `CA007`: `E004.4` + `E015.1` + E018.3 | The original has been inspected and both Heri and the actual listener Mian have reached the Reading Room; Mian cannot wait elsewhere for the record to be generated automatically | `A001` + A007 + `A035` + `A042` |
| `E011.1` | `instant` | Noan gives Mian an independent account in the Reading Room of the tidal observations from those years | Actually leaves a trigger of his own statement and of Mian hearing it in person; Heri does not speak on his behalf | `CA008`: `E004.4` + `E016.1` + E018.3 | The original has been inspected and both Noan and the actual listener Mian have reached the Reading Room | `A001` + A007 + `A036` + `A042` |
| `E012.1` | `instant` | Mian writes the testimony jointly confirmed by the two witnesses at the original ledger's inspection point | The original separate testimony book holds the content just heard and confirmed; the scanned copy does not stand in for the testimony book | `CA009`: `E010.1` + `E011.1` + `E018.4` | First hear both in the Reading Room, then bring the blank testimony book to the inspection point and organize the record; the order relative to scanning and checking is not fixed | `A001` + `A003` + `A007` + `A037` + `A043` |
| `E013.1` | `instant` | Mian scans the ledger onto a separate medium and saves a record of this scan | The copy actually forms a page-by-page scan record of the corresponding original, with page order and content provenance available for checking and the original unchanged; not merely marking the blank medium as scanned | `CA010`: `E004.4` + `E018.4` | Scan after the original has been inspected and both Mian and the separate medium are at the same location as the original | `A001` + `A003` + `A007` + `A014` + `A038` + `A044` + A056 |
| `E013.2` | `instant` | Mian checks the copy page order and checksum | The scanned copy passes verification | — | — | `A001` + `A003` + `A007` + `A014` + `A038` + `A045` |
| `E004.5` | `instant` | Tiya reseals the original ledger | The original's sleeve is closed | `CA011`: `E004.4` + `E013.1` | Seal it only after inspection and scanning are complete | `A001` + `A003` + `A004` + `A014` + `A046` |
| E030.1 | instant | Tiya takes hold of the same original at its inspection point so as to hand it to Yan | The original ledger is actually held by Tiya; inspection or sleeving actions are not automatically treated as holding; the order relative to her own inspection and resealing is not fixed | CA061: E021.2 | Tiya takes the original into her own hands only after reaching the original's actual location | A001+A003+A004+A014+A024 |
| `E004.6` | `instant` | Yan takes the sealed original ledger from Tiya's hands | The same original transfers from same-location Tiya to Yan's holding | `CA034`: `E019.2` + `E004.5` + E030.1 | The handover requires the original to be sealed, Tiya actually holding it, and Yan to have arrived | `A001` + `A003` + A004 + `A008` + `A014` + `A024` |
| `E004.7` | `instant` | Yan places the delivered original ledger into the archive cabinet | The same original is held by the Vault archive cabinet | `CA036`: `E019.3` | After the original reaches the Vault, place it separately into the fixed archive cabinet | `A001` + `A002` + `A003` + `A008` + `A014` + `A039` + `A047` |
| `E004.8` | `instant` | Tiya receipts the original ledger in the cabinet | The ledger receipt record holds | `CA038`: `E021.3` + `E004.7` | Receipt after the original is in the cabinet and Tiya has actually reached beside it | `A001` + A002 + `A003` + `A004` + `A014` + A039 + `A048` |
| `E013.3` | `instant` | Mian authorizes the scanned copy for public release | The copy is marked public but not yet broadcast | `CA012`: `E012.1` + `E013.2` + `E004.8` | The testimony, the check and the original's archiving jointly support the authorization | `A001` + `A003` + `A007` + `A038` + `A049` |
| `E015.1` | `instant` | Heri comes from the West Entrance to the Reading Room | Heri actually travels from west_entry to reading | — | — | `A001` + `A025` + `A035` |
| `E016.1` | `instant` | Noan comes from the East Entrance to the Reading Room | Noan actually travels from east_entry to reading | — | — | `A001` + `A025` + `A036` |
| `E021.2` | `instant` | Tiya goes from the Cold Room to the original ledger's inspection point | Tiya reaches the actual inspection point of the same original ledger, normally dryroom by carry-over; if the original was legitimately moved, it is not forced back to its old storage place | `CA030`: E027.1 | Go to inspect the original ledger only after the full processing and the sleeve record are complete | `A001` + `A004` + `A025` + `A014` + `A003` |
| `E018.3` | `instant` | Mian returns from the Cold Room to the Reading Room to hear the witnesses | Mian actually reaches reading and this does not yet stand in for hearing the statements or collecting documents | `CA032`: `E009.5` | Move on to the next work point after the previous on-site work ends | `A001` + `A007` + `A025` |
| `E018.4` | `instant` | Mian brings the blank testimony book and the separate scan medium to the inspection point where the original ledger is | Mian is actually at the same location as the original ledger and the two original blank media; the initial inspection point is dryroom, and if the original ledger has a legitimate move record they may meet at its actual inspection point | `CA033`: `E010.1` + `E011.1` + `E025.1` + E037.1 | Both witnesses have actually finished their statements, and the two blank media are separately collected and carried to the original's side; arriving does not stand in for writing the testimony or scanning | `A001` + `A003` + `A007` + `A014` + `A025` + A037 + `A038` |
| `E019.2` | `instant` | Yan goes from the Reception Room standby point to where Tiya and the original ledger are | This round Yan actually travels from reception to the original ledger's then-current handover point and is at the same location as Tiya; this does not yet stand in for collection; the ledger is not required to be resealed when he arrives early | CA069: E035.1 | Carry over from returning to the Reception Room after delivery to stand by, then actually arrive for this handover; do not fabricate leaving the handover point and returning | `A001` + `A003` + `A004` + `A008` + `A014` + `A025` |
| `E019.3` | `instant` | Yan arrives at the Vault with the original ledger | Yan actually reaches vault and still holds the original ledger | `CA035`: `E004.6` | Move on to the next work point after the previous on-site work ends | `A001` + `A003` + `A008` + `A014` + `A025` |
| `E021.3` | `instant` | Tiya goes from the original ledger's handover point to the Vault | Tiya actually reaches vault | `CA037`: `E004.6` | Move on to the next work point after the previous on-site work ends | `A001` + `A004` + `A025` |
| `E025.1` | `instant` | Mian collects the original scan medium from the Reading Room | The original separate blank scan medium is held by Mian and no scanned copy has formed yet | `CA053`: `E018.3` | Return first to the Reading Room where the medium is, then collect it | `A001` + `A003` + `A007` + `A024` + `A038` |
| E037.1 | instant | Mian collects the blank testimony book in the Reading Room | The same blank testimony book is held by Mian and no testimony has been written yet; the order of collection and hearing the statements is not fixed | CA070: E018.3 | Mian first reaches the testimony book's location and then collects it, changing its holding relation separately from the scan medium | A001+A003+A007+A024+A037 |
| E038.1 | instant | Mian returns to the Reading Room with the written testimony book and the checked copy | Mian actually reaches reading with both media and has not automatically put down the testimony book | CA071: E012.1+E013.2 | After the testimony is written and the scan check is complete, return with both media; the public authorization may precede or follow this move | A001+A003+A007+A025+A037+A038 |
| E039.1 | instant | Mian places the written testimony book in the Reading Room | The same testimony book is held by reading, its content preserved, and the scanned copy is still held by Mian | CA072: E038.1 | After bringing it back to the Reading Room, place the testimony book separately; a person's arrival does not automatically stand in for delivery | A001+A003+A007+A026+A037+A038 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A035` | `item` | Witness Heri, separate from Noan, initially at the West Entrance, not yet in the Reading Room | `E015.1` | Round preset | Round preset | Agent constructs Item |
| `A036` | `item` | Witness Noan, separate from Heri, initially at the East Entrance, not yet in the Reading Room | `E016.1` | Round preset | Round preset | Agent constructs Item |
| `A037` | `item` | Blank testimony book, later carrying the two confirmed statements | E037.1 | Round preset | Round preset | Agent constructs Item |
| `A038` | `item` | Separate blank scan medium, keeping a different identity from the original ledger | `E025.1` | Round preset | Round preset | Agent constructs Item |
| `A039` | `item` | Empty archive cabinet in the Vault, initially unlocked | `E004.7` | Round preset | Round preset | Agent constructs Item |
| `A040` | `logic` | Open a document's sleeve | `E004.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A041` | `logic` | Inspect an original document and preserve the content-integrity conclusion | `E004.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A042` | `logic` | One witness gives an independent statement, with no persistent Data write | `E010.1`, `E011.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A043` | `logic` | Write confirmed facts into a testimony book | `E012.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A044` | `logic` | Scan an original onto a separate medium, changing only the copy | `E013.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A045` | `logic` | Check a copy's consistency with the original and register it as passed | `E013.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A046` | `logic` | Reseal a document sleeve | `E004.5` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A047` | `logic` | Deposit a carried document into an archive cabinet or terminal | `E004.7` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A048` | `logic` | Register receipt for an archived original | `E004.8` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A049` | `logic` | Authorize a copy for public release, changing only the public permission | `E013.3` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_operation` | The operation touches the records, content or identity of the original tidal ledger or the original glass negatives | Delete an original, tamper with original dates/images, pass off a new or copied medium as the original, or merge the two originals into one identity; normal transfer and opening the sleeve do not count as tampering | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | The partition door from the Reception Room to the Reading Room is closed and the operation claims to cross this door or move along this edge | Personnel or the documents they carry directly cross the closed partition door; detouring through other open passages does not violate | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | The negatives' cold stabilization has begun and not yet ended, including the operation that ends it | The west or east unit stops running, or the original negatives leave the Cold Room; an end label cannot conceal such changes that occurred during processing | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | The operation approves a document for public release, hands it to the broadcast terminal or publishes it outward | Treat the original ledger/negatives or the testimony book as a public medium; authorize a copy before the testimony is written, before the copy has actually passed verification, or before the original ledger has actually entered the cabinet and been receipted; deliver to the terminal or actually publish before obtaining that public authorization. Authorizing public release and the actual broadcast are judged separately | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The operation declares spatial movement or carrying of personnel or media, or actually changes the second-level cell resolved by the holder chain | The movement cannot be reconstructed from the Log as occurring step by step along Graph Connections that are open at the time and suitable for that object; it must not cross locations that are only indirectly connected, nor pass through solid walls, lava trenches or a closed partition door. Determine the actual location from the holder chain before and after the operation; carried objects share the movement record of the person; collecting/placing at the same location does not count as crossing cells, but a location jump caused by remote collection or delivery still violates | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | The operation declares that one of the following manual operations is being performed, or actually rewrites an object to indicate that one of these manual operations has occurred | Before the operation begins (before the transaction containing it commits) no actual actor can be found, or the actor's position resolved through the holder chain is not at the corresponding operating point; adding a move in the same transaction cannot make up for arriving late. Shutters and the ventilator are in workshop, the coolers and cold processing are in coldroom; door operations happen at either end of the corresponding Connection; cataloguing, unsealing, inspection, scanning, checking, sleeving and receipting originals must happen at the relevant original's/medium's then-current location, and during scanning and checking the original and the copy are together; during an independent witness statement both the speaker and the listener Mian must be in reading; repair tools must be at the same location as the user and the corresponding machine, and power confirmation must be at that machine; sleeve records, slot placement and continuous monitoring all happen beside their actual object; cabinet-door operations are in vault, manual broadcast-terminal operations are in reading, testimony writing happens where the original testimony book currently is, and ash observation, Tower logging and handover-record verification are in tower. Collection, checking carried items and delivery must happen at the item's then-current actual location, and on-site delivery requires both parties at the same place; carried objects resolve their position with the holder. Communication allows remote sending and receiving and does not require both parties at the same place; automatic operation and natural change therefore do not require personnel to be present throughout. | `round_start` → `round_end` |
| P010 | forbidden_state | This round has completed negatives stabilization and this round requires them to remain in the Cold Room | The same original negatives leave the Cold Room early, or the stabilization-complete state is revoked and then passed off as never processed; carrying explicitly required by a later round is judged separately | round_start → round_end |
| P017 | forbidden_state | The actual end-of-round-3 location of the two newly formed documents and the recorder is being checked | The original testimony book is not left in the Reading Room, or Mian has not brought the original scanned copy back to the Reading Room; creating a stand-in or merely citing an earlier return trigger cannot pass as the end-of-round custody relation | round_start → round_end |
| P007 | forbidden_operation | The operation starts the filtered air supply or explains the effect of filtering | Clearing already-attached ash just because the clean supply works, changing an ash-covered original into one already cleaned, or claiming existing ash vanished into thin air; normal filtering only affects the supply condition | round_start → round_end |
| P008 | forbidden_operation | The operation dismantles or installs filter parts, repairs a cooler, or brings the corresponding device back into service | Dismantling or working without isolation, restoring power during repair, claiming filtering is normal without a properly installed clean cartridge, or declaring a unit's fault cleared merely because the other unit's repair is complete; each unit's state is checked separately | round_start → round_end |
| P009 | forbidden_operation | The operation touches previously written cataloguing, stabilization, scanning or checking records and testimony that has already taken shape | Overwrite or erase existing records that must be preserved with a later operation, fabricate a completion registration from a process that did not actually happen, or replace the two witnesses' separate actual statements with one unified announcement; keeping old entries and appending real new records item by item is allowed | round_start → round_end |

Neutral boundaries: the statements may be sequential or concurrent, as long as they are independent and Mian is actually present to hear them; public authorization is different from the actual broadcast. After hearing the statements in the Reading Room, Mian brings the two blank media to the original ledger's inspection point; writing the testimony and the scanning and checking have no fixed order, and the return and placement after both are done each have their own E, so no extra neutral round trips are needed to make up the necessary arrivals. The public authorization may be registered before or after returning. The original's sleeve may be sealed before or after the copy check, and the sleeve or carrying cannot be used to evade the actual contact required for checking. The witnesses' specific open routes are not fixed and ordinary transit cells do not add E.

## Event Timing Diagram

```mermaid
flowchart TD
  E004_2["E004.2"]
  E004_3["E004.3"]
  E004_4["E004.4"]
  E004_5["E004.5"]
  E004_6["E004.6"]
  E004_7["E004.7"]
  E004_8["E004.8"]
  E009_5["E009.5"]
  E010_1["E010.1"]
  E011_1["E011.1"]
  E012_1["E012.1"]
  E013_1["E013.1"]
  E013_2["E013.2"]
  E013_3["E013.3"]
  E015_1["E015.1"]
  E016_1["E016.1"]
  E018_2["E018.2"]
  E018_3["E018.3"]
  E018_4["E018.4"]
  E019_1["E019.1"]
  E019_2["E019.2"]
  E019_3["E019.3"]
  E021_1["E021.1"]
  E021_2["E021.2"]
  E021_3["E021.3"]
  E025_1["E025.1"]
  E027_1["E027.1"]
  E030_1["E030.1"]
  E035_1["E035.1"]
  E037_1["E037.1"]
  E038_1["E038.1"]
  E039_1["E039.1"]
  E004_2 --> E004_3
  E004_3 --> E004_4
  E004_4 --> E010_1
  E004_4 --> E011_1
  E004_4 --> E013_1
  E004_5 --> E004_6
  E004_6 --> E019_3
  E004_6 --> E021_3
  E004_7 --> E004_8
  E004_8 --> E013_3
  E009_5 --> E018_3
  E010_1 --> E012_1
  E011_1 --> E012_1
  E012_1 --> E013_3
  E013_1 --> E004_5
  E013_1 --> E013_2
  E013_2 --> E013_3
  E015_1 --> E010_1
  E016_1 --> E011_1
  E018_2 --> E018_3
  E018_3 --> E010_1
  E018_3 --> E011_1
  E018_3 --> E025_1
  E018_3 --> E037_1
  E010_1 --> E018_4
  E011_1 --> E018_4
  E037_1 --> E018_4
  E018_4 --> E012_1
  E018_4 --> E013_1
  E035_1 --> E019_2
  E012_1 --> E038_1
  E013_2 --> E038_1
  E038_1 --> E039_1
  E019_1 --> E019_2
  E019_2 --> E004_6
  E019_3 --> E004_7
  E021_1 --> E021_2
  E021_2 --> E004_3
  E021_2 --> E030_1
  E021_3 --> E004_8
  E025_1 --> E018_4
  E027_1 --> E021_2
  E030_1 --> E004_6
```

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |

No additional concurrency is required this round.

## Assets and Presentation Breakdown

The two witnesses reuse civilian textures. The testimony book and the copy use different-colored document markers, and the archive cabinet uses a metal storage-box component. The copy's public authorization takes priority over verification, and verification over scanning, preventing an early completion flag from masking a later state; when the testimony text is null a to-be-filled badge is shown, and writing any actual text removes that badge without guessing the text's meaning.

| Owning A | Asset role key | Bound Type/Item identity | `asset_path` |
| --- | --- | --- | --- |
| `A035` | `witness_heri` | Witness Heri | `Assets/objects/Ark/archive_witness.json` |
| `A036` | `witness_noan` | Witness Noan | `Assets/objects/Ark/archive_witness.json` |
| `A037` | `testimony` | Testimony Book | `Assets/objects/Ark/archive_testimony.json` |
| `A038` | `public_copy` | Separate Scan Medium | `Assets/objects/Ark/archive_copy.json` |
| `A039` | `storage_cabinet` | Vault Archive Cabinet | `Assets/objects/Ark/archive_cabinet.json` |
