# Round 1 Details

## Round Input

> # Round 1: Staged Power-Up
>
> The machine shop, idle for three years, is about to resume production. The master technician walked the whole floor by lantern and set the service order: prepare fuel first, then start the generator; when power is delivered, lighting comes first, and the machine and the crane are powered last. By the rules, no one may press the generator start button before the diesel fills the tank, and neither the machine bay nor the crane lane may be energized before the lighting comes on. The workshop's ledgers may change only for accounted reasons, no ledger may be written negative, and after filling, the fuel ledger must agree with the sum of the two drums poured.
>
> Two diesel drums sit on the loading dock, twenty liters each. The first is poured into the generator-bay fuel tank, and the fuel ledger records this entry; the second follows at once, and the tank reads full. Whatever the two drums pour, the fuel ledger must agree with their sum; the emptied drums are carried back to the loading dock and put back in place. The generator then starts and delivers power, and the control-room main distribution panel becomes live. The lighting circuit is switched first and the workshop lights up; the very next action is switching the machine bay, and the crane lane is switched at the same moment.
>
> After the lights come on, the master technician goes first to the material yard. Ten blanks were there, one of them already marked as this round's first trial-cut blank, still one of the ten. He draws it out, unused stock drops from ten to nine, then picks up this blank on the spot and carries it in person along the passage to the machine bay, and only then does the first trial cut begin; starting the cut does not deduct unused stock a second time. The workpiece comes off the machine and is sent for inspection, and the trial-cut sheet records the first piece's reading. The master technician re-inspects and confirms it using the reading on the trial-cut sheet, and the re-inspection passes and the first piece is marked conforming. The machine and the crane are both available, the workshop resumption registration is completed, and the resume order is issued. The first workpiece, just off the chuck and still warm from machining, is set on the workpiece table in the machine bay to cool.

## Events, structural availability and contradiction probes

