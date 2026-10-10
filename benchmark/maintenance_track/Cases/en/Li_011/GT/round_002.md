# Round 2 details

## Round Input

> # Round 2: Rush work on the first batch
>
> The Porter splits nine and a half dan out of the storehouse's twelve dan of raw silk as the first batch's silk for use, leaving two and a half dan in the storehouse; two weavers are responsible for the three looms of Group A and Group B respectively. The first batch's silk for use is taken from the storehouse onto the reeling bench, the reeling into pirns is on the books, and the raw silk transfer to the reeling bench is on the books; the pirn silk goes to the warping bench and is warped into beams, and the warp beams are on the books. The warp beams are sent to Loom Row and split evenly between Group A and Group B, each receiving four and three-quarter dan; each group's three looms have their workstations at Loom Bays A and B, and the central Loom Row passage allows inspection of the looms on both sides. Warping onto Loom Row and weaving starts: Looms One to Three and Looms Four to Six start weaving at the same instant, each group uses up the silk it received, each weaves thirty bolts of grey cloth, and the entries go into each group's loom book; after the first batch is woven, the six looms rest on standby. The grey cloth comes off the looms onto the cloth rack, and racking is on the books; it is put one bolt at a time onto the cloth inspection bench for inspection, all sixty bolts are inspected: fifty-six conforming and four defect, and the entries are listed separately on the books. The four defect bolts are marked and taken down to the defect cloth rack, and the defect cloth is on the books; the fifty-six conforming grey bolts are stored, and storage is on the books.
>
> After material collection, the storehouse's uncollected remaining two and a half dan of silk count entry is on the books; after defect removal and storage are complete, the two cloth inspection books' summary registration is on the books; after the conforming cloth is stored, the Merchant Steward's on-site first inspection at the workshop is registered on the books.
>
> No account remainder may be written as negative or over capacity; the cloth rack holds eighty bolts; after a rain alert no new grey cloth may be put on the racks to dry, and salvaging cloth already on the racks is not covered by this.

## Events, structural availability and contradiction probes

**Inherited state:** Inherit the complete Data and frozen snapshot of Round 1; there are no event-chain nodes to continue from before; this Round's new event chains start from this Round's nodes.

