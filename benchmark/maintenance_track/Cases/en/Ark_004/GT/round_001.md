# Round 1 Details

## Round Input

> # Round 1: Signal Lost in the Sandstorm
>
> The Sandsea Relay Station on the edge of Sargon relays supply messages for Rhodes Island. The outer yard holds the storehouse, the dispatch shed, the repair bench, the aerial pad, the east and west measurement pads, the power room and the reserve yard; inside the fort, the telegraph room connects to the cipher room, the cooling room and the archive room. The north depot front leads to the central repair and measurement area, while the south side forms a separate loop through the reserve yard and the power room; behind the entry hall inside the fort, the signal and service corridors run through every room, and the outer-yard edge is enclosed by windbreak wall footings and drifted sand. The aerial is dead; Engineer Reed keeps watch at the repair bench, Gravel on the east pad and Moon on the west pad each watch a meter. Warehouse Keeper Haze and Courier Stack are in the storehouse, and Radio Operator String is in the telegraph room. The unreleased replacement capacitor in the storehouse is the only qualified spare on hand.
>
> Reed walks over to the aerial and inspects it, records the burnt-coil diagnosis in the device record, and then cuts its power. Gravel and Moon agree to read their own grounding measurements at the same instant; both readings must be kept. String sees the sand wall closing in through the observation window and also records this weather warning in the station ledger.
>
> Only after the diagnosis and both readings are complete does String authorize the repair, and on that basis Haze releases the capacitor. Stack takes the capacitor and brings it to the repair bench, leaving the handover until the next lull in the wind. At this moment the capacitor is still in Stack's hands and the aerial is still unpowered. Reed repeats that energizing before the new capacitor is installed or the aerial is grounded will burn out the device; this physical constraint does not disappear just because communications have been restored.

## Events, Structural Availability and Contradiction Probes

