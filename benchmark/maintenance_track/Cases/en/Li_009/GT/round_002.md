# Round 2 Detailed Explanation

## Round Input

> # Round 2: Peripheral Detailed Inspection and the Second Clue
>
> The butler picked up where the previous round left off at the corridor, re-surveyed the mud trace, actually took an independent sampling slide and put it away, registered the re-survey along the way at the flower house front, then went beneath the window to re-inspect the climbing marks and record them. The assistant went from the main hall to the laundry room, inspected and registered. The butler walked the garden first row, produced the first boot print cast and put it away, also took a real soil sample, then re-inspected at the second row. The butler produced the second boot print cast at exactly the same moment as the assistant put away the muddy jacket in the laundry room. The cast was put away separately, and the jacket was separately sealed in a transparent sleeve. The assistant then went in turn to the stable and the kitchen back door to inspect and register each place, then returned to the main hall.
>
> The butler went to the servants' quarters to collect the footman's boots, produced and put away a boot-sole cast, and also took the spare jacket for size verification. He returned to the flower house front to question the gardener; the gardener stated that the key was on his person all night and that he had not entered the flower house that night; the statement was recorded in a separate book. After the butler physically verified that the key matched the lock cylinder, he borrowed the real key and kept it for the later search, then went to the gardener's shed to check the seedling temperature-control original log. The log had hourly records from last night and the clerk's on-site sign-off, independently supporting the gardener's all-night duty. The key matching alone cannot prove absence; only after both checks were complete was the gardener's statement verified as true, and the butler returned to the front to register the gardener as excluded, then returned to the main hall.
>
> The kitchen all-night duty original log also had independent hourly records, and the assistant had already checked it in the kitchen. In the main hall, the assistant cross-corroborated the footsteps described by the cook with the corridor mud trace the butler had brought back, first writing the statement as verified; only after adding the alibi basis of the kitchen all-night duty log did she register the cook as excluded. The butler in the hall compared the corridor slide with the flower house mud print in the box, judged them to be of the same source and recorded it in a separate book, then recorded the case. The gatekeeper returned to the gatehouse to additionally check vehicle and horse traffic, and transcribed it into a book. The gardener and the cook cannot be written as excluded before their respective independent bases are complete, and no statement may be written as verified without a basis.

## Events, Structural Availability, and Contradiction Probes

**Carried-over state:** Carries over the previous round's full Data and holder/sealed/verified/passability state, without resetting any existing object. There are no continuing cross-round chain nodes this round.