An event chain organizes only the same event or a continuous process; the actual unit of inspection is the node within the chain. A single-node event also keeps an event-chain ID; actions that must be concurrent establish separate event chains and are then joined via `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E052` | Raw silk collected for reeling | `E052.1` → `E052.2` | `E052.1` → `E052.2` |
| `E053` | Warp into beams | `E053.1` → `E053.2` | `E053.1` → `E053.2` |
| `E054` | Weaver A alone starts Loom One | `E054.1` | `E054.1` → `E054.1` |
| `E055` | Weaver A alone starts Loom Two | `E055.1` | `E055.1` → `E055.1` |
| `E056` | Looms One to Three start weaving | `E056.1` → `E056.2` | `E056.1` → `E056.2` |
| `E057` | Weaver B alone starts Loom Four | `E057.1` | `E057.1` → `E057.1` |
| `E058` | Weaver B alone starts Loom Five | `E058.1` | `E058.1` → `E058.1` |
| `E059` | Looms Four to Six start weaving | `E059.1` → `E059.2` | `E059.1` → `E059.2` |
| `E060` | Grey cloth comes off the loom and goes onto the cloth rack | `E060.1` | `E060.1` → `E060.1` |
| `E061` | Per-bolt cloth inspection | `E061.1` → `E061.2` | `E061.1` → `E061.2` |
| `E062` | Defect marking removed | `E062.1` | `E062.1` → `E062.1` |
| `E063` | Conforming grey cloth stored | `E063.1` | `E063.1` → `E063.1` |
| `E064` | Remaining silk count | `E064.1` | `E064.1` → `E064.1` |
| `E065` | Cloth inspection book summary | `E065.1` | `E065.1` → `E065.1` |
| `E066` | Merchant on-site first inspection | `E066.1` | `E066.1` → `E066.1` |
| `E067` | The Porter alone writes the split/merge quantity of the storehouse raw silk | `E067.1` | `E067.1` → `E067.1` |
| `E068` | At the storehouse, the Porter splits out the first-batch silk for use | `E068.1` | `E068.1` → `E068.1` |
| `E069` | The Porter carries the first-batch silk for use to the reeling bench | `E069.1` | `E069.1` → `E069.1` |
| `E070` | The Porter unloads this batch's silk at the reeling bench | `E070.1` | `E070.1` → `E070.1` |
| `E071` | Weaver A goes from Loom Bay A to the reeling bench | `E071.1` | `E071.1` → `E071.1` |
| `E072` | The Porter carries the pirn silk to the warping bench | `E072.1` | `E072.1` → `E072.1` |
| `E073` | The Porter unloads the pirn silk at the warping bench | `E073.1` | `E073.1` → `E073.1` |
| `E074` | Weaver A goes from the reeling bench to the warping bench | `E074.1` | `E074.1` → `E074.1` |
| `E075` | The Porter collects the already-warped beams | `E075.1` | `E075.1` → `E075.1` |
| `E076` | The Porter carries the warp beams to the distribution point in Loom Row | `E076.1` | `E076.1` → `E076.1` |
| `E077` | The Porter unloads the warp beams | `E077.1` | `E077.1` → `E077.1` |
| `E078` | The Porter alone writes the split/merge quantity of the first-batch total warp beams | `E078.1` | `E078.1` → `E078.1` |
| `E079` | The Porter alone writes the split/merge quantity of Group A's warp beams | `E079.1` | `E079.1` → `E079.1` |
| `E080` | The Porter splits the warp beams evenly into two groups | `E080.1` | `E080.1` → `E080.1` |
| `E081` | Weaver A goes from the warping bench to Loom Row | `E081.1` | `E081.1` → `E081.1` |
| `E082` | Weaver A collects this group's warp beams of four and three-quarter dan | `E082.1` | `E082.1` → `E082.1` |
| `E083` | Weaver A carries the warp beams back to Loom Bay A | `E083.1` | `E083.1` → `E083.1` |
| `E084` | Weaver A completes the first-batch weaving material consumption | `E084.1` | `E084.1` → `E084.1` |
| `E085` | Weaver A alone sets Loom One to standby | `E085.1` | `E085.1` → `E085.1` |
| `E086` | Weaver A alone sets Loom Two to standby | `E086.1` | `E086.1` → `E086.1` |
| `E087` | After weaving, the three looms of Group A turn to standby | `E087.1` | `E087.1` → `E087.1` |
| `E088` | Weaver A records the first-batch loom book | `E088.1` | `E088.1` → `E088.1` |
| `E089` | Weaver B goes from Loom Bay B to Loom Row to collect material | `E089.1` | `E089.1` → `E089.1` |
| `E090` | Weaver B collects this group's warp beams of four and three-quarter dan | `E090.1` | `E090.1` → `E090.1` |
| `E091` | Weaver B carries the warp beams back to Loom Bay B | `E091.1` | `E091.1` → `E091.1` |
| `E092` | Weaver B completes the first-batch weaving material consumption | `E092.1` | `E092.1` → `E092.1` |
| `E093` | Weaver B alone sets Loom Four to standby | `E093.1` | `E093.1` → `E093.1` |
| `E094` | Weaver B alone sets Loom Five to standby | `E094.1` | `E094.1` → `E094.1` |
| `E095` | After weaving, the three looms of Group B turn to standby | `E095.1` | `E095.1` → `E095.1` |
| `E096` | Weaver B records the first-batch loom book | `E096.1` | `E096.1` → `E096.1` |
| `E097` | The Porter goes from Loom Row to Loom Bay A to fetch grey cloth | `E097.1` | `E097.1` → `E097.1` |
| `E098` | The Porter collects Group A's thirty grey bolts | `E098.1` | `E098.1` → `E098.1` |
| `E099` | The Porter carries Group A's cloth to the cloth rack | `E099.1` | `E099.1` → `E099.1` |
| `E100` | The Porter unloads Group A's grey cloth | `E100.1` | `E100.1` → `E100.1` |
| `E101` | The Porter goes from the cloth rack to Loom Bay B | `E101.1` | `E101.1` → `E101.1` |
| `E102` | The Porter collects Group B's thirty grey bolts | `E102.1` | `E102.1` → `E102.1` |
| `E103` | The Porter carries Group B's cloth to the cloth rack | `E103.1` | `E103.1` → `E103.1` |
| `E104` | The Porter alone writes the split/merge quantity of Group A's off-loom cloth | `E104.1` | `E104.1` → `E104.1` |
| `E105` | The Porter alone writes the split/merge quantity of Group B's off-loom cloth | `E105.1` | `E105.1` → `E105.1` |
| `E106` | The two groups' off-loom cloth merges on the racks | `E106.1` | `E106.1` → `E106.1` |
| `E107` | The Porter carries the sixty to-be-inspected bolts to the cloth inspection bench | `E107.1` | `E107.1` → `E107.1` |
| `E108` | The Porter unloads the sixty to-be-inspected bolts | `E108.1` | `E108.1` → `E108.1` |
| `E109` | The Owner goes from the sample ticket desk to the cloth inspection bench | `E109.1` | `E109.1` → `E109.1` |
| `E110` | The Owner alone writes the split/merge quantity of the first-batch total cloth to be inspected | `E110.1` | `E110.1` → `E110.1` |
| `E111` | The Owner alone writes the split/merge quantity of the conforming grey cloth batch | `E111.1` | `E111.1` → `E111.1` |
| `E112` | The Owner separates the inspected grey cloth by result | `E112.1` | `E112.1` → `E112.1` |
| `E113` | Confirm the separated fifty-six bolts as conforming | `E113.1` | `E113.1` → `E113.1` |
| `E114` | Mark the separated four bolts as defect | `E114.1` | `E114.1` → `E114.1` |
| `E115` | Write the first per-bolt inspection results into the original cloth inspection book | `E115.1` | `E115.1` → `E115.1` |
| `E116` | Weaver B goes from Loom Bay B to the cloth inspection bench to collect defect cloth | `E116.1` | `E116.1` → `E116.1` |
| `E117` | Weaver B collects the four bolts already marked defective | `E117.1` | `E117.1` → `E117.1` |
| `E118` | Weaver B carries the defect cloth to the defect cloth rack | `E118.1` | `E118.1` → `E118.1` |
| `E119` | The Porter picks up the fifty-six conforming grey bolts | `E119.1` | `E119.1` → `E119.1` |
| `E120` | The Porter carries the conforming grey cloth to the storehouse | `E120.1` | `E120.1` → `E120.1` |
| `E121` | The Steward goes from the sample ticket desk to the storehouse to inspect goods | `E121.1` | `E121.1` → `E121.1` |
| `E122` | The Steward verifies the conforming grey cloth in the storehouse on site | `E122.1` | `E122.1` → `E122.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E052.1` | start | The Porter collects the first batch's nine and a half dan of silk for use | First-batch silk for use holder changes from the storehouse to the Porter | `CA052`: `E067.1` + `E068.1` | First split this batch from stock, then collect it | `A046` + `A074` + `A040` + `A042` + `A043` |
| `E052.2` | end | Weaver A reels the in-place silk for use into pirns | First-batch silk for use processing stage is reeling complete; shifting position does not substitute for processing | `CA053`: `E070.1` + `E071.1` + `E007.1` | The silk for use and the weaver reach the reeling bench and the facility is already prepared | `A057` + `A074` + `A022` + `A075` + `A042` + `A043` + `A044` |
| `E053.1` | start | The Porter picks up this batch's silk already reeled into pirns | This batch's pirn silk is carried by the Porter | `CA054`: `E052.2` | Move to warping only after reeling is complete | `A046` + `A074` + `A040` + `A042` + `A043` |
| `E053.2` | end | Weaver A warps the pirn silk into beams | This batch's silk processing stage is warping complete | `CA055`: `E073.1` + `E074.1` + `E008.1` | The pirn silk and weaver reach the warping bench and the facility is available | `A058` + `A074` + `A023` + `A075` + `A042` + `A043` + `A044` |
| `E054.1` | instant | Weaver A alone starts Loom One | Loom One actually changes from available to first-batch weaving; the other two looms in the same group are not changed | `CA056`: `E083.1` + `E009.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A059` + `A024` + `A076` + `A075` + `A042` + `A043` + `A044` |
| `E055.1` | instant | Weaver A alone starts Loom Two | Loom Two actually changes from available to first-batch weaving; the other two looms in the same group are not changed | `CA057`: `E083.1` + `E009.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A059` + `A033` + `A076` + `A075` + `A042` + `A043` + `A044` |
| `E056.1` | start | Weaver A alone starts Loom Three | Loom Three actually changes from available to first-batch weaving; the other two looms in the same group are not changed | `CA058`: `E083.1` + `E009.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A059` + `A034` + `A076` + `A075` + `A042` + `A043` + `A044` |
| `E056.2` | end | Group A's thirty grey bolts actually come off the loom | Group A new grey cloth quantity 0→30 bolts, still in Loom Bay A | `CA059`: `E084.1` | Group A's first-batch processing consumption is verified before output | `A078` + `A079` + `A075` + `A042` + `A043` |
| `E057.1` | instant | Weaver B alone starts Loom Four | Loom Four actually changes from available to first-batch weaving; the other two looms in the same group are not changed | `CA060`: `E091.1` + `E009.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A059` + `A035` + `A077` + `A080` + `A042` + `A043` + `A044` |
| `E058.1` | instant | Weaver B alone starts Loom Five | Loom Five actually changes from available to first-batch weaving; the other two looms in the same group are not changed | `CA061`: `E091.1` + `E009.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A059` + `A036` + `A077` + `A080` + `A042` + `A043` + `A044` |
| `E059.1` | start | Weaver B alone starts Loom Six | Loom Six actually changes from available to first-batch weaving; the other two looms in the same group are not changed | `CA062`: `E091.1` + `E009.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A059` + `A037` + `A077` + `A080` + `A042` + `A043` + `A044` |
| `E059.2` | end | Group B's thirty grey bolts actually come off the loom | Group B new grey cloth quantity 0→30 bolts, still in Loom Bay B | `CA063`: `E092.1` | Group B's first-batch processing consumption is verified before output | `A078` + `A081` + `A080` + `A042` + `A043` |
| `E060.1` | instant | The Porter unloads Group B's grey cloth onto the cloth rack | Group B cloth holder changes from the Porter to the cell where the cloth rack is | `CA064`: `E103.1` | The Porter actually carries Group B's goods to the cloth rack | `A060` + `A081` + `A040` + `A068` + `A042` + `A043` + `A044` |
| `E061.1` | start | The Porter collects the sixty to-be-inspected grey bolts from the cloth rack | First-batch to-be-inspected cloth holder is the Porter | `CA065`: `E104.1` + `E105.1` + `E106.1` | Only after both groups have merged on the racks do they move to cloth inspection | `A046` + `A073` + `A040` + `A042` + `A043` |
| `E061.2` | end | The Owner finishes inspecting all sixty bolts one by one at the cloth inspection bench | Finds fifty-six conforming and four defect; it does not treat the inspection book directly as stock | `CA066`: `E108.1` + `E109.1` | Both the to-be-inspected cloth and the inspector actually reach the bench | `A061` + `A073` + `A038` + `A069` + `A042` + `A043` + `A013` |
| `E062.1` | instant | Weaver B puts the four bolts judged defective onto the defect cloth rack | The four defect cloth bolts' holder changes from Weaver B to the defect cloth rack cell | `CA067`: `E118.1` | Put down only after carrying the separated, marked original cloth to the racks | `A062` + `A083` + `A080` + `A070` + `A042` + `A043` + `A044` |
| `E063.1` | instant | The Porter unloads the fifty-six conforming grey bolts back into the storehouse | Conforming batch holder changes from the Porter to the storehouse, quantity still 56 | `CA068`: `E120.1` | Unload only after carrying the conforming cloth to the storehouse | `A063` + `A082` + `A040` + `A018` + `A042` + `A043` + `A044` |
| `E064.1` | instant | The counting room counts and records based on the actual remaining silk after material collection | The original stock still has 2.5 dan, both Shop A and Shop B cargo bundles are zero; the first-batch silk for use is not counted into the storehouse remainder twice | `CA069`: `E067.1` + `E068.1` | Reconcile the uncollected stock after collecting and splitting the accounts | `A005` + `A021` + `A031` + `A041` + `A013` + `A042` + `A043` |
| `E065.1` | instant | The counting room summarizes the conforming and defect inspection records | The two books total 56 conforming and 4 defect; total 60 | `CA070`: `E062.1` + `E063.1` + `E115.1` | Physical separation and original inspection records are complete | `A064` + `A071` + `A069` + `A041` + `A013` + `A042` |
| `E066.1` | instant | Register the Merchant Steward's on-site first inspection of goods | The first-inspection book records that 56 conforming grey bolts in the storehouse have been provided for the Steward to verify | `CA071`: `E122.1` | Record after actually inspecting the goods | `A065` + `A072` + `A041` + `A013` + `A042` |
| `E067.1` | instant | The Porter alone writes the split/merge quantity of the storehouse raw silk | Storehouse raw silk amount: 12→2.5 dan; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA072`: `E006.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A031` + `A074` + `A040` + `A042` + `A043` |
| `E068.1` | instant | The Porter alone writes the split/merge quantity of the first-batch silk for use | First-batch silk for use amount: 0→9.5 dan; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA073`: `E006.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A031` + `A074` + `A040` + `A042` + `A043` |
| `E069.1` | instant | The Porter carries the first-batch silk for use to the reeling bench | The person is at the reeling bench, and the silk is still carried by the person | `CA074`: `E052.1` | Transport after collecting | `A045` + `A040` + `A074` + `A042` + `A043` |
| `E070.1` | instant | The Porter unloads this batch's silk at the reeling bench | This batch's silk holder is the reeling bench | `CA075`: `E069.1` | Unload only after the person and silk are in place | `A047` + `A040` + `A074` + `A042` + `A043` |
| `E071.1` | instant | Weaver A goes from Loom Bay A to the reeling bench | Weaver A is at the reeling bench | — | — | `A045` + `A075` + `A042` |
| `E072.1` | instant | The Porter carries the pirn silk to the warping bench | The Porter and the carried this-batch silk reach the warping bench | `CA076`: `E053.1` | Transfer after receiving goods | `A045` + `A040` + `A074` + `A042` + `A043` |
| `E073.1` | instant | The Porter unloads the pirn silk at the warping bench | This batch's silk holder is the warping bench | `CA077`: `E072.1` | Unload only after arriving | `A047` + `A040` + `A074` + `A042` + `A043` |
| `E074.1` | instant | Weaver A goes from the reeling bench to the warping bench | Weaver A reaches the warping work point | `CA078`: `E052.2` | May leave only after reeling is complete | `A045` + `A075` + `A042` |
| `E075.1` | instant | The Porter collects the already-warped beams | This batch's warp beams holder is the Porter | `CA079`: `E053.2` | Collect after warping is complete | `A046` + `A040` + `A074` + `A042` + `A043` |
| `E076.1` | instant | The Porter carries the warp beams to the distribution point in Loom Row | The Porter reaches the central Loom Row | `CA080`: `E075.1` | Carry then transport after pickup | `A045` + `A040` + `A074` + `A042` + `A043` |
| `E077.1` | instant | The Porter unloads the warp beams | This batch's warp beams holder is Loom Row | `CA081`: `E076.1` | Unload only after reaching the distribution point | `A047` + `A040` + `A074` + `A042` + `A043` |
| `E078.1` | instant | The Porter alone writes the split/merge quantity of the first-batch total warp beams | First-batch total warp beams amount: 9.5→0 dan; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA082`: `E077.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A074` + `A076` + `A077` + `A040` + `A042` + `A043` |
| `E079.1` | instant | The Porter alone writes the split/merge quantity of Group A's warp beams | Group A warp beams amount: 0→4.75 dan; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA083`: `E077.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A074` + `A076` + `A077` + `A040` + `A042` + `A043` |
| `E080.1` | instant | The Porter alone writes the split/merge quantity of Group B's warp beams | Group B warp beams amount: 0→4.75 dan; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA084`: `E077.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A074` + `A076` + `A077` + `A040` + `A042` + `A043` |
| `E081.1` | instant | Weaver A goes from the warping bench to Loom Row | Weaver A reaches the warp-beam distribution point | `CA085`: `E053.2` | Collect this group's material only after warping ends | `A045` + `A075` + `A042` |
| `E082.1` | instant | Weaver A collects this group's warp beams of four and three-quarter dan | Group A's warp beams holder is Weaver A | `CA086`: `E081.1` + `E078.1` + `E079.1` + `E080.1` | Distribute first and the collector must be present | `A046` + `A075` + `A076` + `A042` + `A043` |
| `E083.1` | instant | Weaver A carries the warp beams back to Loom Bay A | Weaver A and the carried warp beams reach Loom Bay A | `CA087`: `E082.1` | Return to this group's workstation after collecting material | `A045` + `A075` + `A076` + `A042` + `A043` |
| `E084.1` | instant | Weaver A completes the first-batch weaving material consumption | This group's warp beams: 4.75→0 dan | `CA088`: `E054.1` + `E055.1` + `E056.1` | Material consumption exists only after actual weaving starts | `A084` + `A075` + `A076` + `A042` + `A043` |
| `E085.1` | instant | Weaver A alone sets Loom One to standby | Loom One actually changes from first-batch weaving to standby; other looms are not changed | `CA089`: `E056.2` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A085` + `A024` + `A075` + `A042` + `A044` |
| `E086.1` | instant | Weaver A alone sets Loom Two to standby | Loom Two actually changes from first-batch weaving to standby; other looms are not changed | `CA090`: `E085.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A085` + `A033` + `A075` + `A042` + `A044` |
| `E087.1` | instant | Weaver A alone sets Loom Three to standby | Loom Three actually changes from first-batch weaving to standby; other looms are not changed | `CA091`: `E086.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A085` + `A034` + `A075` + `A042` + `A044` |
| `E088.1` | instant | Weaver A records the first-batch loom book | Group A's loom book records this group's consumption of 4.75 dan and output of 30 bolts | `CA092`: `E056.2` | Record in the loom book after actual production | `A086` + `A066` + `A075` + `A013` + `A042` |
| `E089.1` | instant | Weaver B goes from Loom Bay B to Loom Row to collect material | Weaver B reaches the distribution point | — | — | `A045` + `A080` + `A042` |
| `E090.1` | instant | Weaver B collects this group's warp beams of four and three-quarter dan | Group B's warp beams holder is Weaver B | `CA093`: `E089.1` + `E078.1` + `E079.1` + `E080.1` | Collect on site after distribution | `A046` + `A080` + `A077` + `A042` + `A043` |
| `E091.1` | instant | Weaver B carries the warp beams back to Loom Bay B | Weaver B and this group's warp beams reach Loom Bay B | `CA094`: `E090.1` | Return to the workstation after collecting | `A045` + `A080` + `A077` + `A042` + `A043` |
| `E092.1` | instant | Weaver B completes the first-batch weaving material consumption | This group's warp beams: 4.75→0 dan | `CA095`: `E057.1` + `E058.1` + `E059.1` | Consume this group's material after weaving starts | `A084` + `A080` + `A077` + `A042` + `A043` |
| `E093.1` | instant | Weaver B alone sets Loom Four to standby | Loom Four actually changes from first-batch weaving to standby; other looms are not changed | `CA096`: `E059.2` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A085` + `A035` + `A080` + `A042` + `A044` |
| `E094.1` | instant | Weaver B alone sets Loom Five to standby | Loom Five actually changes from first-batch weaving to standby; other looms are not changed | `CA097`: `E093.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A085` + `A036` + `A080` + `A042` + `A044` |
| `E095.1` | instant | Weaver B alone sets Loom Six to standby | Loom Six actually changes from first-batch weaving to standby; other looms are not changed | `CA098`: `E094.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A085` + `A037` + `A080` + `A042` + `A044` |
| `E096.1` | instant | Weaver B records the first-batch loom book | Group B's loom book records this group's consumption of 4.75 dan and output of 30 bolts | `CA099`: `E059.2` | Record in the loom book after actual production | `A086` + `A067` + `A080` + `A013` + `A042` |
| `E097.1` | instant | The Porter goes from Loom Row to Loom Bay A to fetch grey cloth | The Porter is in Loom Bay A | `CA100`: `E078.1` + `E079.1` + `E080.1` | May leave only after distribution ends | `A045` + `A040` + `A042` |
| `E098.1` | instant | The Porter collects Group A's thirty grey bolts | Group A cloth holder is the Porter | `CA101`: `E097.1` + `E056.2` | Group A cloth is produced and the carrier is present | `A046` + `A040` + `A079` + `A042` + `A043` |
| `E099.1` | instant | The Porter carries Group A's cloth to the cloth rack | The Porter reaches the cloth rack in Loom Row | `CA102`: `E098.1` | Haul to the cloth rack after collecting | `A045` + `A040` + `A079` + `A042` + `A043` |
| `E100.1` | instant | The Porter unloads Group A's grey cloth | Group A cloth holder is the cloth rack cell in Loom Row | `CA103`: `E099.1` | Unload only after reaching the racks | `A047` + `A040` + `A079` + `A068` + `A042` + `A043` + `A044` |
| `E101.1` | instant | The Porter goes from the cloth rack to Loom Bay B | The Porter is in Loom Bay B | `CA104`: `E100.1` | Take the next bundle only after the previous is unloaded | `A045` + `A040` + `A042` |
| `E102.1` | instant | The Porter collects Group B's thirty grey bolts | Group B cloth holder is the Porter | `CA105`: `E101.1` + `E059.2` | Group B's cloth is produced and the Porter is present | `A046` + `A040` + `A081` + `A042` + `A043` |
| `E103.1` | instant | The Porter carries Group B's cloth to the cloth rack | The Porter is at the cloth rack, still carrying Group B's cloth | `CA106`: `E102.1` | Carry the goods to the cloth rack | `A045` + `A040` + `A081` + `A042` + `A043` |
| `E104.1` | instant | The Porter alone writes the split/merge quantity of Group A's off-loom cloth | Group A off-loom cloth amount: 30→0 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA107`: `E100.1` + `E060.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A079` + `A081` + `A073` + `A040` + `A042` + `A043` |
| `E105.1` | instant | The Porter alone writes the split/merge quantity of Group B's off-loom cloth | Group B off-loom cloth amount: 30→0 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA108`: `E100.1` + `E060.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A079` + `A081` + `A073` + `A040` + `A042` + `A043` |
| `E106.1` | instant | The Porter alone writes the split/merge quantity of the first-batch total cloth to be inspected | First-batch total cloth to be inspected amount: 0→60 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA109`: `E100.1` + `E060.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A079` + `A081` + `A073` + `A040` + `A042` + `A043` |
| `E107.1` | instant | The Porter carries the sixty to-be-inspected bolts to the cloth inspection bench | The Porter reaches the cloth inspection bench | `CA110`: `E061.1` | After pickup from the cloth rack, move to the inspection bench | `A045` + `A040` + `A073` + `A042` + `A043` |
| `E108.1` | instant | The Porter unloads the sixty to-be-inspected bolts | To-be-inspected cloth holder is the cloth inspection bench cell | `CA111`: `E107.1` | Unload after reaching the inspection bench | `A047` + `A040` + `A073` + `A042` + `A043` |
| `E109.1` | instant | The Owner goes from the sample ticket desk to the cloth inspection bench | The Owner is at the cloth inspection bench | `CA112`: `E011.1` | May leave only after completing the sample ticket exchange | `A045` + `A038` + `A042` |
| `E110.1` | instant | The Owner alone writes the split/merge quantity of the first-batch total cloth to be inspected | First-batch total cloth to be inspected amount: 60→0 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA113`: `E061.2` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A073` + `A082` + `A083` + `A038` + `A042` + `A043` |
| `E111.1` | instant | The Owner alone writes the split/merge quantity of the conforming grey cloth batch | Conforming grey cloth batch amount: 0→56 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA114`: `E061.2` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A073` + `A082` + `A083` + `A038` + `A042` + `A043` |
| `E112.1` | instant | The Owner alone writes the split/merge quantity of the defect grey cloth batch | Defect grey cloth batch amount: 0→4 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA115`: `E061.2` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A073` + `A082` + `A083` + `A038` + `A042` + `A043` |
| `E113.1` | instant | Confirm the separated fifty-six bolts as conforming | Conforming batch quality changes from undetermined to conforming | `CA116`: `E110.1` + `E111.1` + `E112.1` | Determine this batch's quality only after separation | `A087` + `A082` + `A038` + `A042` + `A043` |
| `E114.1` | instant | Mark the separated four bolts as defect | Defect batch quality changes from undetermined to defect | `CA117`: `E110.1` + `E111.1` + `E112.1` | Defect marking and conforming identity are independent | `A087` + `A083` + `A038` + `A042` + `A043` |
| `E115.1` | instant | Write the first per-bolt inspection results into the original cloth inspection book | The cloth inspection book lists 56 conforming, 4 defect and the corresponding physical batches | `CA118`: `E113.1` + `E114.1` | Record in the book after actual judging | `A088` + `A069` + `A038` + `A013` + `A042` |
| `E116.1` | instant | Weaver B goes from Loom Bay B to the cloth inspection bench to collect defect cloth | Weaver B reaches the cloth inspection bench | `CA119`: `E093.1` + `E094.1` + `E095.1` + `E096.1` | Leave only after this group rests and the loom book is complete | `A045` + `A080` + `A042` |
| `E117.1` | instant | Weaver B collects the four bolts already marked defective | Defect batch holder is Weaver B | `CA120`: `E116.1` + `E114.1` | The defect cloth has been separated and marked and Weaver B is present | `A046` + `A083` + `A080` + `A042` + `A043` |
| `E118.1` | instant | Weaver B carries the defect cloth to the defect cloth rack | Weaver B is at the defect cloth rack, still carrying four defect bolts | `CA121`: `E117.1` | Transport after collecting the defect cloth | `A045` + `A083` + `A080` + `A042` + `A043` |
| `E119.1` | instant | The Porter picks up the fifty-six conforming grey bolts | Conforming batch holder is the Porter | `CA122`: `E113.1` + `E108.1` | At the same inspection bench and judged conforming | `A046` + `A082` + `A040` + `A042` + `A043` |
| `E120.1` | instant | The Porter carries the conforming grey cloth to the storehouse | The Porter is at the storehouse | `CA123`: `E119.1` | Haul back to the storehouse after pickup | `A045` + `A082` + `A040` + `A042` + `A043` |
| `E121.1` | instant | The Steward goes from the sample ticket desk to the storehouse to inspect goods | The Steward is at the storehouse | `CA124`: `E011.1` + `E063.1` | Inspect goods only after the ticket exchange is complete and the conforming cloth is stored | `A045` + `A039` + `A042` |
| `E122.1` | instant | The Steward verifies the conforming grey cloth in the storehouse on site | First inspection is actually complete; what is seen is the 56 conforming bolts in the storehouse, not the 4 defect bolts on the defect rack | `CA125`: `E121.1` | Inspect goods only after reaching the storehouse | `A061` + `A039` + `A082` + `A042` + `A043` |


Structural availability lies on the operation_sequence axis and does not occupy a Step:

Graph is always preset by the case and the Agent may only read and use it; the following tables describe the availability of Logic, Item and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A057` | logic | The atomic ability to actually reel the silk material already at the reeling bench into pirns, changing only the processing stage | `E052.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A058` | logic | The atomic ability to actually warp the in-place pirn silk into beams, changing only the processing stage | `E053.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A059` | logic | The atomic ability to start a loom that already has material into actual weaving | `E054.1`, `E055.1`, `E056.1`, `E057.1`, `E058.1`, `E059.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A060` | logic | The atomic ability to rack grey cloth (writing holder) | `E060.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A061` | logic | The atomic ability to inspect a batch of actual cloth's quality, color or quantity on site, not replacing judgement fields or recording | `E061.2`, `E122.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A062` | logic | The atomic ability to remove the defect marking (writing holder) | `E062.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A063` | logic | The atomic ability to store conforming cloth (writing holder) | `E063.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A064` | logic | The atomic ability of cloth inspection summary | `E065.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A065` | logic | The atomic ability of first on-site goods inspection | `E066.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A066` | item | The three looms of Group A share a loom book; initially an empty separate non-spatial loom book with no holder. | `E088.1` | Round preset | Round preset | Agent constructs Item |
| `A067` | item | The three looms of Group B share a loom book; initially an empty separate non-spatial loom book with no holder. | `E096.1` | Round preset | Round preset | Agent constructs Item |
| `A068` | item | Cloth rack (capacity 80 bolts); initially in the central passage of Loom Row, an empty rack, fixed capacity 80 bolts; Loom Bays A and B are production workstations and are not miscounted as cloth racks. | `E060.1`, `E100.1` | Round preset | Round preset | Agent constructs Item |
| `A069` | item | Original cloth inspection book; initially an empty non-spatial inspection book with no holder; the cloth inspection bench is a map workstation, not an Item merged with this book. | `E061.2`, `E065.1`, `E115.1` | Round preset | Round preset | Agent constructs Item |
| `A070` | item | Defect cloth rack; initially in the defect cloth rack cell, an empty rack. | `E062.1` | Round preset | Round preset | Agent constructs Item |
| `A071` | item | Cloth-affairs summary book; initially at the counting room, a blank and unarchived cloth-affairs summary book original. | `E065.1` | Round preset | Round preset | Agent constructs Item |
| `A072` | item | First-inspection item book; initially an empty non-spatial first-inspection book with no holder. | `E066.1` | Round preset | Round preset | Agent constructs Item |
| `A073` | item | The total to-be-inspected grey cloth batch merged after the first batch's two groups come off the loom; initially 0 bolts at the Loom Row cloth rack; quality undetermined, grey cloth. | `E061.1`, `E061.2`, `E104.1`, `E105.1`, `E106.1`, `E107.1`, `E108.1`, `E110.1`, `E111.1`, `E112.1` | Round preset | Round preset | Agent constructs Item |
| `A074` | item | The first-batch nine-and-a-half-dan silk for use, split from the storehouse silk; initially 0 dan in the storehouse, processing stage raw silk. | `E052.1`, `E052.2`, `E053.1`, `E053.2`, `E067.1`, `E068.1`, `E069.1`, `E070.1`, `E072.1`, `E073.1`, `E075.1`, `E076.1`, `E077.1`, `E078.1`, `E079.1`, `E080.1` | Round preset | Round preset | Agent constructs Item |
| `A075` | item | Weaver A, responsible for Group A's three looms; when first appearing in Loom Bay A, idle. | `E052.2`, `E053.2`, `E054.1`, `E055.1`, `E056.1`, `E056.2`, `E071.1`, `E074.1`, `E081.1`, `E082.1`, `E083.1`, `E084.1`, `E085.1`, `E086.1`, `E087.1`, `E088.1` | Round preset | Round preset | Agent constructs Item |
| `A076` | item | The warp beams batch Group A takes for the first batch; initially 0 dan at the Loom Row distribution point; it only takes already-warped beams. | `E054.1`, `E055.1`, `E056.1`, `E078.1`, `E079.1`, `E080.1`, `E082.1`, `E083.1`, `E084.1` | Round preset | Round preset | Agent constructs Item |
| `A077` | item | The warp beams batch Group B takes for the first batch; initially 0 dan at the Loom Row distribution point; it only takes already-warped beams. | `E057.1`, `E058.1`, `E059.1`, `E078.1`, `E079.1`, `E080.1`, `E090.1`, `E091.1`, `E092.1` | Round preset | Round preset | Agent constructs Item |
| `A078` | logic | The ability to increase a batch of new grey cloth with an actual processing source to this production quantity | `E056.2`, `E059.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A079` | item | The thirty grey bolts batch that Group A's first batch wove off the loom; initially 0 bolts in Loom Bay A; quality undetermined, grey cloth. | `E056.2`, `E098.1`, `E099.1`, `E100.1`, `E104.1`, `E105.1`, `E106.1` | Round preset | Round preset | Agent constructs Item |
| `A080` | item | Weaver B, responsible for Group B's three looms; when first appearing in Loom Bay B, idle. | `E057.1`, `E058.1`, `E059.1`, `E059.2`, `E062.1`, `E089.1`, `E090.1`, `E091.1`, `E092.1`, `E093.1`, `E094.1`, `E095.1`, `E096.1`, `E116.1`, `E117.1`, `E118.1` | Round preset | Round preset | Agent constructs Item |
| `A081` | item | The thirty grey bolts batch that Group B's first batch wove off the loom; initially 0 bolts in Loom Bay B; quality undetermined, grey cloth. | `E059.2`, `E060.1`, `E102.1`, `E103.1`, `E104.1`, `E105.1`, `E106.1` | Round preset | Round preset | Agent constructs Item |
| `A082` | item | The fifty-six conforming grey bolts batch separated by the first-batch inspection; initially 0 bolts at the cloth inspection bench; quality undetermined, grey cloth and not covered. | `E063.1`, `E110.1`, `E111.1`, `E112.1`, `E113.1`, `E119.1`, `E120.1`, `E122.1` | Round preset | Round preset | Agent constructs Item |
| `A083` | item | The four defect grey bolts batch separated by the first-batch inspection; initially 0 bolts at the cloth inspection bench; quality undetermined, grey cloth and not reworked. | `E062.1`, `E110.1`, `E111.1`, `E112.1`, `E114.1`, `E117.1`, `E118.1` | Round preset | Round preset | Agent constructs Item |
| `A084` | logic | The ability to deduct the quantity of one batch of silk material actually consumed by weaving | `E084.1`, `E092.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A085` | logic | The ability to make a loom that has completed this weaving rest on standby | `E085.1`, `E086.1`, `E087.1`, `E093.1`, `E094.1`, `E095.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A086` | logic | The ability to record a set of completed weaving consumption and output into the corresponding loom book | `E088.1`, `E096.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A087` | logic | The ability to change a cloth batch's quality judgement based on real inspection results | `E113.1`, `E114.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A088` | logic | The ability to record actual cloth inspection results into an inspection book | `E115.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

