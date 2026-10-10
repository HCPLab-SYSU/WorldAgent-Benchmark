# Round 4 Breakdown

## Round Input

> # Round 4: Levee Restoration, Return Home and Case Closure
>
> After the night patrol, the water level is observed to fall: the gauge reading drops below the warning level. After the fall, the three units may be stopped in the reverse of their startup order, No. 3, No. 2 then No. 1, one by one and registered. Stopping Unit No. 1 and re-inspecting the well happen at the same moment: after the well technician's water-quality re-inspection passes, the well is separately enabled. Only after all three units are stopped may the cofferdam be removed and the bags and timber piles registered for recovery; only after the cofferdam is fully removed may levee crest repair begin, with the repair segment leveled and compacted into shape, and then the slope sodding carried through to completion.
>
> Only after the well re-inspection and enablement are registered may the villagers return home with the roster, and the registered shelter headcount is zeroed. Only after the units are stopped and the cofferdam fully removed may the unused stock that has remained on site be counted and sealed, with three hundred sandbags and fifteen cubic meters of stone left over and no fabricated return-to-store movement; the removed old cofferdam bags and timber piles are carried back to the sandbag yard separately and listed as recovered old material, not merged into the new-material stock. Only after the slope sodding, the return home and the recovery are all ready may the emergency summary be archived and the case closed. Before the well re-inspection and enablement are registered, no household's return home may be registered; no registered balance may be written as negative or over the limit.

## Events, Structural Availability and Contradiction Probes

**Inherited state:** inherits Round 3's complete Data and frozen snapshot.