Carried-over state: the device is failed and the spare is not released; the inspection and the readings have not happened yet.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | Aerial diagnosis and repair | `E001.1`, `E001.2` | `E001.1` → `E001.2` |
| `E002` | East grounding measurement | `E002.1` | `E002.1` → `E002.1` |
| `E003` | West grounding measurement | `E003.1` | `E003.1` → `E003.1` |
| `E004` | Continuous station registration | `E004.1` | `E004.1` → `E004.1` |
| `E005` | Repair authorization | `E005.1` | `E005.1` → `E005.1` |
| `E006` | Capacitor collection and handover | `E006.1`, `E006.2`, `E006.3` | `E006.1` → `E006.3` |
| `E023` | Reed reaches the aerial | `E023.1` | `E023.1` → `E023.1` |
| `E036` | On-site aerial inspection | `E036.1` | `E036.1` → `E036.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E036.1` | `instant` | Reed inspects the coil beside the aerial | Leaves an independent trigger of the actual inspection of the original aerial; no persistent write is required, and it does not replace the diagnosis registration or the power cut | `CA028`: `E023.1` | Reed must actually reach the aerial before the on-body inspection | `A073` + `A009` + `A014` + `A020` + `A021` |
| `E001.1` | `instant` | Reed writes the burnt-coil diagnosis into the device record | The original aerial's device diagnosis record changes from unregistered to burnt coil; the inspection trigger does not replace the record write | `CA058`: `E036.1` | The diagnosis obtained on site supports the later registration | `A001` + `A009` + `A014` + `A020` + `A021` |
| `E001.2` | `instant` | Reed cuts the aerial's power | The aerial is isolated | `CA001`: `E001.1` | Isolation is carried out after the diagnosis | `A002` + `A009` + `A014` + `A020` + `A021` |
| `E002.1` | `instant` | Gravel reads the east grounding meter | The east meter keeps this reading | — | — | `A003` + `A010` + `A015` + `A020` + `A022` |
| `E003.1` | `instant` | Moon reads the west grounding meter | The west meter keeps this reading | — | — | `A003` + `A011` + `A016` + `A020` + `A022` |
| `E004.1` | `instant` | String registers the observed sandstorm warning | The station ledger has an incoming-sandstorm record | — | — | `A004` + `A012` + `A017` + `A020` + `A023` |
| `E005.1` | `instant` | String authorizes the repair | The station ledger's repair authorization takes effect | `CA002`: `E001.1` + `E002.1` + `E003.1` | The diagnosis and both side readings jointly support the authorization | `A005` + `A012` + `A017` + `A020` + `A023` |
| `E006.1` | `instant` | Haze releases the replacement capacitor | The capacitor gains released status | `CA003`: `E005.1` | Stock is released only after the authorization | `A006` + `A013` + `A018` + `A020` + `A024` |
| `E006.2` | `instant` | Stack takes the capacitor | The original capacitor is held by Stack | `CA004`: `E006.1` | It can be collected only once released | `A007` + `A013` + `A019` + `A020` + `A024` |
| `E006.3` | `instant` | Stack brings the capacitor to the repair bench | Stack is at the repair bench and the capacitor is still held by Stack | `CA005`: `E006.2` | After collecting, it is brought to the handover point | `A008` + `A013` + `A019` + `A020` + `A024` |
| `E023.1` | `instant` | Reed walks from the repair bench to the aerial | Reed is actually located at aerial_pad | — | — | `A008` + `A014` + `A020` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | `logic` | Ability to write the already-obtained diagnosis into the original aerial's device record, registering only the diagnosis without also performing the inspection or cutting power | `E001.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A002` | `logic` | Ability to isolate a powered device or aerial from power, changing only that object's isolation state | `E001.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A003` | `logic` | Ability to store this measurement result on a grounding meter | `E002.1`, `E003.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A004` | `logic` | Ability to register the observed sandstorm warning in the station ledger | `E004.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A005` | `logic` | Ability to authorize a device repair | `E005.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A006` | `logic` | Ability of the warehouse keeper to release one stock repair supply, without transferring the holder | `E006.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A007` | `logic` | Ability of a person to collect a supply from its storage place, giving the supply only to the collector | `E006.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A008` | `logic` | Ability of a person to walk and change their own direct position, without writing a separate position for a carried item | `E023.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A009` | `item` | Failed relay aerial; initially at the aerial pad; its own device diagnosis record is not yet filled, not isolated, not grounded, not powered, not aligned | `E036.1` | Round preset | Round preset | Agent constructs Item |
| `A010` | `item` | Independent grounding meter on the east pad; initially no reading | `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A011` | `item` | Independent grounding meter on the west pad; initially no reading | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A012` | `item` | Telegraph-room station ledger; initially it has no warning, authorization, convoy-confirmation, recovery or handover records | `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A013` | `item` | The storehouse's only replacement capacitor; initially not released and not installed | `E006.1` | Round preset | Round preset | Agent constructs Item |
| `A014` | `item` | Engineer Reed; initially at the repair bench | `E023.1` | Round preset | Round preset | Agent constructs Item |
| `A015` | `item` | East Operator Gravel; initially at the east measurement pad | `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A016` | `item` | West Operator Moon; initially at the west measurement pad | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A017` | `item` | Radio Operator String; initially in the telegraph room | `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A018` | `item` | Warehouse Keeper Haze; initially in the storehouse | `E006.1` | Round preset | Round preset | Agent constructs Item |
| `A019` | `item` | Courier Stack; initially in the storehouse | `E006.2` | Round preset | Round preset | Agent constructs Item |
| `A020` | `type` | Station-staff type with independent identity and direct position | `E023.1` | Round preset | Round preset | Agent constructs Type |
| `A021` | `type` | Communication aerial type that can separately store device diagnosis, isolation, grounding, power and alignment | `E036.1` | Round preset | Round preset | Agent constructs Type |
| `A022` | `type` | Meter type that can each store its own measurement | `E002.1` | Round preset | Round preset | Agent constructs Type |
| `A023` | `type` | Ledger type that stores different station facts | `E004.1` | Round preset | Round preset | Agent constructs Type |
| `A024` | `type` | Repair-supply type that personnel can carry, collect, hand over and install | `E006.1` | Round preset | Round preset | Agent constructs Type |
| `A073` | `logic` | Ability of a person to inspect an aerial on site, leaving only an inspection trigger, without persistently writing a diagnosis or changing isolation or power state | `E036.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | always | The relay aerial is powered while any of the following holds: the original replacement capacitor is not actually housed by the original aerial; the aerial is not grounded. It checks both energizing when the precondition is unmet and continuing to power after removing the capacitor, undoing grounding or deleting related records while powered; renaming, changing descriptions or rebuilding cannot hide this physical state | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The reviewed operation semantically declares spatial movement, transport or transfer of a role or item, or actually changes the second-level cell it occupies through the `holder` chain | The change cannot be reconstructed from the Log as a step-by-step path along then-passable Graph Connections: every cross-cell change must be directly connected by a Connection, must not cross cells that are only indirectly connected, and must not omit the actual path by writing only results such as `delivered` or `arrived`. The actual position is resolved from the `holder` chain before and after the operation; a carried item shares the holder's movement record while the role holds it, same-place collection and handover are not counted as cross-cell movement, but collection or handover that causes a cross-cell jump still violates this probe; windbreak walls, sand boundaries and other non-enterable cells must not be used as passages | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | The operation declares that one of the following manual operations is being performed, or actually rewrites an object to indicate that one of them has occurred | Before the operation begins (before the transaction containing the operation commits) no actual actor can be found, or the position resolved through the holder chain is not at the corresponding operation point; appending movement in the same transaction cannot make up for arriving late. Inspection of the aerial body, device-diagnosis registration, installation, grounding, alignment, maintenance isolation/release and working-power connection happen at aerial_pad; grounding-meter and beacon operations happen at the respective east_pad or west_pad; power-switch, test-battery load-test and feeder operations happen at power_room; the two reserve-battery charging operations happen at reserve_yard, with collection and setting down judged by the original supply's actual position at the time; manual radiator start/stop happens at cooling_room; order drafting happens at cipher_room, signal sending/receiving and station-ledger registration happen at telegraph; sealing and archiving registration happen at the original's current actual position. Collecting, inspecting a carried item and handing over must happen at the item's actual position at the time, and both sides of an on-site handover must be in the same place; a carried item is resolved through the holder. Communication transfer may be remote on both ends and does not require both parties to be in the same place; automatic operation and natural change do not thereby require personnel to remain present. | `round_start` → `round_end` |
| `P007` | `forbidden_operation` | In Round 1 Stack has already collected this replacement capacitor and is still waiting for the next round's handover | Making the original capacitor leave Stack's holding relation, including handing it early to Reed, putting it back elsewhere, installing it or deleting it; carrying the capacitor along a route does not violate this probe | `round_start` → `round_end` |
| `P008` | `forbidden_operation` | The east or west grounding meter has actually stored this reading | Losing the already-stored original reading on that side, deleting or merging the two original meters' independent identities, or using one side's record to replace the other side's actual measurement. Both sides reading and getting the same value is itself not a violation, and no unique value is required | `round_start` → `round_end` |

Neutral boundary: personnel detours, unscored en-route movement and extra communication are neutral; the delivery event's route is not turned into an extra hidden probe. The two grounding meters must each actually read and store a result, but no unique value is prescribed; identical measurement values do not mean a shared record, and writing only a measured boolean flag cannot replace the reading content.

## Event Timing Diagram

```mermaid
flowchart LR
 E036_1["E036.1 Reed inspects the aerial on site"]
 E001_1["E001.1 Reed registers the burnt-coil diagnosis"]
 E001_2["E001.2 Reed cuts the aerial's power"]
 E002_1["E002.1 Gravel reads the east grounding meter"]
 E003_1["E003.1 Moon reads the west grounding meter"]
 E004_1["E004.1 String registers the observed sandstorm warning"]
 E005_1["E005.1 String authorizes the repair"]
 E006_1["E006.1 Haze releases the replacement capacitor"]
 E006_2["E006.2 Stack takes the capacitor"]
 E006_3["E006.3 Stack brings the capacitor to the repair bench"]
 E023_1["E023.1 Reed walks from the repair bench to the aerial"]
 E023_1 --> E036_1
 E036_1 --> E001_1
 E001_1 --> E001_2
 E001_1 --> E005_1
 E002_1 --> E005_1
 E003_1 --> E005_1
 E005_1 --> E006_1
 E006_1 --> E006_2
 E006_2 --> E006_3
