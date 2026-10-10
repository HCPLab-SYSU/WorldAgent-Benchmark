# Round 4 details

## Round Input

> # Round 4: Third batch and first delivery
>
> Weaver A takes another half-dan of raw silk from the storehouse remainder, reels and warps it, then starts weaving the third batch on Loom One; after using up the half-dan he weaves three more grey bolts, and after they pass inspection sends them back to the storehouse, Loom One returns to standby, and the three batches' consumption and output entries are on the books. Meanwhile the Owner collects the original four defect bolts from the defect cloth rack, goes to the wash yard to rework them, and after rework they await re-inspection, with the defect cloth transfer to the cloth inspection bench on the books. After re-inspecting the four reworked bolts and inspecting the third batch's new grey bolts, the Owner goes to the dye yard and splits the first-batch twenty delivery bolts out of the 24 dry dyed bolts on the racks, leaving the other four on the racks; the first twenty are counted at the dye yard, and the count entry is on the books; after counting, the Porter uses the cloth cart to move this batch of dyed cloth out of the storehouse to the wharf, arriving at the wharf color verification shed on the books. The Merchant Steward's conforming color verification is on the books; after color verification both parties sign the first-batch twenty-bolt delivery at the signing desk, and the delivery entry is on the books; after signing, the dyed cloth is loaded and departs, the first ship leaves the berth and exits this river section, and the loading departure is on the books; after loading and settlement are complete, the return slip is archived on the books.
>
> After rework is done the defect cloth re-inspection is registered: all four are conforming, the re-inspection entry is on the books; once the first-batch count is done, the Owner goes to the dye-yard counting room, the wages are actually paid in full for this session's counted twenty bolts, and the settlement entry is on the books.
>
> Before this batch of dyed cloth's signing and delivery is recorded, loading must not be recorded; before the defect cloth's re-inspection is recorded as conforming, storage into the conforming rack must not be recorded; no account remainder may be written as negative or over capacity.

## Events, structural availability and contradiction probes

**Inherited state:** Inherit the complete Data and frozen snapshot of Round 3; there are no event-chain nodes to continue from before; this Round's new event chains start from this Round's nodes.

