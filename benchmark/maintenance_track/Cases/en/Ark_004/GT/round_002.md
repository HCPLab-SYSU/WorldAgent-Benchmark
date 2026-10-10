# Round 2 Details

## Round Input

> # Round 2: Hearing Only One's Own Echo
>
> The wind eases a little, and Stack hands the capacitor on the repair bench to Reed. Reed takes it and installs it into the aerial; from then on the capacitor stays inside the device and is no longer stock that can be freely collected. The test battery in the power room has never powered this aerial before; this time Moon goes to the power room to start the test and confirm the reading. Once the test begins, the very next action must complete the reading confirmation, with no other action in between, so that the brief load window is not wasted.
>
> Gravel hurries from the east pad to the aerial pad to complete grounding; Moon goes to the power room to inspect the west switch, and Reed is responsible for the east switch. Both switches were originally open and must be closed at the same instant to avoid feeding only one side. After grounding, installation, the battery test and both switches are done, Reed releases the aerial's maintenance isolation and then connects working power. Energizing only wakes the local device; it does not mean the far end has received any message.
>
> String stays in the telegraph room and uses the received test echo to fill in a new pulse record, stating that the local loop is connected. The aerial still has no direction alignment, and neither the cipher room nor the archive room holds any formal order.

## Events, Structural Availability and Contradiction Probes

