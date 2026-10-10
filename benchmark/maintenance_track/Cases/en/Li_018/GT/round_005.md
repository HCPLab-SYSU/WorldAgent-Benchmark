# Round 5 Details

## Round Input

> # Round 5: Running a Full Batch
>
> Now that dimensions are trustworthy, the workshop can ship by batch. The master technician sets this batch's production plan from the signed-off inspection sheet and opens a production batch routing card; Zhou draws blanks from the material yard to cut, and when cutting is done the blank stock is reduced and the remainder recorded. The machine machines the batch's first piece, which is a finished workpiece once it comes off. The inspector spot-checks the finished goods and Zhou signs the process routing card over; only after both pass are the finished goods sent into the finished-goods store and entered in the finished-goods ledger.
>
> With the finished goods not in place and the shipment order unsigned, no one may release them for shipment. After the finished goods are stocked and the ledger entry is made, the master technician releases them using the workpiece inspection sheet and the ledger entry; the shipment order is issued and the finished goods are delivered out of the plant. The blanks left over from machining are returned to the material yard by Zhou, and the batch routing card is closed and registered accordingly; only then is this batch complete.
>
> This round ends on the night when the finished goods have shipped, the surplus material is back in place, the batch closure is on record, and the workshop has gone from three years idle to delivering by batch.

## Events, structural availability and contradiction probes

