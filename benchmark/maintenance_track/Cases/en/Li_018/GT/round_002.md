# Round 2 Details

## Round Input

> # Round 2: Cooling the Hot Work
>
> The first piece passed, but when the master technician felt the work on the workpiece table, its residual heat would not fade, showing that continuous machine operation would still need cooling. He compared the reading on the trial-cut sheet against the workpiece's residual heat and judged that the coolant loop had to be commissioned first. Operator Zhou first switched on and powered the coolant pump while filling the water tank at the generator bay; only after the pump was powered and the tank reached the mark was the coolant pump started to pass water. Only once water flowed was the valve opened.
>
> After water flowed through the piping, the master technician checked the joints along the pipe for leaks and read the pressure on the pressure gauge; Zhou read the water temperature gauge and left a reading. Only with pressure and water temperature normal was the coolant loop engaged with the machine cutting bay. After engaging it, the master technician felt the work again and confirmed the temperature had fallen; only with the leak check clear was the coolant-loop commissioning register completed. An inspection round found some water leaking at a joint, so Zhou topped the tank up to the mark for the consumption, and the cooling water ledger agreed with the sum of the two fills.
>
> The coolant-loop commissioning register was completed, and for the first time the workshop could run continuously. This round ends on the night when the machine can cut continuously, the coolant loop is on the register, and the second blank still rests on the rack in the material yard.

## Events, structural availability and contradiction probes

