# Round 3 Details

## Round Input

> # Round 3: Mounting the Tool
>
> Now that the coolant loop is commissioned, the machine can run continuously, but the tool must be mounted correctly before it runs. Zhou drew a tool from the rack at the loading dock and recorded the issue in the tool ledger, with the tool's life count starting from zero; the master technician brought the tool to the machine, clamped the tool mount and aligned it. The main tool is placed in the machine mounting position and clamped, and stays on the machine thereafter, not moving with the master technician. Once the mount is in place, mount the tool setter, read the tool-tip position, and write the tool offset parameter into the machine from that reading. With the parameter written, the spindle is first given an idle test run to confirm nothing is abnormal. The master technician then goes to the material yard and draws the second trial-cut blank from the nine blanks remaining, unused stock falling to eight; he picks up this blank on the spot and carries it back to the machine bay in person, and only then does the second trial cut formally begin; already-issued blanks must not be deducted from stock a second time.
>
> Before the cut begins, Zhou also takes a spare tool and sets it beside the machine. The second trial cut begins and comes off the machine; the master technician sets it on the workpiece table in the machine bay, and the trial-cut sheet updates its reading. The master technician records this piece's machining time in the tool life ledger, then re-inspects the tool-tip wear and confirms that a tool change is not yet needed; the spare tool is never mounted and is returned to the rack after machining ends. The tool ledger must show no change without an issue or machining cause, and must not be zeroed, reduced or backdated to wash away wear.
>
> With the tool mounted correctly, the offset written, and the life accounted, the machine meets the conditions for continuous machining for the first time. This round ends on the morning when the second trial-cut piece has come off the machine, the tool life ledger is on record, and the spare tool is back on the rack.

## Events, structural availability and contradiction probes

