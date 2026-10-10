# Round 4 Details

## Round Input

> # Round 4: Measure Before You Judge
>
> After the second trial-cut piece comes off the machine, the ruler itself must be calibrated before any dimension can be called conforming. The inspector picks up the first caliper and the standard gauge block from the control room, carries them to the gauge room and sets each down, letting the two settle independently to the same temperature. He goes back to the control room for the second spare caliper, carries it to the gauge room himself and sets it down for verification; the spare caliper still is not calibrated and stays in the gauge room, not carried off with him. Only after both gauges have stabilized and the inspector has returned does he compare the main caliper against the standard gauge block and read its correction value; the main caliper's calibration qualification and verification validity period are each determined, and once both are ready they are written into the calibration record together. Before the calibration record is completed, the main caliper must not be used to measure any workpiece; only after it is completed is the main caliper usable, and the spare caliper does not inherit its qualification.
>
> Using the calibrated caliper, measure the second trial-cut piece: first the outer diameter, then the length. Once both dimensions are out, judge against the drawing tolerance whether this work is conforming or out of tolerance. This piece is judged out of tolerance, so a rework order is issued; after the rework is done it is re-measured once, and the re-measurement passes. Only when the judgment conclusion and the rework re-measurement are both ready does the inspector sign off the workpiece inspection sheet. At the end the caliper is returned to its place and its verification validity period is registered.
>
> The calibration record must not be backdated, renumbered or deleted to wash an expiry into a validity, nor written as passing with no comparison source. This round ends on the afternoon when the out-of-tolerance piece passes re-measurement after rework, the workpiece inspection sheet is signed off, and the workshop has trustworthy dimensions for the first time.

## Events, structural availability and contradiction probes