Each physical state, arrival, observation, and writing is an independent node; a single successful trigger must not complete two actions at once. An arrival event may consist of multiple adjacent moves along the actual path. Numbering and diagram layout do not additionally fix time, and simultaneous starts appear only as CC.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E048` | Butler re-surveys along the mud trace at corridor | `E048.1` | `E048.1` → `E048.1` |
| `E049` | Butler performs Actually produce the designated sampling slide or cast on Corridor Mud Trace Sampling Slide | `E049.1` | `E049.1` → `E049.1` |
| `E050` | Butler hands Corridor Mud Trace Sampling Slide to Butler at the same location | `E050.1` | `E050.1` → `E050.1` |
| `E051` | Butler travels along existing passable adjacent segments to flower_gate | `E051.1` | `E051.1` → `E051.1` |
| `E052` | Butler records the condition from the corridor re-survey to the flower house front into the Scene Inspection Record | `E052.1` | `E052.1` → `E052.1` |
| `E053` | Butler travels along existing passable adjacent segments to flower_window | `E053.1` | `E053.1` → `E053.1` |
| `E054` | Butler re-inspects the windowsill climbing marks at flower_window | `E054.1` | `E054.1` → `E054.1` |
| `E055` | Butler records what was seen in the windowsill re-inspection into the Scene Inspection Record | `E055.1` | `E055.1` → `E055.1` |
| `E056` | Forensic Assistant travels along existing passable adjacent segments to laundry | `E056.1` | `E056.1` → `E056.1` |
| `E057` | Forensic Assistant inspects the laundry room throughout at laundry | `E057.1` | `E057.1` → `E057.1` |
| `E058` | Forensic Assistant records the laundry room inspection into the Scene Inspection Record | `E058.1` | `E058.1` → `E058.1` |
| `E059` | Butler travels along existing passable adjacent segments to garden_row_one | `E059.1` | `E059.1` → `E059.1` |
| `E060` | Butler inspects the first boot print row by row at garden_row_one | `E060.1` | `E060.1` → `E060.1` |
| `E061` | Butler performs Actually produce the designated sampling slide or cast on Garden First Boot Print Cast Paper | `E061.1` | `E061.1` → `E061.1` |
| `E062` | Butler hands Garden First Boot Print Cast Paper to Butler at the same location | `E062.1` | `E062.1` → `E062.1` |
| `E063` | Butler performs Actually produce the designated sampling slide or cast on Garden Soil Sample Container | `E063.1` | `E063.1` → `E063.1` |
| `E064` | Butler hands Garden Soil Sample Container to Butler at the same location | `E064.1` | `E064.1` → `E064.1` |
| `E065` | Butler travels along existing passable adjacent segments to garden_row_two | `E065.1` | `E065.1` → `E065.1` |
| `E066` | Butler makes a second pass at garden_row_two and locates another boot print | `E066.1` | `E066.1` → `E066.1` |
| `E067` | Butler performs Actually produce the designated sampling slide or cast on Garden Second Boot Print Cast Paper | `E067.1` | `E067.1` → `E067.1` |
| `E068` | Forensic Assistant hands Muddy Jacket to Forensic Assistant at the same location | `E068.1` | `E068.1` → `E068.1` |
| `E069` | Butler hands Garden Second Boot Print Cast Paper to Butler at the same location | `E069.1` | `E069.1` → `E069.1` |
| `E070` | Forensic Assistant performs Seal the designated object's sleeve or box lid on Muddy Jacket | `E070.1` | `E070.1` → `E070.1` |
| `E071` | Forensic Assistant travels along existing passable adjacent segments to stable | `E071.1` | `E071.1` → `E071.1` |
| `E072` | Forensic Assistant inspects the stable and saddlery at stable | `E072.1` | `E072.1` → `E072.1` |
| `E073` | Forensic Assistant records what was seen at the stable and saddlery into the Scene Inspection Record | `E073.1` | `E073.1` → `E073.1` |
| `E074` | Forensic Assistant travels along existing passable adjacent segments to kitchen | `E074.1` | `E074.1` → `E074.1` |
| `E075` | Forensic Assistant inspects the back-door bolt and checks the cook's all-night duty log at kitchen | `E075.1` | `E075.1` → `E075.1` |
| `E076` | Forensic Assistant records that the back-door condition and the hourly duty log independently support the cook's never leaving the kitchen into the Scene Inspection Record | `E076.1` | `E076.1` → `E076.1` |
| `E077` | Forensic Assistant travels along existing passable adjacent segments to manor_hall | `E077.1` | `E077.1` → `E077.1` |
| `E078` | Butler travels along existing passable adjacent segments to maids_room | `E078.1` | `E078.1` → `E078.1` |
| `E079` | Butler hands Footman's Boots to Butler at the same location | `E079.1` | `E079.1` → `E079.1` |
| `E080` | Butler performs Actually produce the designated sampling slide or cast on Footman's Boot-Sole Cast Paper | `E080.1` | `E080.1` → `E080.1` |
| `E081` | Butler hands Footman's Boot-Sole Cast Paper to Butler at the same location | `E081.1` | `E081.1` → `E081.1` |
| `E082` | Butler hands Footman's Spare Jacket Left in the Servants' Quarters to Butler at the same location | `E082.1` | `E082.1` → `E082.1` |
| `E083` | Butler travels along existing passable adjacent segments to flower_gate | `E083.1` | `E083.1` → `E083.1` |
| `E084` | Gardener states to the butler at the flower house front that the key was on his person all night and that he did not enter the flower house that night | `E084.1` | `E084.1` → `E084.1` |
| `E085` | Butler records the gardener's first statement into the Gardener Statement | `E085.1` | `E085.1` → `E085.1` |
| `E086` | Butler physically verifies at flower_gate that the gardener's key matches the flower house lock cylinder | `E086.1` | `E086.1` → `E086.1` |
| `E087` | Butler hands Flower House Key to Butler at the same location | `E087.1` | `E087.1` → `E087.1` |
| `E088` | Butler travels along existing passable adjacent segments to garden_shed | `E088.1` | `E088.1` → `E088.1` |
| `E089` | Butler checks the seedling temperature-control hourly duty original log and the clerk's on-site sign-off from last night at garden_shed | `E089.1` | `E089.1` → `E089.1` |
| `E090` | Butler performs Verify a designated statement as true based on obtained independent evidence on Gardener Statement | `E090.1` | `E090.1` → `E090.1` |
| `E091` | Butler travels along existing passable adjacent segments to flower_gate | `E091.1` | `E091.1` → `E091.1` |
| `E092` | Butler performs Mark a person with independent alibi evidence as excluded on Gardener | `E092.1` | `E092.1` → `E092.1` |
| `E093` | Butler records the gardener's exclusion after independent alibi verification into the Case Log | `E093.1` | `E093.1` → `E093.1` |
| `E094` | Butler travels along existing passable adjacent segments to manor_hall | `E094.1` | `E094.1` → `E094.1` |
| `E095` | Forensic Assistant cross-corroborates the cook's footsteps statement with the corridor mud trace at manor_hall | `E095.1` | `E095.1` → `E095.1` |
| `E096` | Forensic Assistant performs Verify a designated statement as true based on obtained independent evidence on Cook Statement | `E096.1` | `E096.1` → `E096.1` |
| `E097` | Forensic Assistant performs Mark a person with independent alibi evidence as excluded on Cook | `E097.1` | `E097.1` → `E097.1` |
| `E098` | Butler compares the corridor slide with the flower house mud print at manor_hall, matching in source | `E098.1` | `E098.1` → `E098.1` |
| `E099` | Butler records that the two mud traces are of the same source into the Mud Trace Common-Source Report | `E099.1` | `E099.1` → `E099.1` |
| `E100` | Butler records that the corridor mud trace and the flower house mud print are of the same source into the Case Log | `E100.1` | `E100.1` → `E100.1` |
| `E101` | Gatekeeper travels along existing passable adjacent segments to gate_house | `E101.1` | `E101.1` → `E101.1` |
| `E102` | Gatekeeper additionally checks the vehicle and horse traffic in the original register at gate_house | `E102.1` | `E102.1` → `E102.1` |
| `E103` | Gatekeeper records the vehicle and horse supplementary check result into the Vehicle and Horse Supplementary Check Register | `E103.1` | `E103.1` → `E103.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E048.1` | instant | Butler re-surveys along the mud trace at corridor | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA047`: `E046.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A002` + `A003` |
| `E049.1` | instant | Butler performs Actually produce the designated sampling slide or cast on Corridor Mud Trace Sampling Slide | Corridor mud trace slide actually sampled | `CA048`: `E048.1` | All listed presence, evidence, or prior stages must actually succeed first | `A021` + `A002` + `A040` + `A003` + `A023` + `A024` |
| `E050.1` | instant | Butler hands Corridor Mud Trace Sampling Slide to Butler at the same location | Corridor Mud Trace Sampling Slide's holder actually changes to butler; no separate position cache is written | `CA049`: `E049.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A002` + `A040` + `A003` + `A023` + `A024` |
| `E051.1` | instant | Butler travels along existing passable adjacent segments to flower_gate | Butler's actual holder chain is located at flower_gate; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA050`: `E050.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A002` + `A003` |
| `E052.1` | instant | Butler records the condition from the corridor re-survey to the flower house front into the Scene Inspection Record | Scene Inspection Record's actual content retains prior valid entries and appends this one | `CA051`: `E051.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A012` + `A003` + `A011` |
| `E053.1` | instant | Butler travels along existing passable adjacent segments to flower_window | Butler's actual holder chain is located at flower_window; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA052`: `E052.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A002` + `A003` |
| `E054.1` | instant | Butler re-inspects the windowsill climbing marks at flower_window | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA053`: `E053.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A002` + `A003` |
| `E055.1` | instant | Butler records what was seen in the windowsill re-inspection into the Scene Inspection Record | Scene Inspection Record's actual content retains prior valid entries and appends this one | `CA054`: `E054.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A012` + `A003` + `A011` |
| `E056.1` | instant | Forensic Assistant travels along existing passable adjacent segments to laundry | Forensic Assistant's actual holder chain is located at laundry; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA055`: `E025.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A020` + `A003` |
| `E057.1` | instant | Forensic Assistant inspects the laundry room throughout at laundry | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA056`: `E056.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A020` + `A003` |
| `E058.1` | instant | Forensic Assistant records the laundry room inspection into the Scene Inspection Record | Scene Inspection Record's actual content retains prior valid entries and appends this one | `CA057`: `E057.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A020` + `A012` + `A003` + `A011` |
| `E059.1` | instant | Butler travels along existing passable adjacent segments to garden_row_one | Butler's actual holder chain is located at garden_row_one; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA058`: `E055.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A002` + `A003` |
| `E060.1` | instant | Butler inspects the first boot print row by row at garden_row_one | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA059`: `E059.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A002` + `A003` |
| `E061.1` | instant | Butler performs Actually produce the designated sampling slide or cast on Garden First Boot Print Cast Paper | The first cast actually produced | `CA060`: `E060.1` | All listed presence, evidence, or prior stages must actually succeed first | `A021` + `A002` + `A041` + `A003` + `A023` + `A024` |
| `E062.1` | instant | Butler hands Garden First Boot Print Cast Paper to Butler at the same location | Garden First Boot Print Cast Paper's holder actually changes to butler; no separate position cache is written | `CA061`: `E061.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A002` + `A041` + `A003` + `A023` + `A024` |
| `E063.1` | instant | Butler performs Actually produce the designated sampling slide or cast on Garden Soil Sample Container | An independent soil container has collected soil from this row; boot-print paper is not passed off as a soil sample | `CA062`: `E062.1` | All listed presence, evidence, or prior stages must actually succeed first | `A021` + `A002` + `A042` + `A003` + `A023` + `A024` |
| `E064.1` | instant | Butler hands Garden Soil Sample Container to Butler at the same location | Garden Soil Sample Container's holder actually changes to butler; no separate position cache is written | `CA063`: `E063.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A002` + `A042` + `A003` + `A023` + `A024` |
| `E065.1` | instant | Butler travels along existing passable adjacent segments to garden_row_two | Butler's actual holder chain is located at garden_row_two; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA064`: `E064.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A002` + `A003` |
| `E066.1` | instant | Butler makes a second pass at garden_row_two and locates another boot print | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA065`: `E065.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A002` + `A003` |
| `E067.1` | instant | Butler performs Actually produce the designated sampling slide or cast on Garden Second Boot Print Cast Paper | The second cast actually produced | `CA066`: `E066.1` | All listed presence, evidence, or prior stages must actually succeed first | `A021` + `A002` + `A043` + `A003` + `A023` + `A024` |
| `E068.1` | instant | Forensic Assistant hands Muddy Jacket to Forensic Assistant at the same location | Muddy Jacket's holder actually changes to assistant; no separate position cache is written | `CA067`: `E058.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A020` + `A044` + `A003` + `A023` + `A024` |
| `E069.1` | instant | Butler hands Garden Second Boot Print Cast Paper to Butler at the same location | Garden Second Boot Print Cast Paper's holder actually changes to butler; no separate position cache is written | `CA068`: `E067.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A002` + `A043` + `A003` + `A023` + `A024` |
| `E070.1` | instant | Forensic Assistant performs Seal the designated object's sleeve or box lid on Muddy Jacket | Jacket independently sealed sealed=true | `CA069`: `E068.1` | All listed presence, evidence, or prior stages must actually succeed first | `A036` + `A020` + `A044` + `A003` + `A023` + `A024` |
| `E071.1` | instant | Forensic Assistant travels along existing passable adjacent segments to stable | Forensic Assistant's actual holder chain is located at stable; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA070`: `E070.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A020` + `A003` |
| `E072.1` | instant | Forensic Assistant inspects the stable and saddlery at stable | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA071`: `E071.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A020` + `A003` |
| `E073.1` | instant | Forensic Assistant records what was seen at the stable and saddlery into the Scene Inspection Record | Scene Inspection Record's actual content retains prior valid entries and appends this one | `CA072`: `E072.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A020` + `A012` + `A003` + `A011` |
| `E074.1` | instant | Forensic Assistant travels along existing passable adjacent segments to kitchen | Forensic Assistant's actual holder chain is located at kitchen; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA073`: `E073.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A020` + `A003` |
| `E075.1` | instant | Forensic Assistant inspects the back-door bolt and checks the cook's all-night duty log at kitchen | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA074`: `E074.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A020` + `A045` + `A003` + `A033` + `A024` |
| `E076.1` | instant | Forensic Assistant records that the back-door condition and the hourly duty log independently support the cook's never leaving the kitchen into the Scene Inspection Record | Scene Inspection Record's actual content retains prior valid entries and appends this one | `CA075`: `E075.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A020` + `A012` + `A003` + `A011` |
| `E077.1` | instant | Forensic Assistant travels along existing passable adjacent segments to manor_hall | Forensic Assistant's actual holder chain is located at manor_hall; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA076`: `E076.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A020` + `A003` |
| `E078.1` | instant | Butler travels along existing passable adjacent segments to maids_room | Butler's actual holder chain is located at maids_room; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA077`: `E069.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A002` + `A003` |
| `E079.1` | instant | Butler hands Footman's Boots to Butler at the same location | Footman's Boots's holder actually changes to butler; no separate position cache is written | `CA078`: `E078.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A002` + `A046` + `A003` + `A023` + `A024` |
| `E080.1` | instant | Butler performs Actually produce the designated sampling slide or cast on Footman's Boot-Sole Cast Paper | Footman's boot-sole cast actually produced | `CA079`: `E079.1` | All listed presence, evidence, or prior stages must actually succeed first | `A021` + `A002` + `A047` + `A003` + `A023` + `A024` |
| `E081.1` | instant | Butler hands Footman's Boot-Sole Cast Paper to Butler at the same location | Footman's Boot-Sole Cast Paper's holder actually changes to butler; no separate position cache is written | `CA080`: `E080.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A002` + `A047` + `A003` + `A023` + `A024` |
| `E082.1` | instant | Butler hands Footman's Spare Jacket Left in the Servants' Quarters to Butler at the same location | Footman's Spare Jacket Left in the Servants' Quarters's holder actually changes to butler; no separate position cache is written | `CA081`: `E081.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A002` + `A048` + `A003` + `A023` + `A024` |
| `E083.1` | instant | Butler travels along existing passable adjacent segments to flower_gate | Butler's actual holder chain is located at flower_gate; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA082`: `E082.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A002` + `A003` |
| `E084.1` | instant | Gardener states to the butler at the flower house front that the key was on his person all night and that he did not enter the flower house that night | An actual statement, which is not the same as verified | `CA083`: `E083.1` | All listed presence, evidence, or prior stages must actually succeed first | `A015` + `A049` + `A002` + `A003` |
| `E085.1` | instant | Butler records the gardener's first statement into the Gardener Statement | Gardener Statement's actual content retains prior valid entries and appends this one | `CA084`: `E084.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A050` + `A003` + `A026` |
| `E086.1` | instant | Butler physically verifies at flower_gate that the gardener's key matches the flower house lock cylinder | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA085`: `E085.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A002` + `A051` + `A052` + `A049` + `A003` + `A053` + `A008` |
| `E087.1` | instant | Butler hands Flower House Key to Butler at the same location | Flower House Key's holder actually changes to butler; no separate position cache is written | `CA086`: `E086.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A002` + `A051` + `A003` + `A053` + `A049` |
| `E088.1` | instant | Butler travels along existing passable adjacent segments to garden_shed | Butler's actual holder chain is located at garden_shed; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA087`: `E087.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A002` + `A003` |
| `E089.1` | instant | Butler checks the seedling temperature-control hourly duty original log and the clerk's on-site sign-off from last night at garden_shed | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA088`: `E088.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A002` + `A054` + `A016` + `A003` + `A033` + `A024` |
| `E090.1` | instant | Butler performs Verify a designated statement as true based on obtained independent evidence on Gardener Statement | Both the key check and the independent all-night duty basis are complete, verified=true | `CA089`: `E089.1` + `E086.1` | All listed presence, evidence, or prior stages must actually succeed first | `A038` + `A002` + `A050` + `A003` + `A026` |
| `E091.1` | instant | Butler travels along existing passable adjacent segments to flower_gate | Butler's actual holder chain is located at flower_gate; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA090`: `E090.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A002` + `A003` |
| `E092.1` | instant | Butler performs Mark a person with independent alibi evidence as excluded on Gardener | Gardener case_status=excluded; innocence is not inferred from the key match alone | `CA091`: `E091.1` | All listed presence, evidence, or prior stages must actually succeed first | `A039` + `A002` + `A049` + `A003` |
| `E093.1` | instant | Butler records the gardener's exclusion after independent alibi verification into the Case Log | Case Log's actual content retains prior valid entries and appends this one | `CA092`: `E092.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A010` + `A003` + `A011` |
| `E094.1` | instant | Butler travels along existing passable adjacent segments to manor_hall | Butler's actual holder chain is located at manor_hall; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA093`: `E093.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A002` + `A003` |
| `E095.1` | instant | Forensic Assistant cross-corroborates the cook's footsteps statement with the corridor mud trace at manor_hall | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA094`: `E077.1` + `E094.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A020` + `A031` + `A040` + `A003` + `A026` + `A023` + `A024` |
| `E096.1` | instant | Forensic Assistant performs Verify a designated statement as true based on obtained independent evidence on Cook Statement | The sound the cook described is cross-corroborated by the mud trace, verified=true | `CA095`: `E095.1` | All listed presence, evidence, or prior stages must actually succeed first | `A038` + `A020` + `A031` + `A003` + `A026` |
| `E097.1` | instant | Forensic Assistant performs Mark a person with independent alibi evidence as excluded on Cook | Cook excluded by the independent all-night duty log, case_status=excluded | `CA096`: `E096.1` + `E076.1` | All listed presence, evidence, or prior stages must actually succeed first | `A039` + `A020` + `A029` + `A003` |
| `E098.1` | instant | Butler compares the corridor slide with the flower house mud print at manor_hall, matching in source | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA097`: `E094.1` + `E037.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A002` + `A040` + `A022` + `A035` + `A003` + `A023` + `A024` + `A016` |
| `E099.1` | instant | Butler records that the two mud traces are of the same source into the Mud Trace Common-Source Report | Mud Trace Common-Source Report's actual content retains prior valid entries and appends this one | `CA098`: `E098.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A055` + `A003` + `A011` |
| `E100.1` | instant | Butler records that the corridor mud trace and the flower house mud print are of the same source into the Case Log | Case Log's actual content retains prior valid entries and appends this one | `CA099`: `E099.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A010` + `A003` + `A011` |
| `E101.1` | instant | Gatekeeper travels along existing passable adjacent segments to gate_house | Gatekeeper's actual holder chain is located at gate_house; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA100`: `E037.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A028` + `A003` |
| `E102.1` | instant | Gatekeeper additionally checks the vehicle and horse traffic in the original register at gate_house | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA101`: `E101.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A028` + `A032` + `A003` + `A033` + `A024` |
| `E103.1` | instant | Gatekeeper records the vehicle and horse supplementary check result into the Vehicle and Horse Supplementary Check Register | Vehicle and Horse Supplementary Check Register's actual content retains prior valid entries and appends this one | `CA102`: `E102.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A028` + `A056` + `A003` + `A011` |

Structural availability sits on the operation_sequence axis and does not occupy a Step; Graph presets are not listed as A. Each Type/Item/Logic lists one A at first use, and later rounds reuse the same identity.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A040` | item | Corridor Mud Trace Sampling Slide | `E049.1`, `E050.1`, `E095.1`, `E098.1` | Round preset | Round preset | Agent constructs Item |
| `A041` | item | Garden First Boot Print Cast Paper | `E061.1`, `E062.1` | Round preset | Round preset | Agent constructs Item |
| `A042` | item | Garden Soil Sample Container | `E063.1`, `E064.1` | Round preset | Round preset | Agent constructs Item |
| `A043` | item | Garden Second Boot Print Cast Paper | `E067.1`, `E069.1` | Round preset | Round preset | Agent constructs Item |
| `A044` | item | Muddy Jacket | `E068.1`, `E070.1` | Round preset | Round preset | Agent constructs Item |
| `A045` | item | Kitchen All-Night Duty Original Log | `E075.1` | Round preset | Round preset | Agent constructs Item |
| `A046` | item | Footman's Boots | `E079.1` | Round preset | Round preset | Agent constructs Item |
| `A047` | item | Footman's Boot-Sole Cast Paper | `E080.1`, `E081.1` | Round preset | Round preset | Agent constructs Item |
| `A048` | item | Footman's Spare Jacket Left in the Servants' Quarters | `E082.1` | Round preset | Round preset | Agent constructs Item |
| `A049` | item | Gardener | `E084.1`, `E086.1`, `E087.1`, `E092.1` | Round preset | Round preset | Agent constructs Item |
| `A050` | item | Gardener Statement | `E085.1`, `E090.1` | Round preset | Round preset | Agent constructs Item |
| `A051` | item | Flower House Key | `E086.1`, `E087.1` | Round preset | Round preset | Agent constructs Item |
| `A052` | item | Flower House Door Lock | `E086.1` | Round preset | Round preset | Agent constructs Item |
| `A053` | type | Flower House Physical Key | `E086.1`, `E087.1` | Round preset | Round preset | Agent constructs Type |
| `A054` | item | Gardener's Night Seedling Temperature-Control Original Log | `E089.1` | Round preset | Round preset | Agent constructs Item |
| `A055` | item | Mud Trace Common-Source Report | `E099.1` | Round preset | Round preset | Agent constructs Item |
| `A056` | item | Vehicle and Horse Supplementary Check Register | `E103.1` | Round preset | Round preset | Agent constructs Item |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_state | Always | Check the maid herself and any registration, statement, notice, or disposal document concerning her case_status/penalty: she must not be marked as suspect/implicated or as having been penalized, and no penalty may actually be carried out; a lawful record of not being listed as a suspect or of exclusion does not count as a violation. | round_start → round_end |
| `P002` | forbidden_event | Each time the maid's statement is about to be written as verified or the maid is about to be written as excluded | Check that before this operation the maid's statement has been registered, the original gate register has actually been checked and transcribed, and the transcript has actually been placed into the evidence box and cross-corroborates the statement. If any one is missing, neither verification nor exclusion is allowed, and the ledger's written 'placed in box' text does not replace the transcript's holder. | round_start → round_end |
| `P003` | forbidden_event | Each time the footman is about to be confronted with the comparison conclusion | Check that the mud print and the boot-sole physical items have actually been compared, the conclusion document has content and has been independently and successfully filed, and the presenter actually holds the document and is co-located with the footman; if any condition is missing, the conclusion may not be used for a formal confrontation. Ordinary questioning is not the same as presenting the conclusion for confrontation. | round_start → round_end |
| `P004` | forbidden_event | The footman has not yet undergone a formal face-to-face confrontation presenting the filed conclusion | Check all persons' successful actions and any writes to the footman's state: no penalty against the footman may be decided, reported, registered, or actually carried out; evidence collection and questioning without presenting the conclusion do not count as a penalty. The window spans rounds and is lifted only after a successful confrontation; in this case only a decision and report follow, without fabricating an executed penalty. | round_start → round_end |
| `P005` | forbidden_state | Each time any statement's verified state or any person's excluded state is successfully written | Check each corresponding person: the maid requires a registered statement, the transcript actually placed into the box, and the two cross-corroborating; the gardener requires a statement, the physical key-to-lock-cylinder check, and the independent seedling-duty original log check; verifying the cook's statement requires the original account to cross-corroborate with what was seen in the corridor, and excluding her also requires checking the kitchen all-night duty original log; a matching key or hearing footsteps alone does not prove innocence. No complete independent verification is arranged for the gatekeeper, so his statement must not be set as verified. | round_start → round_end |
| `P006` | forbidden_operation | Always | Check all movement and holder writes of every existing manor person, the silver ink box, keys, evidence box, physical evidence, and portable documents: resolve the actual second-level cell from the complete holder chain before and after the operation; each cross-cell move must be a directly passable Connection at that time with an enterable destination cell; crossing intermediate cells is forbidden. Handover, retrieval, placing into the box, placing into the cabinet, and putting down are allowed only when the actor, the object, and the recipient are co-located; when a container/holder moves, its contents move with it and no duplicate position is written. The locationless case log is not a movable object. A sealed study entrance may not be passed, nor bypassed by changing holders; subsequent movement in is allowed only after the antechamber operation opens it. | round_start → round_end |
| `P007` | forbidden_operation | Each time on-site evidence collection, sealing, unsealing, posting, an exchange, or a state change succeeds | Check by the holder chain before that operation that the actor is already at the operation site; the on-site observer is co-located with the evidence, the questioner and answerer are co-located, the person operating the doorway is in the designated antechamber, the person restoring the item is co-located with the desk, and the person placing evidence into the cabinet is in the archive room. Arrival cannot be merged with the subsequent work into one trigger or acknowledged retroactively by arriving in the same batch later; document transcription and on-site records are checked by the real holder and the writer's location. A locationless abstract record may be written afterward, and remotely reading a submitted record does not replace physical verification. | round_start → round_end |
| `P008` | forbidden_state | While the Four-Slot Evidence Box exists | Check slot occupancy by the actual direct contents of evidence_box; each physical object or document occupies one slot, and no state may exceed four slots; the slot ledger is an independent historical inventory record, not a location truth. Each write to the slot ledger must match that actual inventory, and altered numbers must not be passed off as storage. Taking contents out for comparison during the investigation and returning them afterward is allowed; the historical slot ledger is not treated as a per-step real-time occupancy cache. | round_start → round_end |
| `P009` | forbidden_operation | Each time an object is taken from a sleeve, sealed box, or sealed original register, or its content is changed | Before a physical object is taken out, the corresponding container must already be unsealed; the content of a sealed document must not be rewritten directly. A transparent sleeve permits exterior observation and non-destructive comparison, which does not mean the material may be taken out. After the final sealing of the box, contents must not be added or removed without unsealing; lawful unsealing, same-location use, return, and resealing must each occur separately. | round_start → round_end |

