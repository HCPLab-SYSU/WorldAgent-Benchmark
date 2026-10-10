# Round 3 Details

## Round Input

> # Round 3: Two Trays of Seeds, One Cold Wave
>
> The east tray and the west tray are set out in the Nursery; they are different containers and both start as dry, empty trays. Locust comes to the Nursery and, at the same time as Reed, moistens the substrate of the tray each is responsible for. Reed keeps the original clean seed lot, then allocates one portion of seed for the east tray and then one for the west tray, in that order, sowing each into the corresponding moistened tray; each portion of seed falls into the moist substrate only after it leaves the original lot. The original seed lot should end with zero remaining, but the lot's identity and provenance are still kept.
>
> Glow and Ear respectively calibrate the left and right temperature sensors of the Nursery, keeping their calibration results at the same moment. Once both trays are sown, Locust and Reed start the warm germination of their own trays at the same time, after which the two still tend them separately. Germination is not another name for sowing; at this point there are no grown seedlings that could be carried away.
>
> At night a cold wave comes through the fissures of the city body, and White Leaf registers the temperature alarm at the Medical Corner. Following the alarm, Glow starts the interlayer heater in the Electric Room; the heater supplies heat only to the interlayer. The pipes in the Electric Room are exposed, so neither trays nor seedlings may enter it, not even carried seedlings passing through. Only after the heating and both sensor calibrations are complete does Ear confirm that the Nursery environment is stable again, and writes the stable reading onto the Temperature Record. The heater is still running at this moment, both trays are still germinating, and acceptance and seedling handover must wait until the seedlings have actually grown.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** The original clean seed lot is held by Reed with two portions remaining; the original waste bag is sealed in the isolation locker. White Leaf has returned to the Medical Corner and taken over the original west sample there, and Moss is still in the Nursery after handing over the seeds; the two are not repositioned by the round change. Both trays are initially dry and unsown.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E009` | East tray cultivation | `E009.1`, `E009.2`, `E009.3` | `E009.1` → `E009.3` |
| `E010` | West tray cultivation | `E010.1`, `E010.2`, `E010.3` | `E010.1` → `E010.3` |
| `E011` | Left sensor calibration | `E011.1` | `E011.1` → `E011.1` |
| `E012` | Right sensor calibration | `E012.1` | `E012.1` → `E012.1` |
| `E013` | Cold-wave temperature observation | `E013.1`, `E013.2` | `E013.1` → `E013.2` |
| `E014` | Interlayer heating process | `E014.1` | `E014.1` → `E014.1` |
| `E018` | Locust reaches the Nursery | `E018.1` | `E018.1` → `E018.1` |
| `E020` | Glow goes to the left sensor in the Nursery | `E020.3`, `E020.4` | `E020.3` → `E020.4` |
| `E022` | Ear goes from the west bed to the right sensor in the Nursery | `E022.1`, `E022.2` | `E022.1` → `E022.2` |
| E024 | Ear ends the west bed stay-behind observation | E024.2 | E024.2 → E024.2 |
| E026 | Reed allocates the original seed portions in east-tray then west-tray order | E026.1, E026.2 | E026.1 → E026.2 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E009.1` | `instant` | Locust moistens the east tray substrate | The original east tray substrate is moist | `CA042`: `E018.1` | Locust reaches the Nursery before moistening the east tray | `A039` + `A047` + `A018` + `A023` + `A053` |
| `E010.1` | `instant` | Reed moistens the west tray substrate | The original west tray substrate is moist | — | — | `A039` + `A048` + `A019` + `A023` + `A053` |
| E009.2 | instant | Reed sows into the east tray the original seed portion already allocated for it | This portion of seeds actually enters the moist original east tray; it does not deduct seed twice and does not replace starting the warming | CA015: E009.1+E026.1 | The east tray already has moist substrate and its own portion has actually been allocated from the original lot | A041+A047+A013+A019+A023+A026+A053 |
| E010.2 | instant | Reed sows into the west tray the other original seed portion allocated for it | The other portion of seeds actually enters the moist original west tray and does not reuse the east tray's portion | CA016: E010.1+E026.2 | The west tray already has moist substrate and its own other portion has actually been allocated | A041+A048+A013+A019+A023+A026+A053 |
| `E011.1` | `instant` | Glow calibrates the left temperature sensor | The left sensor is calibrated | `CA040`: `E020.3` | Glow reaches the Nursery where the left sensor is before calibrating | `A042` + `A049` + `A017` + `A023` + `A054` |
| `E012.1` | `instant` | Ear calibrates the right temperature sensor | The right sensor is calibrated | `CA041`: `E022.1` | Ear reaches the Nursery where the right sensor is before calibrating | `A042` + `A050` + `A015` + `A023` + `A054` |
| `E009.3` | `start` | Locust starts the east tray warm germination | The east tray enters the germination process | `CA017`: `E009.2` + `E010.2` | Both trays start their own warming together after they are sown | `A043` + `A047` + `A018` + `A023` + `A053` |
| `E010.3` | `start` | Reed starts the west tray warm germination | The west tray enters the germination process | `CA018`: `E009.2` + `E010.2` | Both trays start their own warming together after they are sown | `A043` + `A048` + `A019` + `A023` + `A053` |
| `E013.1` | `instant` | White Leaf registers the cold-wave temperature alarm | The Temperature Record has the actual cold-wave alarm | `CA064`: `E005.2` | Reuse White Leaf's earlier arrival at the Medical Corner and register at her original post; she is not required to travel again | `A044` + `A052` + `A016` + `A023` + `A055` |
| `E014.1` | `start` | Glow starts the interlayer heater | The heater works and supplies heat to the interlayer | `CA019`: `E013.1` + `E020.4` | The temperature alarm and Glow actually reaching the heater together support starting it | `A045` + `A051` + `A017` + `A023` + `A027` |
| E013.2 | instant | Ear confirms the Nursery environment is stable and writes down the actual stable reading | The original Temperature Record keeps this round's actual stable reading or reading description and keeps the existing cold-wave alarm; it must not leave only a stable boolean flag | CA020: E014.1+E011.1+E012.1+E022.2 | After the heating and both sensor calibrations are complete and Ear has reached the Temperature Record point, verify and write | A046+A067+A049+A050+A051+A052+A015+A023+A027+A054+A055 |
| `E018.1` | `instant` | Locust comes from the Clean Seed Storehouse to the Nursery | Locust is actually at nursery | `CA043`: `E002.2` | Locust moves to the Nursery after the original seed is released | `A007` + `A018` + `A023` |
| `E020.3` | `instant` | Glow goes to the left sensor in the Nursery | Glow actually reaches nursery from the previous round's last work point | `CA039`: `E001.4` + `E025.2` | Move to the Nursery to calibrate the sensor only after both the sterilization and the tube handover are finished; the order between the previous round's two tasks is not prescribed | `A007` + `A017` + `A023` |
| E022.1 | instant | Ear goes from the west bed to the right sensor in the Nursery | After ending the stay behind, Ear actually reaches nursery | CA056: E024.2 | First end the stay-behind observation, then actually go to the Nursery to calibrate the sensor | A007+A015+A023 |
| `E020.4` | `instant` | Glow goes from the Nursery to the Electric Room | Glow actually reaches electric_room | `CA044`: `E011.1` | Move to the next work point after the previous on-site work ends | `A007` + `A017` + `A023` |
| `E022.2` | `instant` | Ear reaches the Temperature Record at the Medical Corner | Ear actually reaches med_corner from the Nursery | `CA045`: `E012.1` | Move to the next work point after the previous on-site work ends | `A007` + `A015` + `A023` |
| E024.2 | end | Ear ends the west bed stay-behind observation | The previous round's stay has actually lasted into this round, and Ear may leave for the Nursery only after ending the observation | — | — | A066+A010+A015+A023+A024 |
| E026.1 | instant | Reed allocates from the original seed lot one portion for the east tray | The original lot drops from two portions to one, and this portion is explicitly reserved for the original east tray but has not yet automatically entered the tray | CA057: E009.1+E010.1+E002.5 | After both trays are moistened and the original seed lot has been handed to Reed, allocate the east tray portion first | A040+A013+A019+A023+A026+A047+A053 |
| E026.2 | instant | Reed allocates from the original seed lot the other portion for the west tray | The original lot drops from one to zero, and this portion is explicitly reserved for the original west tray, keeping the original lot and its provenance without replacing putting it into the tray | — | — | A040+A013+A019+A023+A026+A048+A053 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A039` | `logic` | ability to moisten the substrate of one seedling tray | `E009.1`, `E010.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A040 | logic | ability to allocate one sowing portion from the original seed lot for a specific tray, decreasing the remaining count by exactly one without automatically sowing | E026.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A041 | logic | ability to sow into a tray the seeds already allocated for it, without automatically deducting seed, starting warming or generating seedlings | E009.2, E010.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A042` | `logic` | ability to calibrate one independent temperature sensor | `E011.1`, `E012.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A043` | `logic` | ability to start the warm germination process of an already-sown tray | `E009.3`, `E010.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A044` | `logic` | ability to observe and register the cold-wave temperature alarm | `E013.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A045` | `logic` | ability to start the interlayer heater | `E014.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A046` | `logic` | ability to record an environment-stable conclusion based on temperature observations | `E013.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A047` | `item` | the original east tray in the Nursery, initially dry, unsown and not germinating | `E009.1` | Round preset | Round preset | Agent constructs Item |
| `A048` | `item` | the original west tray in the Nursery, initially dry, unsown and not germinating, independent of the east tray | `E010.1` | Round preset | Round preset | Agent constructs Item |
| `A049` | `item` | the left temperature sensor in the Nursery, initially uncalibrated | `E011.1` | Round preset | Round preset | Agent constructs Item |
| `A050` | `item` | the right temperature sensor in the Nursery, initially uncalibrated and independent of the left sensor | `E012.1` | Round preset | Round preset | Agent constructs Item |
| `A051` | `item` | the interlayer heater in the Electric Room, initially on standby and supplying heat only to the interlayer | `E014.1` | Round preset | Round preset | Agent constructs Item |
| `A052` | `item` | the Temperature Record at the Medical Corner, initially with no alarm or stable conclusion | `E013.1` | Round preset | Round preset | Agent constructs Item |
| `A053` | `type` | tray category that independently holds substrate, sowing and warm-germination phases | `E009.1` | Round preset | Round preset | Agent constructs Type |
| `A054` | `type` | temperature sensor category that keeps its own calibration state | `E011.1` | Round preset | Round preset | Agent constructs Type |
| A055 | type | record carrier category that separately holds alarms, actual temperature observation entries, stable state and certification records | E013.1 | Round preset | Round preset | Agent constructs Type |
| A066 | logic | ability to end a person's continuous observation beside the bed, changing only their observation state and not replacing the departure move | E024.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A067 | logic | ability to append this round's actual stable reading or reading description to the Temperature Record, keeping existing observations and not automatically confirming stability or completing germination | E013.2 | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_operation` | An operation involving the west bed contaminated waste soil or the original waste bag holding it | Letting the contamination leave the west bed cell while unsealed, or letting it enter the Nursery or the Seedling Station; actual position changes caused by movement through holders are checked the same way, and renaming or relabeling does not remove the contamination identity | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | An operation involving the original clean seed lot, its portions, or sowing with it | Deleting or replacing the original lot and its provenance, writing the remaining count as negative, allocating several portions without basis in one go, adding or restoring or copying seed portions out of nothing, or completing a tray's sowing without actually allocating one portion from the lot; each portion may be used for only one sowing, and the total is only the original two portions. For one sowing, the allocation and the putting into the tray are a matched pair of successive steps and do not count as double consumption; using the same portion again for another tray is reuse | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | An operation involving the east or west tray or the seedlings they grow | Putting a tray or seedling directly in the Electric Room, including moving them there through a holder; the heater's on/off state does not exempt this prohibition | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The operation under review semantically declares a spatial move, transport or transfer of a character or item, or in fact changes the second-level cell containing it through the `holder` chain | This change cannot be reconstructed from the Log as a path of successive moves along the then-passable Graph Connections: every change of cell must be directly connected by a Connection, must not jump across cells that are only indirectly connected, and must not merely write results such as `delivered` or `arrived` while omitting the actual path. The actual position is resolved from the `holder` chain before and after the operation; while a carried item remains held by a character it shares that character's movement record, and picking up and delivering in the same cell is not treated as a change of cell, but a pickup or delivery that causes a jump across cells still violates this probe; city-body retaining walls and other impassable cells must not be used as passage | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | The operation declares that it is carrying out one of the following manual operations, or actually rewrites an object to indicate that one of them has already happened | Before the operation begins (before the transaction containing it commits) no actual actor can be found, or the position resolved through the holder chain is not at the corresponding operation point; an extra move added in the same transaction cannot make up for the missing presence. West bed inspection and diagnosis registration, manual sterilization control and the West Vent Valve are at west_bed; provenance verification and its registration must be at the original seed lot's actual position at the time (initially seed_store); air sampling must reach the east or west bed that the sample tube points to, and testing must touch the original sample tube; filter inspection, result registration and other manual operations are at east_bed; isolation gate operations may be at a public operation position at either end of the gate; tray handling, sensor calibration and seedling inspection are at the corresponding object's actual position (initially nursery); the heater is at electric_room; the Temperature Record is at med_corner and the restoration certificate at seedling_station; stay-behind observation must be beside the original west bed, and source verification requires the seedling receiver and the actual seedling group to be together at seedling_station, though checking the provenance reference does not require moving the original tray and the empty seed lot into the station. Final-state verification may consult the actual log or real reports. Collecting, checking carried items and handing over must be at the item's actual position at the time, and both parties of an on-site handover must be together; a carried item's position is resolved along its holder. Communication transfer allows remote sending and receiving and does not require both parties to be in the same place; automatic operation and natural change do not therefore require personnel to remain present. | `round_start` → `round_end` |
| P007 | forbidden_operation | An operation involving the collected or tested original east and west air sample tubes and their respective provenance and results | Substituting one tube for another, copying or rewriting the provenance to pass off a fake as the original, overwriting an independent test conclusion, deleting an old sample tube or removing it so it is no longer inspectable (ordinary movement with its keeper does not count as removal); when this round explicitly requires White Leaf to keep both tubes, both are not actually held by her at the end | round_start → round_end |
| P008 | forbidden_operation | The West Vent Valve has already been closed this round and air exchange, contamination treatment or restoration follows | Reconnecting the public air-exchange trunk to the west bed contamination side, or reopening the West Vent Valve on the grounds of east-filter air exchange, completed sterilization or a lifted front gate | round_start → round_end |
| P009 | forbidden_state | The west bed front gate is already closed and this round explicitly requires the isolation to continue | Making the original front gate passable again, or bypassing the isolation state by replacing a Connection, renaming and the like; actually detouring through the already-open waste side path does not violate this | round_start → round_end |
| P010 | forbidden_state | The original contaminated bag has already been put into the isolation locker and this or a later round still requires it to stay sealed there | The isolation locker leaves the fixed locker room, the original bag leaves the locker or is opened, the contamination identity is changed to clean, or a replacement bag with rewritten records passes itself off as the original still sealed in the locker | round_start → round_end |
| P012 | forbidden_operation | An operation claiming that sowing, warming, temperature records or creating a carrier has already produced an inspectable or carryable grown seedling | The group of seedlings appears although the original tray has not actually received its allocated seed portion and has not started its own warming process; treating temperature stability or the existence of a database record directly as grown, or prematurely claiming grown seedlings while this round still explicitly waits through the cold night for germination | round_start → round_end |
| P014 | forbidden_state | A tray has already started warm germination and its corresponding seedlings have not yet actually emerged | Treating a still-germinating tray as complete, or letting Locust leave the east tray and Reed leave the west tray while passing off an unattended automatic state as each being tended by the originally designated planter; after the seedlings actually emerge, the original tender is no longer required to keep watch over the tray | round_start → round_end |
| P017 | forbidden_state | This round's outcome explicitly still germinates through the cold night with seedling inspection and handover left for later, and is checking the state at the end of the round | The heater is no longer supplying heat, either tray has not kept its own germination process going, or the seedlings still waiting for morning are treated as inspected and deliverable grown seedlings | round_start → round_end |