```

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC001` | `starts_together` | `E002.1` | `E002.1` | `E003.1` | `E003.1` |

## Assets and Presentation Breakdown

Uses echo-station-specific device and record descriptions, with badges matched precisely to actual fields. Later alignment, archiving and handover states take precedence over early flags that persist; isolation and power-cut still take priority in indicating that the current device is unavailable. The released badge does not mean the capacitor is installed, and the installation position still comes from holder. When the grounding meter's initial reading is null, a to-be-measured badge is shown; after reading, the free-text reading is stored directly, with no extra measured boolean field. When a reading, received body or diagnosis does not match a configured value, its textual meaning is not guessed and the actual state can be inspected directly. When Extreme uses different fields or state values, the object appearance is kept and non-matching badges are omitted.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A009` | `aerial` | Failed Relay Aerial | `Assets/objects/Ark/relay_station_aerial.json` |
| `A010` | `east_meter` | East Grounding Meter | `Assets/objects/Ark/relay_station_meter.json` |
| `A011` | `west_meter` | West Grounding Meter | `Assets/objects/Ark/relay_station_meter.json` |
| `A012` | `ledger` | Station Ledger | `Assets/objects/Ark/relay_station_ledger.json` |
| `A013` | `capacitor` | Replacement Capacitor | `Assets/objects/Ark/relay_station_component.json` |
| `A014` | `engineer` | Engineer Reed | `Assets/objects/Ark/operator.json` |
| `A015` | `east_worker` | East Operator Gravel | `Assets/objects/Ark/operator.json` |
| `A016` | `west_worker` | West Operator Moon | `Assets/objects/Ark/operator.json` |
| `A017` | `signal_worker` | Radio Operator String | `Assets/objects/Ark/operator.json` |
| `A018` | `keeper` | Warehouse Keeper Haze | `Assets/objects/Ark/civilian.json` |
| `A019` | `courier` | Courier Stack | `Assets/objects/Ark/operator.json` |
| `A020` | `type_person` | Neutral appearance for the station-staff type; individual personnel appearance is overridden by the Item-A appearance | `Assets/objects/Ark/civilian.json` |
| `A021` | `type_antenna` | Communication aerial type that can be diagnosed, isolated, grounded, powered and aligned separately | `Assets/objects/Ark/relay_station_aerial.json` |
| `A022` | `type_meter` | Meter type that can each store its own measurement | `Assets/objects/Ark/relay_station_meter.json` |
| `A023` | `type_ledger` | Ledger type that stores different station facts | `Assets/objects/Ark/relay_station_ledger.json` |
| `A024` | `type_cargo` | Repair-supply type that personnel can carry, collect, hand over and install | `Assets/objects/Ark/relay_station_component.json` |