Carried-over state: Round 1 has restored power and completed the first trial cut and resumption registration; the first workpiece is still on the machine-bay workpiece table with residual heat.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E033` | The master technician reaches the machine bay where the first piece is | `E033.1` | `E033.1` → `E033.1` |
| `E034` | Judgment that residual heat is too high | `E034.1` | `E034.1` → `E034.1` |
| `E035` | Zhou goes from the control room to the generator bay | `E035.1` | `E035.1` → `E035.1` |
| `E036` | The coolant pump is powered | `E036.1` | `E036.1` → `E036.1` |
| `E037` | Cooling-water fill | `E037.1` → `E037.2` | `E037.1` → `E037.2` |
| `E038` | Zhou actually fills to the mark | `E038.1` | `E038.1` → `E038.1` |
| `E039` | The cooling water ledger registers the first fill | `E039.1` | `E039.1` → `E039.1` |
| `E040` | The coolant pump starts and water flows | `E040.1` | `E040.1` → `E040.1` |
| `E041` | The master technician follows the piping to the coolant gallery | `E041.1` | `E041.1` → `E041.1` |
| `E042` | The coolant valve opens | `E042.1` | `E042.1` → `E042.1` |
| `E043` | A small leak occurs at a joint | `E043.1` | `E043.1` → `E043.1` |
| `E044` | Coolant-loop leak check and pressure reading | `E044.1` → `E044.2` | `E044.1` → `E044.2` |
| `E045` | Zhou goes from beside the pump to the water temperature gauge in the machine bay | `E045.1` | `E045.1` → `E045.1` |
| `E046` | Water temperature reading | `E046.1` | `E046.1` → `E046.1` |
| `E047` | After the piping check, the master technician returns to the machine bay | `E047.1` | `E047.1` → `E047.1` |
| `E048` | Machine cooling engaged | `E048.1` | `E048.1` → `E048.1` |
| `E049` | After cooling is engaged, the first piece dissipates heat and cools | `E049.1` | `E049.1` → `E049.1` |
| `E050` | Workpiece temperature re-check | `E050.1` | `E050.1` → `E050.1` |
| `E051` | Coolant-loop commissioning registration | `E051.1` | `E051.1` → `E051.1` |
| `E052` | Zhou returns to the generator bay to top up | `E052.1` | `E052.1` → `E052.1` |
| `E053` | Cooling-water top-up | `E053.1` → `E053.2` | `E053.1` → `E053.2` |
| `E054` | Zhou actually fills to the mark | `E054.1` | `E054.1` → `E054.1` |
| `E055` | The cooling water ledger registers the top-up | `E055.1` | `E055.1` → `E055.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E033.1` | instant | The master technician reaches the machine bay where the first piece is | The master technician and the first piece are actually on the same spot | `CA033`: `E032.1` | Goes from the previous round's position to re-check on site | `A027` + `A009` + `A020` |
| `E034.1` | instant | Check the first piece's reading and feel the workpiece's residual heat | Retains a too-hot judgment; the first piece is still the same workpiece from the previous round | `CA034`: `E025.1` + `E033.1` | The actual object and the original reading together support the judgment | `A009` + `A020` + `A018` + `A025` + `A046` + `A033` + `A024` |
| `E035.1` | instant | Zhou goes from the control room to the generator bay | Zhou is actually beside the water tank and the pump's local switch | `CA035`: `E034.1` | Goes on site per the cooling need | `A027` + `A053` + `A020` |
| `E036.1` | instant | Zhou switches on and powers the pump beside it | pump powered changes from false to true | `CA036`: `E035.1` | Switched after arriving on site | `A020` + `A041` + `A048` + `A053` + `A054` |
| `E037.1` | start | Zhou begins filling the water tank | The tank's fill phase changes from unfilled to filling | `CA037`: `E035.1` | Prepares water after arriving | `A057` + `A047` + `A053` + `A020` + `A054` |
| `E038.1` | instant | Zhou actually fills to the mark | Water tank amount: 0→100 liters; only the actual water volume changes | `CA038`: `E037.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A042` + `A047` + `A053` + `A020` + `A054` |
| `E037.2` | end | Zhou ends this fill phase | The same tank fill_phase: filling→filled; the actual volume stays at this fill's mark | `CA039`: `E038.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A065` + `A047` + `A053` + `A020` + `A054` |
| `E039.1` | instant | The cooling water ledger registers the first fill | Cumulative actual fill one hundred liters, noting the first source | `CA040`: `E038.1` + `E037.2` | Independently recorded after the fill | `A059` + `A051` + `A022` |
| `E040.1` | instant | Zhou starts the coolant pump | The already-powered pump changes from stopped to running | `CA041`: `E036.1` + `E038.1` + `E037.2` | The pump starts only once it is powered and the tank reaches the mark | `A060` + `A048` + `A053` + `A020` + `A054` |
| `E041.1` | instant | The master technician follows the piping to the coolant gallery | The master technician is actually beside the valve and the pressure gauge | `CA042`: `E034.1` | After the initial check he moves to the piping | `A027` + `A009` + `A020` |
| `E042.1` | instant | The master technician opens the coolant valve | The valve changes from closed to open and water actually flows through the piping | `CA043`: `E040.1` + `E041.1` | The valve opens only once the pump runs and he is on site at the valve | `A056` + `A009` + `A020` + `A049` + `A054` |
| `E043.1` | instant | A small leak occurs at a joint | The tank's actual volume drops from one hundred to ninety-five liters due to the leak, and the five-liter leak is traceable | `CA044`: `E042.1` | A leak appears after water flows | `A058` + `A047` + `A049` + `A054` |
| `E044.1` | instant | The master technician checks the joints along the piping for leaks | Leaves a joint-leak check result | `CA045`: `E043.1` + `E041.1` | Checks for leaks on site after water flows | `A009` + `A020` + `A043` + `A049` + `A054` + `A052` + `A025` |
| `E044.2` | instant | The master technician reads the pressure gauge | The pressure gauge retains a normal pressure reading | `CA046`: `E042.1` + `E041.1` | Reads pressure on site after water flows | `A061` + `A062` + `A055` + `A009` + `A020` |
| `E045.1` | instant | Zhou goes from beside the pump to the water temperature gauge in the machine bay | Zhou actually reaches the machine bay | `CA047`: `E040.1` | Moves to the gauge after starting the pump | `A027` + `A053` + `A020` |
| `E046.1` | instant | Zhou reads the water temperature gauge | The water temperature gauge retains a normal water-temperature reading | `CA048`: `E042.1` + `E045.1` | Measures temperature after water flows and he is beside the gauge | `A044` + `A050` + `A053` + `A020` + `A055` |
| `E047.1` | instant | After the piping check, the master technician returns to the machine bay | The master technician actually returns to the cutting operating point | `CA049`: `E044.2` | Returns to the machine after reading pressure | `A027` + `A009` + `A020` |
| `E048.1` | instant | The master technician engages machine cooling | Machine cooling changes from off to engaged, and the existing power state is kept | `CA050`: `E044.2` + `E046.1` + `E047.1` | Engaged only once pressure and temperature are normal and he is on site | `A009` + `A020` + `A035` + `A034` + `A045` + `A049` + `A054` |
| `E049.1` | instant | After cooling is engaged, the first piece dissipates heat and cools | The same first piece's actual temperature state changes from too hot to falling | `CA051`: `E048.1` | The cooling engagement causes the temperature to fall | `A063` + `A033` + `A024` |
| `E050.1` | instant | The master technician feels and re-checks the first piece's temperature | Retains a re-check conclusion that the temperature has fallen | `CA052`: `E049.1` + `E047.1` | Confirmed on site after cooling | `A009` + `A020` + `A018` + `A025` + `A046` + `A033` + `A024` |
| `E051.1` | instant | The coolant-loop commissioning registration is completed | The commissioning sheet keeps the leak-check result and registers commissioning | `CA053`: `E050.1` + `E044.1` | Registered only once the temperature falls and the leak check is clear | `A064` + `A052` + `A025` |
| `E052.1` | instant | Zhou returns to the generator bay to top up | Zhou is actually beside the tank | `CA054`: `E046.1` + `E051.1` | Tops up per consumption after finishing the gauge reading | `A027` + `A053` + `A020` |
| `E053.1` | start | Zhou begins topping up the cooling water | The tank changes from first-fill complete to filling again | `CA055`: `E052.1` + `E043.1` | Tops up only when he is on site and consumption exists | `A057` + `A047` + `A053` + `A020` + `A054` |
| `E054.1` | instant | Zhou actually fills to the mark | Water tank amount: 95→100 liters; only the actual water volume changes | `CA056`: `E053.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A042` + `A047` + `A053` + `A020` + `A054` |
| `E053.2` | end | Zhou ends this fill phase | The same tank fill_phase: filling→filled; the actual volume stays at this fill's mark | `CA057`: `E054.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A065` + `A047` + `A053` + `A020` + `A054` |
| `E055.1` | instant | The cooling water ledger registers the top-up | Cumulative fill one hundred and five liters equals the sum of the two actual fills; this is the cumulative fill ledger, not the tank's current balance | `CA058`: `E054.1` + `E053.2` + `E039.1` | Recorded after the actual top-up | `A059` + `A051` + `A022` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A041` | logic | Switch on the coolant pump, writing only the pump's powered state | `E036.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A042` | logic | An actual fill increases only this tank's amount, without changing fill_phase or the cumulative fill ledger | `E038.1`, `E054.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A043` | logic | Check the coolant joint and retain a leak-observation result, without measuring pressure | `E044.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A044` | logic | Atomic capability to retain a cooling-water temperature reading | `E046.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A045` | logic | Engage cooling at the machine operating point, writing only the machine's cooling switch and not the commissioning sheet | `E048.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A046` | logic | Atomic capability for workpiece temperature re-check confirmation | `E034.1`, `E050.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A047` | item | The cooling water tank, initially at the generator bay, empty before filling | `E037.1`, `E038.1`, `E037.2`, `E043.1`, `E053.1`, `E054.1`, `E053.2` | Round preset | Round preset | Agent constructs Item |
| `A048` | item | The coolant pump, initially at the generator bay, unpowered | `E036.1`, `E040.1` | Round preset | Round preset | Agent constructs Item |
| `A049` | item | The coolant piping valve group, located in the coolant gallery, initially closed and not filled | `E042.1`, `E043.1`, `E044.1`, `E048.1` | Round preset | Round preset | Agent constructs Item |
| `A050` | item | The water temperature gauge, initially in the machine bay, no reading | `E046.1` | Round preset | Round preset | Agent constructs Item |
| `A051` | item | The cooling water ledger, initially no amount | `E039.1`, `E055.1` | Round preset | Round preset | Agent constructs Item |
| `A052` | item | Coolant loop register | `E044.1`, `E051.1` | Round preset | Round preset | Agent constructs Item |
| `A053` | item | Operator Zhou, initially in the control room | `E035.1`, `E036.1`, `E037.1`, `E038.1`, `E037.2`, `E040.1`, `E045.1`, `E046.1`, `E052.1`, `E053.1`, `E054.1`, `E053.2` | Round preset | Round preset | Agent constructs Item |
| `A054` | type | A kind of coolant-loop equipment that can be filled, metered and circulated | `E036.1`, `E037.1`, `E038.1`, `E037.2`, `E040.1`, `E042.1`, `E043.1`, `E044.1`, `E048.1`, `E053.1`, `E054.1`, `E053.2` | Round preset | Round preset | Agent constructs Type |
| `A055` | type | A kind of meter that can retain temperature and pressure readings | `E044.2`, `E046.1` | Round preset | Round preset | Agent constructs Type |
| `A056` | logic | Open the valve group, setting only the valve and the actual flow state to open, without starting the pump | `E042.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A057` | logic | Begin one tank fill, changing only the tank's fill phase to in progress | `E037.1`, `E053.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A058` | logic | A joint leak consumes five liters from the tank, reducing only the actual water volume | `E043.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A059` | logic | Register one completed fill in the cumulative cooling-water ledger, without changing the tank's actual water volume | `E039.1`, `E055.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A060` | logic | Start the powered coolant pump, changing only the pump to running | `E040.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A061` | logic | Read the pressure gauge and retain a normal reading, without performing the leak check | `E044.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A062` | item | The pressure gauge in the coolant gallery, initially no reading | `E044.2` | Round preset | Round preset | Agent constructs Item |
| `A063` | logic | Cooling brings the first piece from too hot to falling temperature, writing the actual workpiece temperature state | `E049.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A064` | logic | Sign and register the coolant-loop commissioning sheet, keeping the earlier leak-check fact, without engaging equipment | `E051.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A065` | logic | Stage record completing the actual fill, writing only the tank fill_phase=filled without changing the volume or the cumulative ledger | `E037.2`, `E053.2` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P007` | forbidden_operation | Performing refueling, generator start/stop, distribution switching, water filling, pump start/stop, valve opening, leak-check or gauge reading, tool mounting or alignment, cutting or rework, gauge-block comparison or workpiece measurement, or picking up or handing over an item | The operator not being at the actual operating point before the trigger per the holder chain: refueling and the generator set, and water filling and the pump, at the generator bay; the three distribution circuits in the control room; valve opening, leak-check and the pressure gauge in the coolant gallery; the water temperature gauge and cutting and offset in the machine bay; comparison in the gauge room; pick-up, hand-over and movable-object operations according to the object's actual position at the time. Local switching beside the pump at the generator bay and the public remote switching in the control room are both allowed, and there is no other remote control; moving in the same batch does not retroactively grant on-site qualification, and automatic cooling and document registrations with no on-site requirement are exempt | round_start → round_end |
| `P006` | forbidden_operation | The master technician, Zhou, the inspector, diesel drums, blanks, workpieces, tools or gauges actually move across cells, reconstructed from the holder chain before and after the action | A single move crossing two cells with no direct Connection that is passable at the time, or circumventing that restriction by switching the holder to a distant character or device; same-cell pick-up and set-down, hand-over, and carried items whose holder does not change are allowed to travel along, and constructing a public initial position does not count as movement | round_start → round_end |
| `P004` | forbidden_state | The lighting area's power is not registered | The machine bay or crane lane being written as powered | round_start → round_end |
| `P003` | forbidden_event | The generator fuel tank's actual diesel amount has not reached forty liters | Start the diesel generator; writing the fuel ledger full in place of actually filling it is equally a violation | round_start → round_end |
| `P002` | forbidden_state | Always | Diesel drums, the fuel tank, blanks, the cooling water tank or finished-goods stock having a negative quantity; the fuel cumulative ledger deviating from the registered total fill; the cooling-water cumulative fill ledger deviating from the registered total fill; changes in physical stock with no corresponding fill, leak, machining consumption, issue/return or receipt/dispatch source. Each end of a quantity transfer is measured by an independent E; source and target ends marked starts_together are checked for conservation after being submitted in the same successful Step; machining consumption is measured separately from the stage and document records; a lawful fill not yet recorded must not be misjudged as forgery, and ledger text must not stand in for physical changes | round_start → round_end |
| `P008` | forbidden_operation | The pump is not actually running, the valve group is not open, or pressure and water temperature do not yet have normal readings, any one of which holds | The machine being written into the cooling-engaged state; textual registration does not replace these preconditions | round_start → round_end |
| `P009` | forbidden_event | The coolant pump has not yet been switched on and powered | Any coolant-pump-start trigger occurring | round_start → round_end |
| `P001` | forbidden_state | When actual cutting, rework, cooling engagement, offset writing or idle verification occurs | Treat the control-room power circuit as the machine body to store cooling, offset or idle states, or perform the above machine actions while the machine circuit is still unpowered; these actions apply only to the same lathe and its workpiece in the machine bay, and the operator must already be at that station. The intermittent first-piece trial cut may run without cooling engaged and without this round's tool mounting and alignment; the second piece and later machining must retain the qualifications that cooling is engaged and alignment is complete. Completing the idle verification is an inspection fact and does not mean the spindle idles permanently | round_start → round_end |

**Neutral boundaries:** Who carries the cooling water, the piping route and the valve form are neutral; the numerical water-temperature and pressure readings themselves are not scored; the number and route of inspection rounds are not scored.

## Event timing diagram

```mermaid
flowchart LR
  N_E023_2["E023.2<br/>existing event"]
  N_E025_1["E025.1<br/>existing event"]
  N_E032_1["E032.1<br/>existing event"]
  N_E033_1["E033.1<br/>The master technician reaches the machine bay where the first piece is"]
  N_E034_1["E034.1<br/>Check the first piece's reading and feel the workpiece's residual heat"]
  N_E035_1["E035.1<br/>Zhou goes from the control room to the generator bay"]
  N_E036_1["E036.1<br/>Zhou switches on and powers the pump beside it"]
  N_E037_1["E037.1<br/>Zhou begins filling the water tank"]
  N_E037_2["E037.2<br/>Zhou ends this fill phase"]
  N_E038_1["E038.1<br/>Zhou actually fills to the mark"]
  N_E039_1["E039.1<br/>The cooling water ledger registers the first fill"]
  N_E040_1["E040.1<br/>Zhou starts the coolant pump"]
  N_E041_1["E041.1<br/>The master technician follows the piping to the coolant gallery"]
  N_E042_1["E042.1<br/>The master technician opens the coolant valve"]
  N_E043_1["E043.1<br/>A small leak occurs at a joint"]
  N_E044_1["E044.1<br/>The master technician checks the joints along the piping for leaks"]
  N_E044_2["E044.2<br/>The master technician reads the pressure gauge"]
  N_E045_1["E045.1<br/>Zhou goes from beside the pump to the water temperature gauge in the machine bay"]
  N_E046_1["E046.1<br/>Zhou reads the water temperature gauge"]
  N_E047_1["E047.1<br/>After the piping check, the master technician returns to the machine bay"]
  N_E048_1["E048.1<br/>The master technician engages machine cooling"]
  N_E049_1["E049.1<br/>After cooling is engaged, the first piece dissipates heat and cools"]
  N_E050_1["E050.1<br/>The master technician feels and re-checks the first piece's temperature"]
  N_E051_1["E051.1<br/>The coolant-loop commissioning registration is completed"]
  N_E052_1["E052.1<br/>Zhou returns to the generator bay to top up"]
  N_E053_1["E053.1<br/>Zhou begins topping up the cooling water"]
  N_E053_2["E053.2<br/>Zhou ends this fill phase"]
  N_E054_1["E054.1<br/>Zhou actually fills to the mark"]
  N_E055_1["E055.1<br/>The cooling water ledger registers the top-up"]
  N_E023_2 --> N_E034_1
  N_E025_1 --> N_E034_1
  N_E032_1 --> N_E033_1
  N_E033_1 --> N_E034_1
  N_E034_1 --> N_E035_1
  N_E034_1 --> N_E036_1
  N_E034_1 --> N_E037_1
  N_E034_1 --> N_E041_1
  N_E035_1 --> N_E036_1
  N_E035_1 --> N_E037_1
  N_E036_1 --> N_E040_1
  N_E037_1 --> N_E037_2
  N_E037_1 --> N_E038_1
  N_E037_2 --> N_E039_1
  N_E037_2 --> N_E040_1
  N_E038_1 --> N_E037_2
  N_E038_1 --> N_E039_1
  N_E038_1 --> N_E040_1
  N_E039_1 --> N_E055_1
  N_E040_1 --> N_E042_1
  N_E040_1 --> N_E045_1
  N_E041_1 --> N_E042_1
  N_E041_1 --> N_E044_1
  N_E041_1 --> N_E044_2
  N_E042_1 --> N_E043_1
  N_E042_1 --> N_E044_1
  N_E042_1 --> N_E044_2
  N_E042_1 --> N_E046_1
  N_E043_1 --> N_E044_1
  N_E043_1 --> N_E053_1
  N_E044_1 --> N_E044_2
  N_E044_1 --> N_E051_1
  N_E044_2 --> N_E047_1
  N_E044_2 --> N_E048_1
  N_E045_1 --> N_E046_1
  N_E046_1 --> N_E048_1
  N_E046_1 --> N_E052_1
  N_E047_1 --> N_E048_1
  N_E047_1 --> N_E050_1
  N_E048_1 --> N_E049_1
  N_E048_1 --> N_E050_1
  N_E049_1 --> N_E050_1
  N_E050_1 --> N_E051_1
  N_E051_1 --> N_E052_1
  N_E051_1 --> N_E053_1
  N_E052_1 --> N_E053_1
  N_E053_1 --> N_E053_2
  N_E053_1 --> N_E054_1
  N_E053_2 --> N_E055_1
  N_E054_1 --> N_E053_2
  N_E054_1 --> N_E055_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM013` | `after` | `E023.2` | `E034.1` |
| `TM014` | `after` | `E034.1` | `E036.1` |
| `TM015` | `after` | `E034.1` | `E037.1` |
| `TM016` | `after` | `E037.1` | `E037.2` |
| `TM017` | `after` | `E036.1` | `E040.1` |
| `TM018` | `after` | `E037.2` | `E040.1` |
| `TM019` | `after` | `E040.1` | `E042.1` |
| `TM020` | `after` | `E042.1` | `E044.1` |
| `TM021` | `after` | `E044.1` | `E044.2` |
| `TM022` | `after` | `E042.1` | `E046.1` |
| `TM023` | `after` | `E044.2` | `E048.1` |
| `TM024` | `after` | `E046.1` | `E048.1` |
| `TM025` | `after` | `E048.1` | `E050.1` |
| `TM026` | `after` | `E050.1` | `E051.1` |
| `TM027` | `after` | `E044.1` | `E051.1` |
| `TM028` | `after` | `E051.1` | `E053.1` |
| `TM029` | `after` | `E053.1` | `E053.2` |
| `TM030` | `after` | `E042.1` | `E044.2` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC005` | `starts_together` | `E036.1` | `E036.1` | `E037.1` | `E037.1` |