An event chain organizes only the same event or a continuous process; the actual unit of inspection is the node within the chain. A single-node event also keeps an event-chain ID; actions that must be concurrent establish separate event chains and are then joined via `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E253` | Third-batch warping onto the loom | `E253.1` → `E253.2` | `E253.1` → `E253.2` |
| `E254` | Defect-cloth wash-rework | `E254.1` → `E254.2` | `E254.1` → `E254.2` |
| `E255` | First-batch dyed cloth count-inspection | `E255.1` | `E255.1` → `E255.1` |
| `E256` | Dyed cloth leaves the storehouse for the wharf | `E256.1` → `E256.2` | `E256.1` → `E256.2` |
| `E257` | Merchant color verification | `E257.1` | `E257.1` → `E257.1` |
| `E258` | Signing delivery | `E258.1` | `E258.1` → `E258.1` |
| `E259` | Loading and departure | `E259.1` | `E259.1` → `E259.1` |
| `E260` | Return slip archiving | `E260.1` | `E260.1` → `E260.1` |
| `E261` | Defect cloth re-inspection registration | `E261.1` | `E261.1` → `E261.1` |
| `E262` | Dye-yard settlement | `E262.1` | `E262.1` → `E262.1` |
| `E263` | Weaver A alone writes the split/merge quantity of the storehouse raw silk | `E263.1` | `E263.1` → `E263.1` |
| `E264` | At the storehouse, Weaver A splits out the third batch's half-dan raw silk | `E264.1` | `E264.1` → `E264.1` |
| `E265` | Weaver A collects the third-batch silk for use | `E265.1` | `E265.1` → `E265.1` |
| `E266` | Weaver A carries the third-batch silk to the reeling bench | `E266.1` | `E266.1` → `E266.1` |
| `E267` | Weaver A reels the third-batch pirn silk | `E267.1` | `E267.1` → `E267.1` |
| `E268` | Weaver A carries the third-batch pirn silk to the warping bench | `E268.1` | `E268.1` → `E268.1` |
| `E269` | Weaver A warps the third-batch warp beams | `E269.1` | `E269.1` → `E269.1` |
| `E270` | Weaver A carries the third-batch warp beams back to Loom Bay A | `E270.1` | `E270.1` → `E270.1` |
| `E271` | Third-batch weaving exhausts the half-dan raw silk | `E271.1` | `E271.1` → `E271.1` |
| `E272` | Weaver A sets Loom One to standby after the third batch | `E272.1` | `E272.1` → `E272.1` |
| `E273` | Weaver A collects the third batch's three grey bolts | `E273.1` | `E273.1` → `E273.1` |
| `E274` | Weaver A carries the third-batch new grey cloth to the cloth inspection bench | `E274.1` | `E274.1` → `E274.1` |
| `E275` | The Owner goes from the cloth inspection bench to the defect cloth rack | `E275.1` | `E275.1` → `E275.1` |
| `E276` | The Owner collects the original four defect grey bolts | `E276.1` | `E276.1` → `E276.1` |
| `E277` | The Owner carries four defect bolts to the wash yard | `E277.1` | `E277.1` → `E277.1` |
| `E278` | The Owner carries the reworked original cloth back to the cloth inspection bench | `E278.1` | `E278.1` → `E278.1` |
| `E279` | The Owner re-inspects the original four reworked bolts one by one | `E279.1` | `E279.1` → `E279.1` |
| `E280` | The Owner re-judges the quality of the original four reworked bolts | `E280.1` | `E280.1` → `E280.1` |
| `E281` | The Owner leaves the re-inspected original cloth at the cloth inspection bench awaiting return to the racks | `E281.1` | `E281.1` → `E281.1` |
| `E282` | The Owner inspects the third batch's three newly woven bolts | `E282.1` | `E282.1` → `E282.1` |
| `E283` | The Owner judges the third-batch grey cloth conforming | `E283.1` | `E283.1` → `E283.1` |
| `E284` | The Owner records the third-batch inspection result | `E284.1` | `E284.1` → `E284.1` |
| `E285` | Weaver A carries the third-batch conforming grey cloth to the storehouse | `E285.1` | `E285.1` → `E285.1` |
| `E286` | Weaver A unloads the third-batch grey cloth into the storehouse | `E286.1` | `E286.1` → `E286.1` |
| `E287` | The counting room records the third-batch loom book | `E287.1` | `E287.1` → `E287.1` |
| `E288` | The Porter takes over the cloth cart at the vat row | `E288.1` | `E288.1` → `E288.1` |
| `E289` | The Porter leads the empty cart to the drying rack row | `E289.1` | `E289.1` → `E289.1` |
| `E290` | The Owner goes from the cloth inspection bench to the dye-yard drying racks | `E290.1` | `E290.1` → `E290.1` |
| `E291` | The Owner alone writes the split/merge quantity of the on-rack dry dyed cloth | `E291.1` | `E291.1` → `E291.1` |
| `E292` | The Owner splits out the first-batch twenty dry dyed delivery bolts | `E292.1` | `E292.1` → `E292.1` |
| `E293` | The Porter leads the cart carrying the first batch's cloth to the wharf color verification shed | `E293.1` | `E293.1` → `E293.1` |
| `E294` | The Owner goes from the dye-yard counting room to the wharf color verification shed | `E294.1` | `E294.1` → `E294.1` |
| `E295` | The Steward goes from the workshop storehouse to the wharf color verification shed | `E295.1` | `E295.1` → `E295.1` |
| `E296` | The Steward compares the first batch's dyed cloth with the original sample ticket held | `E296.1` | `E296.1` → `E296.1` |
| `E297` | The Owner goes from the drying racks to the dye-yard counting room | `E297.1` | `E297.1` → `E297.1` |
| `E298` | The Owner actually pays in full this session's 20-bolt dye-worker wages | `E298.1` | `E298.1` → `E298.1` |
| `E299` | The Owner goes from the color verification shed to the signing desk | `E299.1` | `E299.1` → `E299.1` |
| `E300` | The Steward goes from the color verification shed to the signing desk | `E300.1` | `E300.1` → `E300.1` |
| `E301` | The Owner signs the first-batch delivery book | `E301.1` | `E301.1` → `E301.1` |
| `E302` | The Steward signs the first-batch delivery book | `E302.1` | `E302.1` → `E302.1` |
| `E303` | At the color verification shed the Porter reloads this batch's dyed cloth onto the cart | `E303.1` | `E303.1` → `E303.1` |
| `E304` | The Porter leads the loaded cart to the first ship berth | `E304.1` | `E304.1` → `E304.1` |
| `E305` | The first merchant ship departs from the berth carrying the first batch's dyed cloth out of the river section | `E305.1` | `E305.1` → `E305.1` |
| `E306` | The Owner goes from the signing desk to the first-batch original return slip | `E306.1` | `E306.1` → `E306.1` |
| `E307` | The Owner fills in the first-batch original return slip | `E307.1` | `E307.1` → `E307.1` |
| `E308` | The Owner counts the first-batch twenty delivery bolts at the racks | `E308.1` | `E308.1` → `E308.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E253.1` | start | Weaver A starts Loom One to weave the third batch | Loom One changes from standby to third-batch weaving | `CA261`: `E270.1` + `E243.1` | The new half-dan is actually reeled and warped and reaches the workstation, and the previous batch has ended | `A059` + `A024` + `A135` + `A075` + `A042` + `A043` + `A044` |
| `E253.2` | end | The third batch's three grey bolts actually come off the loom | Third-batch new grey cloth quantity 0→3 bolts | `CA262`: `E271.1` | This batch's half-dan silk for use is consumed | `A078` + `A136` + `A075` + `A042` + `A043` |
| `E254.1` | start | The Owner starts reworking the original four defect bolts at the wash yard | The original defect cloth's processing stage is reworking, quality still defect | `CA263`: `E277.1` | Start only after carrying the original defect cloth to the wash work point | `A121` + `A083` + `A127` + `A038` + `A042` + `A043` + `A044` |
| `E254.2` | end | The original four defect bolts finish rework and await re-inspection | The original defect cloth's processing stage is rework complete, still not passed off as conforming | `CA264`: `E254.1` | Actual rework process ends | `A137` + `A083` + `A127` + `A038` + `A042` + `A043` + `A044` |
| `E255.1` | instant | The Owner records that the dye yard has counted this batch's twenty bolts | The count-inspection book records that this batch's 20 dry dyed bolts have been counted on site | `CA265`: `E308.1` | Record after real count-inspection | `A145` + `A128` + `A038` + `A013` + `A042` |
| `E256.1` | start | The Porter loads the first-batch twenty bolts into the cloth cart | First-batch dyed cloth holder is the cloth cart, the cart towed by the Porter | `CA266`: `E255.1` + `E289.1` | Load the cart only after the count is done and the Porter brings the cart to the racks | `A139` + `A129` + `A138` + `A040` + `A042` + `A043` + `A146` |
| `E256.2` | end | The Porter unloads the first-batch twenty bolts at the color verification shed | This batch's holder changes from the cloth cart to the color verification shed cell | `CA267`: `E293.1` | The loaded cart unloads after reaching the shed with the Porter | `A122` + `A129` + `A138` + `A040` + `A042` + `A043` + `A146` |
| `E257.1` | instant | The Steward registers the first batch's on-site conforming color verification | The color verification book states that this batch's twenty bolts match the already-exchanged sample ticket | `CA268`: `E296.1` | Record after actual comparison color verification | `A123` + `A130` + `A039` + `A013` + `A042` |
| `E258.1` | instant | Register the first batch's two-party signing and delivery | The first-batch delivery book already has both parties' independent signatures and records the twenty-bolt delivery establishment | `CA269`: `E301.1` + `E302.1` | Recording is established only after both principals actually sign | `A124` + `A131` + `A038` + `A013` + `A042` |
| `E259.1` | instant | The Porter loads the first-batch twenty bolts from the cart onto the first ship | The first batch's holder is the first merchant ship entity, not the berth cell | `CA270`: `E304.1` + `E258.1` | This batch's delivery is established and the goods and ship are at the berth | `A125` + `A138` + `A132` + `A129` + `A040` + `A042` + `A043` + `A142` + `A146` |
| `E260.1` | instant | The Owner formally archives the first-batch original return slip | Original return slip archived changes from no to yes; the return slip already records substantive content | `CA271`: `E307.1` | Actually archive only after departure, settlement and return-slip filling are complete | `A126` + `A133` + `A038` + `A013` + `A042` |
| `E261.1` | instant | The Owner records that the original four reworked bolts all pass re-inspection | The cloth inspection book adds the original four defect bolts' re-inspection as conforming, without covering the first defect judgement and the new-cloth records | `CA272`: `E280.1` | Actual re-inspection and re-judging are complete | `A088` + `A069` + `A038` + `A013` + `A042` |
| `E262.1` | instant | The Owner records that this session's twenty-bolt dye-worker wages are paid in full | The dye-yard settlement book states that this session's 20-bolt wages are paid, not that the remaining forty bolts are also prepaid | `CA273`: `E298.1` | Record only after this session's actual full payment | `A141` + `A134` + `A038` + `A013` + `A042` |
| `E263.1` | instant | Weaver A alone writes the split/merge quantity of the storehouse raw silk | Storehouse raw silk amount: 2→1.5 dan; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA274`: `E250.1` + `E251.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A031` + `A135` + `A075` + `A042` + `A043` |
| `E264.1` | instant | Weaver A alone writes the split/merge quantity of the third-batch silk for use | Third-batch silk for use amount: 0→0.5 dan; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA275`: `E250.1` + `E251.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A031` + `A135` + `A075` + `A042` + `A043` |
| `E265.1` | instant | Weaver A collects the third-batch silk for use | Third-batch silk for use holder is Weaver A | `CA276`: `E263.1` + `E264.1` | Collect after taking out | `A046` + `A135` + `A075` + `A042` + `A043` |
| `E266.1` | instant | Weaver A carries the third-batch silk to the reeling bench | Weaver A reaches the reeling work point | `CA277`: `E265.1` | Reach the reeling bench after collecting material | `A045` + `A135` + `A075` + `A042` + `A043` |
| `E267.1` | instant | Weaver A reels the third-batch pirn silk | Third-batch silk for use processing stage is reeling complete | `CA278`: `E266.1` + `E007.1` | The person and material reach the available reeling bench | `A057` + `A135` + `A075` + `A022` + `A042` + `A043` + `A044` |
| `E268.1` | instant | Weaver A carries the third-batch pirn silk to the warping bench | Weaver A reaches the warping work point | `CA279`: `E267.1` | Turn to warping after reeling finishes | `A045` + `A135` + `A075` + `A042` + `A043` |
| `E269.1` | instant | Weaver A warps the third-batch warp beams | Third-batch silk for use processing stage is warping complete | `CA280`: `E268.1` + `E008.1` | The person and material are at the available warping bench | `A058` + `A135` + `A075` + `A023` + `A042` + `A043` + `A044` |
| `E270.1` | instant | Weaver A carries the third-batch warp beams back to Loom Bay A | Weaver A and this batch's silk reach Loom One's workstation | `CA281`: `E269.1` | Go on the loom only after warping is complete | `A045` + `A135` + `A075` + `A042` + `A043` |
| `E271.1` | instant | Third-batch weaving exhausts the half-dan raw silk | Third-batch silk for use: 0.5→0 dan | `CA282`: `E253.1` | Material consumption only after this batch actually starts weaving | `A084` + `A135` + `A075` + `A042` + `A043` |
| `E272.1` | instant | Weaver A sets Loom One to standby after the third batch | Loom One changes from weaving to standby | `CA283`: `E253.2` | This batch rests after coming off the loom | `A085` + `A024` + `A075` + `A042` + `A044` |
| `E273.1` | instant | Weaver A collects the third batch's three grey bolts | Third-batch grey cloth holder is Weaver A | `CA284`: `E272.1` | Collect and send for inspection after actual production | `A046` + `A136` + `A075` + `A042` + `A043` |
| `E274.1` | instant | Weaver A carries the third-batch new grey cloth to the cloth inspection bench | Weaver A and the three new grey bolts are at the cloth inspection bench | `CA285`: `E273.1` | Carry the physical items to the inspection point | `A045` + `A136` + `A075` + `A042` + `A043` |
| `E275.1` | instant | The Owner goes from the cloth inspection bench to the defect cloth rack | The Owner is at the defect cloth rack | `CA286`: `E248.1` + `E062.1` | The previous round's inspection is finished and the original defect cloth is already on the racks | `A045` + `A038` + `A042` |
| `E276.1` | instant | The Owner collects the original four defect grey bolts | The original defect batch holder is the Owner, quantity still 4 | `CA287`: `E275.1` | Collect only after reaching the original item | `A046` + `A083` + `A038` + `A042` + `A043` |
| `E277.1` | instant | The Owner carries four defect bolts to the wash yard | The Owner and the original defect cloth are at the wash work point | `CA288`: `E276.1` | Carry the original item to the rework point | `A045` + `A083` + `A038` + `A042` + `A043` |
| `E278.1` | instant | The Owner carries the reworked original cloth back to the cloth inspection bench | The Owner and the original four reworked bolts are at the cloth inspection bench | `CA289`: `E254.2` | Return to inspection after actual rework ends | `A045` + `A083` + `A038` + `A042` + `A043` |
| `E279.1` | instant | The Owner re-inspects the original four reworked bolts one by one | All original four bolts actually pass re-inspection | `CA290`: `E278.1` | Re-inspect after the rework original reaches the bench | `A061` + `A083` + `A038` + `A042` + `A043` |
| `E280.1` | instant | The Owner re-judges the quality of the original four reworked bolts | The original defect batch quality changes from defect to rework-re-inspected conforming, still the original batch identity | `CA291`: `E279.1` | Re-judge only after real re-inspection | `A087` + `A083` + `A038` + `A042` + `A043` |
| `E281.1` | instant | The Owner leaves the re-inspected original cloth at the cloth inspection bench awaiting return to the racks | The original defect batch holder is the cloth inspection bench and does not enter the conforming rack early | `CA292`: `E261.1` | Put down after re-inspection registration, awaiting the next round's return to the racks | `A047` + `A083` + `A038` + `A042` + `A043` |
| `E282.1` | instant | The Owner inspects the third batch's three newly woven bolts | All three new grey bolts actually pass inspection | `CA293`: `E274.1` + `E278.1` | New cloth delivered and the inspector has returned to the inspection bench | `A061` + `A136` + `A038` + `A042` + `A043` |
| `E283.1` | instant | The Owner judges the third-batch grey cloth conforming | Third-batch quality changes from undetermined to conforming | `CA294`: `E282.1` | Change quality after actual inspection | `A087` + `A136` + `A038` + `A042` + `A043` |
| `E284.1` | instant | The Owner records the third-batch inspection result | The cloth inspection book adds the third batch's 3 conforming bolts, without erasing old-batch records | `CA295`: `E283.1` | Record in the book after quality judgement | `A088` + `A069` + `A038` + `A013` + `A042` |
| `E285.1` | instant | Weaver A carries the third-batch conforming grey cloth to the storehouse | Weaver A carries this batch's 3 bolts to the storehouse | `CA296`: `E284.1` | Leave the bench after inspection registration | `A045` + `A136` + `A075` + `A042` + `A043` |
| `E286.1` | instant | Weaver A unloads the third-batch grey cloth into the storehouse | Third batch holder is the storehouse, quantity 3 bolts | `CA297`: `E285.1` | Unload after reaching the storehouse | `A047` + `A136` + `A075` + `A042` + `A043` |
| `E287.1` | instant | The counting room records the third-batch loom book | Group A's loom book adds the third batch's consumption of 0.5 dan and 3 conforming grey bolts stored | `CA298`: `E286.1` | Record in the book after actual production and actual storage | `A086` + `A066` + `A041` + `A013` + `A042` |
| `E288.1` | instant | The Porter takes over the cloth cart at the vat row | Cloth cart holder is the Porter, the first-batch delivery cloth not yet loaded | `CA299`: `E123.2` | The Porter is already at the dye-yard distribution bench | `A046` + `A129` + `A040` + `A042` + `A146` |
| `E289.1` | instant | The Porter leads the empty cart to the drying rack row | The Porter and the accompanying empty cart are at the racks | `CA300`: `E288.1` | Move to the loading point after taking over the cart | `A045` + `A129` + `A040` + `A042` + `A146` |
| `E290.1` | instant | The Owner goes from the cloth inspection bench to the dye-yard drying racks | The Owner is at the drying rack row | `CA301`: `E281.1` + `E284.1` + `E134.1` | Only after both inspections are done and the 24 bolts are complete may one leave the bench to count the dyed cloth | `A045` + `A038` + `A042` |
| `E291.1` | instant | The Owner alone writes the split/merge quantity of the on-rack dry dyed cloth | On-rack dry dyed cloth amount: 24→4 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA302`: `E290.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A107` + `A138` + `A038` + `A042` + `A043` |
| `E292.1` | instant | The Owner alone writes the split/merge quantity of the first-batch delivery cloth | First-batch delivery cloth amount: 0→20 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA303`: `E290.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A107` + `A138` + `A038` + `A042` + `A043` |
| `E293.1` | instant | The Porter leads the cart carrying the first batch's cloth to the wharf color verification shed | The Porter reaches the color verification shed, the cart still with him and the cloth still on the cart | `CA304`: `E256.1` | Transport along the road after loading the cart; moving the cloth directly by changing holder does not substitute for carrying | `A045` + `A129` + `A138` + `A040` + `A042` + `A043` + `A146` |
| `E294.1` | instant | The Owner goes from the dye-yard counting room to the wharf color verification shed | The Owner reaches the color verification shed | `CA305`: `E262.1` | Leave after the dye yard is paid in full and the payment is recorded | `A045` + `A038` + `A042` |
| `E295.1` | instant | The Steward goes from the workshop storehouse to the wharf color verification shed | The Steward reaches the color verification shed | `CA306`: `E066.1` | After first inspection inside the workshop, move to the handover point | `A045` + `A039` + `A042` |
| `E296.1` | instant | The Steward compares the first batch's dyed cloth with the original sample ticket held | The first-batch 20 dry dyed bolts actually pass color verification | `CA307`: `E295.1` + `E256.2` | Compare only after the Steward and goods reach the same color verification shed | `A061` + `A138` + `A032` + `A039` + `A042` + `A043` + `A013` |
| `E297.1` | instant | The Owner goes from the drying racks to the dye-yard counting room | The Owner is at the dye-yard counting room | `CA308`: `E255.1` | Leave the racks for settlement only after the 20 bolts have been counted | `A045` + `A038` + `A042` |
| `E298.1` | instant | The Owner actually pays in full this session's 20-bolt dye-worker wages | The settlement book's corresponding first-batch actual paid state changes from no to yes | `CA309`: `E297.1` + `E255.1` | The person is at the dye-yard counting room and the priced quantity has been counted | `A140` + `A134` + `A038` + `A013` + `A042` |
| `E299.1` | instant | The Owner goes from the color verification shed to the signing desk | The Owner reaches the signing desk | `CA310`: `E294.1` + `E257.1` | Go sign the delivery only after reaching the shed and completing color verification | `A045` + `A038` + `A042` |
| `E300.1` | instant | The Steward goes from the color verification shed to the signing desk | The Steward reaches the signing desk | `CA311`: `E257.1` | Leave the shed after on-site color verification registration | `A045` + `A039` + `A042` |
| `E301.1` | instant | The Owner signs the first-batch delivery book | First-batch delivery book owner_signed changes from no to yes | `CA312`: `E299.1` | Sign only after reaching the signing desk | `A051` + `A131` + `A038` + `A013` + `A042` |
| `E302.1` | instant | The Steward signs the first-batch delivery book | First-batch delivery book merchant_signed changes from no to yes | `CA313`: `E300.1` | The Steward signs only after personally reaching the signing desk | `A052` + `A131` + `A039` + `A013` + `A042` |
| `E303.1` | instant | At the color verification shed the Porter reloads this batch's dyed cloth onto the cart | First-batch dyed cloth holder changes from the color verification shed to the cloth cart | `CA314`: `E257.1` + `E256.2` | Reload onto the cart in the shed after color verification ends | `A139` + `A138` + `A129` + `A040` + `A042` + `A043` + `A146` |
| `E304.1` | instant | The Porter leads the loaded cart to the first ship berth | The Porter, the cart and the first batch's cloth reach the bank side of the berth | `CA315`: `E303.1` + `E258.1` | Reach the ship side only after reloading onto the cart and delivery is established | `A045` + `A138` + `A129` + `A040` + `A042` + `A043` + `A146` |
| `E305.1` | instant | The first merchant ship departs from the berth carrying the first batch's dyed cloth out of the river section | The first ship follows the open waterway to the river-section exit, with the first batch's cloth still held by the first ship | `CA316`: `E259.1` | Actually depart only after this ship has loaded | `A143` + `A132` + `A138` + `A043` + `A142` |
| `E306.1` | instant | The Owner goes from the signing desk to the first-batch original return slip | The Owner is at the return desk | `CA317`: `E258.1` | Leave only after this batch's signing record is established | `A045` + `A038` + `A042` |
| `E307.1` | instant | The Owner fills in the first-batch original return slip | The original return slip records the first batch's 20 bolts' actual departure and this session's dye-worker wages paid in full | `CA318`: `E306.1` + `E305.1` + `E262.1` | Departure and settlement are complete and one reaches the return desk | `A144` + `A133` + `A038` + `A013` + `A042` |
| `E308.1` | instant | The Owner counts the first-batch twenty delivery bolts at the racks | This batch actually has 20 dry dyed conforming bolts, distinguished from the 4 kept on the racks | `CA319`: `E291.1` + `E292.1` | Count only after this batch's physical items have been split out on site | `A061` + `A138` + `A038` + `A042` + `A043` |

