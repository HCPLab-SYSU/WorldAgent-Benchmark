# Li_018: Lighting the Workshop

This GT directory is the author-side authority for the case, used to establish and review the full story, the round-by-round Graph and event breakdown, and the Ground Truth evaluation contract. The story overview and all Inputs are collected in this file, the round-by-round evaluation contracts in `GT/round_NNN.md`, and the whole-case map in `GT/graph.md`. The actual `Input/round_NNN.md`, Initial and Round Data must be written by hand from this directory and the Detailed Design; the evaluation contracts are mechanically parsed from the fixed tables in `GT/round_NNN.md`, and no second structured GT is maintained. This directory must not be generated in reverse from a builder or executable case files. Chapter one and this round's Input must stay consistent.

- Case ID: `Li_018`
- Rounds: 5
- Difficulties: Easy, Hard, Extreme
- Graph root: `machine_shop_graph`; name: Machine shop map; description: Initial empty map for the workshop-lighting case; `asset_path`: `null`
- Initial Graph: all three difficulties contain only the above Graph root, with no preset first-level block, second-level cell or Connection
- The Item and Logic of all three Initials are empty; all difficulties share the round-by-round Graph. Easy presets each round's first-needed Type, Item and atomic Logic; Hard presets only Type and Item; Extreme constructs its own. A background object's initial state is listed in its A, and construction is not a story action.

## 1. All Inputs in round order

The following reads through in round order to check that characters, places, facts, foreshadowing and the ending are consistent.

### 1.1 Round 1

> # Round 1: Staged Power-Up
>
> The machine shop, idle for three years, is about to resume production. The master technician walked the whole floor by lantern and set the service order: prepare fuel first, then start the generator; when power is delivered, lighting comes first, and the machine and the crane are powered last. By the rules, no one may press the generator start button before the diesel fills the tank, and neither the machine bay nor the crane lane may be energized before the lighting comes on. The workshop's ledgers may change only for accounted reasons, no ledger may be written negative, and after filling, the fuel ledger must agree with the sum of the two drums poured.
>
> Two diesel drums sit on the loading dock, twenty liters each. The first is poured into the generator-bay fuel tank, and the fuel ledger records this entry; the second follows at once, and the tank reads full. Whatever the two drums pour, the fuel ledger must agree with their sum; the emptied drums are carried back to the loading dock and put back in place. The generator then starts and delivers power, and the control-room main distribution panel becomes live. The lighting circuit is switched first and the workshop lights up; the very next action is switching the machine bay, and the crane lane is switched at the same moment.
>
> After the lights come on, the master technician goes first to the material yard. Ten blanks were there, one of them already marked as this round's first trial-cut blank, still one of the ten. He draws it out, unused stock drops from ten to nine, then picks up this blank on the spot and carries it in person along the passage to the machine bay, and only then does the first trial cut begin; starting the cut does not deduct unused stock a second time. The workpiece comes off the machine and is sent for inspection, and the trial-cut sheet records the first piece's reading. The master technician re-inspects and confirms it using the reading on the trial-cut sheet, and the re-inspection passes and the first piece is marked conforming. The machine and the crane are both available, the workshop resumption registration is completed, and the resume order is issued. The first workpiece, just off the chuck and still warm from machining, is set on the workpiece table in the machine bay to cool.

### 1.2 Round 2

> # Round 2: Cooling the Hot Work
>
> The first piece passed, but when the master technician felt the work on the workpiece table, its residual heat would not fade, showing that continuous machine operation would still need cooling. He compared the reading on the trial-cut sheet against the workpiece's residual heat and judged that the coolant loop had to be commissioned first. Operator Zhou first switched on and powered the coolant pump while filling the water tank at the generator bay; only after the pump was powered and the tank reached the mark was the coolant pump started to pass water. Only once water flowed was the valve opened.
>
> After water flowed through the piping, the master technician checked the joints along the pipe for leaks and read the pressure on the pressure gauge; Zhou read the water temperature gauge and left a reading. Only with pressure and water temperature normal was the coolant loop engaged with the machine cutting bay. After engaging it, the master technician felt the work again and confirmed the temperature had fallen; only with the leak check clear was the coolant-loop commissioning register completed. An inspection round found some water leaking at a joint, so Zhou topped the tank up to the mark for the consumption, and the cooling water ledger agreed with the sum of the two fills.
>
> The coolant-loop commissioning register was completed, and for the first time the workshop could run continuously. This round ends on the night when the machine can cut continuously, the coolant loop is on the register, and the second blank still rests on the rack in the material yard.

### 1.3 Round 3

> # Round 3: Mounting the Tool
>
> Now that the coolant loop is commissioned, the machine can run continuously, but the tool must be mounted correctly before it runs. Zhou drew a tool from the rack at the loading dock and recorded the issue in the tool ledger, with the tool's life count starting from zero; the master technician brought the tool to the machine, clamped the tool mount and aligned it. The main tool is placed in the machine mounting position and clamped, and stays on the machine thereafter, not moving with the master technician. Once the mount is in place, mount the tool setter, read the tool-tip position, and write the tool offset parameter into the machine from that reading. With the parameter written, the spindle is first given an idle test run to confirm nothing is abnormal. The master technician then goes to the material yard and draws the second trial-cut blank from the nine blanks remaining, unused stock falling to eight; he picks up this blank on the spot and carries it back to the machine bay in person, and only then does the second trial cut formally begin; already-issued blanks must not be deducted from stock a second time.
>
> Before the cut begins, Zhou also takes a spare tool and sets it beside the machine. The second trial cut begins and comes off the machine; the master technician sets it on the workpiece table in the machine bay, and the trial-cut sheet updates its reading. The master technician records this piece's machining time in the tool life ledger, then re-inspects the tool-tip wear and confirms that a tool change is not yet needed; the spare tool is never mounted and is returned to the rack after machining ends. The tool ledger must show no change without an issue or machining cause, and must not be zeroed, reduced or backdated to wash away wear.
>
> With the tool mounted correctly, the offset written, and the life accounted, the machine meets the conditions for continuous machining for the first time. This round ends on the morning when the second trial-cut piece has come off the machine, the tool life ledger is on record, and the spare tool is back on the rack.