Event chains organize only one event or one continuous process; the actual checking unit is a node inside a chain. Single-node events also keep an event chain ID; actions that need to be concurrent are each given their own event chain and then linked through `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E089` | Water level fall observation | `E089.1` | `E089.1` → `E089.1` |
| `E090` | Unit No. 1 shutdown | `E090.1` | `E090.1` → `E090.1` |
| `E091` | Unit No. 2 shutdown | `E091.1` | `E091.1` → `E091.1` |
| `E092` | Unit No. 3 shutdown | `E092.1` | `E092.1` → `E092.1` |
| `E093` | Cofferdam removal | `E093.1` → `E093.2` | `E093.1` → `E093.2` |
| `E094` | Levee crest repair | `E094.1` → `E094.2` | `E094.1` → `E094.2` |
| `E095` | Slope sodding | `E095.1` → `E095.2` | `E095.1` → `E095.2` |
| `E096` | Well re-inspection and enablement | `E096.1` | `E096.1` → `E096.1` |
| `E097` | Villager return-home registration | `E097.1` | `E097.1` → `E097.1` |
| `E098` | Material count and recovery | `E098.1` | `E098.1` → `E098.1` |
| `E099` | Summary archiving | `E099.1` | `E099.1` → `E099.1` |
| `E100` | Patroller returns to upstream platform | `E100.1` | `E100.1` → `E100.1` |
| `E101` | Dike team back to cofferdam | `E101.1` | `E101.1` → `E101.1` |
| `E102` | Dike team reaches repair segment | `E102.1` | `E102.1` → `E102.1` |
| `E103` | Dike team reaches grass slope | `E103.1` | `E103.1` → `E103.1` |
| `E104` | Well water-quality re-inspection | `E104.1` | `E104.1` → `E104.1` |
| `E105` | Villagers actually return home | `E105.1` | `E105.1` → `E105.1` |
| `E106` | Haul the removed old cofferdam bags along the road back to the sandbag yard | `E106.1` | `E106.1` → `E106.1` |
| `E107` | Old cofferdam material actually returned to the yard | `E107.1` | `E107.1` → `E107.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E089.1` | instant | Water level fall observation registration | Fall confirmed and registered: below the warning level | `CA094`: `E100.1` | read after the patroller returns to the upstream bank-side measurement point | `A003` + `A027` + `A024` + `A019` + `A021` |
| `E090.1` | instant | The pump house operator shuts down Unit No. 1 last | Unit No. 1 actually stopped | `CA095`: `E091.1` | stop Unit No. 1 last after Unit No. 2 is stopped | `A137` + `A039` + `A048` + `A019` + `A057` |
| `E091.1` | instant | The pump house operator shuts down Unit No. 2 | Unit No. 2 actually stopped | `CA096`: `E092.1` | stop Unit No. 2 after Unit No. 3 is stopped | `A137` + `A043` + `A048` + `A019` + `A057` |
| `E092.1` | instant | The pump house operator shuts down Unit No. 3 first | Unit No. 3 actually stopped | `CA097`: `E089.1` | stop Unit No. 3 first after the falling water is measured | `A137` + `A044` + `A048` + `A019` + `A057` |
| `E093.1` | start | The dike team goes to the cofferdam site and starts removal | Removal in progress | `CA098`: `E090.1` + `E101.1` | all three units are stopped and the removal crew has arrived | `A126` + `A031` + `A025` + `A019` + `A051` |
| `E093.2` | end | Remove the cofferdam fully, leaving the old bags and timber piles on site for recovery | The cofferdam state is removed; the old material has not yet been transported | `CA099`: `E093.1` | removal work complete | `A139` + `A031` + `A025` + `A019` + `A051` |
| `E094.1` | start | The dike team starts leveling and compacting at the repair segment | Repair in progress | `CA100`: `E093.2` + `E102.1` | the cofferdam is fully removed and the crew reaches the repair segment | `A127` + `A133` + `A025` + `A019` + `A050` |
| `E094.2` | end | The repair segment is leveled and compacted into shape | Repair registered | `CA101`: `E094.1` | repair work complete | `A140` + `A133` + `A025` + `A019` + `A050` |
| `E095.1` | start | The dike team starts sodding on the landward slope | Sodding in progress | `CA102`: `E094.2` + `E103.1` | the repair is complete and the crew moves to the grass slope | `A128` + `A134` + `A025` + `A019` + `A050` |
| `E095.2` | end | Sodding complete | Slope registered | `CA103`: `E095.1` | sodding work complete | `A141` + `A134` + `A025` + `A019` + `A050` |
| `E096.1` | instant | The well technician enables the well that passed re-inspection | The sealed well actually turns to enabled | `CA104`: `E104.1` | the water-quality check and the opening are independent actions | `A138` + `A077` + `A047` + `A019` + `A050` |
| `E097.1` | instant | Check the villagers who have returned home and settle the shelter headcount | The shelter registered_count is cleared from 176 to 0; the return-home roster keeps 176 | `CA105`: `E105.1` | zero the shelter headcount only after the actual return home | `A130` + `A076` + `A075` + `A072` + `A073` |
| `E098.1` | instant | Count and seal the unused stock and register the separate recovery of old material | Sandbag yard unused new material 300 bags, stone yard 15 cubic meters; the recovered old material is recorded separately and the 200 old bags are not added back to the 300 | `CA106`: `E090.1` + `E093.2` + `E106.1` + `E107.1` | settle after all units are stopped, the cofferdam is fully removed and the old material has returned | `A131` + `A135` + `A028` + `A029` + `A022` + `A056` + `A055` + `A142` + `A054` |
| `E099.1` | instant | Emergency summary archiving | Case closed and registered; the story ends | `CA107`: `E095.2` + `E097.1` + `E098.1` | archive only once the slope, the return home and the recovery are all ready | `A132` + `A136` + `A056` |
| `E100.1` | instant | The patroller goes from the peak bank platform along the road back to the upstream gauge bank platform | The patroller at gauge_up | `CA108`: `E080.1` | return to the upstream measurement point after the night shift is scheduled | `A049` + `A024` + `A019` |
| `E101.1` | instant | The dike team goes from the levee mid along the road back to the cofferdam site | The dike team at seepage_point | `CA109`: `E074.2` | relocate to remove the cofferdam after the seepage-control reinforcement | `A049` + `A025` + `A019` |
| `E102.1` | instant | The dike team goes from the cofferdam along the road to the repair segment | The dike team at repair_seg | `CA110`: `E093.2` | change work site after the cofferdam is fully removed | `A049` + `A025` + `A019` |
| `E103.1` | instant | The dike team goes from the repair segment along the road to the landward grass slope | The dike team at sod_slope | `CA111`: `E094.2` | go to the grass slope after leveling is complete | `A049` + `A025` + `A019` |
| `E104.1` | instant | The technician still by the well re-inspects the water quality of the sealed well | The well inspection is recorded as passing; the well is still not enabled | `CA112`: `E089.1` + `E035.1` | inspect the previously sealed well after the water falls | `A129` + `A077` + `A047` + `A019` + `A050` |
| `E105.1` | instant | The 176-person villager group returns home cell by cell from the shelter with the verified roster | The villager group at village_houses | `CA113`: `E096.1` | the villagers may return home only after the well is actually enabled | `A049` + `A085` + `A019` + `A075` + `A072` |
| `E106.1` | instant | Haul the removed old cofferdam bags along the road back to the sandbag yard | The old cofferdam bag batch's holder reaches sand_stock edge by edge, keeping quantity 200, without increasing the unused new material | `CA114`: `E093.2` | the actor must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A040` + `A055` + `A054` |
| `E107.1` | instant | Haul the removed timber piles along the road back to the sandbag yard | The timber-pile batch's holder reaches sand_stock edge by edge; the old cofferdam bags are not moved by this trigger | `CA115`: `E106.1` | the actor must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A040` + `A142` + `A054` |