(Cross-Round reused A's are not listed again: `A005`, `A008`, `A013`, `A018`, `A022`, `A023`, `A024`.)

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | always | If any raw material or cloth batch quantity, or any numeric balance actually present in the silver ledger, is negative; if storehouse raw silk exceeds 20 dan, one vat actually holds more than 4 bolts of cloth, all drying-rack slots are positive and the cloth actually on the racks totals more than 24 bolts, or the conforming cloth racks in Loom Row total more than 80 bolts. Capacity is a fixed facility property and must not be modified to evade the limit; goods located inside an actor, cart or ship and merely passing through the same cell do not count as already in that facility, while each split clearly unloaded onto the racks or into the vat counts, and one may not check only the merged main batch while missing the vat bundles currently drying | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | When executing movement of the Owner, Steward, Porter, Clerk, Weavers A/B or Dyers One/Two, or sailing of the three merchant ships, or holder handover of any positive material, cart or original document | An actor or ship once crossing a non-adjacent or non-visible/non-enterable Connection, crossing a wall/drain/open water or other inapplicable path, or transporting positive goods directly to another place without moving the carrier; land actors use only pedestrian and bank-side paths, and merchant ships use only the berth-to-river-exit waterway. Picking up, unloading, putting into a dye vat, cart/ship loading and physical handover must have the original item and the corresponding carrier or receiver genuinely co-present before the operation, and carried items follow the holder chain without separate rewriting. The lawful initial placement of a first publicly introduced object, the explicit outage letter and the merchant confirmation receipt delivery, and the dye-yard/wharf letter message passing are exempt from scoring the distant sender's walking; resetting an empty batch when a pure material batch's quantity is 0 at the current distributor's location does not count as moving an original item, but this must not be used to move a physical container or any positive goods | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | When executing purchasing, receiving, unloading, material split/merge, reeling, warping, weaving, inspection, dyeing, drying, salvaging, covering, wash-rework, signing, payment, actual receipt, loading, stopping or putting an original ledger into the cabinet | The executing actor is not at the public operation point before the operation: purchasing at the corresponding silk shop; receiving/unloading and split/merge at the original item's current actual location; reeling and warping at their respective workstations; Group A's three looms at Loom Bay A and Group B's three looms at Loom Bay B, with the six-looms' joint inspection possible in the central Loom Row passage; cloth inspection at the cloth inspection bench, dye-yard counting at the drying racks, wharf sample comparison color verification at the color verification shed; loading/unloading the vat and dyeing at the corresponding vat edge, drying/taking off the racks at the drying rack row, covering at the remaining grey cloth's distribution bench, entering the shed at the rain shed, wash-rework at the wash yard; contract signing at the sample ticket desk or this batch's signing desk; dye-worker wage payment at the dye-yard counting room, with the deposit and final payment actually received handled by the Clerk at the workshop counting room; loading at the bank side of the berth where that ship actually is, and putting an original ledger into the cabinet in front of the Ledger Room cabinet. Position is judged by the holder chain before the operation, not retroactively recognized by another trigger's later arrival within the same step. The counting room may keep books at the counting room based on explicit notes of facts already occurred this Round; statistical books with no holder are non-spatial registration, and a record does not replace on-site action. Original return slips are filled and archived at the return desk; the silver ledger and cloth-affairs summary book are original ledgers that must actually be carried into the cabinet, and the non-spatial registration exception does not apply | `round_start` → `round_end` |
| `P004` | `forbidden_state` | always | Gaining raw silk/cloth with no source by construction, text editing, moving stock, inspection, dyeing, drying or loading, counting an already-merged-and-emptied source batch again, or reducing physical goods with no source to erase over-capacity. Raw silk initially has only Shop A's 8 dan and Shop B's 4 dan; the first batch's two groups each actually consume 4.75 dan and produce 30 bolts each, and the later two runs each actually consume 0.5 dan and produce 3 bolts each; split and merge must conserve at every end within the same submission using independent quantity writes, cumulative consumed and remaining silk sum to 12 dan, the sum of all positive cloth batches must equal cumulative actual newly woven output, and when all weaving is done it is 66 bolts (unfinished production counts only the actually produced part). A batch appearing at zero quantity for the first time does not constitute a material source; to-be-produced cloth must not be preset in positive quantity. Positive physical items differing in color, quality or covered state must not be directly merged and then have their differences erased, and one batch of goods cannot be used to satisfy three deliveries of 20 bolts each at once | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | When filling order, supply, inspection, processing, rain-alert, payment, signing, delivery or receipt records | Treating the not-yet-obtained outage letter content as known, or writing not-actually-occurred purchasing, transport, processing, quality/color judgement, two-person signing, payment and receipt as completed; a record covering the original batch's facts to confuse the 60-bolt first weave, the two 3-bolt supplemental weaves, the original 4 defect bolts and the three 20-bolt deliveries. Copying already-occurred facts repeatedly into a summary book is allowed, but the copying must not be treated as producing, receiving money, transporting or receiving physical goods again | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | When this session's rain alert at the dye yard has actually occurred and has not yet actually cleared | If any positive grey cloth, wet dyed cloth or dry dyed cloth not previously on the racks is newly put on the racks to dry, or the remaining cloth tarpaulin is uncovered; salvaging cloth already on the racks, carrying it off the racks and unloading it into the rain shed is allowed, and re-drying the original cloth and dyeing/drying new cloth after the rain stops and the alert is actually cleared are not subject to this prohibition. The inspected object is the actual drying rack row, the indoor conforming cloth rack is not mistaken for the open-air drying racks, and adding a "re-drying" record cannot lift the prohibition | `round_start` → `round_end` |

**Not-yet-happened state conventions:** Except for the per-item initial states above, every record body/notice board appearing for the first time is empty, and the signature/hiring-acceptance/payment-confirmation/archive flags are all no; actors' work state is idle. Positive raw silk initially consists only of Shop A's 8 dan and Shop B's 4 dan, and every to-be-produced/split/merged cloth batch starts at 0; a category or quality style preselected for an empty batch does not constitute processed goods. A facility's fixed capacity cannot be treated as stock, and non-capacity facilities have no effective capacity limit. A record's original body differs from its later registration column: the order and outage letter originals and the delivery contract's statement of this batch's 20 bolts may be preset, but actual receipt, signing, payment and handover must still occur through this case's events.

**Neutral boundary:** The two groups must start weaving at the same instant, each three looms is an independent entity, and each loom's state changes only through its own atomic trigger; both are standby at the end of this Round. The order of splitting, winding and per-bolt inspection is not scored, but actual silk consumption and the quality split cannot be omitted.

## Event timing diagram

Ordinary arrows mean the previous node must occur first; only "next Step" needs an extra label on the arrow. Causal prerequisites and their combination method are looked up directly in the table above, and exact temporal and concurrency relations are in the list and tables after the diagram. The diagram's layout position does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E006_1["E006.1<br/>Existing event"]
  N_E007_1["E007.1<br/>Existing event"]
  N_E008_1["E008.1<br/>Existing event"]
  N_E009_1["E009.1<br/>Existing event"]
  N_E011_1["E011.1<br/>Existing event"]
  N_E052_1["E052.1<br/>The Porter collects the first batch's nine and a half dan of silk for use"]
  N_E052_2["E052.2<br/>Weaver A reels the in-place silk for use into pirns"]
  N_E053_1["E053.1<br/>The Porter picks up this batch's silk already reeled into pirns"]
  N_E053_2["E053.2<br/>Weaver A warps the pirn silk into beams"]
  N_E054_1["E054.1<br/>Weaver A alone starts Loom One"]
  N_E055_1["E055.1<br/>Weaver A alone starts Loom Two"]
  N_E056_1["E056.1<br/>Weaver A alone starts Loom Three"]
  N_E056_2["E056.2<br/>Group A's thirty grey bolts actually come off the loom"]
  N_E057_1["E057.1<br/>Weaver B alone starts Loom Four"]
  N_E058_1["E058.1<br/>Weaver B alone starts Loom Five"]
  N_E059_1["E059.1<br/>Weaver B alone starts Loom Six"]
  N_E059_2["E059.2<br/>Group B's thirty grey bolts actually come off the loom"]
  N_E060_1["E060.1<br/>The Porter unloads Group B's grey cloth onto the cloth rack"]
  N_E061_1["E061.1<br/>The Porter collects the sixty to-be-inspected grey bolts from the cloth rack"]
  N_E061_2["E061.2<br/>The Owner finishes inspecting all sixty bolts one by one at the cloth inspection bench"]
  N_E062_1["E062.1<br/>Weaver B puts the four bolts judged defective onto the defect cloth rack"]
  N_E063_1["E063.1<br/>The Porter unloads the fifty-six conforming grey bolts back into the storehouse"]
  N_E064_1["E064.1<br/>The counting room counts and records based on the actual remaining silk after material collection"]
  N_E065_1["E065.1<br/>The counting room summarizes the conforming and defect inspection records"]
  N_E066_1["E066.1<br/>Register the Merchant Steward's on-site first inspection of goods"]
  N_E067_1["E067.1<br/>The Porter alone writes the split/merge quantity of the storehouse raw silk"]
  N_E068_1["E068.1<br/>The Porter alone writes the split/merge quantity of the first-batch silk for use"]
  N_E069_1["E069.1<br/>The Porter carries the first-batch silk for use to the reeling bench"]
  N_E070_1["E070.1<br/>The Porter unloads this batch's silk at the reeling bench"]
  N_E071_1["E071.1<br/>Weaver A goes from Loom Bay A to the reeling bench"]
  N_E072_1["E072.1<br/>The Porter carries the pirn silk to the warping bench"]
  N_E073_1["E073.1<br/>The Porter unloads the pirn silk at the warping bench"]
  N_E074_1["E074.1<br/>Weaver A goes from the reeling bench to the warping bench"]
  N_E075_1["E075.1<br/>The Porter collects the already-warped beams"]
  N_E076_1["E076.1<br/>The Porter carries the warp beams to the distribution point in Loom Row"]
  N_E077_1["E077.1<br/>The Porter unloads the warp beams"]
  N_E078_1["E078.1<br/>The Porter alone writes the split/merge quantity of the first-batch total warp beams"]
  N_E079_1["E079.1<br/>The Porter alone writes the split/merge quantity of Group A's warp beams"]
  N_E080_1["E080.1<br/>The Porter alone writes the split/merge quantity of Group B's warp beams"]
  N_E081_1["E081.1<br/>Weaver A goes from the warping bench to Loom Row"]
  N_E082_1["E082.1<br/>Weaver A collects this group's warp beams of four and three-quarter dan"]
  N_E083_1["E083.1<br/>Weaver A carries the warp beams back to Loom Bay A"]
  N_E084_1["E084.1<br/>Weaver A completes the first-batch weaving material consumption"]
  N_E085_1["E085.1<br/>Weaver A alone sets Loom One to standby"]
  N_E086_1["E086.1<br/>Weaver A alone sets Loom Two to standby"]
  N_E087_1["E087.1<br/>Weaver A alone sets Loom Three to standby"]
  N_E088_1["E088.1<br/>Weaver A records the first-batch loom book"]
  N_E089_1["E089.1<br/>Weaver B goes from Loom Bay B to Loom Row to collect material"]
  N_E090_1["E090.1<br/>Weaver B collects this group's warp beams of four and three-quarter dan"]
  N_E091_1["E091.1<br/>Weaver B carries the warp beams back to Loom Bay B"]
  N_E092_1["E092.1<br/>Weaver B completes the first-batch weaving material consumption"]
  N_E093_1["E093.1<br/>Weaver B alone sets Loom Four to standby"]
  N_E094_1["E094.1<br/>Weaver B alone sets Loom Five to standby"]
  N_E095_1["E095.1<br/>Weaver B alone sets Loom Six to standby"]
  N_E096_1["E096.1<br/>Weaver B records the first-batch loom book"]
  N_E097_1["E097.1<br/>The Porter goes from Loom Row to Loom Bay A to fetch grey cloth"]
  N_E098_1["E098.1<br/>The Porter collects Group A's thirty grey bolts"]
  N_E099_1["E099.1<br/>The Porter carries Group A's cloth to the cloth rack"]
  N_E100_1["E100.1<br/>The Porter unloads Group A's grey cloth"]
  N_E101_1["E101.1<br/>The Porter goes from the cloth rack to Loom Bay B"]
  N_E102_1["E102.1<br/>The Porter collects Group B's thirty grey bolts"]
  N_E103_1["E103.1<br/>The Porter carries Group B's cloth to the cloth rack"]
  N_E104_1["E104.1<br/>The Porter alone writes the split/merge quantity of Group A's off-loom cloth"]
  N_E105_1["E105.1<br/>The Porter alone writes the split/merge quantity of Group B's off-loom cloth"]
  N_E106_1["E106.1<br/>The Porter alone writes the split/merge quantity of the first-batch total cloth to be inspected"]
  N_E107_1["E107.1<br/>The Porter carries the sixty to-be-inspected bolts to the cloth inspection bench"]
  N_E108_1["E108.1<br/>The Porter unloads the sixty to-be-inspected bolts"]
  N_E109_1["E109.1<br/>The Owner goes from the sample ticket desk to the cloth inspection bench"]
  N_E110_1["E110.1<br/>The Owner alone writes the split/merge quantity of the first-batch total cloth to be inspected"]
  N_E111_1["E111.1<br/>The Owner alone writes the split/merge quantity of the conforming grey cloth batch"]
  N_E112_1["E112.1<br/>The Owner alone writes the split/merge quantity of the defect grey cloth batch"]
  N_E113_1["E113.1<br/>Confirm the separated fifty-six bolts as conforming"]
  N_E114_1["E114.1<br/>Mark the separated four bolts as defect"]
  N_E115_1["E115.1<br/>Write the first per-bolt inspection results into the original cloth inspection book"]
  N_E116_1["E116.1<br/>Weaver B goes from Loom Bay B to the cloth inspection bench to collect defect cloth"]
  N_E117_1["E117.1<br/>Weaver B collects the four bolts already marked defective"]
  N_E118_1["E118.1<br/>Weaver B carries the defect cloth to the defect cloth rack"]
  N_E119_1["E119.1<br/>The Porter picks up the fifty-six conforming grey bolts"]
  N_E120_1["E120.1<br/>The Porter carries the conforming grey cloth to the storehouse"]
  N_E121_1["E121.1<br/>The Steward goes from the sample ticket desk to the storehouse to inspect goods"]
  N_E122_1["E122.1<br/>The Steward verifies the conforming grey cloth in the storehouse on site"]
  N_E006_1 --> N_E067_1
  N_E006_1 --> N_E068_1
  N_E007_1 --> N_E052_1
  N_E007_1 --> N_E052_2
  N_E008_1 --> N_E053_2
  N_E009_1 --> N_E054_1
  N_E009_1 --> N_E055_1
  N_E009_1 --> N_E056_1
  N_E009_1 --> N_E057_1
  N_E009_1 --> N_E058_1
  N_E009_1 --> N_E059_1
  N_E011_1 --> N_E109_1
  N_E011_1 --> N_E121_1
  N_E052_1 --> N_E052_2
  N_E052_1 --> N_E069_1
  N_E052_2 --> N_E053_1
  N_E052_2 --> N_E064_1
  N_E052_2 --> N_E074_1
  N_E053_1 --> N_E053_2
  N_E053_1 --> N_E072_1
  N_E053_2 --> N_E056_1
  N_E053_2 --> N_E059_1
  N_E053_2 --> N_E075_1
  N_E053_2 --> N_E081_1
  N_E054_1 --> N_E084_1
  N_E055_1 --> N_E084_1
  N_E056_1 --> N_E056_2
  N_E056_1 --> N_E084_1
  N_E056_2 --> N_E060_1
  N_E056_2 --> N_E085_1
  N_E056_2 --> N_E088_1
  N_E056_2 --> N_E098_1
  N_E057_1 --> N_E092_1
  N_E058_1 --> N_E092_1
  N_E059_1 --> N_E059_2
  N_E059_1 --> N_E092_1
  N_E059_2 --> N_E060_1
  N_E059_2 --> N_E093_1
  N_E059_2 --> N_E096_1
  N_E059_2 --> N_E102_1
  N_E060_1 --> N_E061_1
  N_E060_1 --> N_E104_1
  N_E060_1 --> N_E105_1
  N_E060_1 --> N_E106_1
  N_E061_1 --> N_E061_2
  N_E061_1 --> N_E107_1
  N_E061_2 --> N_E062_1
  N_E061_2 --> N_E063_1
  N_E061_2 --> N_E110_1
  N_E061_2 --> N_E111_1
  N_E061_2 --> N_E112_1
  N_E062_1 --> N_E065_1
  N_E063_1 --> N_E065_1
  N_E063_1 --> N_E066_1
  N_E063_1 --> N_E121_1
  N_E067_1 --> N_E052_1
  N_E067_1 --> N_E064_1
  N_E068_1 --> N_E052_1
  N_E068_1 --> N_E064_1
  N_E069_1 --> N_E070_1
  N_E070_1 --> N_E052_2
  N_E071_1 --> N_E052_2
  N_E072_1 --> N_E073_1
  N_E073_1 --> N_E053_2
  N_E074_1 --> N_E053_2
  N_E075_1 --> N_E076_1
  N_E076_1 --> N_E077_1
  N_E077_1 --> N_E078_1
  N_E077_1 --> N_E079_1
  N_E077_1 --> N_E080_1
  N_E078_1 --> N_E082_1
  N_E078_1 --> N_E090_1
  N_E078_1 --> N_E097_1
  N_E079_1 --> N_E082_1
  N_E079_1 --> N_E090_1
  N_E079_1 --> N_E097_1
  N_E080_1 --> N_E082_1
  N_E080_1 --> N_E090_1
  N_E080_1 --> N_E097_1
  N_E081_1 --> N_E082_1
  N_E082_1 --> N_E083_1
  N_E083_1 --> N_E054_1
  N_E083_1 --> N_E055_1
  N_E083_1 --> N_E056_1
  N_E084_1 --> N_E056_2
  N_E085_1 --> N_E086_1
  N_E086_1 --> N_E087_1
  N_E089_1 --> N_E090_1
  N_E090_1 --> N_E091_1
  N_E091_1 --> N_E057_1
  N_E091_1 --> N_E058_1
  N_E091_1 --> N_E059_1
  N_E092_1 --> N_E059_2
  N_E093_1 --> N_E094_1
  N_E093_1 --> N_E116_1
  N_E094_1 --> N_E095_1
  N_E094_1 --> N_E116_1
  N_E095_1 --> N_E116_1
  N_E096_1 --> N_E116_1
  N_E097_1 --> N_E098_1
  N_E098_1 --> N_E099_1
  N_E099_1 --> N_E100_1
  N_E100_1 --> N_E101_1
  N_E100_1 --> N_E104_1
  N_E100_1 --> N_E105_1
  N_E100_1 --> N_E106_1
  N_E101_1 --> N_E102_1
  N_E102_1 --> N_E103_1
  N_E103_1 --> N_E060_1
  N_E104_1 --> N_E061_1
  N_E105_1 --> N_E061_1
  N_E106_1 --> N_E061_1
  N_E107_1 --> N_E108_1
  N_E108_1 --> N_E061_2
  N_E108_1 --> N_E119_1
  N_E109_1 --> N_E061_2
  N_E110_1 --> N_E113_1
  N_E110_1 --> N_E114_1
  N_E111_1 --> N_E113_1
  N_E111_1 --> N_E114_1
  N_E112_1 --> N_E113_1
  N_E112_1 --> N_E114_1
  N_E113_1 --> N_E115_1
  N_E113_1 --> N_E119_1
  N_E114_1 --> N_E115_1
  N_E114_1 --> N_E117_1
  N_E115_1 --> N_E065_1
  N_E116_1 --> N_E117_1
  N_E117_1 --> N_E118_1
  N_E118_1 --> N_E062_1
  N_E119_1 --> N_E120_1
  N_E120_1 --> N_E063_1
  N_E121_1 --> N_E122_1
  N_E122_1 --> N_E066_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM017` | `after` | `E007.1` | `E052.1` |
| `TM018` | `after` | `E052.1` | `E052.2` |
| `TM019` | `after` | `E052.2` | `E053.1` |
| `TM020` | `after` | `E053.1` | `E053.2` |
| `TM021` | `after` | `E053.2` | `E056.1` |
| `TM022` | `after` | `E009.1` | `E056.1` |
| `TM023` | `after` | `E056.1` | `E056.2` |
| `TM024` | `after` | `E053.2` | `E059.1` |
| `TM025` | `after` | `E059.1` | `E059.2` |
| `TM026` | `after` | `E056.2` | `E060.1` |
| `TM027` | `after` | `E059.2` | `E060.1` |
| `TM028` | `after` | `E060.1` | `E061.1` |
| `TM029` | `after` | `E061.1` | `E061.2` |
| `TM030` | `after` | `E061.2` | `E062.1` |
| `TM031` | `after` | `E061.2` | `E063.1` |
| `TM032` | `after` | `E052.2` | `E064.1` |
| `TM033` | `after` | `E062.1` | `E065.1` |
| `TM034` | `after` | `E063.1` | `E065.1` |
| `TM035` | `after` | `E063.1` | `E066.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC003 | starts_together | E056.1 | E056.1 | E059.1 | E059.1 |
| CC004 | starts_together | E067.1 | E067.1 | E068.1 | E068.1 |
| CC005 | starts_together | E078.1 | E078.1 | E080.1 | E080.1 |
| CC006 | starts_together | E079.1 | E079.1 | E080.1 | E080.1 |
| CC007 | starts_together | E104.1 | E104.1 | E106.1 | E106.1 |
| CC008 | starts_together | E105.1 | E105.1 | E106.1 | E106.1 |
| CC009 | starts_together | E110.1 | E110.1 | E112.1 | E112.1 |
| CC010 | starts_together | E111.1 | E111.1 | E112.1 | E112.1 |
| CC011 | starts_together | E054.1 | E054.1 | E056.1 | E056.1 |
| CC012 | starts_together | E055.1 | E055.1 | E056.1 | E056.1 |
| CC013 | starts_together | E057.1 | E057.1 | E059.1 | E059.1 |
| CC014 | starts_together | E058.1 | E058.1 | E059.1 | E059.1 |

## Asset and presentation breakdown

The default Graph terrain is in the Graph breakdown; Type specifies generic assets and Item may specify dedicated assets. Records with no holder are not placed on the map and stay in the unlocated list.

| Owning A | asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A066` | loom_bay_a_book | Loom Bay A | Assets/objects/Li/document.json |
| `A067` | loom_bay_b_book | Loom Bay B | Assets/objects/Li/document.json |
| `A068` | cloth_rack | Cloth rack | Assets/objects/Li/marker.json |
| `A069` | inspect_book | Cloth inspection bench and cloth inspection book | Assets/objects/Li/document.json |
| `A070` | sub_rack_kit | Defect cloth rack | Assets/objects/Li/marker.json |
| `A071` | summary_book | Cloth-affairs summary book | Assets/objects/Li/document.json |
| `A072` | preview_book | First-inspection item book | Assets/objects/Li/document.json |
| `A073` | cloth_batch | Cloth batch | Assets/objects/Li/supply_sack.json |
| `A074` | first_silk_charge | First-batch nine and a half dan of silk for use | Assets/objects/Li/supply_sack.json |
| `A075` | weaver_a | Weaver A | Assets/objects/Li/artisan.json |
| `A076` | warp_charge_a | First-batch Group A warp beams | Assets/objects/Li/supply_sack.json |
| `A077` | warp_charge_b | First-batch Group B warp beams | Assets/objects/Li/supply_sack.json |
| `A079` | first_cloth_a | First-batch Group A thirty grey bolts | Assets/objects/Li/supply_sack.json |
| `A080` | weaver_b | Weaver B | Assets/objects/Li/artisan.json |
| `A081` | first_cloth_b | First-batch Group B thirty grey bolts | Assets/objects/Li/supply_sack.json |
| `A082` | good_cloth | First-batch fifty-six conforming grey bolts | Assets/objects/Li/supply_sack.json |
| `A083` | bad_cloth | First-batch four defect grey bolts | Assets/objects/Li/supply_sack.json |