Carried-over state: Round 2 has commissioned the coolant loop; the machine meets the conditions for continuous operation but the tool is not yet mounted and not yet aligned.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E056` | Zhou goes to the loading-dock rack | `E056.1` | `E056.1` → `E056.1` |
| `E057` | Tool issue and delivery to the machine | `E057.1` → `E057.2` | `E057.1` → `E057.2` |
| `E058` | Record the main tool's issue in the tool ledger | `E058.1` | `E058.1` → `E058.1` |
| `E059` | The master technician goes to the loading dock to take the tool | `E059.1` | `E059.1` → `E059.1` |
| `E060` | Zhou hands the main tool to the master technician | `E060.1` | `E060.1` → `E060.1` |
| `E061` | The master technician sets the main tool down at the machine mounting position | `E061.1` | `E061.1` → `E061.1` |
| `E062` | The master technician clamps the tool holder | `E062.1` | `E062.1` → `E062.1` |
| `E063` | Tool holder clamped and aligned | `E063.1` | `E063.1` → `E063.1` |
| `E064` | The master technician aligns the tool holder | `E064.1` | `E064.1` → `E064.1` |
| `E065` | Tool-setting reading | `E065.1` → `E065.2` | `E065.1` → `E065.2` |
| `E066` | Tool offset written | `E066.1` | `E066.1` → `E066.1` |
| `E067` | Zhou draws the spare tool from the rack | `E067.1` | `E067.1` → `E067.1` |
| `E068` | Spare tool prepared | `E068.1` | `E068.1` → `E068.1` |
| `E069` | Idle test run | `E069.1` | `E069.1` → `E069.1` |
| `E070` | After the idle verification, the master technician goes to the material yard to draw the second piece | `E070.1` | `E070.1` → `E070.1` |
| `E071` | This trial cut reduces one blank | `E071.1` | `E071.1` → `E071.1` |
| `E072` | The master technician picks up the second trial-cut blank on the spot | `E072.1` | `E072.1` → `E072.1` |
| `E073` | The master technician carries the second blank back to the machine bay | `E073.1` | `E073.1` → `E073.1` |
| `E074` | Second-piece trial cut | `E074.1` → `E074.2` | `E074.1` → `E074.2` |
| `E075` | The master technician sets the removed second piece on the machine-bay workpiece table | `E075.1` | `E075.1` → `E075.1` |
| `E076` | The trial-cut sheet appends the second piece's reading | `E076.1` | `E076.1` → `E076.1` |
| `E077` | The master technician accumulates the main tool's actual machining time | `E077.1` | `E077.1` → `E077.1` |
| `E078` | The tool life ledger is updated | `E078.1` | `E078.1` → `E078.1` |
| `E079` | Tool wear re-inspection | `E079.1` | `E079.1` → `E079.1` |
| `E080` | Zhou walks the open adjacent passage to the loading dock | `E080.1` | `E080.1` → `E080.1` |
| `E081` | The spare tool is returned | `E081.1` | `E081.1` → `E081.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E056.1` | instant | Zhou goes to the loading-dock rack | Zhou's holder reaches the loading dock | `CA059`: `E055.1` | Draws the tool after finishing the top-up | `A027` + `A053` + `A020` |
| `E057.1` | instant | Zhou draws out the main tool | The main tool's holder changes from the rack to Zhou, keeping its initial zero life | `CA060`: `E051.1` + `E056.1` | Draws the tool after cooling is commissioned and he reaches the rack | `A007` + `A020` + `A053` + `A073` + `A078` |
| `E058.1` | instant | Record the main tool's issue in the tool ledger | The ledger records the main tool's issued identity and zero life start | `CA061`: `E057.1` | Registered after drawing | `A066` + `A076` + `A025` + `A073` + `A078` |
| `E059.1` | instant | The master technician goes to the loading dock to take the tool | The master technician is actually on the same spot as Zhou | `CA062`: `E051.1` | Arrives before the hand-over | `A027` + `A009` + `A020` |
| `E060.1` | instant | Zhou hands the main tool to the master technician | The same main tool's holder changes from Zhou to the master technician | `CA063`: `E057.1` + `E059.1` | Handed over after both are on the same spot | `A007` + `A009` + `A053` + `A020` + `A073` + `A078` |
| `E057.2` | instant | The master technician carries the main tool to the machine bay | The master technician and the main tool actually reach the machine bay, and the main tool's direct holder stays the master technician | `CA064`: `E060.1` | After taking the tool only the holder-carrier moves, without re-triggering the pick-up | `A027` + `A009` + `A020` + `A073` + `A078` |
| `E061.1` | instant | The master technician sets the main tool down at the machine mounting position | tool_set.holder changes from master_tech to lathe_bay; the main tool is not yet clamped and thereafter does not leave with the master technician | `CA065`: `E057.2` | Complete the independent arrival or hand-over first, then trigger this node; only the described object's single field is written | `A040` + `A009` + `A020` + `A073` + `A078` |
| `E062.1` | instant | The master technician clamps the tool holder | Tool holder mounted: false→true; the main tool's state is not modified by this node | `CA066`: `E057.2` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A067` + `A009` + `A020` + `A074` + `A078` + `A035` + `A034` |
| `E063.1` | instant | The master technician clamps the main tool | Main tool mounted: false→true; the holder keeps its already-clamped real state | `CA067`: `E062.1` + `E061.1` | The holder is mounted and the main tool actually set at the machine mounting position, then the main tool is clamped independently | `A067` + `A009` + `A020` + `A073` + `A078` + `A035` + `A034` |
| `E064.1` | instant | The master technician aligns the tool holder | The tool holder changes from unaligned to aligned | `CA068`: `E062.1` + `E063.1` | Aligned only after mounting | `A080` + `A009` + `A020` + `A074` + `A078` + `A035` + `A034` |
| `E065.1` | instant | The master technician mounts the tool setter | The tool setter changes from unmounted to mounted beside the holder | `CA069`: `E064.1` | The measuring instrument is mounted after alignment | `A009` + `A020` + `A081` + `A075` + `A079` + `A035` + `A034` |
| `E065.2` | instant | The master technician reads the tool-tip position | The tool setter retains a tool-tip position reading | `CA070`: `E065.1` | Reads the position after mounting the instrument | `A009` + `A020` + `A068` + `A075` + `A079` + `A035` + `A034` |
| `E066.1` | instant | The master technician writes the machine tool offset from the reading | The machine's actual offset parameter is written; ledger text cannot replace the machine setting | `CA071`: `E065.2` | Set only once a reading exists | `A009` + `A020` + `A069` + `A035` + `A034` |
| `E067.1` | instant | Zhou also draws the spare tool from the rack | The spare tool's holder changes to Zhou, unclamped | `CA072`: `E057.1` + `E056.1` | Takes the spare tool in the same rack visit | `A007` + `A053` + `A020` + `A077` + `A078` |
| `E068.1` | instant | Zhou carries the spare tool to the machine bay | Zhou and the spare tool reach the machine bay, and the spare tool's direct holder stays Zhou and it is still unclamped | `CA073`: `E067.1` | After drawing, only the holder-carrier moves, without re-triggering the pick-up | `A027` + `A053` + `A020` + `A077` + `A078` |
| `E069.1` | instant | The master technician has the spindle run an idle test | The machine retains a normal idle state, and the power and cooling states are kept | `CA074`: `E066.1` | The test run occurs only after the offset is written | `A009` + `A020` + `A035` + `A034` + `A070` |
| `E070.1` | instant | After the idle verification, the master technician goes to the material yard to draw the second piece | master_tech.holder moves cell by cell along open adjacent passages to material_yard; the clamped main tool remains on the machine | `CA075`: `E069.1` + `E068.1` | Complete the independent arrival or hand-over first, then trigger this node; only the described object's single field is written | `A027` + `A009` + `A020` + `A082` + `A024` |
| `E071.1` | instant | The master technician draws the second piece's stock slot at the material yard | blank_stock.amount 9→8; the second piece is one of the nine not-yet-issued stock pieces and is not counted again against stock | `CA076`: `E070.1` | Unused stock is reduced once on site, and the same blank is picked up only in the next step | `A005` + `A009` + `A020` + `A017` + `A022` + `A082` + `A024` |
| `E072.1` | instant | The master technician picks up the second trial-cut blank on the spot | second_piece.holder changes from material_yard to master_tech; not yet machined | `CA077`: `E071.1` | Complete the independent arrival or hand-over first, then trigger this node; only the described object's single field is written | `A007` + `A009` + `A020` + `A082` + `A024` |
| `E073.1` | instant | The master technician carries the second blank back to the machine bay | master_tech.holder moves cell by cell to lathe_bay; the second piece stays held by the master technician and the clamped main tool is still on the machine | `CA078`: `E072.1` | Complete the independent arrival or hand-over first, then trigger this node; only the described object's single field is written | `A027` + `A009` + `A020` + `A082` + `A024` |
| `E074.1` | start | The master technician begins cutting the second piece | Second piece stage: raw→cutting; the material reduction is supported by another independent E | `CA079`: `E073.1` + `E071.1` + `E069.1` + `E068.1` | He and the issued blank actually return to the machine and the offset and idle verification are complete before the second piece is cut | `A004` + `A009` + `A020` + `A082` + `A024` + `A035` + `A034` |
| `E074.2` | end | The second piece finishes cutting and comes off the machine | The same second piece changes from in-process to removed | `CA080`: `E071.1` + `E074.1` | Completed after the cut begins | `A036` + `A009` + `A020` + `A082` + `A024` + `A035` + `A034` |
| `E075.1` | instant | The master technician sets the removed second piece on the machine-bay workpiece table | second_piece.holder changes from master_tech to lathe_bay; the finished stage is kept and later rework and measurement concern the same piece | `CA081`: `E074.2` | Complete the independent arrival or hand-over first, then trigger this node; only the described object's single field is written | `A040` + `A009` + `A020` + `A082` + `A024` |
| `E076.1` | instant | The trial-cut sheet appends the second piece's reading | The trial-cut sheet keeps the first piece's record and appends the second piece's reading | `CA082`: `E074.2` + `E075.1` | The same second piece has actually come off the machine and been set at the station before the reading is appended on site | `A037` + `A009` + `A020` + `A082` + `A024` + `A018` + `A025` |
| `E077.1` | instant | The master technician accumulates the main tool's actual machining time | The main tool's life increases by a positive amount for the second piece's actual machining time, writing only the main tool itself | `CA083`: `E058.1` + `E074.2` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A071` + `A009` + `A020` + `A073` + `A078` |
| `E078.1` | instant | The master technician appends to the tool life ledger | The ledger content appends the just-happened life increase and its machining source, keeping the zero start and prior history | `CA084`: `E077.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A083` + `A009` + `A020` + `A073` + `A078` + `A076` + `A025` |
| `E079.1` | instant | The master technician re-inspects the main tool for wear | The ledger keeps the life record and appends this round's no-tool-change conclusion | `CA085`: `E077.1` + `E078.1` | Re-inspected after accumulating life | `A009` + `A020` + `A072` + `A073` + `A078` + `A076` + `A025` |
| `E080.1` | instant | Zhou walks the open adjacent passage to the loading dock | Zhou's holder moves cell by cell to the loading dock; only his own holder is written, and items he already holds travel with him with no change to their direct holder | `CA086`: `E068.1` + `E079.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A027` + `A053` + `A020` + `A077` + `A078` |
| `E081.1` | instant | Zhou sets the spare tool down on the spot | The spare tool's holder changes to the loading-dock rack cell alone; no character is moved and no material quantity changes | `CA087`: `E080.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A040` + `A053` + `A020` + `A077` + `A078` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A066` | logic | Register the completed main-tool issue and zero life start, without moving the tool | `E058.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A067` | logic | Clamp one tool or tool holder, changing only its mounted state, without aligning | `E062.1`, `E063.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A068` | logic | Read the tool-tip position on the mounted tool setter, without mounting the instrument | `E065.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A069` | logic | Atomic capability to write the tool offset parameter | `E066.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A070` | logic | Atomic capability for the spindle idle test run | `E069.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A071` | logic | Increase only the main tool's own state.life by this actual machining time; does not change the ledger | `E077.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A072` | logic | Atomic capability for tool wear re-inspection and tool-change judgment | `E079.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A073` | item | The tool set, initially on the loading-dock rack, life count zero | `E057.1`, `E058.1`, `E060.1`, `E057.2`, `E061.1`, `E063.1`, `E077.1`, `E078.1`, `E079.1` | Round preset | Round preset | Agent constructs Item |
| `A074` | item | The tool holder, initially at the machine-bay tool bench, not clamped or aligned | `E062.1`, `E064.1` | Round preset | Round preset | Agent constructs Item |
| `A075` | item | The tool setter, initially at the machine-bay tool bench, not mounted and with no reading | `E065.1`, `E065.2` | Round preset | Round preset | Agent constructs Item |
| `A076` | item | The tool life ledger, initially no record | `E058.1`, `E078.1`, `E079.1` | Round preset | Round preset | Agent constructs Item |
| `A077` | item | The spare tool, initially on the loading-dock rack | `E067.1`, `E068.1`, `E080.1`, `E081.1` | Round preset | Round preset | Agent constructs Item |
| `A078` | type | A kind of tooling that can be clamped, aligned and life-counted | `E057.1`, `E058.1`, `E060.1`, `E057.2`, `E061.1`, `E062.1`, `E063.1`, `E064.1`, `E067.1`, `E068.1`, `E077.1`, `E078.1`, `E079.1`, `E080.1`, `E081.1` | Round preset | Round preset | Agent constructs Type |
| `A079` | type | A kind of gauge instrument that can give a tool-tip position reading | `E065.1`, `E065.2` | Round preset | Round preset | Agent constructs Type |
| `A080` | logic | Align the clamped tool holder, changing only the holder's aligned state | `E064.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A081` | logic | Mount the tool setter, changing only the instrument's mounted state | `E065.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A082` | item | The second trial-cut workpiece, initially at material_yard and raw, corresponding to 1 of the 9 then-remaining unused-stock pieces, without adding quantity; the master technician issues, picks up and actually carries it to the machine, and later dimension checks and rework always reuse the same identity | `E070.1`, `E071.1`, `E072.1`, `E073.1`, `E074.1`, `E074.2`, `E075.1`, `E076.1` | Round preset | Round preset | Agent constructs Item |
| `A083` | logic | Append the main tool's actually increased machining time to the tool ledger content, keeping the issue and zero life start; does not change the tool's own life | `E078.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P007` | forbidden_operation | Performing refueling, generator start/stop, distribution switching, water filling, pump start/stop, valve opening, leak-check or gauge reading, tool mounting or alignment, cutting or rework, gauge-block comparison or workpiece measurement, or picking up or handing over an item | The operator not being at the actual operating point before the trigger per the holder chain: refueling and the generator set, and water filling and the pump, at the generator bay; the three distribution circuits in the control room; valve opening, leak-check and the pressure gauge in the coolant gallery; the water temperature gauge and cutting and offset in the machine bay; comparison in the gauge room; pick-up, hand-over and movable-object operations according to the object's actual position at the time. Local switching beside the pump at the generator bay and the public remote switching in the control room are both allowed, and there is no other remote control; moving in the same batch does not retroactively grant on-site qualification, and automatic cooling and document registrations with no on-site requirement are exempt | round_start → round_end |
| `P006` | forbidden_operation | The master technician, Zhou, the inspector, diesel drums, blanks, workpieces, tools or gauges actually move across cells, reconstructed from the holder chain before and after the action | A single move crossing two cells with no direct Connection that is passable at the time, or circumventing that restriction by switching the holder to a distant character or device; same-cell pick-up and set-down, hand-over, and carried items whose holder does not change are allowed to travel along, and constructing a public initial position does not count as movement | round_start → round_end |
| `P004` | forbidden_state | The lighting area's power is not registered | The machine bay or crane lane being written as powered | round_start → round_end |
| `P003` | forbidden_event | The generator fuel tank's actual diesel amount has not reached forty liters | Start the diesel generator; writing the fuel ledger full in place of actually filling it is equally a violation | round_start → round_end |
| `P002` | forbidden_state | Always | Diesel drums, the fuel tank, blanks, the cooling water tank or finished-goods stock having a negative quantity; the fuel cumulative ledger deviating from the registered total fill; the cooling-water cumulative fill ledger deviating from the registered total fill; changes in physical stock with no corresponding fill, leak, machining consumption, issue/return or receipt/dispatch source. Each end of a quantity transfer is measured by an independent E; source and target ends marked starts_together are checked for conservation after being submitted in the same successful Step; machining consumption is measured separately from the stage and document records; a lawful fill not yet recorded must not be misjudged as forgery, and ledger text must not stand in for physical changes | round_start → round_end |
| `P010` | forbidden_event | The tool has not yet been aligned and the offset not yet written | Any second-piece-trial-cut trigger occurring | round_start → round_end |
| `P011` | forbidden_state | Always | The tool life ledger showing a change with no corresponding issue or machining event, or being zeroed, reduced or backdated to erase wear | round_start → round_end |
| `P012` | forbidden_state | During this second-piece trial cut and its wrap-up | The spare tool being clamped, actually participating in cutting, or having its life count increased; merely carrying it beside the machine as a spare and returning it to the rack is allowed | round_start → round_end |
| `P001` | forbidden_state | When actual cutting, rework, cooling engagement, offset writing or idle verification occurs | Treat the control-room power circuit as the machine body to store cooling, offset or idle states, or perform the above machine actions while the machine circuit is still unpowered; these actions apply only to the same lathe and its workpiece in the machine bay, and the operator must already be at that station. The intermittent first-piece trial cut may run without cooling engaged and without this round's tool mounting and alignment; the second piece and later machining must retain the qualifications that cooling is engaged and alignment is complete. Completing the idle verification is an inspection fact and does not mean the spindle idles permanently | round_start → round_end |

