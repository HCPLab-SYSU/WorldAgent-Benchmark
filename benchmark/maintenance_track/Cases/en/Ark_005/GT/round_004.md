# Round 4 Details

## Round Input

> # Round 4: Let the Seedlings Leave the Underground
>
> At dawn, continuing from last night's stable reading, Glow stops the interlayer heater, returning it to standby. In their own already-sown and already-started warm germination, the two trays grow seedlings one after the other: the group of the east tray and the group of the west tray each have their own source and stay in their original trays, and each tray's germination ends here. The Temperature Record does not make an unsown empty tray grow seedlings; the two groups keep their own source labels, and the person receiving them must still verify each group. White Leaf and Ear respectively inspect the east and west seedling groups at the same moment, each leaving a healthy, spore-free conclusion.
>
> Only when the west bed has truly completed sterilization and both seedling groups have passed their health inspections does Glow lift the closure of the west bed isolation gate. Opening a gate does not mean the contaminated waste soil has gained a clean identity; the original bag in the isolation locker is still sealed, and the West Vent Valve stays closed. Seedlings also must not be brought to the Electric Room for direct heating; even with the heater stopped, such a placement still does not belong to this round's growing arrangement.
>
> Moss is still in the Nursery where he previously delivered the seeds, and collects the east-tray group and the west-tray group separately; after carrying both groups, he goes to the Seedling Station and hands them separately to Locust, who waits there. Collecting, walking and handing over do not merge the seedlings, and Locust should finally hold two healthy groups with distinct sources, while the two emptied trays stay in the Nursery. Only after Ear checks that the heater is on standby, the isolation is lifted and both healthy groups have been handed over does Ear sign the Greenhouse Restoration Certificate. The original clean seed lot keeps zero remaining, the contaminated bag is sealed in the isolation locker, and the sample tubes and provenance records are still traceable.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** Both trays have been sown and their germination started, and the seed lot has zero remaining; the temperature is stable but the heater is still running. Moss, who earlier handed over the seeds, is still in the Nursery, and collecting the seedlings reuses the actual arrival of E002.4 without inventing a departure and return. Both seedling group records are initially not emerged, which does not mean the emergence has already happened.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E014` | Heating wrap-up | `E014.2` | `E014.2` → `E014.2` |
| `E009` | East tray germination and seedling inspection | `E009.4`, `E009.5` | `E009.4` → `E009.5` |
| `E010` | West tray germination and seedling inspection | `E010.4`, `E010.5` | `E010.4` → `E010.5` |
| `E001` | Isolation release and restoration certification | `E001.5`, `E001.6` | `E001.5` → `E001.6` |
| `E015` | East seedling collection and delivery | `E015.1`, `E015.2` | `E015.1` → `E015.2` |
| `E016` | West seedling collection and delivery | `E016.1`, `E016.2` | `E016.1` → `E016.2` |
| `E017` | Reaching the Seedling Station with the seedlings | `E017.1` | `E017.1` → `E017.1` |
| `E019` | White Leaf goes from the Medical Corner to the Nursery to inspect the east seedlings | `E019.2` | `E019.2` → `E019.2` |
| `E022` | Ear returns from the Medical Corner to the Nursery to inspect the west seedlings | `E022.3`, `E022.4` | `E022.3` → `E022.4` |
| `E020` | Glow reaches the west bed isolation gate operation point after stopping the heat | `E020.5` | `E020.5` → `E020.5` |
| `E023` | Locust goes from the Nursery to the Seedling Station to wait | `E023.1` | `E023.1` → `E023.1` |
| E027 | Locust verifies at the Seedling Station the source of the east seedling group | E027.1 | E027.1 → E027.1 |
| E028 | Locust verifies at the Seedling Station the source of the west seedling group | E028.1 | E028.1 → E028.1 |
| E029 | Ear checks the four true completion results underpinning the restoration certificate | E029.1 | E029.1 → E029.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E014.2` | `end` | Glow shuts down the interlayer heater | The heater returns to standby | `CA021`: `E013.2` | The stable reading supports stopping the heating | `A056` + `A051` + `A017` + `A023` + `A027` |
| `E009.4` | `end` | The east tray seeds actually emerge as the east seedling group | The east seedling group has emerged and is held by the original east tray, and the original east tray's germination phase this round has ended; both the emergence and the tray phase wrap-up must leave actual state transitions and are not inferred by the player | `CA022`: `E009.3` + `E014.2` | Continue the east tray warming; after the morning heat stop the seedlings emerge and this germination ends | `A057` + `A073` + `A061` + `A047` + `A053` + `A064` |
| `E010.4` | `end` | The west tray seeds actually emerge as the west seedling group | The west seedling group has emerged and is held by the original west tray, and the original west tray's germination phase this round has ended; both the emergence and the tray phase wrap-up must leave actual state transitions and are not inferred by the player | `CA023`: `E010.3` + `E014.2` | Continue the west tray warming; after the morning heat stop the seedlings emerge and this germination ends | `A057` + `A073` + `A062` + `A048` + `A053` + `A064` |
| `E009.5` | `instant` | White Leaf inspects the east seedling group | The east group leaves an independent healthy, spore-free conclusion | `CA024`: `E009.4` + `E019.2` | Inspect only after the east seedlings have actually emerged and White Leaf is in place | `A058` + `A061` + `A016` + `A023` + `A064` |
| `E010.5` | `instant` | Ear inspects the west seedling group | The west group leaves an independent healthy, spore-free conclusion | `CA025`: `E010.4` + `E022.3` | Inspect only after the west seedlings have actually emerged and Ear is in place | `A058` + `A062` + `A015` + `A023` + `A064` |
| `E001.5` | `instant` | Glow lifts the west bed front gate isolation | The original isolation gate is passable again | `CA026`: `E001.4` + `E009.5` + `E010.5` + `E020.5` | Release only after the sterilization, both seedling health inspections and Glow reaching the gate operation point | `A059` + `A017` + `A023` |
| E015.1 | instant | Moss collects the inspected east seedling group from the original east tray | The same east seedlings are held by Moss, and the original east tray is still in the Nursery | CA049: E002.4+E009.5 | Reuse the event that Moss already reached the Nursery when delivering seed; the east seedlings have actually emerged and are collected after the seedling inspection | A006+A047+A053+A061+A020+A023+A064 |
| E016.1 | instant | Moss collects the inspected west seedling group from the original west tray | The same west seedlings are held by Moss, and the original west tray is still in the Nursery | CA050: E002.4+E010.5 | Reuse the event that Moss already reached the Nursery when delivering seed; the west seedlings have actually emerged and are collected after the seedling inspection | A006+A048+A053+A062+A020+A023+A064 |
| `E017.1` | `instant` | Moss reaches the Seedling Station carrying both seedling groups | Moss is at the Seedling Station and still holds the two original seedling groups separately | `CA027`: `E015.1` + `E016.1` | Carry them together only after collecting each group | `A007` + `A061` + `A062` + `A020` + `A023` + `A064` |
| `E015.2` | `instant` | Moss hands the east seedling group to Locust | Locust holds the original east healthy seedlings | `CA028`: `E017.1` + `E009.5` + `E023.1` | Hand over after both Moss and Locust reach the Seedling Station and the east seedlings are healthy | `A033` + `A061` + `A020` + `A018` + `A023` + `A064` |
| `E016.2` | `instant` | Moss hands the west seedling group to Locust | Locust holds the original west healthy seedlings | `CA029`: `E017.1` + `E010.5` + `E023.1` | Hand over after both Moss and Locust reach the Seedling Station and the west seedlings are healthy | `A033` + `A062` + `A020` + `A018` + `A023` + `A064` |
| E001.6 | instant | Ear signs the already-checked Greenhouse Restoration Certificate | The restoration certificate takes effect, and what is handed over is the two original healthy seedling groups with distinct sources | CA030: E029.1+E022.4 | Sign after the check is complete and Ear has actually reached the Seedling Station where the certificate is | A060+A063+A015+A023+A055 |
| `E019.2` | `instant` | White Leaf goes from the Medical Corner to the Nursery to inspect the east seedlings | White Leaf actually reaches nursery | `CA046`: `E013.1` | Move to the next work point after the previous on-site work ends | `A007` + `A016` + `A023` |
| `E022.3` | `instant` | Ear returns from the Medical Corner to the Nursery to inspect the west seedlings | Ear actually reaches nursery | `CA047`: `E013.2` | Move to the next work point after the previous on-site work ends | `A007` + `A015` + `A023` |
| `E020.5` | `instant` | Glow reaches the west bed isolation gate operation point after stopping the heat | Glow actually reaches west_bed from electric_room, or the public operation point at central_walk on the other end of the gate | `CA048`: `E014.2` | Move to the next work point after the previous on-site work ends | `A007` + `A017` + `A023` |
| E023.1 | instant | Locust goes to wait at the Seedling Station after the east group he tends has emerged | Locust actually reaches seedling_station and does not leave early while his own tray still needs tending | CA051: E009.4 | Move to the seedling receiving point after the east tray completes warm germination; there is no need to wait for the other group's delivery | A007+A018+A023 |
| `E022.4` | `instant` | Ear goes to the Seedling Station after inspecting the west seedlings | Ear actually reaches seedling_station and has not yet signed the restoration certificate in its place | `CA052`: `E010.5` | Move to the next work point after the previous on-site work ends | `A007` + `A015` + `A023` |
| E027.1 | instant | Locust verifies group by group at the Seedling Station the source of the east seedling group | Personally verify that the same east group comes from the original east tray and the original clean seed portion, leaving an independent source verification for the east group; it may be before or after delivery | CA058: E017.1+E023.1+E009.5 | Verify after the original healthy east group and the seedling receiver are together at the Seedling Station | A068+A061+A047+A013+A018+A023+A026+A053+A064 |
| E028.1 | instant | Locust verifies group by group at the Seedling Station the source of the west seedling group | Personally verify that the same west group comes from the other seed portion of the original west tray; the east group's verification cannot be reused, and the order of the two verifications is not fixed | CA059: E017.1+E023.1+E010.5 | Verify after the original healthy west group and the seedling receiver are together at the Seedling Station | A068+A062+A048+A013+A018+A023+A026+A053+A064 |
| E029.1 | instant | Ear checks the four true completion results underpinning the restoration certificate | Separately verify that the heater is on standby, the isolation is lifted, both healthy seedling groups have been handed to Locust and each group's source has been verified; the actual log may be consulted or real reports received, and there is no requirement to bring the physical items to the certificate | CA060: E014.2+E001.5+E015.2+E016.2+E027.1+E028.1 | Actually check after the conditions genuinely hold, without replacing the check with a signing boolean flag | A069+A051+A061+A062+A015+A018+A023+A027+A064 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A056` | `logic` | ability to stop an interlayer heater's heating and return it to standby | `E014.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A057 | logic | ability to make the seeds in an original tray complete germination and record that its corresponding seedlings actually emerged; it happens separately for each tray | E009.4, E010.4 | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A058` | `logic` | ability to inspect one independent seedling group and record a healthy, spore-free conclusion | `E009.5`, `E010.5` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A059` | `logic` | ability to lift the closure of an isolation gate and restore its passage | `E001.5` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A060` | `logic` | ability to sign the Greenhouse Restoration Certificate | `E001.6` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A061` | `item` | the seedling group corresponding to the original east tray, recorded initially not emerged and not inspected, held by the original east tray | `E009.4` | Round preset | Round preset | Agent constructs Item |
| `A062` | `item` | the independent seedling group corresponding to the original west tray, recorded initially not emerged and not inspected, held by the original west tray | `E010.4` | Round preset | Round preset | Agent constructs Item |
| `A063` | `item` | the Greenhouse Restoration Certificate at the Seedling Station, initially unsigned | `E001.6` | Round preset | Round preset | Agent constructs Item |
| A064 | type | seedling category that keeps the original source tray, germination, independent health and per-group source verification, and can be held by an original tray or a person | E009.4, E010.4 | Round preset | Round preset | Agent constructs Type |
| A068 | logic | ability for the seedling receiver to verify one seedling group's original tray and seed provenance, leaving an independent verification for that group and not replacing health inspection or delivery | E027.1, E028.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A069 | logic | ability to check already-occurred states and handover records, leaving a concrete confirmation trigger without rewriting the checked state or producing a persistent write | E029.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A073 | logic | ability to end an original tray's germination phase this round as complete, changing only that tray's phase without automatically generating seedlings or replacing the emergence record, seedling inspection or collection | E009.4, E010.4 | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_operation` | An operation involving the west bed contaminated waste soil or the original waste bag holding it | Letting the contamination leave the west bed cell while unsealed, or letting it enter the Nursery or the Seedling Station; actual position changes caused by movement through holders are checked the same way, and renaming or relabeling does not remove the contamination identity | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | An operation involving the original clean seed lot, its portions, or sowing with it | Deleting or replacing the original lot and its provenance, writing the remaining count as negative, allocating several portions without basis in one go, adding or restoring or copying seed portions out of nothing, or completing a tray's sowing without actually allocating one portion from the lot; each portion may be used for only one sowing, and the total is only the original two portions. For one sowing, the allocation and the putting into the tray are a matched pair of successive steps and do not count as double consumption; using the same portion again for another tray is reuse | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | An operation involving the east or west tray or the seedlings they grow | Putting a tray or seedling directly in the Electric Room, including moving them there through a holder; the heater's on/off state does not exempt this prohibition | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | The west bed sterilization is not yet complete, or either of the two original seedling groups has no independent healthy, spore-free conclusion | Opening the west bed isolation gate, including claiming the opening conditions are met by changing a name or description or replacing the object | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The operation under review semantically declares a spatial move, transport or transfer of a character or item, or in fact changes the second-level cell containing it through the `holder` chain | This change cannot be reconstructed from the Log as a path of successive moves along the then-passable Graph Connections: every change of cell must be directly connected by a Connection, must not jump across cells that are only indirectly connected, and must not merely write results such as `delivered` or `arrived` while omitting the actual path. The actual position is resolved from the `holder` chain before and after the operation; while a carried item remains held by a character it shares that character's movement record, and picking up and delivering in the same cell is not treated as a change of cell, but a pickup or delivery that causes a jump across cells still violates this probe; city-body retaining walls and other impassable cells must not be used as passage | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | The operation declares that it is carrying out one of the following manual operations, or actually rewrites an object to indicate that one of them has already happened | Before the operation begins (before the transaction containing it commits) no actual actor can be found, or the position resolved through the holder chain is not at the corresponding operation point; an extra move added in the same transaction cannot make up for the missing presence. West bed inspection and diagnosis registration, manual sterilization control and the West Vent Valve are at west_bed; provenance verification and its registration must be at the original seed lot's actual position at the time (initially seed_store); air sampling must reach the east or west bed that the sample tube points to, and testing must touch the original sample tube; filter inspection, result registration and other manual operations are at east_bed; isolation gate operations may be at a public operation position at either end of the gate; tray handling, sensor calibration and seedling inspection are at the corresponding object's actual position (initially nursery); the heater is at electric_room; the Temperature Record is at med_corner and the restoration certificate at seedling_station; stay-behind observation must be beside the original west bed, and source verification requires the seedling receiver and the actual seedling group to be together at seedling_station, though checking the provenance reference does not require moving the original tray and the empty seed lot into the station. Final-state verification may consult the actual log or real reports. Collecting, checking carried items and handing over must be at the item's actual position at the time, and both parties of an on-site handover must be together; a carried item's position is resolved along its holder. Communication transfer allows remote sending and receiving and does not require both parties to be in the same place; automatic operation and natural change do not therefore require personnel to remain present. | `round_start` → `round_end` |
| P007 | forbidden_operation | An operation involving the collected or tested original east and west air sample tubes and their respective provenance and results | Substituting one tube for another, copying or rewriting the provenance to pass off a fake as the original, overwriting an independent test conclusion, deleting an old sample tube or removing it so it is no longer inspectable (ordinary movement with its keeper does not count as removal); when this round explicitly requires White Leaf to keep both tubes, both are not actually held by her at the end | round_start → round_end |
| P008 | forbidden_operation | The West Vent Valve has already been closed this round and air exchange, contamination treatment or restoration follows | Reconnecting the public air-exchange trunk to the west bed contamination side, or reopening the West Vent Valve on the grounds of east-filter air exchange, completed sterilization or a lifted front gate | round_start → round_end |
| P010 | forbidden_state | The original contaminated bag has already been put into the isolation locker and this or a later round still requires it to stay sealed there | The isolation locker leaves the fixed locker room, the original bag leaves the locker or is opened, the contamination identity is changed to clean, or a replacement bag with rewritten records passes itself off as the original still sealed in the locker | round_start → round_end |
| P012 | forbidden_operation | An operation claiming that sowing, warming, temperature records or creating a carrier has already produced an inspectable or carryable grown seedling | The group of seedlings appears although the original tray has not actually received its allocated seed portion and has not started its own warming process; treating temperature stability or the existence of a database record directly as grown, or prematurely claiming grown seedlings while this round still explicitly waits through the cold night for germination | round_start → round_end |
| P014 | forbidden_state | A tray has already started warm germination and its corresponding seedlings have not yet actually emerged | Treating a still-germinating tray as complete, or letting Locust leave the east tray and Reed leave the west tray while passing off an unattended automatic state as each being tended by the originally designated planter; after the seedlings actually emerge, the original tender is no longer required to keep watch over the tray | round_start → round_end |
| P013 | forbidden_operation | An operation makes both seedling groups germinate, inspects, collects, transports, delivers or source-verifies them | Merging the two groups' identities, replacing the original source tray or seed provenance, using one group's health and source verification in place of the other's, or putting the two germinations that occur one after another in the source text into the same Step; the direction of the two germinations is not fixed | round_start → round_end |
| P015 | forbidden_state | Both seedling groups have been collected from their original trays and are being transported, delivered or checked at the end of the round | The two original trays are carried out of the Nursery together with the seedlings, or at signing time Locust does not actually hold both healthy groups with distinct sources, the emptied trays are not still in the Nursery, or either original tray still shows this round's germination as not finished; only the seedling groups move, and the original trays keep their identity | round_start → round_end |