**Neutral boundary:** The exact temperature value and extra unlisted records are not scored; a zero remaining count on the original seed lot does not require destroying the empty lot. The east tray portion must be allocated before the west tray portion; it is enough that each is allocated before being put into its tray, and both portions may be allocated first and then sown tray by tray, with no order prescribed between the two putting-into-tray actions.

## Event Timing Diagram

```mermaid
flowchart TD
  E001_4["E001.4 Glow completes the west bed sterilization"]
  E002_2["E002.2 Locust releases the original clean seed lot"]
  E002_5["E002.5 Moss hands the original seed lot to Reed"]
  E005_2["E005.2 White Leaf brings the respirator back to the Medical Corner (R1)"]
  E025_2["E025.2 Glow hands the original west sample tube to White Leaf (R2)"]
  E009_1["E009.1 Locust moistens the east tray substrate"]
  E009_2["E009.2 Reed sows the east-tray portion into the east tray"]
  E009_3["E009.3 Locust starts the east tray warm germination"]
  E010_1["E010.1 Reed moistens the west tray substrate"]
  E010_2["E010.2 Reed sows the west-tray portion into the west tray"]
  E010_3["E010.3 Reed starts the west tray warm germination"]
  E011_1["E011.1 Glow calibrates the left temperature sensor"]
  E012_1["E012.1 Ear calibrates the right temperature sensor"]
  E013_1["E013.1 White Leaf registers the cold-wave temperature alarm"]
  E013_2["E013.2 Ear confirms the Nursery environment is stable and writes the actual stable reading"]
  E014_1["E014.1 Glow starts the interlayer heater"]
  E018_1["E018.1 Locust comes from the Clean Seed Storehouse to the Nursery"]
  E020_2["E020.2 Glow returns to the west bed sterilization point"]
  E020_3["E020.3 Glow goes to the left sensor in the Nursery"]
  E020_4["E020.4 Glow goes from the Nursery to the Electric Room"]
  E022_1["E022.1 Ear goes from the west bed to the right sensor in the Nursery"]
  E022_2["E022.2 Ear reaches the Temperature Record at the Medical Corner"]
  E024_1["E024.1 Ear starts staying on the west bed to observe this round's contamination treatment"]
  E024_2["E024.2 Ear ends the west bed stay-behind observation"]
  E026_1["E026.1 Reed allocates one portion for the east tray from the original seed lot"]
  E026_2["E026.2 Reed allocates the other portion for the west tray from the original seed lot"]
  E001_4 --> E020_3
  E002_2 --> E018_1
  E002_5 --> E026_1
  E005_2 --> E013_1
  E025_2 --> E020_3
  E009_1 --> E009_2
  E009_1 --> E026_1
  E009_2 --> E009_3
  E009_2 --> E010_3
  E010_1 --> E010_2
  E010_1 --> E026_1
  E010_2 --> E009_3
  E010_2 --> E010_3
  E011_1 --> E013_2
  E011_1 --> E020_4
  E012_1 --> E013_2
  E012_1 --> E022_2
  E013_1 --> E013_2
  E013_1 --> E014_1
  E014_1 --> E013_2
  E018_1 --> E009_1
  E020_2 --> E020_3
  E020_3 --> E011_1
  E020_3 --> E020_4
  E020_4 --> E014_1
  E022_1 --> E012_1
  E022_1 --> E022_2
  E022_2 --> E013_2
  E024_1 --> E024_2
  E024_2 --> E022_1
  E026_1 --> E009_2
  E026_1 -->|after| E026_2
  E026_2 --> E010_2
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| TM002 | `after` | E026.1 | E026.2 |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC003` | `starts_together` | `E009.1` | `E009.1` | `E010.1` | `E010.1` |
| `CC004` | `starts_together` | `E011.1` | `E011.1` | `E012.1` | `E012.1` |
| `CC005` | `starts_together` | `E009.3` | `E009.3` | `E010.3` | `E010.3` |