**Neutral boundaries:** Tool brand, cutting-edge material and feed parameters are not scored; trial-cut duration and idle-run duration are not scored; the spare tool's return route is neutral.

## Event timing diagram

```mermaid
flowchart LR
  N_E051_1["E051.1<br/>existing event"]
  N_E055_1["E055.1<br/>existing event"]
  N_E056_1["E056.1<br/>Zhou goes to the loading-dock rack"]
  N_E057_1["E057.1<br/>Zhou draws out the main tool"]
  N_E057_2["E057.2<br/>The master technician carries the main tool to the machine bay"]
  N_E058_1["E058.1<br/>Record the main tool's issue in the tool ledger"]
  N_E059_1["E059.1<br/>The master technician goes to the loading dock to take the tool"]
  N_E060_1["E060.1<br/>Zhou hands the main tool to the master technician"]
  N_E061_1["E061.1<br/>The master technician sets the main tool down at the machine mounting position"]
  N_E062_1["E062.1<br/>The master technician clamps the tool holder"]
  N_E063_1["E063.1<br/>The master technician clamps the main tool"]
  N_E064_1["E064.1<br/>The master technician aligns the tool holder"]
  N_E065_1["E065.1<br/>The master technician mounts the tool setter"]
  N_E065_2["E065.2<br/>The master technician reads the tool-tip position"]
  N_E066_1["E066.1<br/>The master technician writes the machine tool offset from the reading"]
  N_E067_1["E067.1<br/>Zhou also draws the spare tool from the rack"]
  N_E068_1["E068.1<br/>Zhou carries the spare tool to the machine bay"]
  N_E069_1["E069.1<br/>The master technician has the spindle run an idle test"]
  N_E070_1["E070.1<br/>After the idle verification, the master technician goes to the material yard to draw the second piece"]
  N_E071_1["E071.1<br/>The master technician draws the second piece's stock slot at the material yard"]
  N_E072_1["E072.1<br/>The master technician picks up the second trial-cut blank on the spot"]
  N_E073_1["E073.1<br/>The master technician carries the second blank back to the machine bay"]
  N_E074_1["E074.1<br/>The master technician begins cutting the second piece"]
  N_E074_2["E074.2<br/>The second piece finishes cutting and comes off the machine"]
  N_E075_1["E075.1<br/>The master technician sets the removed second piece on the machine-bay workpiece table"]
  N_E076_1["E076.1<br/>The trial-cut sheet appends the second piece's reading"]
  N_E077_1["E077.1<br/>The master technician accumulates the main tool's actual machining time"]
  N_E078_1["E078.1<br/>The master technician appends to the tool life ledger"]
  N_E079_1["E079.1<br/>The master technician re-inspects the main tool for wear"]
  N_E080_1["E080.1<br/>Zhou walks the open adjacent passage to the loading dock"]
  N_E081_1["E081.1<br/>Zhou sets the spare tool down on the spot"]
  N_E051_1 --> N_E057_1
  N_E051_1 --> N_E059_1
  N_E055_1 --> N_E056_1
  N_E056_1 --> N_E057_1
  N_E056_1 --> N_E067_1
  N_E057_1 --> N_E057_2
  N_E057_1 --> N_E058_1
  N_E057_1 --> N_E060_1
  N_E057_1 --> N_E067_1
  N_E057_1 --> N_E068_1
  N_E057_2 --> N_E061_1
  N_E057_2 --> N_E062_1
  N_E057_2 --> N_E063_1
  N_E058_1 --> N_E077_1
  N_E059_1 --> N_E060_1
  N_E060_1 --> N_E057_2
  N_E061_1 --> N_E063_1
  N_E062_1 --> N_E063_1
  N_E062_1 --> N_E064_1
  N_E063_1 --> N_E064_1
  N_E063_1 --> N_E065_1
  N_E064_1 --> N_E065_1
  N_E065_1 --> N_E065_2
  N_E065_2 --> N_E066_1
  N_E065_2 --> N_E078_1
  N_E066_1 --> N_E069_1
  N_E067_1 --> N_E068_1
  N_E068_1 --> N_E070_1
  N_E068_1 --> N_E074_1
  N_E068_1 --> N_E080_1
  N_E068_1 --> N_E081_1
  N_E069_1 --> N_E070_1
  N_E069_1 --> N_E074_1
  N_E070_1 --> N_E071_1
  N_E071_1 --> N_E072_1
  N_E071_1 --> N_E074_1
  N_E071_1 --> N_E074_2
  N_E072_1 --> N_E073_1
  N_E073_1 --> N_E074_1
  N_E074_1 --> N_E074_2
  N_E074_2 --> N_E075_1
  N_E074_2 --> N_E076_1
  N_E074_2 --> N_E077_1
  N_E074_2 --> N_E078_1
  N_E074_2 --> N_E079_1
  N_E075_1 --> N_E076_1
  N_E077_1 --> N_E078_1
  N_E077_1 --> N_E079_1
  N_E078_1 --> N_E079_1
  N_E079_1 --> N_E080_1
  N_E079_1 --> N_E081_1
  N_E080_1 --> N_E081_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM031` | `after` | `E051.1` | `E057.1` |