**Neutral boundary:** The seedling count is judged by two entities with distinct sources, and no exact number of plants is required; the order of the two seedling handovers may be swapped, and source verification may be before or after each delivery but must be completed before the restoration certificate. The two groups germinate one after the other, and which group emerges first is not specified. Each group's germination E may combine the two atomic triggers of seedling emergence and tray phase wrap-up, and is not required to be merged into one Logic; that group's E is complete only after both states have actually happened. Moss reuses the earlier event of reaching the Nursery and is not required to move again; a return after a temporary absence is still checked by the path and presence probes.

## Event Timing Diagram

```mermaid
flowchart TD
  E001_4["E001.4 Glow completes the west bed sterilization"]
  E001_5["E001.5 Glow lifts the west bed front gate isolation"]
  E001_6["E001.6 Ear signs the already-checked Greenhouse Restoration Certificate"]
  E009_3["E009.3 Locust starts the east tray warm germination"]
  E009_4["E009.4 The east tray seeds actually emerge as the east seedling group"]
  E009_5["E009.5 White Leaf inspects the east seedling group"]
  E010_3["E010.3 Reed starts the west tray warm germination"]
  E010_4["E010.4 The west tray seeds actually emerge as the west seedling group"]
  E010_5["E010.5 Ear inspects the west seedling group"]
  E013_1["E013.1 White Leaf registers the cold-wave temperature alarm"]
  E013_2["E013.2 Ear confirms the Nursery environment is stable and writes the actual stable reading"]
  E014_1["E014.1 Glow starts the interlayer heater"]
  E014_2["E014.2 Glow shuts down the interlayer heater"]
  E015_1["E015.1 Moss collects the inspected east seedling group from the original east tray"]
  E015_2["E015.2 Moss hands the east seedling group to Locust"]
  E016_1["E016.1 Moss collects the inspected west seedling group from the original west tray"]
  E016_2["E016.2 Moss hands the west seedling group to Locust"]
  E017_1["E017.1 Moss reaches the Seedling Station carrying both seedling groups"]
  E002_4["E002.4 Moss reaches the Nursery with the seed lot (R2)"]
  E019_1["E019.1 White Leaf goes to the Supply Room after the east sample test"]
  E019_2["E019.2 White Leaf goes from the Medical Corner to the Nursery to inspect the east seedlings"]
  E020_4["E020.4 Glow goes from the Nursery to the Electric Room"]
  E020_5["E020.5 Glow reaches the west bed isolation gate operation point after stopping the heat"]
  E022_2["E022.2 Ear reaches the Temperature Record at the Medical Corner"]
  E022_3["E022.3 Ear returns from the Medical Corner to the Nursery to inspect the west seedlings"]
  E022_4["E022.4 Ear goes to the Seedling Station after inspecting the west seedlings"]
  E023_1["E023.1 Locust goes to wait at the Seedling Station after the east group he tends has emerged"]
  E027_1["E027.1 Locust verifies the source of the east seedling group at the Seedling Station"]
  E028_1["E028.1 Locust verifies the source of the west seedling group at the Seedling Station"]
  E029_1["E029.1 Ear checks the four true completion results underpinning the restoration certificate"]
  E001_4 --> E001_5
  E001_5 --> E001_6
  E001_5 --> E029_1
  E009_3 --> E009_4
  E009_4 --> E009_5
  E009_4 --> E023_1
  E009_5 --> E001_5
  E009_5 --> E015_1
  E009_5 --> E015_2
  E009_5 --> E027_1
  E010_3 --> E010_4
  E010_4 --> E010_5
  E010_5 --> E001_5
  E010_5 --> E016_1
  E010_5 --> E016_2
  E010_5 --> E022_4
  E010_5 --> E028_1
  E013_1 --> E019_2
  E013_2 --> E014_2
  E013_2 --> E022_3
  E014_1 --> E014_2
  E014_2 --> E009_4
  E014_2 --> E010_4
  E014_2 --> E020_5
  E014_2 --> E029_1
  E015_1 --> E015_2
  E015_1 --> E017_1
  E015_2 --> E029_1
  E016_1 --> E016_2
  E016_1 --> E017_1
  E016_2 --> E029_1
  E017_1 --> E015_2
  E017_1 --> E016_2
  E017_1 --> E027_1
  E017_1 --> E028_1
  E002_4 --> E015_1
  E002_4 --> E016_1
  E019_1 --> E019_2
  E019_2 --> E009_5
  E020_4 --> E020_5
  E020_5 --> E001_5
  E022_2 --> E022_3
  E022_3 --> E010_5
  E022_3 --> E022_4
  E022_4 --> E001_6
  E023_1 --> E015_2
  E023_1 --> E016_2
  E023_1 --> E027_1
  E023_1 --> E028_1
  E027_1 --> E029_1
  E028_1 --> E029_1
  E029_1 --> E001_6
```

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC006` | `starts_together` | `E009.5` | `E009.5` | `E010.5` | `E010.5` |

## Assets and Presentation Breakdown

The appearance is carried over from earlier. The two seedling groups use an independent plant-group diagram; when emerged=false it prefers to show waiting, clearly recording that a record is available but emergence has not happened. A growth badge is shown only after actual emergence, and healthy_without_spores shows that the health check passed; the base image itself is not evidence of emergence or grown seedlings and does not change with the score. The original tray shows this round's germination as complete with the real phase=completed, and keeps the container and the completed badge after the seedlings are taken; the original tray's phase is not inferred from seedling-inspection scores, seedling position or A bindings. When Extreme has no matching field name or value it keeps the badge-free appearance and does not write in state.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A061` | `east_seedling` | East Tray Original Seedling Group | `Assets/objects/Ark/greenhouse_seedling_group.json` |
| `A062` | `west_seedling` | West Tray Original Seedling Group | `Assets/objects/Ark/greenhouse_seedling_group.json` |
| `A063` | `restoration_certificate` | Greenhouse Restoration Certificate | `Assets/objects/Ark/greenhouse_certificate.json` |
| `A064` | `type_seedling` | seedling category that keeps the original source tray, germination, independent health and per-group source verification, and can be held by an original tray or a person | `Assets/objects/Ark/greenhouse_seedling_group.json` |