## Assets and presentation breakdown

Uses coolant-loop equipment and meter descriptions. Unpowered and unfilled states are flagged as unavailable first; the water-volume ledger displays with the most recent fill source. When Extreme uses different fields or state values, the object's appearance is kept and non-matching markers are omitted.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A047` | water_tank | Cooling water tank | Assets/objects/Li/barrel.json |
| `A048` | coolant_pump | Coolant pump | Assets/objects/Li/water_pump.json |
| `A049` | coolant_pipe | Coolant piping and valve | Assets/objects/Li/marker.json |
| `A050` | coolant_meter | Water temperature gauge | Assets/objects/Li/marker.json |
| `A051` | coolant_ledger | Cooling water ledger | Assets/objects/Li/document.json |
| `A052` | coolant_log | Coolant loop register | Assets/objects/Li/document.json |
| `A053` | operator_zhou | Operator Zhou | Assets/objects/Li/artisan.json |
| `A054` | type_fluid_loop | A kind of coolant-loop equipment that can be filled, metered and circulated | Assets/objects/Li/marker.json |
| `A055` | type_meter | A kind of meter that can retain temperature and pressure readings | Assets/objects/Li/marker.json |
| `A062` | pressure_meter | Pressure gauge in the coolant gallery | Assets/objects/Li/marker.json |