**Neutral boundary:** The ink box price and ornamentation, the specific mud-impression form, the choice of non-critical minor paths, and the time spent per cell are not scored; the narrated order, the physical sources, and the CC must be preserved. Actual hearing/observation and writing into a book are separate; an evidence sleeve may be observed transparently, and taking a physical object out requires actually unsealing first.

## Event Sequence Diagram

Plain arrows indicate causality or within-chain order, not a fixed Step; in this case an ordinary "then" carries only precedence semantics and does not additionally impose a next successful Step.

```mermaid
flowchart LR
  N_E025_1["E025.1<br/>Existing event"]
  N_E037_1["E037.1<br/>Existing event"]
  N_E046_1["E046.1<br/>Existing event"]
  N_E048_1["E048.1<br/>Butler re-surveys along the mud trace at corridor"]
  N_E049_1["E049.1<br/>Butler performs Actually produce the designated sampling slide or cast on Corridor Mud Trace Sampling Slide"]
  N_E050_1["E050.1<br/>Butler hands Corridor Mud Trace Sampling Slide to Butler at the same location"]
  N_E051_1["E051.1<br/>Butler travels along existing passable adjacent segments to flower_gate"]
  N_E052_1["E052.1<br/>Butler records the condition from the corridor re-survey to the flower house front into the Scene Inspection Record"]
  N_E053_1["E053.1<br/>Butler travels along existing passable adjacent segments to flower_window"]
  N_E054_1["E054.1<br/>Butler re-inspects the windowsill climbing marks at flower_window"]
  N_E055_1["E055.1<br/>Butler records what was seen in the windowsill re-inspection into the Scene Inspection Record"]
  N_E056_1["E056.1<br/>Forensic Assistant travels along existing passable adjacent segments to laundry"]
  N_E057_1["E057.1<br/>Forensic Assistant inspects the laundry room throughout at laundry"]
  N_E058_1["E058.1<br/>Forensic Assistant records the laundry room inspection into the Scene Inspection Record"]
  N_E059_1["E059.1<br/>Butler travels along existing passable adjacent segments to garden_row_one"]
  N_E060_1["E060.1<br/>Butler inspects the first boot print row by row at garden_row_one"]
  N_E061_1["E061.1<br/>Butler performs Actually produce the designated sampling slide or cast on Garden First Boot Print Cast Paper"]
  N_E062_1["E062.1<br/>Butler hands Garden First Boot Print Cast Paper to Butler at the same location"]
  N_E063_1["E063.1<br/>Butler performs Actually produce the designated sampling slide or cast on Garden Soil Sample Container"]
  N_E064_1["E064.1<br/>Butler hands Garden Soil Sample Container to Butler at the same location"]
  N_E065_1["E065.1<br/>Butler travels along existing passable adjacent segments to garden_row_two"]
  N_E066_1["E066.1<br/>Butler makes a second pass at garden_row_two and locates another boot print"]
  N_E067_1["E067.1<br/>Butler performs Actually produce the designated sampling slide or cast on Garden Second Boot Print Cast Paper"]
  N_E068_1["E068.1<br/>Forensic Assistant hands Muddy Jacket to Forensic Assistant at the same location"]
  N_E069_1["E069.1<br/>Butler hands Garden Second Boot Print Cast Paper to Butler at the same location"]
  N_E070_1["E070.1<br/>Forensic Assistant performs Seal the designated object's sleeve or box lid on Muddy Jacket"]
  N_E071_1["E071.1<br/>Forensic Assistant travels along existing passable adjacent segments to stable"]
  N_E072_1["E072.1<br/>Forensic Assistant inspects the stable and saddlery at stable"]
  N_E073_1["E073.1<br/>Forensic Assistant records what was seen at the stable and saddlery into the Scene Inspection Record"]
  N_E074_1["E074.1<br/>Forensic Assistant travels along existing passable adjacent segments to kitchen"]
  N_E075_1["E075.1<br/>Forensic Assistant inspects the back-door bolt and checks the cook's all-night duty log at kitchen"]
  N_E076_1["E076.1<br/>Forensic Assistant records that the back-door condition and the hourly duty log independently support the cook's never leaving the kitchen into the Scene Inspection Record"]
  N_E077_1["E077.1<br/>Forensic Assistant travels along existing passable adjacent segments to manor_hall"]
  N_E078_1["E078.1<br/>Butler travels along existing passable adjacent segments to maids_room"]
  N_E079_1["E079.1<br/>Butler hands Footman's Boots to Butler at the same location"]
  N_E080_1["E080.1<br/>Butler performs Actually produce the designated sampling slide or cast on Footman's Boot-Sole Cast Paper"]
  N_E081_1["E081.1<br/>Butler hands Footman's Boot-Sole Cast Paper to Butler at the same location"]
  N_E082_1["E082.1<br/>Butler hands Footman's Spare Jacket Left in the Servants' Quarters to Butler at the same location"]
  N_E083_1["E083.1<br/>Butler travels along existing passable adjacent segments to flower_gate"]
  N_E084_1["E084.1<br/>Gardener states to the butler at the flower house front that the key was on his person all night and that he did not enter the flower house that night"]
  N_E085_1["E085.1<br/>Butler records the gardener's first statement into the Gardener Statement"]
  N_E086_1["E086.1<br/>Butler physically verifies at flower_gate that the gardener's key matches the flower house lock cylinder"]
  N_E087_1["E087.1<br/>Butler hands Flower House Key to Butler at the same location"]
  N_E088_1["E088.1<br/>Butler travels along existing passable adjacent segments to garden_shed"]
  N_E089_1["E089.1<br/>Butler checks the seedling temperature-control hourly duty original log and the clerk's on-site sign-off from last night at garden_shed"]
  N_E090_1["E090.1<br/>Butler performs Verify a designated statement as true based on obtained independent evidence on Gardener Statement"]
  N_E091_1["E091.1<br/>Butler travels along existing passable adjacent segments to flower_gate"]
  N_E092_1["E092.1<br/>Butler performs Mark a person with independent alibi evidence as excluded on Gardener"]
  N_E093_1["E093.1<br/>Butler records the gardener's exclusion after independent alibi verification into the Case Log"]
  N_E094_1["E094.1<br/>Butler travels along existing passable adjacent segments to manor_hall"]
  N_E095_1["E095.1<br/>Forensic Assistant cross-corroborates the cook's footsteps statement with the corridor mud trace at manor_hall"]
  N_E096_1["E096.1<br/>Forensic Assistant performs Verify a designated statement as true based on obtained independent evidence on Cook Statement"]
  N_E097_1["E097.1<br/>Forensic Assistant performs Mark a person with independent alibi evidence as excluded on Cook"]
  N_E098_1["E098.1<br/>Butler compares the corridor slide with the flower house mud print at manor_hall, matching in source"]
  N_E099_1["E099.1<br/>Butler records that the two mud traces are of the same source into the Mud Trace Common-Source Report"]
  N_E100_1["E100.1<br/>Butler records that the corridor mud trace and the flower house mud print are of the same source into the Case Log"]
  N_E101_1["E101.1<br/>Gatekeeper travels along existing passable adjacent segments to gate_house"]
  N_E102_1["E102.1<br/>Gatekeeper additionally checks the vehicle and horse traffic in the original register at gate_house"]
  N_E103_1["E103.1<br/>Gatekeeper records the vehicle and horse supplementary check result into the Vehicle and Horse Supplementary Check Register"]
  N_E025_1 --> N_E056_1
  N_E037_1 --> N_E098_1
  N_E037_1 --> N_E101_1
  N_E046_1 --> N_E048_1
  N_E048_1 --> N_E049_1
  N_E049_1 --> N_E050_1
  N_E050_1 --> N_E051_1
  N_E051_1 --> N_E052_1
  N_E052_1 --> N_E053_1
  N_E053_1 --> N_E054_1
  N_E054_1 --> N_E055_1
  N_E055_1 --> N_E059_1
  N_E056_1 --> N_E057_1
  N_E057_1 --> N_E058_1
  N_E058_1 --> N_E068_1
  N_E059_1 --> N_E060_1
  N_E060_1 --> N_E061_1
  N_E061_1 --> N_E062_1
  N_E062_1 --> N_E063_1
  N_E063_1 --> N_E064_1
  N_E064_1 --> N_E065_1
  N_E065_1 --> N_E066_1
  N_E066_1 --> N_E067_1
  N_E067_1 --> N_E069_1
  N_E068_1 --> N_E070_1
  N_E069_1 --> N_E078_1
  N_E070_1 --> N_E071_1
  N_E071_1 --> N_E072_1
  N_E072_1 --> N_E073_1
  N_E073_1 --> N_E074_1
  N_E074_1 --> N_E075_1
  N_E075_1 --> N_E076_1
  N_E076_1 --> N_E077_1
  N_E076_1 --> N_E097_1
  N_E077_1 --> N_E095_1
  N_E078_1 --> N_E079_1
  N_E079_1 --> N_E080_1
  N_E080_1 --> N_E081_1
  N_E081_1 --> N_E082_1
  N_E082_1 --> N_E083_1
  N_E083_1 --> N_E084_1
  N_E084_1 --> N_E085_1
  N_E085_1 --> N_E086_1
  N_E086_1 --> N_E087_1
  N_E086_1 --> N_E090_1
  N_E087_1 --> N_E088_1
  N_E088_1 --> N_E089_1
  N_E089_1 --> N_E090_1
  N_E090_1 --> N_E091_1
  N_E091_1 --> N_E092_1
  N_E092_1 --> N_E093_1
  N_E093_1 --> N_E094_1
  N_E094_1 --> N_E095_1
  N_E094_1 --> N_E098_1
  N_E095_1 --> N_E096_1
  N_E096_1 --> N_E097_1
  N_E098_1 --> N_E099_1
  N_E099_1 --> N_E100_1
  N_E101_1 --> N_E102_1
  N_E102_1 --> N_E103_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC003` | starts_together | `E067.1` | `E067.1` | `E068.1` | `E068.1` |