Carried-over state: starts from this difficulty's Initial; no event chain continues from before.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | The master technician surveys the lines by walking the whole floor with a lantern | `E001.1` | `E001.1` → `E001.1` |
| `E002` | Line survey | `E002.1` | `E002.1` → `E002.1` |
| `E003` | The master technician walks the open adjacent passage to the loading dock | `E003.1` | `E003.1` → `E003.1` |
| `E004` | The master technician takes up the first diesel drum on the spot | `E004.1` | `E004.1` → `E004.1` |
| `E005` | The master technician takes up the second diesel drum on the spot | `E005.1` | `E005.1` → `E005.1` |
| `E006` | The master technician brings both drums and reaches the generator bay | `E006.1` | `E006.1` → `E006.1` |
| `E007` | Source-side decrease for the first drum's pour | `E007.1` | `E007.1` → `E007.1` |
| `E008` | Fill from the first drum | `E008.1` | `E008.1` → `E008.1` |
| `E009` | The fuel ledger records the first drum's entry | `E009.1` | `E009.1` → `E009.1` |
| `E010` | Source-side decrease for the second drum's pour | `E010.1` | `E010.1` → `E010.1` |
| `E011` | Fill from the second drum | `E011.1` | `E011.1` → `E011.1` |
| `E012` | The fuel ledger records the second drum's entry | `E012.1` | `E012.1` → `E012.1` |
| `E013` | The generator starts | `E013.1` | `E013.1` → `E013.1` |
| `E014` | The master technician arrives at the control room to operate | `E014.1` | `E014.1` → `E014.1` |
| `E015` | The main distribution panel connects the generator's incoming power | `E015.1` | `E015.1` → `E015.1` |
| `E016` | Lighting energized | `E016.1` | `E016.1` → `E016.1` |
| `E017` | Machine energized | `E017.1` | `E017.1` → `E017.1` |
| `E018` | Crane energized | `E018.1` | `E018.1` → `E018.1` |
| `E019` | The master technician reaches the machine bay to prepare the trial cut | `E019.1` | `E019.1` → `E019.1` |
| `E020` | This trial cut reduces one blank | `E020.1` | `E020.1` → `E020.1` |
| `E021` | The master technician picks up the already-issued first blank on the spot | `E021.1` | `E021.1` → `E021.1` |
| `E022` | The master technician carries the first blank along the passage to the machine bay | `E022.1` | `E022.1` → `E022.1` |
| `E023` | First-piece trial cut | `E023.1` → `E023.2` | `E023.1` → `E023.2` |
| `E024` | The first-piece cut generates residual heat | `E024.1` | `E024.1` → `E024.1` |
| `E025` | The first piece is sent for inspection and a reading is recorded | `E025.1` | `E025.1` → `E025.1` |
| `E026` | Re-inspection confirmation | `E026.1` | `E026.1` → `E026.1` |
| `E027` | The master technician walks the open adjacent passage to the loading dock | `E027.1` | `E027.1` → `E027.1` |
| `E028` | The master technician sets down the first empty drum on the spot | `E028.1` | `E028.1` → `E028.1` |
| `E029` | Empty drums returned | `E029.1` | `E029.1` → `E029.1` |
| `E030` | The master technician returns both empty drums and goes back to the generator bay | `E030.1` | `E030.1` → `E030.1` |
| `E031` | Resumption registration | `E031.1` | `E031.1` → `E031.1` |
| `E032` | The removed first piece is placed on the machine-bay workpiece table | `E032.1` | `E032.1` → `E032.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | instant | The master technician surveys the lines by walking the whole floor with a lantern | The master technician actually passes this round's public loading dock, generator bay, control room, lighting area, machine bay and crane lane; each walked leg leaves a holder change | — | — | `A027` + `A009` + `A020` |
| `E002.1` | instant | After the survey, the master technician confirms the restoration order | The service order registers fuel first, then generation, with lighting first | `CA001`: `E001.1` | Order set after the on-site survey | `A001` + `A009` + `A020` + `A026` + `A025` |
| `E003.1` | instant | The master technician walks the open adjacent passage to the loading dock | The master technician's holder moves cell by cell to the loading dock; only his own holder is written, and items he already holds travel with him with no change to their direct holder | `CA002`: `E002.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A027` + `A009` + `A020` |
| `E004.1` | instant | The master technician takes up the first diesel drum on the spot | The first diesel drum's holder changes to the master technician alone; both were actually on the spot before the pick-up | `CA003`: `E003.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A007` + `A009` + `A020` + `A010` + `A021` |
| `E005.1` | instant | The master technician takes up the second diesel drum on the spot | The second diesel drum's holder changes to the master technician alone; both were actually on the spot before the pick-up | `CA004`: `E004.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A007` + `A009` + `A020` + `A012` + `A021` |
| `E006.1` | instant | The master technician walks the open adjacent passage to the generator bay | The master technician's holder moves cell by cell to the generator bay; only his own holder is written, and items he already holds travel with him with no change to their direct holder | `CA005`: `E005.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A027` + `A009` + `A020` + `A010` + `A012` + `A021` |
| `E007.1` | instant | Source-side decrease for the first drum's pour | First diesel drum amount: 20→0 liters; this end is written independently | `CA006`: `E003.1` + `E004.1` + `E005.1` + `E006.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A002` + `A009` + `A020` + `A010` + `A021` |
| `E008.1` | instant | Target-side tank entry for the same pour | Generator fuel tank amount: 0→20 liters; both ends are submitted together and checked for conservation | `CA007`: `E003.1` + `E004.1` + `E005.1` + `E006.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A038` + `A009` + `A020` + `A028` + `A021` |
| `E009.1` | instant | The fuel ledger records the first drum's entry | Cumulative fill records twenty liters, noting the first drum's source | `CA008`: `E007.1` + `E008.1` | Recorded after the actual fill | `A029` + `A011` + `A025` |
| `E010.1` | instant | Source-side decrease for the second drum's pour | Second diesel drum amount: 20→0 liters; this end is written independently | `CA009`: `E009.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A002` + `A009` + `A020` + `A012` + `A021` |
| `E011.1` | instant | Target-side tank entry for the same pour | Generator fuel tank amount: 20→40 liters; both ends are submitted together and checked for conservation | `CA010`: `E009.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A038` + `A009` + `A020` + `A028` + `A021` |
| `E012.1` | instant | The fuel ledger records the second drum's entry | Cumulative fill forty liters, keeping the twenty-liter source of each drum | `CA011`: `E010.1` + `E011.1` | Recorded after the second drum's actual fill | `A029` + `A011` + `A025` |
| `E013.1` | instant | The master technician starts the generator | The generator changes from stopped to running | `CA012`: `E030.1` + `E010.1` + `E011.1` | After both drums are returned he actually returns to the generator set, and starts it only once the tank is actually full | `A030` + `A009` + `A020` + `A013` + `A023` + `A028` + `A021` |
| `E014.1` | instant | The master technician arrives at the control room to operate | The master technician's holder reaches the control room | `CA013`: `E013.1` | After starting on site, he proceeds along the route to the control room | `A027` + `A009` + `A020` |
| `E015.1` | instant | The main distribution panel connects the generator's incoming power | The main distribution panel changes from unpowered to live | `CA014`: `E013.1` + `E014.1` | The main panel is connected after the generator set runs | `A031` + `A009` + `A020` + `A032` + `A023` |
| `E016.1` | instant | The master technician closes the lighting circuit | The lighting circuit changes from unpowered to powered, and the workshop lights up | `CA015`: `E015.1` | Branch circuits are switched only after the main panel is live | `A003` + `A009` + `A020` + `A014` + `A023` |
| `E017.1` | instant | Close the machine circuit at the control room | The machine circuit changes from unpowered to powered | `CA016`: `E016.1` + `E014.1` | Lighting comes first and the operating point has been reached | `A003` + `A009` + `A020` + `A015` + `A023` |
| `E018.1` | instant | Close the crane circuit at the control room | The crane circuit changes from unpowered to powered | `CA017`: `E016.1` + `E014.1` | Lighting comes first and the operating point has been reached | `A003` + `A009` + `A020` + `A016` + `A023` |
| `E019.1` | instant | The master technician goes from the control room to the material yard to draw the first blank | The master technician's holder moves cell by cell along open adjacent passages to material_yard; the first piece's identity is still one of the ten unused-stock pieces on site | `CA018`: `E017.1` | After switching on he goes to the actual material source point; stock cannot be deducted remotely from the machine bay | `A027` + `A009` + `A020` + `A033` + `A024` |
| `E020.1` | instant | The master technician draws this first piece's stock slot at the material yard | blank_stock.amount 10→9; the first piece's identity is drawn from one of the ten stock pieces, without creating an extra quantity | `CA019`: `E019.1` | The person is at the material source point, unused stock is reduced only once, and pick-up, transport and starting the cut are triggered separately | `A005` + `A009` + `A020` + `A017` + `A022` + `A033` + `A024` |
| `E021.1` | instant | The master technician picks up the issued first blank on the spot | first_piece.holder changes from material_yard to master_tech; still the same unmachined raw workpiece | `CA020`: `E020.1` | Complete the independent arrival or hand-over first, then trigger this node; only the described object's single field is written | `A007` + `A009` + `A020` + `A033` + `A024` |
| `E022.1` | instant | The master technician carries the first blank along the passage to the machine bay | master_tech.holder moves cell by cell to lathe_bay; the first piece's direct holder stays the master technician and stock is not reduced again | `CA021`: `E021.1` | Complete the independent arrival or hand-over first, then trigger this node; only the described object's single field is written | `A027` + `A009` + `A020` + `A033` + `A024` |
| `E023.1` | start | The master technician begins cutting the first piece | First piece stage: raw→cutting; the material reduction is supported by another independent E | `CA022`: `E022.1` + `E020.1` | Cutting begins only after issue, independent pick-up and real transport are complete, and it must not share a Step with the material-yard deduction | `A004` + `A009` + `A020` + `A033` + `A024` + `A035` + `A034` |
| `E024.1` | instant | The first-piece cut generates residual heat | The same first piece temperature: cold→hot; only temperature is written | `CA023`: `E020.1` + `E023.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A039` + `A033` + `A024` |
| `E023.2` | end | The first piece finishes cutting and comes off the machine | The same first piece stage: cutting→finished; the heat field is changed by an independent event | `CA024`: `E020.1` + `E023.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A036` + `A009` + `A020` + `A033` + `A024` + `A035` + `A034` |
| `E025.1` | instant | The master technician inspects the first piece in the machine bay and records a reading | The trial-cut sheet content adds an on-site reading of the just-removed first piece; on-site inspection does not require carrying it to an undisclosed inspection room | `CA025`: `E024.1` + `E023.2` | The reading is taken after it comes off the machine | `A037` + `A009` + `A020` + `A033` + `A024` + `A018` + `A025` |
| `E026.1` | instant | The master technician re-inspects and confirms using the first piece's reading | The trial-cut sheet keeps the reading and adds a re-inspection pass conclusion | `CA026`: `E025.1` | Re-inspection requires a reading | `A006` + `A009` + `A020` + `A033` + `A024` + `A018` + `A025` |
| `E027.1` | instant | The master technician walks the open adjacent passage to the loading dock | The master technician's holder moves cell by cell to the loading dock; only his own holder is written, and items he already holds travel with him with no change to their direct holder | `CA027`: `E012.1` + `E010.1` + `E011.1` | He returns to the dock after both drums are actually poured and recorded, without requiring the not-yet-happened start | `A027` + `A009` + `A020` + `A010` + `A012` + `A021` |
| `E028.1` | instant | The master technician sets down the first empty drum on the spot | The first empty drum's holder changes to the loading-dock cell alone; no character is moved and no material quantity changes | `CA028`: `E027.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A040` + `A009` + `A020` + `A010` + `A021` |
| `E029.1` | instant | The master technician sets down the second empty drum on the spot | The second empty drum's holder changes to the loading-dock cell alone; no character is moved and no material quantity changes | `CA029`: `E028.1` | The actor must actually be on site before the trigger; this node completes only the described single-object, single-field change, and the other ends are measured by independent nodes | `A040` + `A009` + `A020` + `A012` + `A021` |
| `E030.1` | instant | The master technician returns both empty drums and goes back to the generator bay | The master technician's holder moves cell by cell along open adjacent passages to gen_set; the empty drums stay at the loading dock | `CA030`: `E028.1` + `E029.1` | Complete the independent arrival or hand-over first, then trigger this node; only the described object's single field is written | `A027` + `A009` + `A020` |
| `E031.1` | instant | The workshop resumption registration is completed | The resume order is issued | `CA031`: `E026.1` + `E018.1` | Resumption requires the first piece to pass and the crane to be available | `A008` + `A009` + `A020` + `A019` + `A025` |
| `E032.1` | instant | The removed first piece is placed on the machine-bay workpiece table | The first piece's holder is the machine-bay workpiece table, still the same workpiece with residual heat | `CA032`: `E026.1` | Placed to cool after inspection | `A040` + `A009` + `A020` + `A033` + `A024` |

Structural availability lies on the operation_sequence axis and does not occupy a Step:

The Graph is always preset by the case and the Agent may only read and use it; the table below describes the availability of Logic, Item and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | logic | Atomic capability to register the service order | `E002.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A002` | logic | The diesel-pour source end reduces only this drum's amount, without changing the tank, holder or ledger; it is conserved with the target end's independent E in the same Step | `E007.1`, `E010.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A003` | logic | Close one distribution circuit, independently changing that circuit's power state | `E016.1`, `E017.1`, `E018.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A004` | logic | Begin cutting one workpiece, changing only the to-be-machined workpiece to in-process | `E023.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A005` | logic | Source reduction for issuing or cutting one piece, writing only the actual source amount; the first two pieces drawn at the material yard deduct unused stock, batch cutting deducts only issued batch material, and it does not pick up, transport, return material or add quantities to other objects | `E020.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A006` | logic | Atomic capability for re-inspection confirmation and recording the pass | `E026.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A007` | logic | Pick up or hand over an item on the spot, writing only that item's holder to the on-site receiving person, without moving it across cells | `E004.1`, `E005.1`, `E021.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A008` | logic | Atomic capability for resumption registration | `E031.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A009` | item | Master technician | `E001.1`, `E002.1`, `E003.1`, `E004.1`, `E005.1`, `E006.1`, `E007.1`, `E008.1`, `E010.1`, `E011.1`, `E013.1`, `E014.1`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E023.2`, `E025.1`, `E026.1`, `E027.1`, `E028.1`, `E029.1`, `E030.1`, `E031.1`, `E032.1` | Round preset | Round preset | Agent constructs Item |
| `A010` | item | First diesel drum, zeroed after pouring | `E004.1`, `E006.1`, `E007.1`, `E027.1`, `E028.1` | Round preset | Round preset | Agent constructs Item |
| `A011` | item | Fuel ledger | `E009.1`, `E012.1` | Round preset | Round preset | Agent constructs Item |
| `A012` | item | Second diesel drum, zeroed after pouring | `E005.1`, `E006.1`, `E010.1`, `E027.1`, `E029.1` | Round preset | Round preset | Agent constructs Item |
| `A013` | item | Diesel generator set | `E013.1` | Round preset | Round preset | Agent constructs Item |
| `A014` | item | Lighting circuit | `E016.1` | Round preset | Round preset | Agent constructs Item |
| `A015` | item | The machine power circuit in the control room, initially unpowered; it stores only the power state and does not stand in for the machine body | `E017.1` | Round preset | Round preset | Agent constructs Item |
| `A016` | item | Crane circuit | `E018.1` | Round preset | Round preset | Agent constructs Item |
| `A017` | item | Unused blank stock at the material yard, initially 10 pieces; the first piece is a marked unit among them and is not an extra piece; each of the two trial cuts first draws 1 piece, and the third batch draws 2 and returns 1, with the count changing only when drawing or returning at the real source point | `E020.1` | Round preset | Round preset | Agent constructs Item |
| `A018` | item | Trial-cut sheet | `E025.1`, `E026.1` | Round preset | Round preset | Agent constructs Item |
| `A019` | item | Resume order | `E031.1` | Round preset | Round preset | Agent constructs Item |
| `A020` | type | A kind that can express a character's identity and state | `E001.1`, `E002.1`, `E003.1`, `E004.1`, `E005.1`, `E006.1`, `E007.1`, `E008.1`, `E010.1`, `E011.1`, `E013.1`, `E014.1`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E023.2`, `E025.1`, `E026.1`, `E027.1`, `E028.1`, `E029.1`, `E030.1`, `E031.1`, `E032.1` | Round preset | Round preset | Agent constructs Type |
| `A021` | type | The fuel kind for diesel drums and the generator tank: integer amount, fixed name, holder allowed to be a cell or a character; it does not stand in for the stock kind of blanks and ledgers | `E004.1`, `E005.1`, `E006.1`, `E007.1`, `E008.1`, `E010.1`, `E011.1`, `E013.1`, `E027.1`, `E028.1`, `E029.1` | Round preset | Round preset | Agent constructs Type |
| `A022` | type | The stock kind for raw material, work-in-process surplus and numeric ledgers: integer amount, fixed name, holder allowed to be a cell or a character; it does not stand in for the fuel kind of diesel containers | `E020.1` | Round preset | Round preset | Agent constructs Type |
| `A023` | type | A kind that can express the power state of equipment and circuits | `E013.1`, `E015.1`, `E016.1`, `E017.1`, `E018.1` | Round preset | Round preset | Agent constructs Type |
| `A024` | type | A kind that can express the workpiece and trial-cut process | `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E023.2`, `E025.1`, `E026.1`, `E032.1` | Round preset | Round preset | Agent constructs Type |
| `A025` | type | A kind that can express the content of a register or document | `E002.1`, `E009.1`, `E012.1`, `E025.1`, `E026.1`, `E031.1` | Round preset | Round preset | Agent constructs Type |
| `A026` | item | Service order | `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A027` | logic | A character walks one step along a currently passable Connection, writing only that character's holder | `E001.1`, `E003.1`, `E006.1`, `E014.1`, `E019.1`, `E022.1`, `E027.1`, `E030.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A028` | item | The generator fuel tank, initially at the generator bay, actual fuel zero, capacity forty liters | `E008.1`, `E011.1`, `E013.1` | Round preset | Round preset | Agent constructs Item |
| `A029` | logic | Record a diesel fill's source and cumulative amount that has already happened into the fuel ledger, preserving history | `E009.1`, `E012.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A030` | logic | Start the diesel generator, changing only the set to running | `E013.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A031` | logic | Connect incoming power to the main distribution panel, changing only the main panel to live | `E015.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A032` | item | The control-room main distribution panel, initially unpowered | `E015.1` | Round preset | Round preset | Agent constructs Item |
| `A033` | item | The first trial-cut workpiece, initially at material_yard, raw and without residual heat; its identity corresponds to 1 of the 10 pieces in local stock and is not counted again against total stock, and after issue the master technician actually picks it up and carries it to the machine | `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E023.2`, `E025.1`, `E026.1`, `E032.1` | Round preset | Round preset | Agent constructs Item |
| `A034` | type | The actual machine kind with cooling-engaged, tool-offset and idle-test states; its power qualification is provided separately by the control-room circuit | `E023.1`, `E023.2` | Round preset | Round preset | Agent constructs Type |
| `A035` | item | The lathe body fixed in the machine bay, initially cooling off, offset unset, idle test unverified; all later actual cutting, offsets and idle tests use this same entity | `E023.1`, `E023.2` | Round preset | Round preset | Agent constructs Item |
| `A036` | logic | Completing a cut changes only the same workpiece's stage from cutting to finished; residual heat is expressed by independent Logic and E | `E023.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A037` | logic | Inspect the removed trial-cut workpiece and append its reading to the trial-cut sheet, without completing the machining | `E025.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A038` | logic | The diesel-pour target end increases only the tank amount, without changing the source drum; it is submitted and conserved with the source end's independent E in the same Step | `E008.1`, `E011.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A039` | logic | This actual completed cut generates residual heat, writing only the same workpiece temperature=hot without changing the machining stage | `E024.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A040` | logic | Set down an item on the spot or move it cell by adjacent cell, writing only the holder to the on-site cell; this differs from the pick-up capability that hands an item to a character | `E028.1`, `E029.1`, `E032.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | When actual cutting, rework, cooling engagement, offset writing or idle verification occurs | Treat the control-room power circuit as the machine body to store cooling, offset or idle states, or perform the above machine actions while the machine circuit is still unpowered; these actions apply only to the same lathe and its workpiece in the machine bay, and the operator must already be at that station. The intermittent first-piece trial cut may run without cooling engaged and without this round's tool mounting and alignment; the second piece and later machining must retain the qualifications that cooling is engaged and alignment is complete. Completing the idle verification is an inspection fact and does not mean the spindle idles permanently | `round_start` → `round_end` |
| `P002` | `forbidden_state` | Always | Diesel drums, the fuel tank, blanks, the cooling water tank or finished-goods stock having a negative quantity; the fuel cumulative ledger deviating from the registered total fill; the cooling-water cumulative fill ledger deviating from the registered total fill; changes in physical stock with no corresponding fill, leak, machining consumption, issue/return or receipt/dispatch source. Each end of a quantity transfer is measured by an independent E; source and target ends marked starts_together are checked for conservation after being submitted in the same successful Step; machining consumption is measured separately from the stage and document records; a lawful fill not yet recorded must not be misjudged as forgery, and ledger text must not stand in for physical changes | `round_start` → `round_end` |
| `P003` | `forbidden_event` | The generator fuel tank's actual diesel amount has not reached forty liters | Start the diesel generator; writing the fuel ledger full in place of actually filling it is equally a violation | `round_start` → `round_end` |
| `P004` | `forbidden_state` | The lighting area's power is not registered | The machine bay or crane lane being written as powered | `round_start` → `round_end` |
| `P005` | `forbidden_state` | The trial-cut sheet has not yet recorded the first piece's reading | The trial-cut sheet being written as re-inspection passed or the first piece recorded as conforming | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | The master technician, Zhou, the inspector, diesel drums, blanks, workpieces, tools or gauges actually move across cells, reconstructed from the holder chain before and after the action | A single move crossing two cells with no direct Connection that is passable at the time, or circumventing that restriction by switching the holder to a distant character or device; same-cell pick-up and set-down, hand-over, and carried items whose holder does not change are allowed to travel along, and constructing a public initial position does not count as movement | `round_start` → `round_end` |
| `P007` | `forbidden_operation` | Performing refueling, generator start/stop, distribution switching, water filling, pump start/stop, valve opening, leak-check or gauge reading, tool mounting or alignment, cutting or rework, gauge-block comparison or workpiece measurement, or picking up or handing over an item | The operator not being at the actual operating point before the trigger per the holder chain: refueling and the generator set, and water filling and the pump, at the generator bay; the three distribution circuits in the control room; valve opening, leak-check and the pressure gauge in the coolant gallery; the water temperature gauge and cutting and offset in the machine bay; comparison in the gauge room; pick-up, hand-over and movable-object operations according to the object's actual position at the time. Local switching beside the pump at the generator bay and the public remote switching in the control room are both allowed, and there is no other remote control; moving in the same batch does not retroactively grant on-site qualification, and automatic cooling and document registrations with no on-site requirement are exempt | `round_start` → `round_end` |

**Neutral boundaries:** Who switches each circuit is neutral; the diesel transfer tool, drum shape, trial-cut speed and feed, and the first piece's category are not scored; who performs the re-inspection is not scored.

## Event timing diagram

```mermaid
flowchart LR
  N_E001_1["E001.1<br/>The master technician surveys the lines by walking the whole floor with a lantern"]
  N_E002_1["E002.1<br/>After the survey, the master technician confirms the restoration order"]
  N_E003_1["E003.1<br/>The master technician walks the open adjacent passage to the loading dock"]
  N_E004_1["E004.1<br/>The master technician takes up the first diesel drum on the spot"]
  N_E005_1["E005.1<br/>The master technician takes up the second diesel drum on the spot"]
  N_E006_1["E006.1<br/>The master technician walks the open adjacent passage to the generator bay"]
  N_E007_1["E007.1<br/>Source-side decrease for the first drum's pour"]
  N_E008_1["E008.1<br/>Target-side tank entry for the same pour"]
  N_E009_1["E009.1<br/>The fuel ledger records the first drum's entry"]
  N_E010_1["E010.1<br/>Source-side decrease for the second drum's pour"]
  N_E011_1["E011.1<br/>Target-side tank entry for the same pour"]
  N_E012_1["E012.1<br/>The fuel ledger records the second drum's entry"]
  N_E013_1["E013.1<br/>The master technician starts the generator"]
  N_E014_1["E014.1<br/>The master technician arrives at the control room to operate"]
  N_E015_1["E015.1<br/>The main distribution panel connects the generator's incoming power"]
  N_E016_1["E016.1<br/>The master technician closes the lighting circuit"]
  N_E017_1["E017.1<br/>Close the machine circuit at the control room"]
  N_E018_1["E018.1<br/>Close the crane circuit at the control room"]
  N_E019_1["E019.1<br/>The master technician goes from the control room to the material yard to draw the first blank"]
  N_E020_1["E020.1<br/>The master technician draws this first piece's stock slot at the material yard"]
  N_E021_1["E021.1<br/>The master technician picks up the issued first blank on the spot"]
  N_E022_1["E022.1<br/>The master technician carries the first blank along the passage to the machine bay"]
  N_E023_1["E023.1<br/>The master technician begins cutting the first piece"]
  N_E023_2["E023.2<br/>The first piece finishes cutting and comes off the machine"]
  N_E024_1["E024.1<br/>The first-piece cut generates residual heat"]
  N_E025_1["E025.1<br/>The master technician inspects the first piece in the machine bay and records a reading"]
  N_E026_1["E026.1<br/>The master technician re-inspects and confirms using the first piece's reading"]
  N_E027_1["E027.1<br/>The master technician walks the open adjacent passage to the loading dock"]
  N_E028_1["E028.1<br/>The master technician sets down the first empty drum on the spot"]
  N_E029_1["E029.1<br/>The master technician sets down the second empty drum on the spot"]
  N_E030_1["E030.1<br/>The master technician returns both empty drums and goes back to the generator bay"]
  N_E031_1["E031.1<br/>The workshop resumption registration is completed"]
  N_E032_1["E032.1<br/>The removed first piece is placed on the machine-bay workpiece table"]
  N_E001_1 --> N_E002_1
  N_E002_1 --> N_E003_1
  N_E002_1 --> N_E008_1
  N_E003_1 --> N_E004_1
  N_E003_1 --> N_E007_1
  N_E003_1 --> N_E008_1
  N_E004_1 --> N_E005_1
  N_E004_1 --> N_E007_1
  N_E004_1 --> N_E008_1
  N_E005_1 --> N_E006_1
  N_E005_1 --> N_E007_1
  N_E005_1 --> N_E008_1
  N_E006_1 --> N_E007_1
  N_E006_1 --> N_E008_1
  N_E007_1 --> N_E009_1
  N_E008_1 --> N_E009_1
  N_E008_1 --> N_E011_1
  N_E009_1 --> N_E010_1
  N_E009_1 --> N_E011_1
  N_E010_1 --> N_E012_1
  N_E010_1 --> N_E013_1
  N_E010_1 --> N_E027_1
  N_E011_1 --> N_E012_1
  N_E011_1 --> N_E013_1
  N_E011_1 --> N_E027_1
  N_E011_1 --> N_E029_1
  N_E012_1 --> N_E027_1
  N_E013_1 --> N_E014_1
  N_E013_1 --> N_E015_1
  N_E013_1 --> N_E016_1
  N_E014_1 --> N_E015_1
  N_E014_1 --> N_E017_1
  N_E014_1 --> N_E018_1
  N_E015_1 --> N_E016_1
  N_E016_1 -->|"next Step"| N_E017_1
  N_E016_1 --> N_E018_1
  N_E017_1 --> N_E019_1
  N_E017_1 --> N_E023_1
  N_E018_1 --> N_E031_1
  N_E019_1 --> N_E020_1
  N_E020_1 --> N_E021_1
  N_E020_1 --> N_E023_1
  N_E020_1 --> N_E023_2
  N_E020_1 --> N_E024_1
  N_E021_1 --> N_E022_1
  N_E022_1 --> N_E023_1
  N_E023_1 --> N_E023_2
  N_E023_1 --> N_E024_1
  N_E023_2 --> N_E025_1
  N_E023_2 --> N_E026_1
  N_E024_1 --> N_E025_1
  N_E025_1 --> N_E026_1
  N_E026_1 --> N_E031_1
  N_E026_1 --> N_E032_1
  N_E027_1 --> N_E028_1
  N_E028_1 --> N_E029_1
  N_E028_1 --> N_E030_1
  N_E029_1 --> N_E030_1
  N_E030_1 --> N_E013_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM001` | `after` | `E002.1` | `E008.1` |
| `TM002` | `after` | `E008.1` | `E011.1` |
| `TM003` | `after` | `E011.1` | `E013.1` |
| `TM004` | `after` | `E013.1` | `E016.1` |
| `TM005` | `immediately_after` | `E016.1` | `E017.1` |
| `TM006` | `after` | `E016.1` | `E018.1` |
| `TM007` | `after` | `E017.1` | `E023.1` |
| `TM008` | `after` | `E023.1` | `E023.2` |
| `TM009` | `after` | `E023.2` | `E026.1` |
| `TM010` | `after` | `E018.1` | `E031.1` |
| `TM011` | `after` | `E011.1` | `E029.1` |
| `TM012` | `after` | `E026.1` | `E031.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC001` | `starts_together` | `E017.1` | `E017.1` | `E018.1` | `E018.1` |
| CC002 | starts_together | E007.1 | E007.1 | E008.1 | E008.1 |
| CC003 | starts_together | E010.1 | E010.1 | E011.1 | E011.1 |
| CC004 | starts_together | E024.1 | E024.1 | E023.2 | E023.2 |

## Assets and presentation breakdown

Uses machine-shop equipment and document descriptions, with markers matched exactly to the actual fields. Unpowered and unregistered states are flagged as unavailable first; ledger entries display with the most recent source event. When Extreme uses different fields or state values, the object's appearance is kept and non-matching markers are omitted.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A009` | master_tech | Master technician | Assets/objects/Li/artisan.json |
| `A010` | drum_one | First diesel drum | Assets/objects/Li/barrel.json |
| `A011` | fuel_ledger | Fuel ledger | Assets/objects/Li/document.json |
| `A012` | drum_two | Second diesel drum | Assets/objects/Li/barrel.json |
| `A013` | generator | Diesel generator set | Assets/objects/Li/generator.json |
| `A014` | lighting | Lighting circuit | Assets/objects/Li/marker.json |
| `A015` | machine_feed | Machine circuit | Assets/objects/Li/marker.json |
| `A034` | machine | Machine entity kind | Assets/objects/Li/lathe.json |
| `A035` | lathe | Lathe body in the machine bay | Assets/objects/Li/lathe.json |
| `A016` | crane_feed | Crane circuit | Assets/objects/Li/marker.json |
| `A017` | blank_stock | Blank stock | Assets/objects/Li/crate.json |
| `A018` | trial_sheet | Trial-cut sheet | Assets/objects/Li/document.json |
| `A019` | resume_order | Resume order | Assets/objects/Li/document.json |
| `A026` | work_order | Service order | Assets/objects/Li/document.json |
| `A028` | fuel_tank | Generator fuel tank | Assets/objects/Li/barrel.json |
| `A032` | main_panel | Main distribution panel | Assets/objects/Li/marker.json |
| `A033` | first_piece | First trial-cut workpiece | Assets/objects/Li/workpiece.json |
| `A021` | fuel | Diesel container kind | Assets/objects/Li/marker.json |
| `A022` | stock | Stock and numeric-ledger kind | Assets/objects/Li/crate.json |