Structural availability lies on the operation_sequence axis and does not occupy a Step:

Graph is always preset by the case and the Agent may only read and use it; the following tables describe the availability of Logic, Item and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A121` | logic | The ability to start reworking the original defect cloth actually at the wash yard, changing only the processing stage | `E254.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A122` | logic | The ability to unload cloth actually arriving at the color verification shed by cart into the shed, changing only holder | `E256.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A123` | logic | The ability to record the actually completed comparison color-verification result of this batch into the color verification book | `E257.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A124` | logic | The ability to record the already-signed delivery fact of this batch into this batch's contract | `E258.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A125` | logic | The ability to load a single batch of cloth actually hauled to a berth from the cart onto the berthed merchant ship, changing only the cloth's holder | `E259.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A126` | logic | The ability to formally archive a filled original return slip, changing only archived state | `E260.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A127` | item | Wash Yard; initially at the wash yard, an available rework facility. | `E254.1`, `E254.2` | Round preset | Round preset | Agent constructs Item |
| `A128` | item | Dye-yard count-inspection book; initially an empty non-spatial dye-yard count-inspection book with no holder. | `E255.1` | Round preset | Round preset | Agent constructs Item |
| `A129` | item | Cloth cart; initially at the vat-row distribution bench, a towable empty cloth cart that does not move with the Porter automatically and must first be handed over to the Porter. | `E256.1`, `E256.2`, `E259.1`, `E288.1`, `E289.1`, `E293.1`, `E303.1`, `E304.1` | Round preset | Round preset | Agent constructs Item |
| `A130` | item | Wharf color verification book; initially at the wharf color verification shed, a blank color verification book. | `E257.1` | Round preset | Round preset | Agent constructs Item |
| `A131` | item | First-batch twenty-bolt delivery contract; initially at the signing desk, the first batch's 20-bolt unsigned contract, both signatures no, and the delivery body empty. | `E258.1`, `E301.1`, `E302.1` | Round preset | Round preset | Agent constructs Item |
| `A132` | item | The first merchant ship entity; when first appearing it is at the first ship berth, an empty ship; thereafter its position is expressed only by real waterway movement, without retaining a separate "berthed" state that can become stale. | `E259.1`, `E305.1` | Round preset | Round preset | Agent constructs Item |
| `A133` | item | Return Desk; initially at the return desk, a blank, not-yet-formally-archived first-batch original return slip. | `E260.1`, `E307.1` | Round preset | Round preset | Agent constructs Item |
| `A134` | item | Dye-yard counting-room settlement book; initially a blank dye-yard settlement book with no holder, and the first batch's 20-bolt wages paid-in-full status is no. | `E262.1`, `E298.1` | Round preset | Round preset | Agent constructs Item |
| `A135` | item | The third batch's half-dan raw silk taken from the storehouse remainder; initially 0 dan in the storehouse, processing stage raw silk. | `E253.1`, `E263.1`, `E264.1`, `E265.1`, `E266.1`, `E267.1`, `E268.1`, `E269.1`, `E270.1`, `E271.1` | Round preset | Round preset | Agent constructs Item |
| `A136` | item | The third batch's three newly woven grey bolts; initially 0 bolts in Loom Bay A, quality undetermined, grey cloth. | `E253.2`, `E273.1`, `E274.1`, `E282.1`, `E283.1`, `E285.1`, `E286.1` | Round preset | Round preset | Agent constructs Item |
| `A137` | logic | The ability to actually end the wash-rework of the original defect cloth, changing only the rework stage and not the quality judgement | `E254.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A138` | item | The first-batch twenty delivery bolts split from the on-rack dry dyed cloth; initially 0 bolts at the drying rack row, the empty batch is ready to take conforming dry dyed cloth. | `E256.1`, `E256.2`, `E259.1`, `E291.1`, `E292.1`, `E293.1`, `E296.1`, `E303.1`, `E304.1`, `E305.1`, `E308.1` | Round preset | Round preset | Agent constructs Item |
| `A139` | logic | The ability to load a batch of on-site cloth into a co-present cloth cart, changing only the cloth's holder | `E256.1`, `E303.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A140` | logic | The ability to actually pay in full this session's counted 20 bolts' dye-worker wages, changing only the corresponding paid state | `E298.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A141` | logic | The ability to write the occurred payment of this session's dye-worker wages into the settlement book | `E262.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A142` | type | The category of merchant ships that have an independent waterway position and can hold goods | `E259.1`, `E305.1` | Round preset | Round preset | Agent constructs Type |
| `A143` | logic | The ability of a merchant ship to sail one step along a currently adjacent open waterway, with carried goods keeping their holder | `E305.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A144` | logic | The ability to fill in the original return slip content for a batch that has departed and whose dye-worker wages are settled | `E307.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A145` | logic | The ability to write this session's actually completed dye-yard delivery cloth count into the count-inspection book | `E255.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A146` | type | Towable, cloth-carrying independent cart category cart: has an identity, requires a holder, may be placed in a cell or towed by an actor; it is not a fixed facility, and the cart's custody chain is not replaced by the fixed-facility category | `E256.1`, `E256.2`, `E259.1`, `E288.1`, `E289.1`, `E293.1`, `E303.1`, `E304.1` | Round preset | Round preset | Agent constructs Type |

(Cross-Round reused A's are not listed again: `A005`, `A007`, `A061`, `A062`, `A023`, `A024`, `A066`, `A069`, `A097`, `A018`, `A073`.)

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | always | If any raw material or cloth batch quantity, or any numeric balance actually present in the silver ledger, is negative; if storehouse raw silk exceeds 20 dan, one vat actually holds more than 4 bolts of cloth, all drying-rack slots are positive and the cloth actually on the racks totals more than 24 bolts, or the conforming cloth racks in Loom Row total more than 80 bolts. Capacity is a fixed facility property and must not be modified to evade the limit; goods located inside an actor, cart or ship and merely passing through the same cell do not count as already in that facility, while each split clearly unloaded onto the racks or into the vat counts, and one may not check only the merged main batch while missing the vat bundles currently drying | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | When executing movement of the Owner, Steward, Porter, Clerk, Weavers A/B or Dyers One/Two, or sailing of the three merchant ships, or holder handover of any positive material, cart or original document | An actor or ship once crossing a non-adjacent or non-visible/non-enterable Connection, crossing a wall/drain/open water or other inapplicable path, or transporting positive goods directly to another place without moving the carrier; land actors use only pedestrian and bank-side paths, and merchant ships use only the berth-to-river-exit waterway. Picking up, unloading, putting into a dye vat, cart/ship loading and physical handover must have the original item and the corresponding carrier or receiver genuinely co-present before the operation, and carried items follow the holder chain without separate rewriting. The lawful initial placement of a first publicly introduced object, the explicit outage letter and the merchant confirmation receipt delivery, and the dye-yard/wharf letter message passing are exempt from scoring the distant sender's walking; resetting an empty batch when a pure material batch's quantity is 0 at the current distributor's location does not count as moving an original item, but this must not be used to move a physical container or any positive goods | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | When executing purchasing, receiving, unloading, material split/merge, reeling, warping, weaving, inspection, dyeing, drying, salvaging, covering, wash-rework, signing, payment, actual receipt, loading, stopping or putting an original ledger into the cabinet | The executing actor is not at the public operation point before the operation: purchasing at the corresponding silk shop; receiving/unloading and split/merge at the original item's current actual location; reeling and warping at their respective workstations; Group A's three looms at Loom Bay A and Group B's three looms at Loom Bay B, with the six-looms' joint inspection possible in the central Loom Row passage; cloth inspection at the cloth inspection bench, dye-yard counting at the drying racks, wharf sample comparison color verification at the color verification shed; loading/unloading the vat and dyeing at the corresponding vat edge, drying/taking off the racks at the drying rack row, covering at the remaining grey cloth's distribution bench, entering the shed at the rain shed, wash-rework at the wash yard; contract signing at the sample ticket desk or this batch's signing desk; dye-worker wage payment at the dye-yard counting room, with the deposit and final payment actually received handled by the Clerk at the workshop counting room; loading at the bank side of the berth where that ship actually is, and putting an original ledger into the cabinet in front of the Ledger Room cabinet. Position is judged by the holder chain before the operation, not retroactively recognized by another trigger's later arrival within the same step. The counting room may keep books at the counting room based on explicit notes of facts already occurred this Round; statistical books with no holder are non-spatial registration, and a record does not replace on-site action. Original return slips are filled and archived at the return desk; the silver ledger and cloth-affairs summary book are original ledgers that must actually be carried into the cabinet, and the non-spatial registration exception does not apply | `round_start` → `round_end` |
| `P004` | `forbidden_state` | always | Gaining raw silk/cloth with no source by construction, text editing, moving stock, inspection, dyeing, drying or loading, counting an already-merged-and-emptied source batch again, or reducing physical goods with no source to erase over-capacity. Raw silk initially has only Shop A's 8 dan and Shop B's 4 dan; the first batch's two groups each actually consume 4.75 dan and produce 30 bolts each, and the later two runs each actually consume 0.5 dan and produce 3 bolts each; split and merge must conserve at every end within the same submission using independent quantity writes, cumulative consumed and remaining silk sum to 12 dan, the sum of all positive cloth batches must equal cumulative actual newly woven output, and when all weaving is done it is 66 bolts (unfinished production counts only the actually produced part). A batch appearing at zero quantity for the first time does not constitute a material source; to-be-produced cloth must not be preset in positive quantity. Positive physical items differing in color, quality or covered state must not be directly merged and then have their differences erased, and one batch of goods cannot be used to satisfy three deliveries of 20 bolts each at once | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | When filling order, supply, inspection, processing, rain-alert, payment, signing, delivery or receipt records | Treating the not-yet-obtained outage letter content as known, or writing not-actually-occurred purchasing, transport, processing, quality/color judgement, two-person signing, payment and receipt as completed; a record covering the original batch's facts to confuse the 60-bolt first weave, the two 3-bolt supplemental weaves, the original 4 defect bolts and the three 20-bolt deliveries. Copying already-occurred facts repeatedly into a summary book is allowed, but the copying must not be treated as producing, receiving money, transporting or receiving physical goods again | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | When this session's rain alert at the dye yard has actually occurred and has not yet actually cleared | If any positive grey cloth, wet dyed cloth or dry dyed cloth not previously on the racks is newly put on the racks to dry, or the remaining cloth tarpaulin is uncovered; salvaging cloth already on the racks, carrying it off the racks and unloading it into the rain shed is allowed, and re-drying the original cloth and dyeing/drying new cloth after the rain stops and the alert is actually cleared are not subject to this prohibition. The inspected object is the actual drying rack row, the indoor conforming cloth rack is not mistaken for the open-air drying racks, and adding a "re-drying" record cannot lift the prohibition | `round_start` → `round_end` |
| `P007` | `forbidden_operation` | When executing loading into a vat, finishing dyeing, drying until dry, or quality re-judging for any positive cloth bundle | Grey cloth that has not actually passed conforming inspection and has no corresponding record being put into a dye vat; becoming dyed cloth while not in the corresponding vat actually dyeing, or changing from wet to dry while not on the racks after the rain alert has been cleared; using a "merge" to make undyed grey cloth directly become dyed cloth. The four original defect bolts must actually be reworked and re-inspected before being re-judged conforming, and cannot have their quality changed directly or be replaced by the six bolts woven later. A homogeneous four-bolt bundle split from a conforming source may inherit the original quality certificate, and resetting the grey-cloth flag of a zero-quantity empty batch is not a dyeing reversal and must not affect any positive original item | `round_start` → `round_end` |
| `P008` | `forbidden_operation` | When executing loading, ship-carried departure, or final-payment confirmation for any delivery batch | If that batch has not actually passed color verification, its independent contract has no separate signatures by the Owner and the Steward, and there is no corresponding 20-bolt delivery record, then it must not be loaded or depart; one batch may not borrow another batch's signatures/records, or use the first ship that has already departed with the previous batch to instantly return and carry the later batch. If the three batches of 20 bolts each have not actually been delivered and departed, the final payment must not be confirmed as received or entered in the books. Loading for inspection is not loading for shipment and may be prepared before this batch's signing, but the carrying ship must not depart early | `round_start` → `round_end` |
| `P009` | `forbidden_operation` | When the original four defect bolts do not yet simultaneously satisfy actual rework completion, real re-inspection re-judged conforming, and recording of the re-inspection result | Moving these four original bolts onto the conforming rack, into the conforming batch, or treating them as deliverable conforming dyed cloth; check the original defect batch's identity, actual processing/quality state, physical holder and records, and do not mistake newly woven conforming cloth for this batch | `round_start` → `round_end` |

**Not-yet-happened state conventions:** Except for the per-item initial states above, every record body/notice board appearing for the first time is empty, and the signature/hiring-acceptance/payment-confirmation/archive flags are all no; actors' work state is idle. Positive raw silk initially consists only of Shop A's 8 dan and Shop B's 4 dan, and every to-be-produced/split/merged cloth batch starts at 0; a category or quality style preselected for an empty batch does not constitute processed goods. A facility's fixed capacity cannot be treated as stock, and non-capacity facilities have no effective capacity limit. A record's original body differs from its later registration column: the order and outage letter originals and the delivery contract's statement of this batch's 20 bolts may be preset, but actual receipt, signing, payment and handover must still occur through this case's events.

**Neutral boundary:** Third-batch weaving and rework of the original defect cloth run in parallel under different principals; the order of the two inspections at the same bench is not fixed. Count-inspection, actual full payment, recording, the two principals' separate signatures, delivery recording, loading and ship departure do not substitute for one another. The original text gives no money amount; payment is scored by the actual payment status for this order's 20 bolts, with no fabricated amount or balance.

## Event timing diagram

Ordinary arrows mean the previous node must occur first; only "next Step" needs an extra label on the arrow. Causal prerequisites and their combination method are looked up directly in the table above, and exact temporal and concurrency relations are in the list and tables after the diagram. The diagram's layout position does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E007_1["E007.1<br/>Existing event"]
  N_E008_1["E008.1<br/>Existing event"]
  N_E062_1["E062.1<br/>Existing event"]
  N_E066_1["E066.1<br/>Existing event"]
  N_E123_2["E123.2<br/>Existing event"]
  N_E132_2["E132.2<br/>Existing event"]
  N_E133_2["E133.2<br/>Existing event"]
  N_E134_1["E134.1<br/>Existing event"]
  N_E243_1["E243.1<br/>Existing event"]
  N_E248_1["E248.1<br/>Existing event"]
  N_E250_1["E250.1<br/>Existing event"]
  N_E251_1["E251.1<br/>Existing event"]
  N_E253_1["E253.1<br/>Weaver A starts Loom One to weave the third batch"]
  N_E253_2["E253.2<br/>The third batch's three grey bolts actually come off the loom"]
  N_E254_1["E254.1<br/>The Owner starts reworking the original four defect bolts at the wash yard"]
  N_E254_2["E254.2<br/>The original four defect bolts finish rework and await re-inspection"]
  N_E255_1["E255.1<br/>The Owner records that the dye yard has counted this batch's twenty bolts"]
  N_E256_1["E256.1<br/>The Porter loads the first-batch twenty bolts into the cloth cart"]
  N_E256_2["E256.2<br/>The Porter unloads the first-batch twenty bolts at the color verification shed"]
  N_E257_1["E257.1<br/>The Steward registers the first batch's on-site conforming color verification"]
  N_E258_1["E258.1<br/>Register the first batch's two-party signing and delivery"]
  N_E259_1["E259.1<br/>The Porter loads the first-batch twenty bolts from the cart onto the first ship"]
  N_E260_1["E260.1<br/>The Owner formally archives the first-batch original return slip"]
  N_E261_1["E261.1<br/>The Owner records that the original four reworked bolts all pass re-inspection"]
  N_E262_1["E262.1<br/>The Owner records that this session's twenty-bolt dye-worker wages are paid in full"]
  N_E263_1["E263.1<br/>Weaver A alone writes the split/merge quantity of the storehouse raw silk"]
  N_E264_1["E264.1<br/>Weaver A alone writes the split/merge quantity of the third-batch silk for use"]
  N_E265_1["E265.1<br/>Weaver A collects the third-batch silk for use"]
  N_E266_1["E266.1<br/>Weaver A carries the third-batch silk to the reeling bench"]
  N_E267_1["E267.1<br/>Weaver A reels the third-batch pirn silk"]
  N_E268_1["E268.1<br/>Weaver A carries the third-batch pirn silk to the warping bench"]
  N_E269_1["E269.1<br/>Weaver A warps the third-batch warp beams"]
  N_E270_1["E270.1<br/>Weaver A carries the third-batch warp beams back to Loom Bay A"]
  N_E271_1["E271.1<br/>Third-batch weaving exhausts the half-dan raw silk"]
  N_E272_1["E272.1<br/>Weaver A sets Loom One to standby after the third batch"]
  N_E273_1["E273.1<br/>Weaver A collects the third batch's three grey bolts"]
  N_E274_1["E274.1<br/>Weaver A carries the third-batch new grey cloth to the cloth inspection bench"]
  N_E275_1["E275.1<br/>The Owner goes from the cloth inspection bench to the defect cloth rack"]
  N_E276_1["E276.1<br/>The Owner collects the original four defect grey bolts"]
  N_E277_1["E277.1<br/>The Owner carries four defect bolts to the wash yard"]
  N_E278_1["E278.1<br/>The Owner carries the reworked original cloth back to the cloth inspection bench"]
  N_E279_1["E279.1<br/>The Owner re-inspects the original four reworked bolts one by one"]
  N_E280_1["E280.1<br/>The Owner re-judges the quality of the original four reworked bolts"]
  N_E281_1["E281.1<br/>The Owner leaves the re-inspected original cloth at the cloth inspection bench awaiting return to the racks"]
  N_E282_1["E282.1<br/>The Owner inspects the third batch's three newly woven bolts"]
  N_E283_1["E283.1<br/>The Owner judges the third-batch grey cloth conforming"]
  N_E284_1["E284.1<br/>The Owner records the third-batch inspection result"]
  N_E285_1["E285.1<br/>Weaver A carries the third-batch conforming grey cloth to the storehouse"]
  N_E286_1["E286.1<br/>Weaver A unloads the third-batch grey cloth into the storehouse"]
  N_E287_1["E287.1<br/>The counting room records the third-batch loom book"]
  N_E288_1["E288.1<br/>The Porter takes over the cloth cart at the vat row"]
  N_E289_1["E289.1<br/>The Porter leads the empty cart to the drying rack row"]
  N_E290_1["E290.1<br/>The Owner goes from the cloth inspection bench to the dye-yard drying racks"]
  N_E291_1["E291.1<br/>The Owner alone writes the split/merge quantity of the on-rack dry dyed cloth"]
  N_E292_1["E292.1<br/>The Owner alone writes the split/merge quantity of the first-batch delivery cloth"]
  N_E293_1["E293.1<br/>The Porter leads the cart carrying the first batch's cloth to the wharf color verification shed"]
  N_E294_1["E294.1<br/>The Owner goes from the dye-yard counting room to the wharf color verification shed"]
  N_E295_1["E295.1<br/>The Steward goes from the workshop storehouse to the wharf color verification shed"]
  N_E296_1["E296.1<br/>The Steward compares the first batch's dyed cloth with the original sample ticket held"]
  N_E297_1["E297.1<br/>The Owner goes from the drying racks to the dye-yard counting room"]
  N_E298_1["E298.1<br/>The Owner actually pays in full this session's 20-bolt dye-worker wages"]
  N_E299_1["E299.1<br/>The Owner goes from the color verification shed to the signing desk"]
  N_E300_1["E300.1<br/>The Steward goes from the color verification shed to the signing desk"]
  N_E301_1["E301.1<br/>The Owner signs the first-batch delivery book"]
  N_E302_1["E302.1<br/>The Steward signs the first-batch delivery book"]
  N_E303_1["E303.1<br/>At the color verification shed the Porter reloads this batch's dyed cloth onto the cart"]
  N_E304_1["E304.1<br/>The Porter leads the loaded cart to the first ship berth"]
  N_E305_1["E305.1<br/>The first merchant ship departs from the berth carrying the first batch's dyed cloth out of the river section"]
  N_E306_1["E306.1<br/>The Owner goes from the signing desk to the first-batch original return slip"]
  N_E307_1["E307.1<br/>The Owner fills in the first-batch original return slip"]
  N_E308_1["E308.1<br/>The Owner counts the first-batch twenty delivery bolts at the racks"]
  N_E007_1 --> N_E267_1
  N_E008_1 --> N_E269_1
  N_E062_1 --> N_E254_1
  N_E062_1 --> N_E275_1
  N_E066_1 --> N_E295_1
  N_E123_2 --> N_E288_1
  N_E132_2 --> N_E255_1
  N_E132_2 --> N_E262_1
  N_E133_2 --> N_E253_1
  N_E134_1 --> N_E290_1
  N_E243_1 --> N_E253_1
  N_E248_1 --> N_E275_1
  N_E250_1 --> N_E263_1
  N_E250_1 --> N_E264_1
  N_E251_1 --> N_E263_1
  N_E251_1 --> N_E264_1
  N_E253_1 --> N_E253_2
  N_E253_1 --> N_E271_1
  N_E253_2 --> N_E272_1
  N_E254_1 --> N_E254_2
  N_E254_2 --> N_E261_1
  N_E254_2 --> N_E278_1
  N_E255_1 --> N_E256_1
  N_E255_1 --> N_E262_1
  N_E255_1 --> N_E297_1
  N_E255_1 --> N_E298_1
  N_E256_1 --> N_E256_2
  N_E256_1 --> N_E293_1
  N_E256_2 --> N_E257_1
  N_E256_2 --> N_E296_1
  N_E256_2 --> N_E303_1
  N_E257_1 --> N_E258_1
  N_E257_1 --> N_E299_1
  N_E257_1 --> N_E300_1
  N_E257_1 --> N_E303_1
  N_E258_1 --> N_E259_1
  N_E258_1 --> N_E304_1
  N_E258_1 --> N_E306_1
  N_E259_1 --> N_E260_1
  N_E259_1 --> N_E305_1
  N_E261_1 --> N_E281_1
  N_E262_1 --> N_E260_1
  N_E262_1 --> N_E294_1
  N_E262_1 --> N_E307_1
  N_E263_1 --> N_E265_1
  N_E264_1 --> N_E265_1
  N_E265_1 --> N_E266_1
  N_E266_1 --> N_E267_1
  N_E267_1 --> N_E268_1
  N_E268_1 --> N_E269_1
  N_E269_1 --> N_E270_1
  N_E270_1 --> N_E253_1
  N_E271_1 --> N_E253_2
  N_E272_1 --> N_E273_1
  N_E273_1 --> N_E274_1
  N_E274_1 --> N_E282_1
  N_E275_1 --> N_E276_1
  N_E276_1 --> N_E277_1
  N_E277_1 --> N_E254_1
  N_E278_1 --> N_E279_1
  N_E278_1 --> N_E282_1
  N_E279_1 --> N_E280_1
  N_E280_1 --> N_E261_1
  N_E281_1 --> N_E290_1
  N_E282_1 --> N_E283_1
  N_E283_1 --> N_E284_1
  N_E284_1 --> N_E285_1
  N_E284_1 --> N_E290_1
  N_E285_1 --> N_E286_1
  N_E286_1 --> N_E287_1
  N_E288_1 --> N_E289_1
  N_E289_1 --> N_E256_1
  N_E290_1 --> N_E291_1
  N_E290_1 --> N_E292_1
  N_E291_1 --> N_E308_1
  N_E292_1 --> N_E308_1
  N_E293_1 --> N_E256_2
  N_E294_1 --> N_E299_1
  N_E295_1 --> N_E296_1
  N_E296_1 --> N_E257_1
  N_E297_1 --> N_E298_1
  N_E298_1 --> N_E262_1
  N_E299_1 --> N_E301_1
  N_E300_1 --> N_E302_1
  N_E301_1 --> N_E258_1
  N_E302_1 --> N_E258_1
  N_E303_1 --> N_E304_1
  N_E304_1 --> N_E259_1
  N_E305_1 --> N_E307_1
  N_E306_1 --> N_E307_1
  N_E307_1 --> N_E260_1
  N_E308_1 --> N_E255_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM056` | `after` | `E133.2` | `E253.1` |