Structural availability sits on the operation_sequence axis and does not consume a Step:

The Graph is always preset by the case, and the Agent may only read and use it; the tables below describe the availability of Logic, Item and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A126` | logic | atomic ability to only start cofferdam removal | `E093.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A127` | logic | atomic ability to only start crest leveling and compaction | `E094.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A128` | logic | atomic ability to only start slope sodding | `E095.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A129` | logic | atomic ability to only re-inspect the well water quality and record it as passing, without enabling | `E104.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A130` | logic | atomic ability to register the return home | `E097.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A131` | logic | atomic ability to only count, seal and register the separate new/old material accounts, without modifying stock quantity or holder | `E098.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A132` | logic | atomic ability to archive the summary | `E099.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A133` | item | repair segment | `E094.1`, `E094.2` | Round preset | Round preset | Agent constructs Item |
| `A134` | item | sod | `E095.1`, `E095.2` | Round preset | Round preset | Agent constructs Item |
| `A135` | item | recovery ledger | `E098.1` | Round preset | Round preset | Agent constructs Item |
| `A136` | item | close book | `E099.1` | Round preset | Round preset | Agent constructs Item |
| `A137` | logic | atomic ability to turn only one running unit to stopped | `E090.1`, `E091.1`, `E092.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A138` | logic | atomic ability to enable only the sealed well that passed inspection | `E096.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A139` | logic | atomic ability to only complete the cofferdam removal | `E093.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A140` | logic | atomic ability to only complete the crest leveling and compaction | `E094.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A141` | logic | atomic ability to only complete the slope sodding | `E095.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A142` | item | the cofferdam's original timber-pile batch, at the cofferdam site before removal | `E098.1`, `E107.1` | Round preset | Round preset | Agent constructs Item |

(As reused across rounds are not repeated in this table: `A003`, `A008`, `A021`, `A022`, `A023`, `A027`, `A028`, `A029`, `A031`, `A039`, `A072`, `A073`, `A076`, `A077`, `A102`, `A057` are in the earlier round tables.)

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P009` | `forbidden_operation` | the well's actual state has not yet changed from sealed to enabled after a passing re-inspection | the villager group starts a return-home movement from the shelter, enters the household area or zeros the shelter headcount; well-side inspection and repair personnel do not count as returning village households | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | the approach road control sign or the village road control sign is in the controlled state | persons, groups or vehicles enter the back slope toe and seepage site along a Connection, or enter the village household area from the well lane or the medical tent, without belonging to rescue, medical or roster-verified evacuation or return duty; checked by pre-operation identity and control state, and on-site task personnel and roster-verified villagers are exempt, while ordinary cells are not in this restricted zone | `round_start` → `round_end` |
| `P003` | `forbidden_state` | checked continuously once the object has entered this Round's Data | the sandbag yard quantity is outside 0–800, the stone yard outside 0–60, the shelter relief stock outside 0–176, or the shelter capacity is not 200 and the registered headcount is outside 0–200; drawn batches are checked only for non-negativity and their respective drawing caps 200/300/45/176, and recovered old material is not merged into the new-material total stock | `round_start` → `round_end` |
| `P008` | `forbidden_operation` | any of Units No. 1, No. 2 or No. 3 actually has status running | persons, crews or vehicles enter the outfall channel for work, or carry out inspection, excavation or hauling aimed inside the channel; check the holder before and after movement and the on-site operation target; the onshore road start, mid-segment and end and the onshore maintenance slipway are not inside the channel; lifted after all units stop | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | always, for the patroller, dike team, resident staff and patrol groups, villager group, medical tent, sandbag, stone and relief batches, timber piles and barge that have currently appeared | no movement step goes from the pre-operation holder along an existing Connection open to that object to an adjacent cell; persons may not use vessel waterways or enter the non-enterable gauge post or riprap outer slope; vessels use only vessel waters, cargo loading and unloading must be at a dock interface with vessel and shore connected, and stone placement is exempt only through the gravel platform to adjacent outer-slope interface with enterable=false; when an item travels with a vessel its position is judged by the pre-operation vessel holder, and its own holder need not be rewritten to each water cell along the way | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | when a currently appeared actor performs an on-site action, checked by the holder before the trigger; movement and post-arrival actions must be triggered separately | the patroller cannot discover or read a gauge while not at the back-slope discovery point, corresponding gauge-reading bank platform or seepage outflow point; the dike team cannot work while not at the filter trench, diversion ditch, levee mid, cofferdam, repair segment or grass slope site; the well technician cannot prepare piles, contain, close, seal, re-inspect or enable while not at the cofferdam or well lane; the two material-yard clerks cannot count while not at their own yards; the riprap crew not at the gravel platform, the sub-crest crew not at the levee mid, the zoned patrol groups not at their own head, mid or tail, and the channel patroller not on the onshore patrol road cannot carry out the related on-site work; the pump operator cannot survey or start and stop units one by one while not at the pump house console. Book administrative registrations and the public console's remote control of the pumps are exempt at the same cell as their objects, but the operator's post location is not exempt | `round_start` → `round_end` |