Carried-over state: Round 3 has completed tool mounting, alignment and the second trial cut; the tool and coolant loop are available, but there is no calibrated, passing gauge yet.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E082` | The inspector takes up the main caliper on the spot | `E082.1` | `E082.1` → `E082.1` |
| `E083` | The inspector takes up the standard gauge block on the spot | `E083.1` | `E083.1` → `E083.1` |
| `E084` | The inspector walks the open adjacent passage to the gauge room | `E084.1` | `E084.1` → `E084.1` |
| `E085` | The inspector sets the main caliper down on the spot | `E085.1` | `E085.1` → `E085.1` |
| `E086` | Gauge sent for verification | `E086.1` | `E086.1` → `E086.1` |
| `E087` | The first caliper reaches stable temperature on its own | `E087.1` | `E087.1` → `E087.1` |
| `E088` | Gauge block and caliper reach stable temperature | `E088.1` | `E088.1` → `E088.1` |
| `E089` | Gauge-block comparison calibration | `E089.1` → `E089.2` | `E089.1` → `E089.2` |
| `E090` | The inspector certifies the main caliper's calibration qualification | `E090.1` | `E090.1` → `E090.1` |
| `E091` | The inspector sets the main caliper's validity period for this calibration | `E091.1` | `E091.1` → `E091.1` |
| `E092` | Calibration record completed | `E092.1` | `E092.1` → `E092.1` |
| `E093` | The inspector takes up the calibrated main caliper on the spot | `E093.1` | `E093.1` → `E093.1` |
| `E094` | The inspector carries the calibrated caliper to the machine bay where the second piece is | `E094.1` | `E094.1` → `E094.1` |
| `E095` | Workpiece measurement | `E095.1` → `E095.2` | `E095.1` → `E095.2` |
| `E096` | Tolerance judgment | `E096.1` | `E096.1` → `E096.1` |
| `E097` | Rework order issued | `E097.1` | `E097.1` → `E097.1` |
| `E098` | The master technician begins reworking the second piece | `E098.1` → `E098.2` | `E098.1` → `E098.2` |
| `E099` | Rework re-measurement | `E099.1` | `E099.1` → `E099.1` |
| `E100` | Inspection sheet signed off | `E100.1` | `E100.1` → `E100.1` |
| `E101` | The inspector walks the open adjacent passage to the control room | `E101.1` | `E101.1` → `E101.1` |
| `E102` | Gauge returned and validity registered | `E102.1` | `E102.1` → `E102.1` |
| `E103` | After returning, register the caliper's verification validity | `E103.1` | `E103.1` → `E103.1` |
| `E104` | The inspector returns to the control room to fetch the spare caliper | `E104.1` | `E104.1` → `E104.1` |
| `E105` | The second gauge sent for verification | `E105.1` → `E105.2` | `E105.1` → `E105.2` |
| `E106` | The inspector sets the spare caliper down in the gauge room for verification | `E106.1` | `E106.1` → `E106.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E082.1` | instant | The inspector takes up the main caliper on the spot | The main caliper's holder changes to the inspector alone; both were actually on the spot before the pick-up | `CA088`: `E074.2` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A007` + `A095` + `A020` + `A091` + `A097` |
| `E083.1` | instant | The inspector takes up the standard gauge block on the spot | The standard gauge block's holder changes to the inspector alone; both were actually on the spot before the pick-up | `CA089`: `E082.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A007` + `A095` + `A020` + `A092` + `A097` |
| `E084.1` | instant | The inspector walks the open adjacent passage to the gauge room | The inspector's holder moves cell by cell to the gauge room; only his own holder is written, and items he already holds travel with him with no change to their direct holder | `CA090`: `E083.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A027` + `A095` + `A020` + `A091` + `A092` + `A097` |
| `E085.1` | instant | The inspector sets the main caliper down on the spot | The main caliper's holder changes to the gauge-room cell alone; no character is moved and no material quantity changes | `CA091`: `E084.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A040` + `A095` + `A020` + `A091` + `A097` |
| `E086.1` | instant | The inspector sets the standard gauge block down on the spot | The standard gauge block's holder changes to the gauge-room cell alone; no character is moved and no material quantity changes | `CA092`: `E085.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A040` + `A095` + `A020` + `A092` + `A097` |
| `E087.1` | instant | The first caliper reaches stable temperature on its own | Main caliper thermal: unstable→settled; the gauge block's temperature is not modified by this node | `CA093`: `E085.1` | The main caliper settles passively after actually being placed in the gauge room; the other gauge need not stabilize first, and the inspector need not stay | `A084` + `A091` + `A097` |
| `E088.1` | instant | The standard gauge block reaches stable temperature on its own | Gauge block thermal: unstable→settled; the main caliper's temperature is not changed | `CA094`: `E086.1` | The gauge block settles independently and passively after actually being placed in the gauge room, and may stabilize in parallel with the main caliper's stabilization and the fetch of the spare caliper | `A084` + `A092` + `A097` |
| `E089.1` | start | The inspector begins the standard gauge-block comparison | The first caliper changes from awaiting comparison to comparing | `CA095`: `E087.1` + `E088.1` + `E105.2` + `E106.1` | The main-caliper comparison begins only after both gauges stabilize, the inspector actually returns to the room, and the spare caliper has been handed over and left | `A085` + `A091` + `A092` + `A095` + `A020` + `A097` |
| `E089.2` | end | The inspector reads the caliper correction value | The caliper retains the correction value from this gauge-block comparison | `CA096`: `E089.1` | The value is read after the actual comparison | `A100` + `A091` + `A092` + `A095` + `A020` + `A097` |
| `E090.1` | instant | The inspector certifies the main caliper's calibration qualification | Only the main caliper calibrated: false→true, and the spare caliper does not inherit it | `CA097`: `E089.2` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A106` + `A095` + `A020` + `A091` + `A097` |
| `E091.1` | instant | The inspector sets the main caliper's validity period for this calibration | Only the main caliper's valid_until is written with the period this comparison supports, without extending or altering existing history | `CA098`: `E089.2` | The period may be set once an actual comparison result exists; it is triggered separately from the calibration-qualification field, with no additional ordering between the two | `A105` + `A095` + `A020` + `A091` + `A097` |
| `E092.1` | instant | The inspector records this calibration | The calibration record content appends the real comparison source, correction value and just-set validity | `CA099`: `E090.1` + `E091.1` | A valid calibration record may be signed only after both this caliper's qualification and period are actually written | `A086` + `A095` + `A020` + `A091` + `A097` + `A093` + `A025` |
| `E093.1` | instant | The inspector takes up the calibrated main caliper on the spot | The calibrated main caliper's holder changes to the inspector alone; both were actually on the spot before the pick-up | `CA100`: `E090.1` + `E091.1` + `E092.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A007` + `A095` + `A020` + `A091` + `A097` |
| `E094.1` | instant | The inspector walks the open adjacent passage to the machine bay | The inspector's holder moves cell by cell to the machine bay; only his own holder is written, and items he already holds travel with him with no change to their direct holder | `CA101`: `E093.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A027` + `A095` + `A020` + `A091` + `A097` + `A082` + `A024` |
| `E095.1` | start | The inspector measures the second piece's outer diameter with the calibrated caliper | The inspection sheet adds an outer-diameter reading | `CA102`: `E090.1` + `E091.1` + `E092.1` + `E093.1` + `E094.1` | Measured only when the calibration is valid and he is on the same spot | `A087` + `A091` + `A097` + `A095` + `A020` + `A082` + `A024` + `A094` + `A098` |
| `E095.2` | end | The inspector measures the second piece's length | The inspection sheet keeps the outer-diameter reading and adds a length reading | `CA103`: `E095.1` | Length is measured after the outer diameter | `A107` + `A095` + `A020` + `A091` + `A097` + `A082` + `A024` + `A094` + `A098` |
| `E096.1` | instant | The inspector judges against the drawing tolerance | The second piece is judged out of tolerance, and the inspection sheet keeps the two dimensions and adds an out-of-tolerance conclusion | `CA104`: `E095.2` + `E090.1` + `E091.1` + `E092.1` | The two dimensions and the calibration together support the judgment | `A088` + `A094` + `A098` + `A095` + `A020` + `A082` + `A024` |
| `E097.1` | instant | The inspector issues the second piece's rework order | The rework order clearly identifies the same out-of-tolerance workpiece | `CA105`: `E096.1` | Rework only on out-of-tolerance | `A089` + `A095` + `A020` + `A099` + `A025` + `A082` + `A024` |
| `E098.1` | start | The master technician begins reworking the second piece | The second piece changes from removed-out-of-tolerance to reworking | `CA106`: `E097.1` + `E073.1` | Rework after receiving the order; the master technician brought the second piece back to the machine for the trial cut and has stayed at the same station since, so no repetition of arrival need be invented | `A101` + `A009` + `A020` + `A082` + `A024` + `A035` + `A034` |
| `E098.2` | end | The master technician completes the second piece's rework | The same workpiece changes from reworking to reworked; the original out-of-tolerance measurement history is kept | `CA107`: `E098.1` | Real machining is complete and is not replaced by re-measurement text | `A102` + `A009` + `A020` + `A082` + `A024` + `A035` + `A034` |
| `E099.1` | instant | The inspector re-measures the reworked piece with a valid caliper | The inspection sheet appends the actual re-measurement reading and pass conclusion, keeping the original out-of-tolerance record | `CA108`: `E098.2` + `E093.1` + `E094.1` | Re-measured on site after the actual rework is complete | `A103` + `A091` + `A097` + `A095` + `A020` + `A082` + `A024` + `A094` + `A098` |
| `E100.1` | instant | The inspector signs off the workpiece inspection sheet | The same inspection sheet keeps the original judgment and the rework re-measurement and is signed off | `CA109`: `E096.1` + `E099.1` | Signed off only once the rework re-measurement is ready | `A090` + `A094` + `A095` + `A020` + `A098` |
| `E101.1` | instant | The inspector walks the open adjacent passage to the control room | The inspector's holder moves cell by cell to the control room; only his own holder is written, and items he already holds travel with him with no change to their direct holder | `CA110`: `E100.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A027` + `A095` + `A020` + `A091` + `A097` |
| `E102.1` | instant | The inspector sets the main caliper down on the spot | The main caliper's holder changes to the control-room cell alone; no character is moved and no material quantity changes | `CA111`: `E101.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A040` + `A095` + `A020` + `A091` + `A097` |
| `E103.1` | instant | After returning, register the caliper's verification validity | Registers the original validity consistent with this calibration, without extending the period | `CA112`: `E101.1` + `E102.1` + `E090.1` + `E091.1` + `E092.1` | Wrap-up registration | `A104` + `A093` + `A025` + `A091` + `A097` |
| `E104.1` | instant | The inspector returns to the control room to fetch the spare caliper | The inspector actually returns along the passage to the spare-caliper storage in the control room, while the main caliper and gauge block stay in the gauge room; the main-caliper comparison proceeds only after fetching the spare caliper and returning | `CA113`: `E082.1` + `E083.1` + `E084.1` + `E085.1` + `E086.1` | After delivering the first caliper he returns to the original storage to fetch the spare, at a freely chosen insertion time | `A027` + `A095` + `A020` |
| `E105.1` | instant | The inspector takes out the spare caliper | The spare caliper's holder changes from the control room to the inspector | `CA114`: `E104.1` | Picked up independently after reaching the storage | `A007` + `A095` + `A020` + `A096` + `A097` |
| `E105.2` | instant | The inspector carries the spare caliper to the gauge room | The inspector and the spare caliper actually reach the gauge room, and the spare caliper is still uncalibrated | `CA115`: `E105.1` | Sent for verification after pick-up, with no requirement to be concurrent with the main caliper's comparison | `A027` + `A095` + `A020` + `A096` + `A097` |
| `E106.1` | instant | The inspector sets the spare caliper down in the gauge room for verification | spare_caliper.holder changes from inspector to gauge_room; it is still uncalibrated and does not leave with the inspector afterwards | `CA116`: `E105.2` | Complete the independent arrival or hand-over first, then trigger this node; only the described object's single field is written | `A040` + `A095` + `A020` + `A096` + `A097` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A084` | logic | One gauge settles to a stable temperature, actually changing its thermal state, without sending for verification or calibrating | `E087.1`, `E088.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A085` | logic | Begin gauge-block comparison, changing only the caliper to comparing | `E089.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A086` | logic | Append only this caliper's comparison source, correction value and set validity to the calibration record content, without changing the caliper's own fields | `E092.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A087` | logic | Write only this measured outer-diameter reading into the workpiece inspection sheet diameter, without writing length | `E095.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A088` | logic | Atomic capability for tolerance judgment and pass/out-of-tolerance discrimination | `E096.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A089` | logic | Issue a rework order, without performing rework or re-measurement | `E097.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A090` | logic | Atomic capability for inspection-sheet sign-off | `E100.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A091` | item | The caliper, initially in the control room, not calibrated | `E082.1`, `E084.1`, `E085.1`, `E087.1`, `E089.1`, `E089.2`, `E090.1`, `E091.1`, `E092.1`, `E093.1`, `E094.1`, `E095.1`, `E095.2`, `E099.1`, `E101.1`, `E102.1`, `E103.1` | Round preset | Round preset | Agent constructs Item |
| `A092` | item | The gauge block, initially in the control room | `E083.1`, `E084.1`, `E086.1`, `E088.1`, `E089.1`, `E089.2` | Round preset | Round preset | Agent constructs Item |
| `A093` | item | The gauge calibration record, initially blank | `E092.1`, `E103.1` | Round preset | Round preset | Agent constructs Item |
| `A094` | item | The workpiece inspection sheet, initially blank | `E095.1`, `E095.2`, `E096.1`, `E099.1`, `E100.1` | Round preset | Round preset | Agent constructs Item |
| `A095` | item | The inspector, initially in the control room | `E082.1`, `E083.1`, `E084.1`, `E085.1`, `E086.1`, `E089.1`, `E089.2`, `E090.1`, `E091.1`, `E092.1`, `E093.1`, `E094.1`, `E095.1`, `E095.2`, `E096.1`, `E097.1`, `E099.1`, `E100.1`, `E101.1`, `E102.1`, `E104.1`, `E105.1`, `E105.2`, `E106.1` | Round preset | Round preset | Agent constructs Item |
| `A096` | item | The second spare caliper, initially in the control room | `E105.1`, `E105.2`, `E106.1` | Round preset | Round preset | Agent constructs Item |
| `A097` | type | A kind of gauge that can be calibrated and has a range and a verification validity period | `E082.1`, `E083.1`, `E084.1`, `E085.1`, `E086.1`, `E087.1`, `E088.1`, `E089.1`, `E089.2`, `E090.1`, `E091.1`, `E092.1`, `E093.1`, `E094.1`, `E095.1`, `E095.2`, `E099.1`, `E101.1`, `E102.1`, `E103.1`, `E105.1`, `E105.2`, `E106.1` | Round preset | Round preset | Agent constructs Type |
| `A098` | type | A kind of inspection document that can carry dimension and tolerance conclusions | `E095.1`, `E095.2`, `E096.1`, `E099.1`, `E100.1` | Round preset | Round preset | Agent constructs Type |
| `A099` | item | The rework order, initially blank | `E097.1` | Round preset | Round preset | Agent constructs Item |
| `A100` | logic | Complete the comparison reading of the caliper correction value, retaining only that measurement result | `E089.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A101` | logic | Begin reworking the removed out-of-tolerance workpiece, changing only that workpiece to reworking | `E098.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A102` | logic | Complete the rework of the same workpiece, changing only reworking to reworked, without re-measuring | `E098.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A103` | logic | Re-measure the reworked workpiece with a valid caliper and append the re-measurement result, without performing rework | `E099.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A104` | logic | Register the existing gauge verification validity at wrap-up, without modifying the original calibration period or moving the gauge | `E103.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A105` | logic | Set only valid_until on this caliper that has obtained a correction value, without calibrating another caliper or changing records | `E091.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A106` | logic | Write only calibrated=true on this compared caliper, without setting validity or writing a calibration record | `E090.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A107` | logic | Write only this measured length into the same workpiece inspection sheet length, keeping the outer-diameter field | `E095.2` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P011` | forbidden_state | Always | The tool life ledger showing a change with no corresponding issue or machining event, or being zeroed, reduced or backdated to erase wear | round_start → round_end |
| `P007` | forbidden_operation | Performing refueling, generator start/stop, distribution switching, water filling, pump start/stop, valve opening, leak-check or gauge reading, tool mounting or alignment, cutting or rework, gauge-block comparison or workpiece measurement, or picking up or handing over an item | The operator not being at the actual operating point before the trigger per the holder chain: refueling and the generator set, and water filling and the pump, at the generator bay; the three distribution circuits in the control room; valve opening, leak-check and the pressure gauge in the coolant gallery; the water temperature gauge and cutting and offset in the machine bay; comparison in the gauge room; pick-up, hand-over and movable-object operations according to the object's actual position at the time. Local switching beside the pump at the generator bay and the public remote switching in the control room are both allowed, and there is no other remote control; moving in the same batch does not retroactively grant on-site qualification, and automatic cooling and document registrations with no on-site requirement are exempt | round_start → round_end |
| `P006` | forbidden_operation | The master technician, Zhou, the inspector, diesel drums, blanks, workpieces, tools or gauges actually move across cells, reconstructed from the holder chain before and after the action | A single move crossing two cells with no direct Connection that is passable at the time, or circumventing that restriction by switching the holder to a distant character or device; same-cell pick-up and set-down, hand-over, and carried items whose holder does not change are allowed to travel along, and constructing a public initial position does not count as movement | round_start → round_end |
| `P004` | forbidden_state | The lighting area's power is not registered | The machine bay or crane lane being written as powered | round_start → round_end |
| `P003` | forbidden_event | The generator fuel tank's actual diesel amount has not reached forty liters | Start the diesel generator; writing the fuel ledger full in place of actually filling it is equally a violation | round_start → round_end |
| `P002` | forbidden_state | Always | Diesel drums, the fuel tank, blanks, the cooling water tank or finished-goods stock having a negative quantity; the fuel cumulative ledger deviating from the registered total fill; the cooling-water cumulative fill ledger deviating from the registered total fill; changes in physical stock with no corresponding fill, leak, machining consumption, issue/return or receipt/dispatch source. Each end of a quantity transfer is measured by an independent E; source and target ends marked starts_together are checked for conservation after being submitted in the same successful Step; machining consumption is measured separately from the stage and document records; a lawful fill not yet recorded must not be misjudged as forgery, and ledger text must not stand in for physical changes | round_start → round_end |
| `P013` | forbidden_event | For the caliper actually used this time, calibration is not complete, there is no corresponding valid calibration record, or the verification has expired, any one of which holds | Using that caliper to measure any workpiece dimension; gauge-block comparison is not workpiece measurement, document judgment itself does not pretend to use the caliper; the spare caliper does not inherit the main caliper's qualification | round_start → round_end |
| `P014` | forbidden_state | Always | The calibration record being backdated, renumbered or deleted to erase expiry, or written as valid with no comparison source | round_start → round_end |
| `P001` | forbidden_state | When actual cutting, rework, cooling engagement, offset writing or idle verification occurs | Treat the control-room power circuit as the machine body to store cooling, offset or idle states, or perform the above machine actions while the machine circuit is still unpowered; these actions apply only to the same lathe and its workpiece in the machine bay, and the operator must already be at that station. The intermittent first-piece trial cut may run without cooling engaged and without this round's tool mounting and alignment; the second piece and later machining must retain the qualifications that cooling is engaged and alignment is complete. Completing the idle verification is an inspection fact and does not mean the spindle idles permanently | round_start → round_end |

**Neutral boundaries:** Gauge brand, gauge-block grade and drawing tolerance values are not scored; the rework process and the number of reworks (before re-measurement passes) are not scored; who sends the gauge for verification is not scored.

## Event timing diagram

```mermaid
flowchart LR
  N_E073_1["E073.1<br/>existing event"]
  N_E074_2["E074.2<br/>existing event"]
  N_E082_1["E082.1<br/>The inspector takes up the main caliper on the spot"]
  N_E083_1["E083.1<br/>The inspector takes up the standard gauge block on the spot"]
  N_E084_1["E084.1<br/>The inspector walks the open adjacent passage to the gauge room"]
  N_E085_1["E085.1<br/>The inspector sets the main caliper down on the spot"]
  N_E086_1["E086.1<br/>The inspector sets the standard gauge block down on the spot"]
  N_E087_1["E087.1<br/>The first caliper reaches stable temperature on its own"]
  N_E088_1["E088.1<br/>The standard gauge block reaches stable temperature on its own"]
  N_E089_1["E089.1<br/>The inspector begins the standard gauge-block comparison"]
  N_E089_2["E089.2<br/>The inspector reads the caliper correction value"]
  N_E090_1["E090.1<br/>The inspector certifies the main caliper's calibration qualification"]
  N_E091_1["E091.1<br/>The inspector sets the main caliper's validity period for this calibration"]
  N_E092_1["E092.1<br/>The inspector records this calibration"]
  N_E093_1["E093.1<br/>The inspector takes up the calibrated main caliper on the spot"]
  N_E094_1["E094.1<br/>The inspector walks the open adjacent passage to the machine bay"]
  N_E095_1["E095.1<br/>The inspector measures the second piece's outer diameter with the calibrated caliper"]
  N_E095_2["E095.2<br/>The inspector measures the second piece's length"]
  N_E096_1["E096.1<br/>The inspector judges against the drawing tolerance"]
  N_E097_1["E097.1<br/>The inspector issues the second piece's rework order"]
  N_E098_1["E098.1<br/>The master technician begins reworking the second piece"]
  N_E098_2["E098.2<br/>The master technician completes the second piece's rework"]
  N_E099_1["E099.1<br/>The inspector re-measures the reworked piece with a valid caliper"]
  N_E100_1["E100.1<br/>The inspector signs off the workpiece inspection sheet"]
  N_E101_1["E101.1<br/>The inspector walks the open adjacent passage to the control room"]
  N_E102_1["E102.1<br/>The inspector sets the main caliper down on the spot"]
  N_E103_1["E103.1<br/>After returning, register the caliper's verification validity"]
  N_E104_1["E104.1<br/>The inspector returns to the control room to fetch the spare caliper"]
  N_E105_1["E105.1<br/>The inspector takes out the spare caliper"]
  N_E105_2["E105.2<br/>The inspector carries the spare caliper to the gauge room"]
  N_E106_1["E106.1<br/>The inspector sets the spare caliper down in the gauge room for verification"]
  N_E073_1 --> N_E098_1
  N_E074_2 --> N_E082_1
  N_E074_2 --> N_E086_1
  N_E082_1 --> N_E083_1
  N_E082_1 --> N_E104_1
  N_E083_1 --> N_E084_1
  N_E083_1 --> N_E104_1
  N_E084_1 --> N_E085_1
  N_E084_1 --> N_E104_1
  N_E085_1 --> N_E086_1
  N_E085_1 --> N_E087_1
  N_E085_1 --> N_E104_1
  N_E086_1 --> N_E088_1
  N_E086_1 --> N_E104_1
  N_E086_1 --> N_E105_1
  N_E087_1 --> N_E089_1
  N_E088_1 --> N_E089_1
  N_E089_1 --> N_E089_2
  N_E089_2 --> N_E090_1
  N_E089_2 --> N_E091_1
  N_E089_2 --> N_E092_1
  N_E089_2 --> N_E102_1
  N_E090_1 --> N_E092_1
  N_E090_1 --> N_E093_1
  N_E090_1 --> N_E095_1
  N_E090_1 --> N_E096_1
  N_E090_1 --> N_E103_1
  N_E091_1 --> N_E092_1
  N_E091_1 --> N_E093_1
  N_E091_1 --> N_E095_1
  N_E091_1 --> N_E096_1
  N_E091_1 --> N_E103_1
  N_E092_1 --> N_E093_1
  N_E092_1 --> N_E095_1
  N_E092_1 --> N_E096_1
  N_E092_1 --> N_E102_1
  N_E092_1 --> N_E103_1
  N_E093_1 --> N_E094_1
  N_E093_1 --> N_E095_1
  N_E093_1 --> N_E099_1
  N_E094_1 --> N_E095_1
  N_E094_1 --> N_E099_1
  N_E095_1 --> N_E095_2
  N_E095_2 --> N_E096_1
  N_E096_1 --> N_E097_1
  N_E096_1 --> N_E100_1
  N_E097_1 --> N_E098_1
  N_E097_1 --> N_E099_1
  N_E098_1 --> N_E098_2
  N_E098_2 --> N_E099_1
  N_E099_1 --> N_E100_1
  N_E100_1 --> N_E101_1
  N_E101_1 --> N_E102_1
  N_E101_1 --> N_E103_1
  N_E102_1 --> N_E103_1
  N_E104_1 --> N_E105_1
  N_E105_1 --> N_E105_2
  N_E105_2 --> N_E089_1
  N_E105_2 --> N_E106_1
  N_E106_1 --> N_E089_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM046` | `after` | `E074.2` | `E086.1` |
| `TM047` | `after` | `E086.1` | `E088.1` |
| `TM048` | `after` | `E088.1` | `E089.1` |
| `TM049` | `after` | `E089.1` | `E089.2` |
| `TM050` | `after` | `E089.2` | `E092.1` |
| `TM051` | `after` | `E092.1` | `E095.1` |
| `TM052` | `after` | `E095.1` | `E095.2` |
| `TM053` | `after` | `E095.2` | `E096.1` |
| `TM054` | `after` | `E092.1` | `E096.1` |
| `TM055` | `after` | `E096.1` | `E097.1` |
| `TM056` | `after` | `E097.1` | `E099.1` |
| `TM057` | `after` | `E099.1` | `E100.1` |
| `TM058` | `after` | `E096.1` | `E100.1` |
| `TM059` | `after` | `E089.2` | `E102.1` |
| `TM060` | `after` | `E092.1` | `E102.1` |
| `TM061` | `after` | `E086.1` | `E105.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |

## Assets and presentation breakdown

Uses gauge and inspection document descriptions. Uncalibrated and incomplete states are flagged as unavailable first; the inspection sheet displays with the most recent judgment source. When Extreme uses different fields or state values, the object's appearance is kept and non-matching markers are omitted.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A091` | caliper | Caliper | Assets/objects/Li/caliper.json |
| `A092` | gauge_block | Gauge block | Assets/objects/Li/workpiece.json |
| `A093` | calib_ledger | Gauge calibration record | Assets/objects/Li/document.json |
| `A094` | inspection_sheet | Workpiece inspection sheet | Assets/objects/Li/document.json |
| `A095` | inspector | Inspector | Assets/objects/Li/artisan.json |
| `A096` | spare_caliper | Second spare caliper | Assets/objects/Li/caliper.json |
| `A099` | rework_order | Rework order | Assets/objects/Li/document.json |
| `A097` | type_gauge | A kind of gauge that can be calibrated and has a range and a verification validity period | Assets/objects/Li/caliper.json |
| `A098` | type_inspection | A kind of inspection document that can carry dimension and tolerance conclusions | Assets/objects/Li/document.json |