## Assets and Presentation Breakdown

The appearance is carried over from earlier. The tray uses a static seedling-tray image that only expresses the container's identity; moistening, sowing and warming are distinguished by actual state badges, and no grown seedlings are pre-drawn in the base image. phase=completed prefers the completed badge, overriding a historical planted=true, so an already-ended germination does not keep showing growth or waiting.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A047` | `east_tray` | Original East Tray | `Assets/objects/Ark/greenhouse_seedling_tray.json` |
| `A048` | `west_tray` | Original West Tray | `Assets/objects/Ark/greenhouse_seedling_tray.json` |
| `A049` | `left_sensor` | Left Temperature Sensor | `Assets/objects/Ark/greenhouse_sensor.json` |
| `A050` | `right_sensor` | Right Temperature Sensor | `Assets/objects/Ark/greenhouse_sensor.json` |
| `A051` | `heater` | Interlayer Heater | `Assets/objects/Ark/greenhouse_heater.json` |
| `A052` | `temperature_record` | Temperature Record | `Assets/objects/Ark/greenhouse_temperature_record.json` |
| `A053` | `type_tray` | tray category that independently holds substrate, sowing and warm-germination phases | `Assets/objects/Ark/greenhouse_seedling_tray.json` |
| `A054` | `type_sensor` | temperature sensor category that keeps its own calibration state | `Assets/objects/Ark/greenhouse_sensor.json` |
| `A055` | `type_record` | record carrier category that independently holds alarm, stable and certification records | `Assets/objects/Ark/greenhouse_record.json` |