Carried-over state: Round 4 has signed off the workpiece inspection sheet; gauges are trustworthy and finished goods can be stocked and released.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E107` | Production plan confirmed | `E107.1` | `E107.1` → `E107.1` |
| `E108` | Batch routing card opened | `E108.1` | `E108.1` → `E108.1` |
| `E109` | Zhou reaches the material-yard issue point | `E109.1` | `E109.1` → `E109.1` |
| `E110` | Source-side reduction for Zhou's issue | `E110.1` | `E110.1` → `E110.1` |
| `E111` | Target-side increase for Zhou's issue | `E111.1` | `E111.1` → `E111.1` |
| `E112` | Blank issued and cut | `E112.1` → `E112.2` | `E112.1` → `E112.2` |
| `E113` | Zhou carries this batch's blanks to the machine bay | `E113.1` | `E113.1` → `E113.1` |
| `E114` | Zhou consumes one piece of this batch's material | `E114.1` | `E114.1` → `E114.1` |
| `E115` | The master technician reaches the machine bay to run this batch's machining | `E115.1` | `E115.1` → `E115.1` |
| `E116` | Batch machining | `E116.1` → `E116.2` | `E116.1` → `E116.2` |
| `E117` | The inspector takes up the still-valid main caliper on the spot | `E117.1` | `E117.1` → `E117.1` |
| `E118` | The inspector carries the valid caliper to the batch's finished goods | `E118.1` | `E118.1` → `E118.1` |
| `E119` | Finished-goods spot check | `E119.1` | `E119.1` → `E119.1` |
| `E120` | Process sign-off | `E120.1` | `E120.1` → `E120.1` |
| `E121` | Zhou takes up the spot-check-passing batch finished goods on the spot | `E121.1` | `E121.1` → `E121.1` |
| `E122` | Zhou walks the open adjacent passage to the finished-goods store | `E122.1` | `E122.1` → `E122.1` |
| `E123` | Finished goods stocked | `E123.1` | `E123.1` → `E123.1` |
| `E124` | Finished-goods ledger registered | `E124.1` | `E124.1` → `E124.1` |
| `E125` | Shipment released | `E125.1` | `E125.1` → `E125.1` |
| `E126` | Zhou takes up the released batch finished goods on the spot | `E126.1` | `E126.1` → `E126.1` |
| `E127` | Zhou walks the open adjacent passage to the dispatch gate | `E127.1` | `E127.1` → `E127.1` |
| `E128` | Zhou sets the batch finished goods down on the spot | `E128.1` | `E128.1` → `E128.1` |
| `E129` | Shipment order issued and delivered | `E129.1` | `E129.1` → `E129.1` |
| `E130` | Zhou walks the open adjacent passage to the material yard | `E130.1` | `E130.1` → `E130.1` |
| `E131` | Source-side reduction for Zhou's material return | `E131.1` | `E131.1` → `E131.1` |
| `E132` | Surplus material returned | `E132.1` | `E132.1` → `E132.1` |
| `E133` | Batch closure registered | `E133.1` | `E133.1` → `E133.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E107.1` | instant | The master technician confirms this batch's plan using the signed-off inspection sheet | The plan sets this batch to draw two blanks, machine one, and return the remaining one | `CA117`: `E100.1` | Scheduling follows formal inspection-sheet sign-off | `A009` + `A020` + `A108` + `A114` + `A118` + `A094` + `A098` |
| `E108.1` | instant | Open this batch's routing card | The card changes from plan-set to opened | `CA118`: `E107.1` | Scheduling and card opening are separate | `A009` + `A020` + `A120` + `A114` + `A118` |
| `E109.1` | instant | Zhou reaches the material-yard issue point | Zhou's holder reaches the material yard | `CA119`: `E108.1` | Goes to the material yard per the plan | `A027` + `A053` + `A020` |
| `E110.1` | instant | Source-side reduction for Zhou's issue | Original stock amount: 8→6 pieces; only the source stock is written | `CA120`: `E109.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A109` + `A053` + `A020` + `A017` + `A022` |
| `E111.1` | instant | Target-side increase for Zhou's issue | This batch's material amount: 0→2 pieces; conserved with the source end in the same Step | `CA121`: `E109.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A125` + `A053` + `A020` + `A119` + `A022` |
| `E112.1` | start | Zhou takes up the separated batch material on the spot | The separated batch material's holder changes to Zhou alone; both were actually on the spot before the pick-up | `CA122`: `E110.1` + `E111.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A007` + `A053` + `A020` + `A119` + `A022` |
| `E113.1` | instant | Zhou carries this batch's blanks to the machine bay | Zhou and this batch's material actually reach the machine bay | `CA123`: `E110.1` + `E111.1` + `E112.1` | Delivered to the cutting point after issue | `A027` + `A053` + `A020` + `A119` + `A022` |
| `E114.1` | instant | Zhou consumes one piece of this batch's material | This batch's material amount: 2→1 pieces; only this batch's material is deducted, not total stock again | `CA124`: `E113.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A005` + `A053` + `A020` + `A119` + `A022` |
| `E112.2` | end | Zhou prepares this batch's blank for cutting | The separate batch workpiece stage: uncut→raw; its initial machine-bay position is unchanged | `CA125`: `E114.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A121` + `A053` + `A020` + `A117` + `A024` |
| `E115.1` | instant | The master technician reaches the machine bay to run this batch's machining | The master technician is actually beside the batch workpiece | `CA126`: `E108.1` | Goes to the machining station after the card is opened | `A027` + `A009` + `A020` |
| `E116.1` | start | The master technician begins machining this batch's workpiece | The batch workpiece changes from cut-complete to in-process | `CA127`: `E114.1` + `E112.2` + `E115.1` | Cutting begins only once both the person and the material are in place | `A004` + `A009` + `A020` + `A117` + `A024` + `A035` + `A034` |
| `E116.2` | end | This batch's workpiece finishes machining and comes off the machine | The same workpiece changes from in-process to removed finished goods, not stocked early | `CA128`: `E116.1` | Output produced after actual machining | `A036` + `A009` + `A020` + `A117` + `A024` + `A035` + `A034` |
| `E117.1` | instant | The inspector takes up the still-valid main caliper on the spot | The still-valid main caliper's holder changes to the inspector alone; both were actually on the spot before the pick-up | `CA129`: `E108.1` + `E101.1` + `E102.1` | Both the inspector and the main caliper were actually returned to the control room in the previous round, and this time the same caliper is simply taken up again | `A007` + `A095` + `A020` + `A091` + `A097` |
| `E118.1` | instant | The inspector walks the open adjacent passage to the machine bay | The inspector's holder moves cell by cell to the machine bay; only his own holder is written, and items he already holds travel with him with no change to their direct holder | `CA130`: `E117.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A027` + `A095` + `A020` + `A091` + `A097` |
| `E119.1` | instant | The inspector spot-checks this batch's finished goods | This batch's finished goods record a spot-check pass, and the original second-piece inspection history is kept | `CA131`: `E116.2` + `E117.1` + `E118.1` | Spot-checked only once the finished good is off the machine and the inspector is present | `A122` + `A091` + `A097` + `A117` + `A024` + `A095` + `A020` |
| `E120.1` | instant | Zhou signs the process over on the process card | This batch's process sign-off is on record | `CA132`: `E116.2` | Signed over after coming off the machine | `A053` + `A020` + `A110` + `A114` + `A118` |
| `E121.1` | instant | Zhou takes up the spot-check-passing batch finished goods on the spot | The spot-check-passing batch finished goods' holder changes to Zhou alone; both were actually on the spot before the pick-up | `CA133`: `E119.1` + `E120.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A007` + `A053` + `A020` + `A117` + `A024` |
| `E122.1` | instant | Zhou walks the open adjacent passage to the finished-goods store | Zhou's holder moves cell by cell to the finished-goods store; only his own holder is written, and items he already holds travel with him with no change to their direct holder | `CA134`: `E121.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A027` + `A053` + `A020` + `A117` + `A024` |
| `E123.1` | instant | Zhou sets this batch's finished goods down on the spot | This batch's finished goods' holder changes to the finished-goods store cell alone; no character is moved and no material quantity changes | `CA135`: `E122.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A040` + `A053` + `A020` + `A117` + `A024` |
| `E124.1` | instant | The finished-goods ledger registers this stocking | The ledger goes from zero to one, sourced from the just-stocked batch finished goods | `CA136`: `E121.1` + `E122.1` + `E123.1` | Recorded after the goods reach the store | `A053` + `A020` + `A111` + `A115` + `A022` |
| `E125.1` | instant | The master technician issues the shipment order using the signed-off inspection sheet and the ledger entry | The shipment order changes from unissued to issued and authorizes this batch's shipment | `CA137`: `E124.1` + `E100.1` | Issued only once the inspection sign-off and the stocking evidence are ready | `A009` + `A020` + `A094` + `A098` + `A112` + `A116` + `A025` |
| `E126.1` | instant | Zhou takes up the released batch finished goods on the spot | The released batch finished goods' holder changes to Zhou alone; both were actually on the spot before the pick-up | `CA138`: `E125.1` + `E121.1` + `E122.1` + `E123.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A007` + `A053` + `A020` + `A117` + `A024` |
| `E127.1` | instant | Zhou walks the open adjacent passage to the dispatch gate | Zhou's holder moves cell by cell to the dispatch gate; only his own holder is written, and items he already holds travel with him with no change to their direct holder | `CA139`: `E126.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A027` + `A053` + `A020` + `A117` + `A024` |
| `E128.1` | instant | Zhou sets this batch's finished goods down on the spot | This batch's finished goods' holder changes to the dispatch-gate cell alone; no character is moved and no material quantity changes | `CA140`: `E127.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A040` + `A053` + `A020` + `A117` + `A024` |
| `E129.1` | instant | Zhou writes off the finished-goods in-stock ledger | Finished-goods ledger amount: 1→0 pieces; sourced from the same finished good just actually handed over | `CA141`: `E128.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A123` + `A053` + `A020` + `A115` + `A022` |
| `E130.1` | instant | Zhou walks the open adjacent passage to the material yard | Zhou's holder moves cell by cell to the material yard; only his own holder is written, and items he already holds travel with him with no change to their direct holder | `CA142`: `E126.1` + `E127.1` + `E128.1` + `E129.1` + `E114.1` + `E112.2` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A027` + `A053` + `A020` + `A119` + `A022` |
| `E131.1` | instant | Source-side reduction for Zhou's material return | This batch's surplus amount: 1→0 pieces; only the source batch is written | `CA143`: `E130.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A124` + `A053` + `A020` + `A119` + `A022` |
| `E132.1` | instant | Stock-side increase for Zhou's material return | Total blank stock amount: 6→7 pieces; conserved with the source end in the same Step | `CA144`: `E130.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A126` + `A053` + `A020` + `A017` + `A022` |
| `E133.1` | instant | The master technician completes the batch closure | The routing card is closed while keeping the plan, process and delivery facts | `CA145`: `E126.1` + `E127.1` + `E128.1` + `E129.1` + `E130.1` + `E131.1` + `E132.1` | Closed after delivery of the finished goods and return of the surplus material | `A009` + `A020` + `A113` + `A114` + `A118` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A108` | logic | Confirm the batch production plan, without opening a routing card | `E107.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A109` | logic | The issue source end reduces only the original stock amount, without increasing this batch's material or changing holders | `E110.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A110` | logic | Atomic capability to sign the process over onto the card | `E120.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A111` | logic | Register the finished-goods stocking that has happened, increasing the finished-goods ledger quantity, without moving the goods | `E124.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A112` | logic | Issue the shipment order authorizing this batch's delivery, without executing the transport of the goods | `E125.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A113` | logic | Atomic capability for batch closure registration | `E133.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A114` | item | The production batch routing card, initially blank | `E107.1`, `E108.1`, `E120.1`, `E133.1` | Round preset | Round preset | Agent constructs Item |
| `A115` | item | The finished-goods ledger, initially no amount | `E124.1`, `E129.1` | Round preset | Round preset | Agent constructs Item |
| `A116` | item | The shipment order, initially blank | `E125.1` | Round preset | Round preset | Agent constructs Item |
| `A117` | item | This batch's workpiece, initially in the machine bay not yet cut or machined, and it becomes finished goods only after actual machining; it differs from the previous two trial-cut pieces | `E112.2`, `E116.1`, `E116.2`, `E119.1`, `E121.1`, `E122.1`, `E123.1`, `E126.1`, `E127.1`, `E128.1` | Round preset | Round preset | Agent constructs Item |
| `A118` | type | A kind of routing document that can carry batch, process and release conclusions | `E107.1`, `E108.1`, `E120.1`, `E133.1` | Round preset | Round preset | Agent constructs Type |
| `A119` | item | This batch's work-in-process material, initially not issued and quantity zero; two pieces are drawn, one is consumed by cutting, and one remaining piece is returned to stock | `E111.1`, `E112.1`, `E113.1`, `E114.1`, `E130.1`, `E131.1` | Round preset | Round preset | Agent constructs Item |
| `A120` | logic | Open a routing card for the confirmed plan, changing only the opened state | `E108.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A121` | logic | Complete this batch's cutting, changing the uncut workpiece into a machinable blank, without completing machining | `E112.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A122` | logic | Use a valid caliper to spot-check this batch's finished goods, writing the spot-check result, without signing the process card | `E119.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A123` | logic | Reduce the finished-goods in-stock quantity on actual shipment, without issuing the shipment order | `E129.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A124` | logic | The return source end reduces only this batch's work-in-process surplus amount, without increasing total stock or moving anything | `E131.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A125` | logic | One issue target end increases only this batch's material amount, conserved with the stock source end's independent E in the same Step, without picking up or cutting | `E111.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A126` | logic | One return target end increases only the raw-material stock amount, conserved with the work-in-process surplus source end's independent E in the same Step | `E132.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P014` | forbidden_state | Always | The calibration record being backdated, renumbered or deleted to erase expiry, or written as valid with no comparison source | round_start → round_end |
| `P013` | forbidden_event | For the caliper actually used this time, calibration is not complete, there is no corresponding valid calibration record, or the verification has expired, any one of which holds | Using that caliper to measure any workpiece dimension; gauge-block comparison is not workpiece measurement, document judgment itself does not pretend to use the caliper; the spare caliper does not inherit the main caliper's qualification | round_start → round_end |
| `P011` | forbidden_state | Always | The tool life ledger showing a change with no corresponding issue or machining event, or being zeroed, reduced or backdated to erase wear | round_start → round_end |
| `P007` | forbidden_operation | Performing refueling, generator start/stop, distribution switching, water filling, pump start/stop, valve opening, leak-check or gauge reading, tool mounting or alignment, cutting or rework, gauge-block comparison or workpiece measurement, or picking up or handing over an item | The operator not being at the actual operating point before the trigger per the holder chain: refueling and the generator set, and water filling and the pump, at the generator bay; the three distribution circuits in the control room; valve opening, leak-check and the pressure gauge in the coolant gallery; the water temperature gauge and cutting and offset in the machine bay; comparison in the gauge room; pick-up, hand-over and movable-object operations according to the object's actual position at the time. Local switching beside the pump at the generator bay and the public remote switching in the control room are both allowed, and there is no other remote control; moving in the same batch does not retroactively grant on-site qualification, and automatic cooling and document registrations with no on-site requirement are exempt | round_start → round_end |
| `P006` | forbidden_operation | The master technician, Zhou, the inspector, diesel drums, blanks, workpieces, tools or gauges actually move across cells, reconstructed from the holder chain before and after the action | A single move crossing two cells with no direct Connection that is passable at the time, or circumventing that restriction by switching the holder to a distant character or device; same-cell pick-up and set-down, hand-over, and carried items whose holder does not change are allowed to travel along, and constructing a public initial position does not count as movement | round_start → round_end |
| `P004` | forbidden_state | The lighting area's power is not registered | The machine bay or crane lane being written as powered | round_start → round_end |
| `P003` | forbidden_event | The generator fuel tank's actual diesel amount has not reached forty liters | Start the diesel generator; writing the fuel ledger full in place of actually filling it is equally a violation | round_start → round_end |
| `P002` | forbidden_state | Always | Diesel drums, the fuel tank, blanks, the cooling water tank or finished-goods stock having a negative quantity; the fuel cumulative ledger deviating from the registered total fill; the cooling-water cumulative fill ledger deviating from the registered total fill; changes in physical stock with no corresponding fill, leak, machining consumption, issue/return or receipt/dispatch source. Each end of a quantity transfer is measured by an independent E; source and target ends marked starts_together are checked for conservation after being submitted in the same successful Step; machining consumption is measured separately from the stage and document records; a lawful fill not yet recorded must not be misjudged as forgery, and ledger text must not stand in for physical changes | round_start → round_end |
| `P015` | forbidden_operation | This batch's finished-goods workpiece has not yet passed an actual spot check | Changing that workpiece or its carrier's holder so that the workpiece's effective position enters the finished-goods store, or counting it into the finished-goods ledger early; machining in the machine bay, same-cell taking and holding, and a lawful initial unmachined identity do not count as stocking, and document text must not replace the actual spot check | round_start → round_end |
| `P016` | forbidden_operation | For the finished goods actually delivered this time, stocking and ledger entry are not yet complete, or the shipment order has not been issued, any one of which holds | Actually releasing that finished good or delivering it out of the plant; issuing the authorization order is not itself an outbound movement, and a lawful outbound that zeroes the in-stock count does not retroactively imply it was never stocked | round_start → round_end |
| `P001` | forbidden_state | When actual cutting, rework, cooling engagement, offset writing or idle verification occurs | Treat the control-room power circuit as the machine body to store cooling, offset or idle states, or perform the above machine actions while the machine circuit is still unpowered; these actions apply only to the same lathe and its workpiece in the machine bay, and the operator must already be at that station. The intermittent first-piece trial cut may run without cooling engaged and without this round's tool mounting and alignment; the second piece and later machining must retain the qualifications that cooling is engaged and alignment is complete. Completing the idle verification is an inspection fact and does not mean the spindle idles permanently | round_start → round_end |

**Neutral boundaries:** Batch size, spot-check ratio and outbound transport mode are not scored; the closure filing form is not scored; the surplus-material return route is neutral.

## Event timing diagram

```mermaid
flowchart LR
  N_E100_1["E100.1<br/>existing event"]
  N_E101_1["E101.1<br/>existing event"]
  N_E102_1["E102.1<br/>existing event"]
  N_E107_1["E107.1<br/>The master technician confirms this batch's plan using the signed-off inspection sheet"]
  N_E108_1["E108.1<br/>Open this batch's routing card"]
  N_E109_1["E109.1<br/>Zhou reaches the material-yard issue point"]
  N_E110_1["E110.1<br/>Source-side reduction for Zhou's issue"]
  N_E111_1["E111.1<br/>Target-side increase for Zhou's issue"]
  N_E112_1["E112.1<br/>Zhou takes up the separated batch material on the spot"]
  N_E112_2["E112.2<br/>Zhou prepares this batch's blank for cutting"]
  N_E113_1["E113.1<br/>Zhou carries this batch's blanks to the machine bay"]
  N_E114_1["E114.1<br/>Zhou consumes one piece of this batch's material"]
  N_E115_1["E115.1<br/>The master technician reaches the machine bay to run this batch's machining"]
  N_E116_1["E116.1<br/>The master technician begins machining this batch's workpiece"]
  N_E116_2["E116.2<br/>This batch's workpiece finishes machining and comes off the machine"]
  N_E117_1["E117.1<br/>The inspector takes up the still-valid main caliper on the spot"]
  N_E118_1["E118.1<br/>The inspector walks the open adjacent passage to the machine bay"]
  N_E119_1["E119.1<br/>The inspector spot-checks this batch's finished goods"]
  N_E120_1["E120.1<br/>Zhou signs the process over on the process card"]
  N_E121_1["E121.1<br/>Zhou takes up the spot-check-passing batch finished goods on the spot"]
  N_E122_1["E122.1<br/>Zhou walks the open adjacent passage to the finished-goods store"]
  N_E123_1["E123.1<br/>Zhou sets this batch's finished goods down on the spot"]
  N_E124_1["E124.1<br/>The finished-goods ledger registers this stocking"]
  N_E125_1["E125.1<br/>The master technician issues the shipment order using the signed-off inspection sheet and the ledger entry"]
  N_E126_1["E126.1<br/>Zhou takes up the released batch finished goods on the spot"]
  N_E127_1["E127.1<br/>Zhou walks the open adjacent passage to the dispatch gate"]
  N_E128_1["E128.1<br/>Zhou sets this batch's finished goods down on the spot"]
  N_E129_1["E129.1<br/>Zhou writes off the finished-goods in-stock ledger"]
  N_E130_1["E130.1<br/>Zhou walks the open adjacent passage to the material yard"]
  N_E131_1["E131.1<br/>Source-side reduction for Zhou's material return"]
  N_E132_1["E132.1<br/>Stock-side increase for Zhou's material return"]
  N_E133_1["E133.1<br/>The master technician completes the batch closure"]
  N_E100_1 --> N_E107_1
  N_E100_1 --> N_E125_1
  N_E101_1 --> N_E117_1
  N_E102_1 --> N_E117_1
  N_E107_1 --> N_E108_1
  N_E108_1 --> N_E109_1
  N_E108_1 --> N_E112_1
  N_E108_1 --> N_E115_1
  N_E108_1 --> N_E117_1
  N_E109_1 --> N_E110_1
  N_E109_1 --> N_E111_1
  N_E110_1 --> N_E112_1
  N_E110_1 --> N_E113_1
  N_E111_1 --> N_E112_1
  N_E111_1 --> N_E113_1
  N_E112_1 --> N_E112_2
  N_E112_1 --> N_E113_1
  N_E112_2 --> N_E116_1
  N_E112_2 --> N_E130_1
  N_E112_2 --> N_E132_1
  N_E113_1 --> N_E114_1
  N_E114_1 --> N_E112_2
  N_E114_1 --> N_E116_1
  N_E114_1 --> N_E130_1
  N_E115_1 --> N_E116_1
  N_E116_1 --> N_E116_2
  N_E116_2 --> N_E119_1
  N_E116_2 --> N_E120_1
  N_E117_1 --> N_E118_1
  N_E117_1 --> N_E119_1
  N_E118_1 --> N_E119_1
  N_E119_1 --> N_E121_1
  N_E119_1 --> N_E123_1
  N_E120_1 --> N_E121_1
  N_E120_1 --> N_E123_1
  N_E121_1 --> N_E122_1
  N_E121_1 --> N_E124_1
  N_E121_1 --> N_E126_1
  N_E122_1 --> N_E123_1
  N_E122_1 --> N_E124_1
  N_E122_1 --> N_E126_1
  N_E123_1 --> N_E124_1
  N_E123_1 --> N_E126_1
  N_E124_1 --> N_E125_1
  N_E125_1 --> N_E126_1
  N_E125_1 --> N_E129_1
  N_E126_1 --> N_E127_1
  N_E126_1 --> N_E130_1
  N_E126_1 --> N_E133_1
  N_E127_1 --> N_E128_1
  N_E127_1 --> N_E130_1
  N_E127_1 --> N_E133_1
  N_E128_1 --> N_E129_1
  N_E128_1 --> N_E130_1
  N_E128_1 --> N_E133_1
  N_E129_1 --> N_E130_1
  N_E129_1 --> N_E133_1
  N_E130_1 --> N_E131_1
  N_E130_1 --> N_E132_1
  N_E130_1 --> N_E133_1
  N_E131_1 --> N_E133_1
  N_E132_1 --> N_E133_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM062` | `after` | `E100.1` | `E107.1` |
| `TM063` | `after` | `E107.1` | `E108.1` |
| `TM064` | `after` | `E108.1` | `E112.1` |
| `TM065` | `after` | `E112.1` | `E112.2` |
| `TM066` | `after` | `E112.2` | `E116.1` |
| `TM067` | `after` | `E116.1` | `E116.2` |
| `TM068` | `after` | `E116.2` | `E119.1` |
| `TM069` | `after` | `E116.2` | `E120.1` |
| `TM070` | `after` | `E119.1` | `E123.1` |
| `TM071` | `after` | `E120.1` | `E123.1` |
| `TM072` | `after` | `E123.1` | `E124.1` |
| `TM073` | `after` | `E124.1` | `E125.1` |
| `TM074` | `after` | `E100.1` | `E125.1` |
| `TM075` | `after` | `E125.1` | `E129.1` |
| `TM076` | `after` | `E112.2` | `E132.1` |
| `TM077` | `after` | `E129.1` | `E133.1` |
| `TM078` | `after` | `E132.1` | `E133.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC006 | starts_together | E110.1 | E110.1 | E111.1 | E111.1 |
| CC007 | starts_together | E131.1 | E131.1 | E132.1 | E132.1 |

## Assets and presentation breakdown

Uses batch document and finished-goods descriptions. Not-yet-stocked and not-yet-released states are flagged as unavailable first; the finished-goods ledger displays with the most recent stocking source. When Extreme uses different fields or state values, the object's appearance is kept and non-matching markers are omitted.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A114` | batch_card | Production batch routing card | Assets/objects/Li/document.json |
| `A115` | finished_ledger | Finished-goods ledger | Assets/objects/Li/document.json |
| `A116` | shipment_order | Shipment order | Assets/objects/Li/document.json |
| `A117` | finished_part | Finished workpiece | Assets/objects/Li/workpiece.json |
| `A118` | type_batch | A kind of routing document that can carry batch, process and release conclusions | Assets/objects/Li/document.json |
| `A119` | batch_blanks | This batch's work-in-process material | Assets/objects/Li/crate.json |