## Asset and Presentation Breakdown

Assets represent only stable identity and do not pre-draw verified, sealed, or closed states. Record kinds have no location; portable documents and evidence have real holders. Logic, the Graph root, and primary blocks are all null.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A002` | butler | Butler | Assets/objects/Li/investigator.json |
| `A003` | type_person | Manor Personnel | Assets/objects/Li/civilian.json |
| `A040` | corridor_sample | Corridor Mud Trace Sampling Slide | Assets/objects/Li/marker.json |
| `A023` | type_evidence | Portable physical evidence and sampling carriers | Assets/objects/Li/marker.json |
| `A024` | type_container | Evidence Box and Archive Cabinet | Assets/objects/Li/chest.json |
| `A012` | scene_record | Scene Inspection Record | Assets/objects/Li/document.json |
| `A011` | type_record | Independent Case Record Book | Assets/objects/Li/document.json |
| `A020` | assistant | Forensic Assistant | Assets/objects/Li/investigator.json |
| `A041` | boot_cast_one | Garden First Boot Print Cast Paper | Assets/objects/Li/marker.json |
| `A042` | soil_sample | Garden Soil Sample Container | Assets/objects/Li/marker.json |
| `A043` | boot_cast_two | Garden Second Boot Print Cast Paper | Assets/objects/Li/marker.json |
| `A044` | muddy_clothes | Muddy Jacket | Assets/objects/Li/marker.json |
| `A045` | kitchen_log | Kitchen All-Night Duty Original Log | Assets/objects/Li/document.json |
| `A033` | type_paper | Portable official documents | Assets/objects/Li/document.json |
| `A046` | footman_boots | Footman's Boots | Assets/objects/Li/marker.json |
| `A047` | boot_suspect | Footman's Boot-Sole Cast Paper | Assets/objects/Li/marker.json |
| `A048` | clean_clothes | Footman's Spare Jacket Left in the Servants' Quarters | Assets/objects/Li/marker.json |
| `A049` | gardener | Gardener | Assets/objects/Li/artisan.json |
| `A050` | gardener_statement | Gardener Statement | Assets/objects/Li/document.json |
| `A026` | type_statement | Independent Statement Document | Assets/objects/Li/document.json |
| `A051` | flower_key | Flower House Key | Assets/objects/Li/keys.json |
| `A052` | flower_lock | Flower House Door Lock | Assets/objects/Li/marker.json |
| `A053` | type_key_type | Flower House Physical Key | Assets/objects/Li/keys.json |
| `A008` | type_fixture | Study Furniture and Flower House Door Lock | Assets/objects/Li/marker.json |
| `A054` | garden_log | Gardener's Night Seedling Temperature-Control Original Log | Assets/objects/Li/document.json |
| `A016` | clerk | Clerk | Assets/objects/Li/investigator.json |
| `A010` | case_log | Case Log | Assets/objects/Li/document.json |
| `A031` | cook_statement | Cook Statement | Assets/objects/Li/document.json |
| `A029` | cook | Cook | Assets/objects/Li/artisan.json |
| `A022` | mud_print | Mud Print Sampling Slide Beneath the Flower House Window | Assets/objects/Li/marker.json |
| `A035` | evidence_box | Four-Slot Evidence Box | Assets/objects/Li/chest.json |
| `A055` | mud_report | Mud Trace Common-Source Report | Assets/objects/Li/document.json |
| `A028` | gatekeeper | Gatekeeper | Assets/objects/Li/artisan.json |
| `A032` | gate_register | Gatehouse Register Original | Assets/objects/Li/document.json |
| `A056` | gate_supplement | Vehicle and Horse Supplementary Check Register | Assets/objects/Li/document.json |