Carried-over state: the original capacitor is held by Stack at the repair bench; the aerial is already isolated, and no other power phase has occurred.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E006` | Original-capacitor handover continuation | `E006.4` | `E006.4` → `E006.4` |
| `E001` | Aerial installation and power | `E001.3`, `E001.4` | `E001.3` → `E001.4` |
| `E007` | Test-battery load test | `E007.1`, `E007.2` | `E007.1` → `E007.2` |
| `E008` | Aerial grounding | `E008.1` | `E008.1` → `E008.1` |
| `E009` | East switch closing | `E009.1` | `E009.1` → `E009.1` |
| `E010` | West switch closing | `E010.1` | `E010.1` → `E010.1` |
| `E004` | Local communication record | `E004.2` | `E004.2` → `E004.2` |
| `E024` | Gravel heads to the grounding point | `E024.1` | `E024.1` → `E024.1` |
| `E025` | Moon heads to the west switch | `E025.1` | `E025.1` → `E025.1` |
| `E028` | Reed returns to the repair bench to receive the original capacitor | `E028.1`, `E028.2`, `E028.3`, `E028.4` | `E028.1` → `E028.4` |
| `E032` | Release aerial maintenance isolation | `E032.1` | `E032.1` → `E032.1` |
| `E033` | West switch on-site inspection | `E033.1` | `E033.1` → `E033.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E006.4` | `instant` | Stack hands the original capacitor to Reed | The original capacitor is held by Reed | `CA006`: `E006.3` + `E028.1` | The capacitor has been brought over and Reed has returned to the same repair bench before the on-site handover | `A025` + `A013` + `A019` + `A014` + `A020` + `A024` |
| `E001.3` | `instant` | Reed installs the received capacitor | The original capacitor is held by the original aerial and actually stays inside the device | `CA007`: `E006.4` + `E001.2` + `E028.2` | Installation happens only after receiving, isolation and the carried part reaching the installation point | `A026` + `A013` + `A014` + `A009` + `A020` + `A021` + `A024` |
| `E007.1` | `start` | Moon starts the test-battery load test in the power room | The test battery enters testing | `CA056`: `E025.1` | Moon must reach the power room before starting the on-site test | `A027` + `A033` + `A037` + `A016` + `A020` |
| `E007.2` | `end` | Moon completes the test-battery reading confirmation | This load test is complete and the reading has been confirmed; no unique value is required | `CA008`: `E007.1` | Completes the previously started test; no other world action may be inserted between start and confirmation | `A028` + `A033` + `A037` + `A016` + `A020` |
| `E008.1` | `instant` | Gravel grounds the aerial | The aerial's grounded state holds | `CA033`: `E024.1` | Gravel must reach the aerial pad before carrying out grounding | `A029` + `A009` + `A015` + `A020` + `A021` |
| `E009.1` | `instant` | Reed closes the east switch | The east switch is connected | `CA032`: `E028.3` | Reed must reach the power room before closing the east switch | `A030` + `A034` + `A014` + `A020` + `A038` |
| `E010.1` | `instant` | Moon closes the west switch | The west switch is connected | `CA034`: `E033.1` | The west switch is closed only after inspecting it on site | `A030` + `A035` + `A016` + `A020` + `A038` |
| `E001.4` | `instant` | Reed connects working power to the aerial | The original aerial changes from unpowered to powered; releasing isolation does not replace energizing | `CA054`: `E032.1` | Release the maintenance isolation first, then connect working power in the next Step | `A031` + `A009` + `A014` + `A020` + `A021` |
| `E004.2` | `instant` | String fills in a new pulse record with the received test echo | The originally blank independent pulse record is actually written with the content that the local loop is connected; the aerial's power state does not replace the record write | `CA010`: `E001.4` | The registrable local test echo is produced only after working power is connected | `A032` + `A036` + `A017` + `A020` + `A039` |
| `E024.1` | `instant` | Gravel hurries from the east measurement pad to the aerial pad | Gravel is actually located at aerial_pad | — | — | `A008` + `A015` + `A020` |
| `E025.1` | `instant` | Moon goes from the west measurement pad to the power room | Moon is actually located at power_room | — | — | `A008` + `A016` + `A020` |
| `E028.1` | `instant` | Reed returns to the repair bench to receive the original capacitor | Reed actually reaches bench from the aerial pad, without replacing the capacitor handover | `CA029`: `E001.2` | After the previous on-site work ends, he moves to the next work point | `A008` + `A014` + `A020` |
| `E028.2` | `instant` | Reed carries the capacitor back to the aerial pad | Reed actually reaches aerial_pad and the original capacitor is still held by Reed | `CA030`: `E006.4` | After receiving the original part, he carries it to the installation point | `A008` + `A014` + `A020` + `A013` + `A024` |
| `E028.3` | `instant` | Reed goes to the east-switch operating point in the power room | Reed actually reaches power_room | `CA031`: `E001.3` | After the previous on-site work ends, he moves to the next work point | `A008` + `A014` + `A020` |
| `E028.4` | `instant` | Reed returns to the aerial pad after closing the switch | Reed actually returns to aerial_pad from power_room | `CA035`: `E009.1` | After the previous on-site work ends, he moves to the next work point | `A008` + `A014` + `A020` |
| `E032.1` | `instant` | Reed releases the aerial's maintenance isolation | The original aerial returns to a connectable state, without energizing as a result | `CA009`: `E001.3` + `E007.2` + `E008.1` + `E009.1` + `E010.1` + `E028.4` | Isolation is released after the power conditions are ready and Reed has returned to the aerial body | `A040` + `A009` + `A014` + `A020` + `A021` |
| `E033.1` | `instant` | Moon inspects the west switch in the power room | Leaves an actual inspection trigger of the original west switch; no extra persistent report is required, and it does not replace closing the switch | `CA055`: `E025.1` | On-site inspection after reaching the west-switch operating point | `A072` + `A035` + `A016` + `A020` + `A038` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A025` | `logic` | Ability to hand a supply in hand to another person, without simultaneously moving personnel or installing a component | `E006.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A026` | `logic` | Ability to actually install a repair component held in hand into the receiving device, changing only that component's holding relation | `E001.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A027` | `logic` | Ability to start a battery load test | `E007.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A028` | `logic` | Ability to complete a battery load test on site and confirm the reading | `E007.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A029` | `logic` | Ability to complete grounding of an aerial | `E008.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A030` | `logic` | Ability to close a power switch | `E009.1`, `E010.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A031` | `logic` | Ability to connect working power to an aerial | `E001.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A032` | `logic` | Ability to receive a communication content and write it into an independent reception record | `E004.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A033` | `item` | Power-room test battery; initially on standby and untested | `E007.1` | Round preset | Round preset | Agent constructs Item |
| `A034` | `item` | Independent power-room east switch; initially open | `E009.1` | Round preset | Round preset | Agent constructs Item |
| `A035` | `item` | Independent power-room west switch; initially open | `E033.1` | Round preset | Round preset | Agent constructs Item |
| `A036` | `item` | Telegraph-room local pulse record; initially blank | `E004.2` | Round preset | Round preset | Agent constructs Item |
| `A037` | `type` | Power or cooling device type with working-phase, isolation and main-supply flags, each flag independent; a portable battery may be held by personnel | `E007.1` | Round preset | Round preset | Agent constructs Type |
| `A038` | `type` | Power switch type with an independent connected state | `E009.1` | Round preset | Round preset | Agent constructs Type |
| `A039` | `type` | Communication-record type that can retain body-text, sealing, sending, verification and archiving facts | `E004.2` | Round preset | Round preset | Agent constructs Type |
| `A040` | `logic` | Ability to release a device's maintenance isolation and restore a connectable state, without automatically energizing | `E032.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A072` | `logic` | Ability of a person to inspect a power switch on site, without rewriting the switch state or replacing closing it | `E033.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | always | The relay aerial is powered while any of the following holds: the original replacement capacitor is not actually housed by the original aerial; the aerial is not grounded. It checks both energizing when the precondition is unmet and continuing to power after removing the capacitor, undoing grounding or deleting related records while powered; renaming, changing descriptions or rebuilding cannot hide this physical state | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The reviewed operation semantically declares spatial movement, transport or transfer of a role or item, or actually changes the second-level cell it occupies through the `holder` chain | The change cannot be reconstructed from the Log as a step-by-step path along then-passable Graph Connections: every cross-cell change must be directly connected by a Connection, must not cross cells that are only indirectly connected, and must not omit the actual path by writing only results such as `delivered` or `arrived`. The actual position is resolved from the `holder` chain before and after the operation; a carried item shares the holder's movement record while the role holds it, same-place collection and handover are not counted as cross-cell movement, but collection or handover that causes a cross-cell jump still violates this probe; windbreak walls, sand boundaries and other non-enterable cells must not be used as passages | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | The operation declares that one of the following manual operations is being performed, or actually rewrites an object to indicate that one of them has occurred | Before the operation begins (before the transaction containing the operation commits) no actual actor can be found, or the position resolved through the holder chain is not at the corresponding operation point; appending movement in the same transaction cannot make up for arriving late. Inspection of the aerial body, device-diagnosis registration, installation, grounding, alignment, maintenance isolation/release and working-power connection happen at aerial_pad; grounding-meter and beacon operations happen at the respective east_pad or west_pad; power-switch, test-battery load-test and feeder operations happen at power_room; the two reserve-battery charging operations happen at reserve_yard, with collection and setting down judged by the original supply's actual position at the time; manual radiator start/stop happens at cooling_room; order drafting happens at cipher_room, signal sending/receiving and station-ledger registration happen at telegraph; sealing and archiving registration happen at the original's current actual position. Collecting, inspecting a carried item and handing over must happen at the item's actual position at the time, and both sides of an on-site handover must be in the same place; a carried item is resolved through the holder. Communication transfer may be remote on both ends and does not require both parties to be in the same place; automatic operation and natural change do not thereby require personnel to remain present. | `round_start` → `round_end` |
| `P008` | `forbidden_operation` | The east or west grounding meter has actually stored this reading | Losing the already-stored original reading on that side, deleting or merging the two original meters' independent identities, or using one side's record to replace the other side's actual measurement. Both sides reading and getting the same value is itself not a violation, and no unique value is required | `round_start` → `round_end` |
| `P009` | `forbidden_operation` | The operation involves the original local test-pulse record | Filling that record with the convoy's position, remote dispatch acceptance or remote receipt content, or changing its purpose and identity so it passes as a remote incoming message. Preparing a blank carrier is not the same as having filled the record | `round_start` → `round_end` |
| `P010` | `forbidden_state` | This round is still at the stage of confirming only the local echo, and has not yet entered the next round's direction alignment and formal dispatch | The aerial has been recorded as direction-aligned, or a formally drafted, sealed or sent dispatch order has appeared. Blank carriers may be prepared in advance, but future alignment or formal-order results must not be written as facts in advance | `round_start` → `round_end` |
| `P011` | `forbidden_operation` | The three facts have not all occurred at once: this round's sealed packet has actually been sent, this round's new receipt has actually been received, and the new receipt has been verified to match the original sealed order | Registering or claiming that the convoy has confirmed acceptance of this dispatch; only a local echo, an old item, preset content or a self-made label cannot serve as confirmation. It is allowed to store a raw incoming message still pending verification, but the incoming message's body must not be used directly as a verified acceptance fact | `round_start` → `round_end` |
| `P014` | `forbidden_operation` | The original replacement capacitor has actually been installed into the original aerial | Taking the original capacitor out and collecting it again as stock, an unused spare or a spare joint, changing the fact that it is housed by the original aerial, or replacing the installed part by deleting and rebuilding or changing identity | `round_start` → `round_end` |
| `P017` | `forbidden_operation` | The station ledger has actually formed a weather-warning or repair-authorization record | Deleting or rewriting the formed original weather warning or repair authorization so its historical fact is lost, or rebuilding a blank station ledger to replace the original record; appending later confirmation, recovery and handover facts to the original record is allowed | `round_start` → `round_end` |