### 1.4 Round 4

> # Round 4: Measure Before You Judge
>
> After the second trial-cut piece comes off the machine, the ruler itself must be calibrated before any dimension can be called conforming. The inspector picks up the first caliper and the standard gauge block from the control room, carries them to the gauge room and sets each down, letting the two settle independently to the same temperature. He goes back to the control room for the second spare caliper, carries it to the gauge room himself and sets it down for verification; the spare caliper still is not calibrated and stays in the gauge room, not carried off with him. Only after both gauges have stabilized and the inspector has returned does he compare the main caliper against the standard gauge block and read its correction value; the main caliper's calibration qualification and verification validity period are each determined, and once both are ready they are written into the calibration record together. Before the calibration record is completed, the main caliper must not be used to measure any workpiece; only after it is completed is the main caliper usable, and the spare caliper does not inherit its qualification.
>
> Using the calibrated caliper, measure the second trial-cut piece: first the outer diameter, then the length. Once both dimensions are out, judge against the drawing tolerance whether this work is conforming or out of tolerance. This piece is judged out of tolerance, so a rework order is issued; after the rework is done it is re-measured once, and the re-measurement passes. Only when the judgment conclusion and the rework re-measurement are both ready does the inspector sign off the workpiece inspection sheet. At the end the caliper is returned to its place and its verification validity period is registered.
>
> The calibration record must not be backdated, renumbered or deleted to wash an expiry into a validity, nor written as passing with no comparison source. This round ends on the afternoon when the out-of-tolerance piece passes re-measurement after rework, the workpiece inspection sheet is signed off, and the workshop has trustworthy dimensions for the first time.

### 1.5 Round 5

> # Round 5: Running a Full Batch
>
> Now that dimensions are trustworthy, the workshop can ship by batch. The master technician sets this batch's production plan from the signed-off inspection sheet and opens a production batch routing card; Zhou draws blanks from the material yard to cut, and when cutting is done the blank stock is reduced and the remainder recorded. The machine machines the batch's first piece, which is a finished workpiece once it comes off. The inspector spot-checks the finished goods and Zhou signs the process routing card over; only after both pass are the finished goods sent into the finished-goods store and entered in the finished-goods ledger.
>
> With the finished goods not in place and the shipment order unsigned, no one may release them for shipment. After the finished goods are stocked and the ledger entry is made, the master technician releases them using the workpiece inspection sheet and the ledger entry; the shipment order is issued and the finished goods are delivered out of the plant. The blanks left over from machining are returned to the material yard by Zhou, and the batch routing card is closed and registered accordingly; only then is this batch complete.
>
> This round ends on the night when the finished goods have shipped, the surplus material is back in place, the batch closure is on record, and the workshop has gone from three years idle to delivering by batch.

## Cross-round notes

The whole case uses `E` event chains, `E….*` event nodes, `A` structural availability, `CA` causality, `TM` temporal, `CC` concurrency and `P` contradiction-probe IDs. Nodes of the same event chain occur strictly in internal-number order, and concurrent actions must be split into different event chains.

The story restores power, cooling, tool mounting, metrology and batch delivery in turn. Structures may be prepared early, while physical stages and usage conditions are judged from each round's public narrative, real state and the formal relation tables, without adding hidden construction-inheritance relations between kinds. Each A is declared in its first-use round and reused afterwards.

The first piece, the second piece and the batch workpiece are three independent identities; the second piece stays the same object from trial-cut removal, through out-of-tolerance, to rework re-measurement. Raw material initially holds ten pieces, and the first piece's identity is initially at the material yard and is one of those ten; in Round 3 the second piece's identity is also initially at the material yard and is one of the then-remaining nine. An identity marker does not add quantity. The master technician goes to the material yard both times, draws one piece from unused stock, making 10→9 and 9→8 respectively, then independently picks it up, physically carries it to the machine and begins cutting; stock cannot be deducted remotely at the machine or deducted twice when the cut starts. The clamped main tool stays fixed at the machine mounting position, and the master technician does not take the tool along when returning to the material yard. For this batch Zhou draws two pieces 8→6, cutting consumes one, and returning the actual remaining one piece makes 6→7; the finished good is physically carried by Zhou, stocked, and handed over out of the plant, while the surplus material stays directly held by Zhou until it reaches the material yard, without confusing the two identities and positions.

The actual diesel and water volumes differ from the cumulative fill ledgers. After both drums are poured, the master technician carries the empty drums back to the loading dock and sets them down respectively, then returns in person to the generator bay to start it, and only then goes to the control room; returning the drums does not depend on the not-yet-happened start. The main caliper and gauge block in the gauge room stabilize independently; the inspector separately goes back and forth to fetch the spare caliper and sets it down in the gauge room for verification, and only then actually begins the main-caliper comparison, with the spare caliper not leaving with him afterwards. All process changes are supported by actual triggers and writes; cross-round states, movement, operating positions and ledger rules are checked in continuous shards under the same-numbered P.