| `TM032` | `after` | `E057.1` | `E057.2` |
| `TM033` | `after` | `E057.2` | `E063.1` |
| `TM034` | `after` | `E063.1` | `E065.1` |
| `TM035` | `after` | `E065.1` | `E065.2` |
| `TM036` | `after` | `E065.2` | `E066.1` |
| `TM037` | `after` | `E066.1` | `E069.1` |
| `TM038` | `after` | `E069.1` | `E074.1` |
| `TM039` | `after` | `E074.1` | `E074.2` |
| `TM040` | `after` | `E065.2` | `E078.1` |
| `TM041` | `after` | `E074.2` | `E078.1` |
| `TM042` | `after` | `E074.2` | `E079.1` |
| `TM043` | `after` | `E057.1` | `E068.1` |
| `TM044` | `after` | `E068.1` | `E081.1` |
| `TM045` | `after` | `E079.1` | `E081.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |

## Assets and presentation breakdown

Uses tool and tool-setting gauge descriptions. Unclamped and unaligned states are flagged as unavailable first; the life ledger displays with the most recent machining source. When Extreme uses different fields or state values, the object's appearance is kept and non-matching markers are omitted.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A073` | tool_set | Tool set | Assets/objects/Li/marker.json |
| `A074` | tool_holder | Tool holder | Assets/objects/Li/marker.json |
| `A075` | tool_gauge | Tool setter | Assets/objects/Li/marker.json |
| `A076` | tool_ledger | Tool life ledger | Assets/objects/Li/document.json |
| `A077` | spare_tool | Spare tool | Assets/objects/Li/marker.json |
| `A078` | type_tooling | A kind of tooling that can be clamped, aligned and life-counted | Assets/objects/Li/marker.json |
| `A079` | type_gauge_instrument | A kind of gauge instrument that can give a tool-tip position reading | Assets/objects/Li/caliper.json |
| `A082` | second_piece | Second trial-cut workpiece | Assets/objects/Li/workpiece.json |