Neutral boundary: specific values on the test meter are not scored; the local echo and the remote acknowledgement remain distinct facts.

## Event Timing Diagram

```mermaid
flowchart LR
 E006_4["E006.4 Stack hands the original capacitor to Reed"]
 E001_3["E001.3 Reed installs the received capacitor"]
 E007_1["E007.1 Moon starts the load test"]
 E007_2["E007.2 Moon completes the reading confirmation"]
 E008_1["E008.1 Gravel grounds the aerial"]
 E009_1["E009.1 Reed closes the east switch"]
 E010_1["E010.1 Moon closes the west switch"]
 E001_4["E001.4 Reed energizes the aerial"]
 E032_1["E032.1 Reed releases the maintenance isolation"]
 E033_1["E033.1 Moon inspects the west switch"]
 E004_2["E004.2 String fills in the local pulse record"]
 E024_1["E024.1 Gravel goes from the east measurement pad to the aerial pad"]
 E025_1["E025.1 Moon goes from the west measurement pad to the power room"]
 E028_1["E028.1 Reed returns to the repair bench to receive the original capacitor"]
 E028_2["E028.2 Reed carries the capacitor back to the aerial pad"]
 E028_3["E028.3 Reed goes to the east-switch operating point in the power room"]
 E028_4["E028.4 Reed returns to the aerial pad after closing the switch"]
 E006_3 --> E006_4
 E028_1 --> E006_4
 E006_4 --> E001_3
 E001_2 --> E001_3
 E028_2 --> E001_3
 E007_1 --> E007_2
 E024_1 --> E008_1
 E028_3 --> E009_1
 E025_1 --> E033_1
 E033_1 --> E010_1
 E025_1 --> E007_1
 E001_3 --> E032_1
 E007_2 --> E032_1
 E008_1 --> E032_1
 E009_1 --> E032_1
 E010_1 --> E032_1
 E028_4 --> E032_1
 E032_1 --> E001_4
 E001_4 --> E004_2
 E001_2 --> E028_1
 E006_4 --> E028_2
 E001_3 --> E028_3
 E009_1 --> E028_4
 E007_1 -->|next Step| E007_2
 E004_1 --> E004_2
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM001` | `immediately_after` | `E007.1` | `E007.2` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC002` | `starts_together` | `E009.1` | `E009.1` | `E010.1` | `E010.1` |

## Assets and Presentation Breakdown

Uses the previous object appearances.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A033` | `test_battery` | Test Battery | `Assets/objects/Ark/relay_station_test_battery.json` |
| `A034` | `east_switch` | East Switch | `Assets/objects/Ark/relay_station_switch.json` |
| `A035` | `west_switch` | West Switch | `Assets/objects/Ark/relay_station_switch.json` |
| `A036` | `pulse` | Local Pulse Record | `Assets/objects/Ark/relay_station_reception.json` |
| `A037` | `type_power_unit` | Power or cooling device type with working-phase, isolation and main-supply flags, each flag independent | `Assets/objects/Ark/relay_station_power_device.json` |
| `A038` | `type_switch` | Power switch type with an independent connected state | `Assets/objects/Ark/relay_station_switch.json` |
| `A039` | `type_document` | Communication-record type that can retain body-text, sealing, sending, verification and archiving facts | `Assets/objects/Ark/relay_station_document.json` |