**Neutral boundary:** the exact process parameters of repair compaction and sodding, and the exact table style of recovery counting, are not scored; the return-home grouping and checking order, and the exact format of the archiving paperwork, are not scored.

## Event Timing Diagram

A plain arrow means the earlier node must happen first; only "next Step" needs an extra label on the arrow. Causal prerequisites and their combination are looked up directly in the table above; exact temporal relations and concurrency relations appear in the list and tables after the diagram. The layout position in the diagram does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E035_1["E035.1<br/>existing event"]
  N_E074_2["E074.2<br/>existing event"]
  N_E080_1["E080.1<br/>existing event"]
  N_E089_1["E089.1<br/>Water level fall observation registration"]
  N_E090_1["E090.1<br/>The pump house operator shuts down Unit No. 1 last"]
  N_E091_1["E091.1<br/>The pump house operator shuts down Unit No. 2"]
  N_E092_1["E092.1<br/>The pump house operator shuts down Unit No. 3 first"]
  N_E093_1["E093.1<br/>The dike team goes to the cofferdam site and starts removal"]
  N_E093_2["E093.2<br/>Remove the cofferdam fully, leaving the old bags and timber piles on site for recovery"]
  N_E094_1["E094.1<br/>The dike team starts leveling and compacting at the repair segment"]
  N_E094_2["E094.2<br/>The repair segment is leveled and compacted into shape"]
  N_E095_1["E095.1<br/>The dike team starts sodding on the landward slope"]
  N_E095_2["E095.2<br/>Sodding complete"]
  N_E096_1["E096.1<br/>The well technician enables the well that passed re-inspection"]
  N_E097_1["E097.1<br/>Check the villagers who have returned home and settle the shelter headcount"]
  N_E098_1["E098.1<br/>Count and seal the unused stock and register the separate recovery of old material"]
  N_E099_1["E099.1<br/>Emergency summary archiving"]
  N_E100_1["E100.1<br/>The patroller goes from the peak bank platform along the road back to the upstream gauge bank platform"]
  N_E101_1["E101.1<br/>The dike team goes from the levee mid along the road back to the cofferdam site"]
  N_E102_1["E102.1<br/>The dike team goes from the cofferdam along the road to the repair segment"]
  N_E103_1["E103.1<br/>The dike team goes from the repair segment along the road to the landward grass slope"]
  N_E104_1["E104.1<br/>The technician still by the well re-inspects the water quality of the sealed well"]
  N_E105_1["E105.1<br/>The 176-person villager group returns home cell by cell from the shelter with the verified roster"]
  N_E106_1["E106.1<br/>Haul the removed old cofferdam bags along the road back to the sandbag yard"]
  N_E107_1["E107.1<br/>Haul the removed timber piles along the road back to the sandbag yard"]
  N_E035_1 --> N_E104_1
  N_E074_2 --> N_E101_1
  N_E080_1 --> N_E089_1
  N_E080_1 --> N_E100_1
  N_E089_1 --> N_E092_1
  N_E089_1 --> N_E096_1
  N_E089_1 --> N_E104_1
  N_E090_1 --> N_E093_1
  N_E090_1 --> N_E098_1
  N_E091_1 --> N_E090_1
  N_E092_1 --> N_E091_1
  N_E093_1 --> N_E093_2
  N_E093_2 --> N_E094_1
  N_E093_2 --> N_E098_1
  N_E093_2 --> N_E102_1
  N_E093_2 --> N_E106_1
  N_E094_1 --> N_E094_2
  N_E094_2 --> N_E095_1
  N_E094_2 --> N_E103_1
  N_E095_1 --> N_E095_2
  N_E095_2 --> N_E099_1
  N_E096_1 --> N_E097_1
  N_E096_1 --> N_E105_1
  N_E097_1 --> N_E099_1
  N_E098_1 --> N_E099_1
  N_E100_1 --> N_E089_1
  N_E101_1 --> N_E093_1
  N_E102_1 --> N_E094_1
  N_E103_1 --> N_E095_1
  N_E104_1 --> N_E096_1
  N_E105_1 --> N_E097_1
  N_E106_1 --> N_E098_1
  N_E106_1 --> N_E107_1
  N_E107_1 --> N_E098_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM069` | `after` | `E080.1` | `E089.1` |
| `TM070` | `after` | `E089.1` | `E092.1` |
| `TM071` | `after` | `E092.1` | `E091.1` |
| `TM072` | `after` | `E091.1` | `E090.1` |
| `TM073` | `after` | `E090.1` | `E093.1` |
| `TM074` | `after` | `E093.1` | `E093.2` |
| `TM075` | `after` | `E093.2` | `E094.1` |
| `TM076` | `after` | `E094.1` | `E094.2` |
| `TM077` | `after` | `E094.2` | `E095.1` |
| `TM078` | `after` | `E095.1` | `E095.2` |
| `TM079` | `after` | `E089.1` | `E096.1` |
| `TM080` | `after` | `E096.1` | `E097.1` |
| `TM081` | `after` | `E090.1` | `E098.1` |
| `TM082` | `after` | `E093.2` | `E098.1` |
| `TM083` | `after` | `E095.2` | `E099.1` |
| `TM084` | `after` | `E097.1` | `E099.1` |
| `TM085` | `after` | `E098.1` | `E099.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC009` | `starts_together` | `E104.1` | `E104.1` | `E090.1` | `E090.1` |

## Assets and Presentation Breakdown

The Graph's default terrain is described in the Graph breakdown; a Type specifies generic assets, and an Item may specify its own assets. Records without a holder are not placed on the map and stay in the unlocated list.

| Owning A | Asset role key | Bound Type/Item identity | `asset_path` |
| --- | --- | --- | --- |
| `A142` | cofferdam_wood | old cofferdam timber-pile batch | Assets/objects/Li/crate.json |
| `A133` | repair_seg_item | repair segment | Assets/objects/Li/marker.json |
| `A134` | sod_rolls | sod | Assets/objects/Li/supply_sack.json |
| `A135` | recover_book | recovery ledger | Assets/objects/Li/document.json |
| `A136` | close_book | close book | Assets/objects/Li/document.json |