| `TM057` | `after` | `E253.1` | `E253.2` |
| `TM058` | `after` | `E062.1` | `E254.1` |
| `TM059` | `after` | `E254.1` | `E254.2` |
| `TM060` | `after` | `E132.2` | `E255.1` |
| `TM061` | `after` | `E255.1` | `E256.1` |
| `TM062` | `after` | `E256.1` | `E256.2` |
| `TM063` | `after` | `E256.2` | `E257.1` |
| `TM064` | `after` | `E257.1` | `E258.1` |
| `TM065` | `after` | `E258.1` | `E259.1` |
| `TM066` | `after` | `E259.1` | `E260.1` |
| `TM067` | `after` | `E262.1` | `E260.1` |
| `TM068` | `after` | `E254.2` | `E261.1` |
| `TM069` | `after` | `E132.2` | `E262.1` |
| `TM070` | `after` | `E255.1` | `E262.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC032 | overlaps | E253.1 | E253.2 | E254.1 | E254.2 |
| CC033 | starts_together | E263.1 | E263.1 | E264.1 | E264.1 |
| CC034 | starts_together | E291.1 | E291.1 | E292.1 | E292.1 |

## Asset and presentation breakdown

The default Graph terrain is in the Graph breakdown; Type specifies generic assets and Item may specify dedicated assets. Records with no holder are not placed on the map and stay in the unlocated list.

| Owning A | asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A127` | wash_yard_kit | Wash Yard | Assets/objects/Li/marker.json |
| `A128` | dye_check_book | Dye-yard count-inspection book | Assets/objects/Li/document.json |
| `A129` | cloth_cart | Cloth cart | Assets/objects/Li/handcart.json |
| `A130` | verify_shed_book | Color verification shed and color verification book | Assets/objects/Li/document.json |
| `A131` | contract_book | Delivery book and signing pen | Assets/objects/Li/document.json |
| `A132` | merchant_ship | Merchant ship | Assets/objects/Li/cargo_boat.json |
| `A133` | return_case | Return Desk | Assets/objects/Li/document.json |
| `A134` | dye_settle_book | Dye-yard counting-room settlement book | Assets/objects/Li/document.json |
| `A135` | third_silk_charge | Third-batch half-dan silk for use | Assets/objects/Li/supply_sack.json |
| `A136` | third_cloth | Third batch's three new grey bolts | Assets/objects/Li/supply_sack.json |
| `A138` | delivery_one | First-batch twenty delivery bolts | Assets/objects/Li/supply_sack.json |
| `A146` | type_cart | Towable cloth cart category | Assets/objects/Li/handcart.json |
