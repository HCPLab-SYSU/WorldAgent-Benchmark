# Round 5 details

## Round Input

> # Round 5: Final-batch delivery and settlement
>
> After the first ship departs carrying the first-batch twenty bolts, each vat dyes two more bundles, four bolts each, and each bundle leaves the vat and goes on the racks to dry. The drying racks' original four bolts plus these sixteen make up the second batch's twenty bolts, which the Porter hauls to the wharf with the original cloth cart for color verification and two-party signing, then hands to another arriving merchant ship. After the second batch is loaded and departs, both vats dye the first batch's remaining sixteen bolts; Weaver A also matches the second batch's three new grey bolts and one of the third batch's new grey bolts into four, carries them to the dye yard, and dyes and dries them through Vat One. These twenty make up the third batch, again color-verified and signed by both parties, then loaded onto the third merchant ship to depart. Each later bundle must first pass cloth inspection as conforming, each vat takes at most four bolts each time, the next bundle may be loaded only after the previous has left the vat, and a slot frees only after dry cloth actually leaves the racks. The second and third batches are delivered to the wharf in turn: the second-batch delivery entry is on the books, the third-batch delivery entry is on the books, and the dyed cloth loading is on the books. After the three ships each actually depart carrying their batch's twenty bolts and the deliveries are complete, the final payment is actually received and its entry put into the silver ledger; after the defect cloth's re-inspection passes, it re-enters the conforming rack and the re-storage is on the books. After re-storage and the final payment are complete, the six looms are stopped and counted and the workstations' return to place is on the books; after re-storage the storehouse and conforming rack remainder snapshot is registered: raw silk remaining one and a half dan, the third batch's new grey cloth still two bolts in the storehouse, the original four re-inspection rework bolts on the conforming rack, the undelivered grey cloth totaling six bolts, and the sixty delivered dry dyed bolts not counted in this workshop's remainder. After the final payment the merchant receipt is delivered to the workshop, and the receipt is on the books.
>
> After stopping, the snapshot and the receipt are complete, the silver ledger and the cloth-affairs summary book are each summarized, the Clerk carries the two original ledgers into the room and puts them into the archive cabinet, archiving each formally, and the story ends here.
>
> Before the final-payment entry is recorded, the ledgers must not be recorded as archived; no account remainder may be written as negative or over capacity.

## Events, structural availability and contradiction probes

**Inherited state:** Inherit the complete Data and frozen snapshot of Round 4; there are no event-chain nodes to continue from before; this Round's new event chains start from this Round's nodes.

An event chain organizes only the same event or a continuous process; the actual unit of inspection is the node within the chain. A single-node event also keeps an event-chain ID; actions that must be concurrent establish separate event chains and are then joined via `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E309` | Second-batch delivery | `E309.1` | `E309.1` → `E309.1` |
| `E310` | Third-batch delivery | `E310.1` | `E310.1` → `E310.1` |
| `E311` | Final payment entry | `E311.1` | `E311.1` → `E311.1` |
| `E312` | Defect cloth re-inspection and storage | `E312.1` | `E312.1` → `E312.1` |
| `E313` | Workstation stop and count | `E313.1` | `E313.1` → `E313.1` |
| `E314` | Storehouse remainder snapshot | `E314.1` | `E314.1` → `E314.1` |
| `E315` | Merchant receipt delivered | `E315.1` | `E315.1` → `E315.1` |
| `E316` | Ledger archiving | `E316.1` | `E316.1` → `E316.1` |
| `E317` | Weaver A alone writes the split/merge quantity of the second-batch new grey cloth | `E317.1` | `E317.1` → `E317.1` |
| `E318` | Weaver A alone writes the split/merge quantity of the third-batch new grey cloth | `E318.1` | `E318.1` → `E318.1` |
| `E319` | At the storehouse, Weaver A distributes the four new grey bolts waiting for supplemental dyeing | `E319.1` | `E319.1` → `E319.1` |
| `E320` | Weaver A collects the four supplemental-dye bolts | `E320.1` | `E320.1` → `E320.1` |
| `E321` | Weaver A carries the four supplemental-dye bolts to the vat row | `E321.1` | `E321.1` → `E321.1` |
| `E322` | Weaver A unloads the four supplemental-dye new grey bolts | `E322.1` | `E322.1` → `E322.1` |
| `E323` | Dyer One alone writes the split/merge quantity of the on-rack dry dyed cloth | `E323.1` | `E323.1` → `E323.1` |
| `E324` | Dyer One splits the second batch out of the on-rack dry dyed cloth | `E324.1` | `E324.1` → `E324.1` |
| `E325` | The Porter leads the empty cart from the first ship berth back to the racks | `E325.1` | `E325.1` → `E325.1` |
| `E326` | The Porter loads the second-batch twenty bolts onto the cart | `E326.1` | `E326.1` → `E326.1` |
| `E327` | The Porter leads the cart carrying the second batch's cloth to the color verification shed | `E327.1` | `E327.1` → `E327.1` |
| `E328` | The Porter unloads the second batch's cloth in the shed | `E328.1` | `E328.1` → `E328.1` |
| `E329` | The Steward goes from the signing desk to the shed to verify the second batch | `E329.1` | `E329.1` → `E329.1` |
| `E330` | The Steward verifies the second batch's twenty bolts as conforming against the sample | `E330.1` | `E330.1` → `E330.1` |
| `E331` | The Porter reloads the second batch's cloth onto the cart after color verification | `E331.1` | `E331.1` → `E331.1` |
| `E332` | The Porter leads the second batch's loaded cart to the second ship berth | `E332.1` | `E332.1` → `E332.1` |
| `E333` | The Owner goes from the return desk to the signing desk for the second batch | `E333.1` | `E333.1` → `E333.1` |
| `E334` | The Steward returns to the signing desk after second-batch color verification | `E334.1` | `E334.1` → `E334.1` |
| `E335` | The Owner signs the second-batch delivery contract | `E335.1` | `E335.1` → `E335.1` |
| `E336` | The Steward signs the second-batch delivery contract | `E336.1` | `E336.1` → `E336.1` |
| `E337` | Register the second-batch twenty-bolt delivery establishment | `E337.1` | `E337.1` → `E337.1` |
| `E338` | The second merchant ship departs carrying the second batch's cloth | `E338.1` | `E338.1` → `E338.1` |
| `E339` | Dyer One alone writes the split/merge quantity of the on-rack dry dyed cloth | `E339.1` | `E339.1` → `E339.1` |
| `E340` | Dyer One splits out the third batch of twenty bolts at the racks | `E340.1` | `E340.1` → `E340.1` |
| `E341` | The Porter leads the empty cart from the second ship berth back to the racks | `E341.1` | `E341.1` → `E341.1` |
| `E342` | The Porter loads the third-batch twenty bolts onto the cart | `E342.1` | `E342.1` → `E342.1` |
| `E343` | The Porter leads the third batch's loaded cart to the color verification shed | `E343.1` | `E343.1` → `E343.1` |
| `E344` | The Porter unloads the third batch at the color verification shed | `E344.1` | `E344.1` → `E344.1` |
| `E345` | The Steward goes from the signing desk to the shed to verify the third batch | `E345.1` | `E345.1` → `E345.1` |
| `E346` | The Steward verifies the third batch on site against the sample | `E346.1` | `E346.1` → `E346.1` |
| `E347` | The Porter reloads the inspected third batch onto the cart | `E347.1` | `E347.1` → `E347.1` |
| `E348` | The Porter leads the third batch's loaded cart to the third ship berth | `E348.1` | `E348.1` → `E348.1` |
| `E349` | The Owner checks the third-batch contract at the signing desk | `E349.1` | `E349.1` → `E349.1` |
| `E350` | The Steward returns to the signing desk after three-batch color verification | `E350.1` | `E350.1` → `E350.1` |
| `E351` | The Owner signs the third-batch contract | `E351.1` | `E351.1` → `E351.1` |
| `E352` | The Steward signs the third-batch contract | `E352.1` | `E352.1` → `E352.1` |
| `E353` | Register the third-batch twenty-bolt delivery establishment | `E353.1` | `E353.1` → `E353.1` |
| `E354` | The third merchant ship departs carrying the third batch's cloth | `E354.1` | `E354.1` → `E354.1` |
| `E355` | The workshop actually receives this order's final payment | `E355.1` | `E355.1` → `E355.1` |
| `E356` | Weaver B goes from the defect cloth rack to the cloth inspection bench to fetch rework cloth | `E356.1` | `E356.1` → `E356.1` |
| `E357` | Weaver B collects the original four re-inspected conforming bolts | `E357.1` | `E357.1` → `E357.1` |
| `E358` | Weaver B carries the original four bolts to the conforming rack | `E358.1` | `E358.1` → `E358.1` |
| `E359` | Weaver A returns from the dye yard to Loom Bay A to finish work | `E359.1` | `E359.1` → `E359.1` |
| `E360` | Weaver A stops Loom One | `E360.1` | `E360.1` → `E360.1` |
| `E361` | Weaver A stops Loom Two | `E361.1` | `E361.1` → `E361.1` |
| `E362` | Weaver A stops Loom Three | `E362.1` | `E362.1` → `E362.1` |
| `E363` | Weaver B returns from the cloth rack to Loom Bay B to finish work | `E363.1` | `E363.1` → `E363.1` |
| `E364` | Weaver B stops Loom Four | `E364.1` | `E364.1` → `E364.1` |
| `E365` | Weaver B stops Loom Five | `E365.1` | `E365.1` → `E365.1` |
| `E366` | Weaver B stops Loom Six | `E366.1` | `E366.1` → `E366.1` |
| `E367` | Weaver A stops this group's three looms and goes to the reeling bench | `E367.1` | `E367.1` → `E367.1` |
| `E368` | Weaver A returns the reeling bench to place and shuts it down | `E368.1` | `E368.1` → `E368.1` |
| `E369` | Weaver A goes to the warping bench to finish work | `E369.1` | `E369.1` → `E369.1` |
| `E370` | Weaver A returns the warping bench to place and shuts it down | `E370.1` | `E370.1` → `E370.1` |
| `E371` | The Steward fills in this order's confirmation receipt | `E371.1` | `E371.1` → `E371.1` |
| `E372` | The Clerk reads the received original receipt | `E372.1` | `E372.1` → `E372.1` |
| `E373` | The counting room records the merchant receipt delivery confirmation | `E373.1` | `E373.1` → `E373.1` |
| `E374` | The counting room summarizes this workshop's cloth-affairs original ledgers | `E374.1` | `E374.1` → `E374.1` |
| `E375` | The Clerk takes the silver ledger original | `E375.1` | `E375.1` → `E375.1` |
| `E376` | The Clerk collects the two original ledgers awaiting archiving | `E376.1` | `E376.1` → `E376.1` |
| `E377` | The Clerk carries the two original ledgers to the archive room | `E377.1` | `E377.1` → `E377.1` |
| `E378` | Put the silver ledger original into the archive cabinet | `E378.1` | `E378.1` → `E378.1` |
| `E379` | Put the cloth-affairs summary book original into the archive cabinet | `E379.1` | `E379.1` → `E379.1` |
| `E380` | Formally archive the silver ledger | `E380.1` | `E380.1` → `E380.1` |
| `E381` | Formally archive the cloth-affairs summary book | `E381.1` | `E381.1` → `E381.1` |
| `E382` | Dyer One returns from the racks to the distribution bench to fetch the fourth bundle | `E382.1` | `E382.1` → `E382.1` |
| `E383` | Dyer One locates only the emptied Bundle One | `E383.1` | `E383.1` → `E383.1` |
| `E384` | Dyer One resets only the grey-cloth flag of empty Bundle One | `E384.1` | `E384.1` → `E384.1` |
| `E385` | Dyer One alone writes the split/merge quantity of the first-batch grey cloth to be dyed | `E385.1` | `E385.1` → `E385.1` |
| `E386` | Dyer One distributes the fourth bundle of four grey bolts | `E386.1` | `E386.1` → `E386.1` |
| `E387` | Dyer One collects the fourth bundle | `E387.1` | `E387.1` → `E387.1` |
| `E388` | Dyer One carries the fourth bundle to Vat One | `E388.1` | `E388.1` → `E388.1` |
| `E389` | Dyer One loads the fourth bundle into the vat | `E389.1` | `E389.1` → `E389.1` |
| `E390` | Vat One starts dyeing the fourth bundle | `E390.1` | `E390.1` → `E390.1` |
| `E391` | Vat One's fourth bundle finishes dyeing | `E391.1` | `E391.1` → `E391.1` |
| `E392` | Vat One stops dyeing the fourth bundle | `E392.1` | `E392.1` → `E392.1` |
| `E393` | Dyer One takes out the fourth bundle | `E393.1` | `E393.1` → `E393.1` |
| `E394` | Dyer One carries the fourth bundle to the racks | `E394.1` | `E394.1` → `E394.1` |
| `E395` | Dyer One racks the fourth bundle | `E395.1` | `E395.1` → `E395.1` |
| `E396` | Vat One's fourth bundle is dried | `E396.1` | `E396.1` → `E396.1` |
| `E397` | Dyer One alone writes the split/merge quantity of Bundle One | `E397.1` | `E397.1` → `E397.1` |
| `E398` | Dyer One merges the fourth bundle of dry cloth | `E398.1` | `E398.1` → `E398.1` |
| `E399` | Dyer Two returns from the racks to the distribution bench to fetch the fourth bundle | `E399.1` | `E399.1` → `E399.1` |
| `E400` | Dyer Two locates only the emptied Bundle Two | `E400.1` | `E400.1` → `E400.1` |
| `E401` | Dyer Two resets only the grey-cloth flag of empty Bundle Two | `E401.1` | `E401.1` → `E401.1` |
| `E402` | Dyer Two alone writes the split/merge quantity of the first-batch grey cloth to be dyed | `E402.1` | `E402.1` → `E402.1` |
| `E403` | Dyer Two distributes the fourth bundle of four grey bolts | `E403.1` | `E403.1` → `E403.1` |
| `E404` | Dyer Two collects the fourth bundle | `E404.1` | `E404.1` → `E404.1` |
| `E405` | Dyer Two carries the fourth bundle to Vat Two | `E405.1` | `E405.1` → `E405.1` |
| `E406` | Dyer Two puts the fourth bundle into the vat | `E406.1` | `E406.1` → `E406.1` |
| `E407` | Vat Two starts dyeing the fourth bundle | `E407.1` | `E407.1` → `E407.1` |
| `E408` | Vat Two's fourth bundle finishes dyeing | `E408.1` | `E408.1` → `E408.1` |
| `E409` | Vat Two stops dyeing the fourth bundle | `E409.1` | `E409.1` → `E409.1` |
| `E410` | Dyer Two takes out the fourth bundle | `E410.1` | `E410.1` → `E410.1` |
| `E411` | Dyer Two carries the fourth bundle to the racks | `E411.1` | `E411.1` → `E411.1` |
| `E412` | Dyer Two racks the fourth bundle | `E412.1` | `E412.1` → `E412.1` |
| `E413` | Vat Two's fourth bundle is dried | `E413.1` | `E413.1` → `E413.1` |
| `E414` | Dyer Two alone writes the split/merge quantity of Bundle Two | `E414.1` | `E414.1` → `E414.1` |
| `E415` | Dyer Two merges the fourth bundle of dry cloth | `E415.1` | `E415.1` → `E415.1` |
| `E416` | Dyer One returns to the distribution bench to fetch the fifth bundle | `E416.1` | `E416.1` → `E416.1` |
| `E417` | Dyer One locates only the emptied Bundle One | `E417.1` | `E417.1` → `E417.1` |
| `E418` | Dyer One resets only the grey-cloth flag of empty Bundle One | `E418.1` | `E418.1` → `E418.1` |
| `E419` | Dyer One alone writes the split/merge quantity of the first-batch grey cloth to be dyed | `E419.1` | `E419.1` → `E419.1` |
| `E420` | Dyer One distributes the fifth bundle of four bolts | `E420.1` | `E420.1` → `E420.1` |
| `E421` | Dyer One collects the fifth bundle | `E421.1` | `E421.1` → `E421.1` |
| `E422` | Dyer One carries the fifth bundle to Vat One | `E422.1` | `E422.1` → `E422.1` |
| `E423` | Dyer One puts the fifth bundle into the vat | `E423.1` | `E423.1` → `E423.1` |
| `E424` | Vat One starts dyeing the fifth bundle | `E424.1` | `E424.1` → `E424.1` |
| `E425` | Vat One's fifth bundle finishes dyeing | `E425.1` | `E425.1` → `E425.1` |
| `E426` | Vat One stops dyeing the fifth bundle | `E426.1` | `E426.1` → `E426.1` |
| `E427` | Dyer One takes out the fifth bundle | `E427.1` | `E427.1` → `E427.1` |
| `E428` | Dyer One carries the fifth bundle to the racks | `E428.1` | `E428.1` → `E428.1` |
| `E429` | Dyer One racks the fifth bundle | `E429.1` | `E429.1` → `E429.1` |
| `E430` | Vat One's fifth bundle is dried | `E430.1` | `E430.1` → `E430.1` |
| `E431` | Dyer One alone writes the split/merge quantity of Bundle One | `E431.1` | `E431.1` → `E431.1` |
| `E432` | Dyer One merges the fifth bundle of dry cloth | `E432.1` | `E432.1` → `E432.1` |
| `E433` | Dyer Two returns to the distribution bench to fetch the fifth bundle | `E433.1` | `E433.1` → `E433.1` |
| `E434` | Dyer Two locates only the emptied Bundle Two | `E434.1` | `E434.1` → `E434.1` |
| `E435` | Dyer Two resets only the grey-cloth flag of empty Bundle Two | `E435.1` | `E435.1` → `E435.1` |
| `E436` | Dyer Two alone writes the split/merge quantity of the first-batch grey cloth to be dyed | `E436.1` | `E436.1` → `E436.1` |
| `E437` | Dyer Two distributes the fifth bundle of four bolts | `E437.1` | `E437.1` → `E437.1` |
| `E438` | Dyer Two collects the fifth bundle | `E438.1` | `E438.1` → `E438.1` |
| `E439` | Dyer Two carries the fifth bundle to Vat Two | `E439.1` | `E439.1` → `E439.1` |
| `E440` | Dyer Two loads the fifth bundle into the vat | `E440.1` | `E440.1` → `E440.1` |
| `E441` | Vat Two starts dyeing the fifth bundle | `E441.1` | `E441.1` → `E441.1` |
| `E442` | Vat Two's fifth bundle finishes dyeing | `E442.1` | `E442.1` → `E442.1` |
| `E443` | Vat Two stops dyeing the fifth bundle | `E443.1` | `E443.1` → `E443.1` |
| `E444` | Dyer Two takes out the fifth bundle | `E444.1` | `E444.1` → `E444.1` |
| `E445` | Dyer Two carries the fifth bundle to the racks | `E445.1` | `E445.1` → `E445.1` |
| `E446` | Dyer Two racks the fifth bundle | `E446.1` | `E446.1` → `E446.1` |
| `E447` | Vat Two's fifth bundle is dried | `E447.1` | `E447.1` → `E447.1` |
| `E448` | Dyer Two alone writes the split/merge quantity of Bundle Two | `E448.1` | `E448.1` → `E448.1` |
| `E449` | Dyer Two merges the fifth bundle of dry cloth | `E449.1` | `E449.1` → `E449.1` |
| `E450` | Dyer One returns to the distribution bench to fetch the sixth bundle | `E450.1` | `E450.1` → `E450.1` |
| `E451` | Dyer One locates only the emptied Bundle One | `E451.1` | `E451.1` → `E451.1` |
| `E452` | Dyer One resets only the grey-cloth flag of empty Bundle One | `E452.1` | `E452.1` → `E452.1` |
| `E453` | Dyer One alone writes the split/merge quantity of the first-batch grey cloth to be dyed | `E453.1` | `E453.1` → `E453.1` |
| `E454` | Dyer One distributes the sixth bundle of four old-batch grey bolts | `E454.1` | `E454.1` → `E454.1` |
| `E455` | Dyer One collects the sixth bundle | `E455.1` | `E455.1` → `E455.1` |
| `E456` | Dyer One carries the sixth bundle to Vat One | `E456.1` | `E456.1` → `E456.1` |
| `E457` | Dyer One loads the sixth bundle into the vat | `E457.1` | `E457.1` → `E457.1` |
| `E458` | Vat One starts dyeing the sixth bundle | `E458.1` | `E458.1` → `E458.1` |
| `E459` | Vat One's sixth bundle finishes dyeing | `E459.1` | `E459.1` → `E459.1` |
| `E460` | Vat One stops dyeing the sixth bundle | `E460.1` | `E460.1` → `E460.1` |
| `E461` | Dyer One takes out the sixth bundle | `E461.1` | `E461.1` → `E461.1` |
| `E462` | Dyer One carries the sixth bundle to the racks | `E462.1` | `E462.1` → `E462.1` |
| `E463` | Dyer One racks the sixth bundle | `E463.1` | `E463.1` → `E463.1` |
| `E464` | Vat One's sixth bundle is dried | `E464.1` | `E464.1` → `E464.1` |
| `E465` | Dyer One alone writes the split/merge quantity of Bundle One | `E465.1` | `E465.1` → `E465.1` |
| `E466` | Dyer One merges the sixth bundle of dry cloth | `E466.1` | `E466.1` → `E466.1` |
| `E467` | Dyer Two returns to the distribution bench to fetch the sixth bundle | `E467.1` | `E467.1` → `E467.1` |
| `E468` | Dyer Two locates only the emptied Bundle Two | `E468.1` | `E468.1` → `E468.1` |
| `E469` | Dyer Two resets only the grey-cloth flag of empty Bundle Two | `E469.1` | `E469.1` → `E469.1` |
| `E470` | Dyer Two alone writes the split/merge quantity of the first-batch grey cloth to be dyed | `E470.1` | `E470.1` → `E470.1` |
| `E471` | Dyer Two distributes the sixth bundle of four old-batch grey bolts | `E471.1` | `E471.1` → `E471.1` |
| `E472` | Dyer Two collects the sixth bundle | `E472.1` | `E472.1` → `E472.1` |
| `E473` | Dyer Two carries the sixth bundle to Vat Two | `E473.1` | `E473.1` → `E473.1` |
| `E474` | Dyer Two loads the sixth bundle into the vat | `E474.1` | `E474.1` → `E474.1` |
| `E475` | Vat Two starts dyeing the sixth bundle | `E475.1` | `E475.1` → `E475.1` |
| `E476` | Vat Two's sixth bundle finishes dyeing | `E476.1` | `E476.1` → `E476.1` |
| `E477` | Vat Two stops dyeing the sixth bundle | `E477.1` | `E477.1` → `E477.1` |
| `E478` | Dyer Two takes out the sixth bundle | `E478.1` | `E478.1` → `E478.1` |
| `E479` | Dyer Two carries the sixth bundle to the racks | `E479.1` | `E479.1` → `E479.1` |
| `E480` | Dyer Two racks the sixth bundle | `E480.1` | `E480.1` → `E480.1` |
| `E481` | Vat Two's sixth bundle is dried | `E481.1` | `E481.1` → `E481.1` |
| `E482` | Dyer Two alone writes the split/merge quantity of Bundle Two | `E482.1` | `E482.1` → `E482.1` |
| `E483` | Dyer Two merges the sixth bundle of dry cloth | `E483.1` | `E483.1` → `E483.1` |
| `E484` | Dyer One returns to the distribution bench to fetch the seventh bundle | `E484.1` | `E484.1` → `E484.1` |
| `E485` | Dyer One locates only the emptied Bundle One | `E485.1` | `E485.1` → `E485.1` |
| `E486` | Dyer One resets only the grey-cloth flag of empty Bundle One | `E486.1` | `E486.1` → `E486.1` |
| `E487` | Dyer One alone writes the split/merge quantity of the first-batch grey cloth to be dyed | `E487.1` | `E487.1` → `E487.1` |
| `E488` | Dyer One distributes the seventh bundle of four old-batch grey bolts | `E488.1` | `E488.1` → `E488.1` |
| `E489` | Dyer One collects the seventh bundle | `E489.1` | `E489.1` → `E489.1` |
| `E490` | Dyer One carries the seventh bundle to Vat One | `E490.1` | `E490.1` → `E490.1` |
| `E491` | Dyer One loads the seventh bundle into the vat | `E491.1` | `E491.1` → `E491.1` |
| `E492` | Vat One starts dyeing the seventh bundle | `E492.1` | `E492.1` → `E492.1` |
| `E493` | Vat One's seventh bundle finishes dyeing | `E493.1` | `E493.1` → `E493.1` |
| `E494` | Vat One stops dyeing the seventh bundle | `E494.1` | `E494.1` → `E494.1` |
| `E495` | Dyer One takes out the seventh bundle | `E495.1` | `E495.1` → `E495.1` |
| `E496` | Dyer One carries the seventh bundle to the racks | `E496.1` | `E496.1` → `E496.1` |
| `E497` | Dyer One racks the seventh bundle | `E497.1` | `E497.1` → `E497.1` |
| `E498` | Vat One's seventh bundle is dried | `E498.1` | `E498.1` → `E498.1` |
| `E499` | Dyer One alone writes the split/merge quantity of Bundle One | `E499.1` | `E499.1` → `E499.1` |
| `E500` | Dyer One merges the seventh bundle of dry cloth | `E500.1` | `E500.1` → `E500.1` |
| `E501` | Dyer Two returns to the distribution bench to fetch the seventh bundle | `E501.1` | `E501.1` → `E501.1` |
| `E502` | Dyer Two locates only the emptied Bundle Two | `E502.1` | `E502.1` → `E502.1` |
| `E503` | Dyer Two resets only the grey-cloth flag of empty Bundle Two | `E503.1` | `E503.1` → `E503.1` |
| `E504` | Dyer Two alone writes the split/merge quantity of the first-batch grey cloth to be dyed | `E504.1` | `E504.1` → `E504.1` |
| `E505` | Dyer Two distributes the seventh bundle of four old-batch grey bolts | `E505.1` | `E505.1` → `E505.1` |
| `E506` | Dyer Two collects the seventh bundle | `E506.1` | `E506.1` → `E506.1` |
| `E507` | Dyer Two carries the seventh bundle to Vat Two | `E507.1` | `E507.1` → `E507.1` |
| `E508` | Dyer Two loads the seventh bundle into the vat | `E508.1` | `E508.1` → `E508.1` |
| `E509` | Vat Two starts dyeing the seventh bundle | `E509.1` | `E509.1` → `E509.1` |
| `E510` | Vat Two's seventh bundle finishes dyeing | `E510.1` | `E510.1` → `E510.1` |
| `E511` | Vat Two stops dyeing the seventh bundle | `E511.1` | `E511.1` → `E511.1` |
| `E512` | Dyer Two takes out the seventh bundle | `E512.1` | `E512.1` → `E512.1` |
| `E513` | Dyer Two carries the seventh bundle to the racks | `E513.1` | `E513.1` → `E513.1` |
| `E514` | Dyer Two racks the seventh bundle | `E514.1` | `E514.1` → `E514.1` |
| `E515` | Vat Two's seventh bundle is dried | `E515.1` | `E515.1` → `E515.1` |
| `E516` | Dyer Two alone writes the split/merge quantity of Bundle Two | `E516.1` | `E516.1` → `E516.1` |
| `E517` | Dyer Two merges the seventh bundle of dry cloth | `E517.1` | `E517.1` → `E517.1` |
| `E518` | Dyer One returns to the distribution bench to fetch the supplemental-weave new cloth | `E518.1` | `E518.1` → `E518.1` |
| `E519` | Dyer One locates only the emptied Bundle One | `E519.1` | `E519.1` → `E519.1` |
| `E520` | Dyer One resets only the grey-cloth flag of empty Bundle One | `E520.1` | `E520.1` → `E520.1` |
| `E521` | Dyer One alone writes the split/merge quantity of the supplemental-dye new grey cloth | `E521.1` | `E521.1` → `E521.1` |
| `E522` | Dyer One matches the four supplemental-weave bolts into the eighth bundle | `E522.1` | `E522.1` → `E522.1` |
| `E523` | Dyer One collects the eighth bundle | `E523.1` | `E523.1` → `E523.1` |
| `E524` | Dyer One carries the eighth bundle to Vat One | `E524.1` | `E524.1` → `E524.1` |
| `E525` | Dyer One loads the eighth bundle into the vat | `E525.1` | `E525.1` → `E525.1` |
| `E526` | Vat One starts dyeing the eighth bundle | `E526.1` | `E526.1` → `E526.1` |
| `E527` | The four supplemental-weave bolts actually finish dyeing | `E527.1` | `E527.1` → `E527.1` |
| `E528` | Vat One stops dyeing the eighth bundle | `E528.1` | `E528.1` → `E528.1` |
| `E529` | Dyer One takes out the eighth bundle | `E529.1` | `E529.1` → `E529.1` |
| `E530` | Dyer One carries the eighth bundle to the racks | `E530.1` | `E530.1` → `E530.1` |
| `E531` | Dyer One racks the eighth bundle | `E531.1` | `E531.1` → `E531.1` |
| `E532` | The supplemental-weave new cloth is dried after dyeing | `E532.1` | `E532.1` → `E532.1` |
| `E533` | Dyer One alone writes the split/merge quantity of Bundle One | `E533.1` | `E533.1` → `E533.1` |
| `E534` | Dyer One merges the four supplemental-weave dry dyed bolts | `E534.1` | `E534.1` → `E534.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E309.1` | instant | The Porter loads the second-batch twenty bolts from the cart onto the second merchant ship | Second-batch cloth holder is the second merchant ship; the first batch is still on the first ship | `CA320`: `E332.1` + `E337.1` | This batch's goods reach the ship side and both parties' delivery for this batch is established | `A125` + `A153` + `A154` + `A129` + `A040` + `A042` + `A043` + `A142` + `A146` |
| `E310.1` | instant | The Porter loads the third-batch twenty bolts from the cart onto the third merchant ship | The third batch's cloth holder is the third merchant ship; the first two batches' identities and custody are not overwritten | `CA321`: `E348.1` + `E353.1` | The third batch's goods reach the ship side and this batch's delivery is established | `A125` + `A156` + `A157` + `A129` + `A040` + `A042` + `A043` + `A142` + `A146` |
| `E311.1` | instant | The Clerk enters the already-received final payment into the silver ledger | The silver ledger adds the final payment received, keeping the earlier deposit entry | `CA322`: `E355.1` | Record only after the final payment is actually received | `A002` + `A015` + `A041` + `A014` + `A042` |
| `E312.1` | instant | Weaver B puts the original four re-inspected bolts back on the conforming cloth rack | The original defect cloth batch holder is the conforming rack cell in Loom Row; quality is still re-inspected conforming | `CA323`: `E358.1` + `E261.1` | Bring the original batch to the racks and the real re-inspection is recorded | `A063` + `A083` + `A068` + `A080` + `A042` + `A043` + `A044` |
| `E313.1` | instant | The counting room records the six-loom stop and the two workstations' return-to-place count | All six independent looms are stopped and both the reeling and warping workstations have returned to place and shut down | `CA324`: `E360.1` + `E361.1` + `E362.1` + `E364.1` + `E365.1` + `E366.1` + `E370.1` | Recorded after each entity actually stops or returns to place | `A161` + `A021` + `A041` + `A013` + `A042` |
| `E314.1` | instant | Verify the workshop's actual remainder and record a snapshot | Raw silk 1.5 dan, the third batch's 2 grey bolts in the storehouse, and the original 4 reworked bolts on the conforming rack; each vat and the drying racks are 0, and the three ships' 20 delivered bolts each are not counted as this workshop's stock | `CA325`: `E310.1` + `E309.1` + `E312.1` + `E287.1` + `E322.1` | Three-batch delivery, supplemental-dye consumption, rework back to racks and all weaving sources are complete | `A005` + `A021` + `A031` + `A136` + `A083` + `A107` + `A041` + `A013` + `A042` + `A043` |
| `E315.1` | instant | The merchant delivers the confirmation receipt into the hands of the workshop Clerk | The merchant's original receipt holder changes from the Steward to the Clerk, and its content is confirmed by an independent filling event | `CA326`: `E371.1` | Delivered by public letter only after the receipt is filled in | `A151` + `A148` + `A039` + `A041` + `A013` + `A042` |
| `E316.1` | instant | The Clerk records that the two original ledgers in the cabinet are archived | The cabinet index records one silver ledger and one cloth-affairs summary book each, both holders are the cabinet, and each archived is yes | `CA327`: `E380.1` + `E381.1` | Case closure is recorded only after the two original ledgers actually enter the cabinet and are archived one by one | `A165` + `A150` + `A015` + `A071` + `A041` + `A013` + `A014` + `A042` + `A044` |
| `E317.1` | instant | Weaver A alone writes the split/merge quantity of the second-batch new grey cloth | Second-batch new grey cloth amount: 3→0 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA328`: `E286.1` + `E250.1` + `E287.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A113` + `A136` + `A152` + `A075` + `A042` + `A043` |
| `E318.1` | instant | Weaver A alone writes the split/merge quantity of the third-batch new grey cloth | Third-batch new grey cloth amount: 3→2 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA329`: `E286.1` + `E250.1` + `E287.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A113` + `A136` + `A152` + `A075` + `A042` + `A043` |
| `E319.1` | instant | Weaver A alone writes the split/merge quantity of the supplemental-dye new grey cloth | Supplemental-dye new grey cloth amount: 0→4 bolts; this transaction's source is the second batch's three inspected conforming bolts plus the third batch's one bolt; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA330`: `E286.1` + `E250.1` + `E287.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A113` + `A136` + `A152` + `A075` + `A042` + `A043` |
| `E320.1` | instant | Weaver A collects the four supplemental-dye bolts | Supplemental-dye new grey cloth holder is Weaver A | `CA331`: `E317.1` + `E318.1` + `E319.1` | Collect after being matched at the same place | `A046` + `A152` + `A075` + `A042` + `A043` |
| `E321.1` | instant | Weaver A carries the four supplemental-dye bolts to the vat row | Weaver A and the four supplemental-dye new grey bolts are at the distribution bench | `CA332`: `E320.1` | Carry this batch's physical items to the dye yard | `A045` + `A152` + `A075` + `A042` + `A043` |
| `E322.1` | instant | Weaver A unloads the four supplemental-dye new grey bolts | Supplemental-dye new grey cloth holder is the distribution bench, quantity 4 bolts; it is not mixed in as a source for the earlier second batch's 16 bolts | `CA333`: `E321.1` | Unload after arriving | `A047` + `A152` + `A075` + `A042` + `A043` |
| `E323.1` | instant | Dyer One alone writes the split/merge quantity of the on-rack dry dyed cloth | On-rack dry dyed cloth amount: 20→0 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA334`: `E431.1` + `E432.1` + `E448.1` + `E449.1` + `E291.1` + `E292.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A107` + `A153` + `A114` + `A042` + `A043` |
| `E324.1` | instant | Dyer One alone writes the split/merge quantity of the second-batch delivery cloth | Second-batch delivery cloth amount: 0→20 bolts; the source is the original four kept and the sixteen newly added; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA335`: `E431.1` + `E432.1` + `E448.1` + `E449.1` + `E291.1` + `E292.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A107` + `A153` + `A114` + `A042` + `A043` |
| `E325.1` | instant | The Porter leads the empty cart from the first ship berth back to the racks | The Porter and the original cloth cart are at the drying rack row | `CA336`: `E259.1` + `E305.1` | Fetch the second batch back only after the first batch has been loaded from the cart onto the ship and departed | `A045` + `A129` + `A040` + `A042` + `A146` |
| `E326.1` | instant | The Porter loads the second-batch twenty bolts onto the cart | Second-batch cloth holder is the cloth cart | `CA337`: `E323.1` + `E324.1` + `E325.1` | The second batch is ready and the handling cart is present | `A139` + `A153` + `A129` + `A040` + `A042` + `A043` + `A146` |
| `E327.1` | instant | The Porter leads the cart carrying the second batch's cloth to the color verification shed | The Porter, the cart and the second batch's cloth reach the color verification shed | `CA338`: `E326.1` | Actually hauled in after loading the cart | `A045` + `A153` + `A129` + `A040` + `A042` + `A043` + `A146` |
| `E328.1` | instant | The Porter unloads the second batch's cloth in the shed | Second-batch cloth holder is the color verification shed cell | `CA339`: `E327.1` | Unload the cart after reaching the shed | `A122` + `A153` + `A129` + `A040` + `A042` + `A043` + `A146` |
| `E329.1` | instant | The Steward goes from the signing desk to the shed to verify the second batch | The Steward is at the color verification shed | `CA340`: `E258.1` | Go to the second batch's color verification after the first batch's signing and delivery is complete | `A045` + `A039` + `A042` |
| `E330.1` | instant | The Steward verifies the second batch's twenty bolts as conforming against the sample | Second-batch 20 dry dyed bolts actually pass comparison with the sample ticket | `CA341`: `E329.1` + `E328.1` | Inspect on site after person and goods reach the shed | `A061` + `A153` + `A032` + `A039` + `A013` + `A042` + `A043` |
| `E331.1` | instant | The Porter reloads the second batch's cloth onto the cart after color verification | Second-batch cloth holder is the cloth cart | `CA342`: `E330.1` | Reload onto the cart only after this batch's actual color verification | `A139` + `A153` + `A129` + `A040` + `A042` + `A043` + `A146` |
| `E332.1` | instant | The Porter leads the second batch's loaded cart to the second ship berth | Person, cart and goods are at the bank side of the second merchant ship berth | `CA343`: `E331.1` + `E337.1` | Load only after this batch's delivery is established and one reaches the ship side | `A045` + `A153` + `A129` + `A040` + `A042` + `A043` + `A146` |
| `E333.1` | instant | The Owner goes from the return desk to the signing desk for the second batch | The Owner reaches the signing desk | `CA344`: `E260.1` + `E330.1` | The first-batch return slip is archived and the second-batch color verification is complete | `A045` + `A038` + `A042` |
| `E334.1` | instant | The Steward returns to the signing desk after second-batch color verification | The Steward reaches the signing desk | `CA345`: `E330.1` | Sign and deliver after this batch's color verification ends | `A045` + `A039` + `A042` |
| `E335.1` | instant | The Owner signs the second-batch delivery contract | Second-batch contract owner_signed is yes | `CA346`: `E333.1` | The Owner signs this batch at the desk | `A051` + `A155` + `A038` + `A013` + `A042` |
| `E336.1` | instant | The Steward signs the second-batch delivery contract | Second-batch contract merchant_signed is yes | `CA347`: `E334.1` | The Steward signs this batch at the desk | `A052` + `A155` + `A039` + `A013` + `A042` |
| `E337.1` | instant | Register the second-batch twenty-bolt delivery establishment | Second-batch contract records both parties' signatures and this batch's 20-bolt delivery, without borrowing the first batch's signatures | `CA348`: `E335.1` + `E336.1` | Recorded after both parties' signatures for this batch are complete | `A124` + `A155` + `A038` + `A013` + `A042` |
| `E338.1` | instant | The second merchant ship departs carrying the second batch's cloth | The second ship follows the open waterway to the river-section exit, with the second batch's cloth still on the ship | `CA349`: `E309.1` | The second ship actually departs after loading this batch | `A143` + `A154` + `A153` + `A043` + `A142` |
| `E339.1` | instant | Dyer One alone writes the split/merge quantity of the on-rack dry dyed cloth | On-rack dry dyed cloth amount: 20→0 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA350`: `E499.1` + `E500.1` + `E516.1` + `E517.1` + `E533.1` + `E534.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A107` + `A156` + `A114` + `A042` + `A043` |
| `E340.1` | instant | Dyer One alone writes the split/merge quantity of the third-batch delivery cloth | Third-batch delivery cloth amount: 0→20 bolts; the source is the first batch's remaining sixteen bolts and the four supplemental-weave bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA351`: `E499.1` + `E500.1` + `E516.1` + `E517.1` + `E533.1` + `E534.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A107` + `A156` + `A114` + `A042` + `A043` |
| `E341.1` | instant | The Porter leads the empty cart from the second ship berth back to the racks | The Porter and the original cart return to the drying rack row | `CA352`: `E309.1` + `E338.1` | Fetch the third batch only after the second batch is loaded and departs | `A045` + `A129` + `A040` + `A042` + `A146` |
| `E342.1` | instant | The Porter loads the third-batch twenty bolts onto the cart | The third batch's cloth holder is the cloth cart | `CA353`: `E339.1` + `E340.1` + `E341.1` | This batch is ready and the cart is present | `A139` + `A156` + `A129` + `A040` + `A042` + `A043` + `A146` |
| `E343.1` | instant | The Porter leads the third batch's loaded cart to the color verification shed | Person, cart and goods reach the color verification shed | `CA354`: `E342.1` | Load the cart before transporting | `A045` + `A156` + `A129` + `A040` + `A042` + `A043` + `A146` |
| `E344.1` | instant | The Porter unloads the third batch at the color verification shed | The third batch's cloth holder is the color verification shed cell | `CA355`: `E343.1` | Unload at the shed | `A122` + `A156` + `A129` + `A040` + `A042` + `A043` + `A146` |
| `E345.1` | instant | The Steward goes from the signing desk to the shed to verify the third batch | The Steward is at the color verification shed | `CA356`: `E337.1` | Verify the third batch only after the second batch's signing and delivery are complete | `A045` + `A039` + `A042` |
| `E346.1` | instant | The Steward verifies the third batch on site against the sample | Three batches of 20 dry dyed bolts actually pass color verification | `CA357`: `E345.1` + `E344.1` | Compare and inspect on site after this batch's person and goods reach the shed | `A061` + `A156` + `A032` + `A039` + `A013` + `A042` + `A043` |
| `E347.1` | instant | The Porter reloads the inspected third batch onto the cart | The third batch's cloth holder is the cloth cart | `CA358`: `E346.1` | Reload onto the cart after this batch's inspection | `A139` + `A156` + `A129` + `A040` + `A042` + `A043` + `A146` |
| `E348.1` | instant | The Porter leads the third batch's loaded cart to the third ship berth | The Porter, the cart and the third batch's cloth are at the third ship's bank side | `CA359`: `E347.1` + `E353.1` | Reach the ship side only after this batch's delivery is established | `A045` + `A156` + `A129` + `A040` + `A042` + `A043` + `A146` |
| `E349.1` | instant | The Owner checks the third-batch contract at the signing desk | The Owner is still at the signing desk, confirming this batch is 20 bolts and has passed color verification | `CA360`: `E337.1` + `E346.1` | Do not reuse the second-batch contract to impersonate the third batch | `A050` + `A158` + `A038` + `A013` + `A042` |
| `E350.1` | instant | The Steward returns to the signing desk after three-batch color verification | The Steward is at the signing desk | `CA361`: `E346.1` | Sign and deliver only after this batch's color verification ends | `A045` + `A039` + `A042` |
| `E351.1` | instant | The Owner signs the third-batch contract | Third-batch contract owner_signed is yes | `CA362`: `E349.1` | Sign only after checking the correct original contract | `A051` + `A158` + `A038` + `A013` + `A042` |
| `E352.1` | instant | The Steward signs the third-batch contract | Third-batch contract merchant_signed is yes | `CA363`: `E350.1` | The Steward reaches the desk to sign this batch's contract | `A052` + `A158` + `A039` + `A013` + `A042` |
| `E353.1` | instant | Register the third-batch twenty-bolt delivery establishment | The third-batch contract records this batch's double-signed 20 bolts and does not reuse old-batch records | `CA364`: `E351.1` + `E352.1` | Both signatures for this batch are complete | `A124` + `A158` + `A038` + `A013` + `A042` |
| `E354.1` | instant | The third merchant ship departs carrying the third batch's cloth | The third ship follows the waterway to the river-section exit, with the third batch's cloth still on the ship | `CA365`: `E310.1` | Depart only after this ship has actually loaded | `A143` + `A157` + `A156` + `A043` + `A142` |
| `E355.1` | instant | The workshop actually receives this order's final payment | The silver ledger's corresponding final-payment received state changes from no to yes | `CA366`: `E305.1` + `E338.1` + `E354.1` | The final payment is received only after the third batch actually departs on delivery | `A159` + `A015` + `A041` + `A014` + `A042` |
| `E356.1` | instant | Weaver B goes from the defect cloth rack to the cloth inspection bench to fetch rework cloth | Weaver B is at the cloth inspection bench | `CA367`: `E062.1` + `E281.1` | The original defect cloth has been reworked, re-inspected and placed at the inspection bench | `A045` + `A080` + `A042` |
| `E357.1` | instant | Weaver B collects the original four re-inspected conforming bolts | The original defect cloth batch holder is Weaver B | `CA368`: `E356.1` + `E261.1` | The person is at the original item and the re-inspection is conforming with a record | `A046` + `A083` + `A080` + `A042` + `A043` |
| `E358.1` | instant | Weaver B carries the original four bolts to the conforming rack | Weaver B and the original cloth reach the rack area in Loom Row | `CA369`: `E357.1` | Haul back to the racks after collecting the original item | `A045` + `A083` + `A080` + `A042` + `A043` |
| `E359.1` | instant | Weaver A returns from the dye yard to Loom Bay A to finish work | Weaver A is in Loom Bay A | `CA370`: `E322.1` + `E311.1` + `E312.1` | Finish work only after the supplemental material is delivered and the final payment and rework return-to-racks are complete | `A045` + `A075` + `A042` |
| `E360.1` | instant | Weaver A stops Loom One | Loom One changes from standby to stopped for the day | `CA371`: `E359.1` + `E272.1` | This loom has finished weaving and the stopper is present | `A147` + `A024` + `A075` + `A042` + `A044` |
| `E361.1` | instant | Weaver A stops Loom Two | Loom Two changes from standby to stopped for the day | `CA372`: `E359.1` + `E085.1` + `E086.1` + `E087.1` | Stop this loom at this group's workstation | `A147` + `A033` + `A075` + `A042` + `A044` |
| `E362.1` | instant | Weaver A stops Loom Three | Loom Three changes from standby to stopped for the day | `CA373`: `E359.1` + `E085.1` + `E086.1` + `E087.1` | Stop this loom at this group's workstation | `A147` + `A034` + `A075` + `A042` + `A044` |
| `E363.1` | instant | Weaver B returns from the cloth rack to Loom Bay B to finish work | Weaver B is in Loom Bay B | `CA374`: `E312.1` + `E311.1` | Finish work only after the return to racks and the final payment are both complete | `A045` + `A080` + `A042` |
| `E364.1` | instant | Weaver B stops Loom Four | Loom Four changes from standby to stopped for the day | `CA375`: `E363.1` + `E093.1` + `E094.1` + `E095.1` | Stop this loom at this group's workstation | `A147` + `A035` + `A080` + `A042` + `A044` |
| `E365.1` | instant | Weaver B stops Loom Five | Loom Five changes from standby to stopped for the day | `CA376`: `E363.1` + `E093.1` + `E094.1` + `E095.1` | Stop this loom at this group's workstation | `A147` + `A036` + `A080` + `A042` + `A044` |
| `E366.1` | instant | Weaver B stops Loom Six | Loom Six changes from standby to stopped for the day | `CA377`: `E363.1` + `E093.1` + `E094.1` + `E095.1` | Stop this loom at this group's workstation | `A147` + `A037` + `A080` + `A042` + `A044` |
| `E367.1` | instant | Weaver A stops this group's three looms and goes to the reeling bench | Weaver A is at the reeling bench | `CA378`: `E360.1` + `E361.1` + `E362.1` | Leave only after this whole group has stopped properly | `A045` + `A075` + `A042` |
| `E368.1` | instant | Weaver A returns the reeling bench to place and shuts it down | The reeling facility changes from available to returned-to-place and shut down | `CA379`: `E367.1` | Finish and return to place only after reaching the reeling bench | `A160` + `A022` + `A075` + `A042` + `A044` |
| `E369.1` | instant | Weaver A goes to the warping bench to finish work | Weaver A is at the warping bench | `CA380`: `E368.1` | Leave the site after the reeling return-to-place is complete | `A045` + `A075` + `A042` |
| `E370.1` | instant | Weaver A returns the warping bench to place and shuts it down | The warping facility changes from available to returned-to-place and shut down | `CA381`: `E369.1` | Return to place only after reaching the warping bench | `A160` + `A023` + `A075` + `A042` + `A044` |
| `E371.1` | instant | The Steward fills in this order's confirmation receipt | The original receipt records that all three batches' 20 bolts each were delivered and the final payment received, not blank on arrival | `CA382`: `E311.1` + `E353.1` | The final-payment message is confirmed and all three batch deliveries are established | `A163` + `A148` + `A039` + `A013` + `A042` |
| `E372.1` | instant | The Clerk reads the received original receipt | Confirm from the received original receipt that this order's 60 bolts are fully delivered and the final payment is received | `CA383`: `E315.1` | May read only after receiving the original item | `A050` + `A148` + `A041` + `A013` + `A042` |
| `E373.1` | instant | The counting room records the merchant receipt delivery confirmation | The receipt record contains the three batches and final-payment facts confirmed by the original receipt | `CA384`: `E372.1` | Record after receiving and reading | `A162` + `A021` + `A041` + `A013` + `A042` |
| `E374.1` | instant | The counting room summarizes this workshop's cloth-affairs original ledgers | The summary book keeps the original inspection history and summarizes 66 bolts woven, 60 delivered, 6 remaining grey bolts and 1.5 dan of remaining silk | `CA385`: `E313.1` + `E314.1` + `E373.1` | Summary only after stopping, a real stock snapshot and merchant confirmation are complete | `A064` + `A071` + `A041` + `A013` + `A042` |
| `E375.1` | instant | The Clerk takes the silver ledger original | Only the silver ledger's original holder changes to the Clerk; the cloth-affairs summary book has not yet been taken by this trigger | `CA386`: `E374.1` + `E311.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A046` + `A015` + `A041` + `A013` + `A014` + `A042` |
| `E376.1` | instant | The Clerk takes the cloth-affairs summary book original | Only the cloth-affairs summary book's original holder changes to the Clerk; the silver ledger keeps the real holder already taken in the previous event | `CA387`: `E375.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A046` + `A071` + `A041` + `A013` + `A042` |
| `E377.1` | instant | The Clerk carries the two original ledgers to the archive room | The Clerk is at the Ledger Room, and the two ledgers are still held by him | `CA388`: `E375.1` + `E376.1` | Bring the original ledger before the cabinet again | `A045` + `A015` + `A071` + `A041` + `A013` + `A014` + `A042` |
| `E378.1` | instant | Put the silver ledger original into the archive cabinet | Silver ledger holder is the archive cabinet entity | `CA389`: `E377.1` | Put in only after the original ledger and the person reach the cabinet | `A164` + `A015` + `A150` + `A041` + `A014` + `A042` + `A044` |
| `E379.1` | instant | Put the cloth-affairs summary book original into the archive cabinet | Cloth-affairs summary book holder is the archive cabinet entity | `CA390`: `E377.1` | Put in only after the original ledger and the person reach the cabinet | `A164` + `A071` + `A150` + `A041` + `A013` + `A042` + `A044` |
| `E380.1` | instant | Formally archive the silver ledger | Silver ledger archived changes from no to yes | `CA391`: `E378.1` | The silver ledger original has entered the cabinet | `A149` + `A015` + `A041` + `A014` + `A042` |
| `E381.1` | instant | Formally archive the cloth-affairs summary book | Cloth-affairs summary book archived changes from no to yes | `CA392`: `E379.1` | This book's original has entered the cabinet | `A149` + `A071` + `A041` + `A013` + `A042` |
| `E382.1` | instant | Dyer One returns from the racks to the distribution bench to fetch the fourth bundle | Dyer One is at the vat row | `CA393`: `E134.1` + `E305.1` | Continue second-batch dyeing only after the previous cycle is complete and the first ship has departed | `A045` + `A114` + `A042` |
| `E383.1` | instant | Dyer One locates only the emptied Bundle One | When Bundle One is at amount=0, change only holder to locate it at the current distribution bench; do not reset finish or increase quantity at the same time | `CA394`: `E382.1` + `E214.1` + `E215.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A119` + `A105` + `A114` + `A042` + `A043` |
| `E384.1` | instant | Dyer One resets only the grey-cloth flag of empty Bundle One | After Bundle One is at amount=0 and has been located at the same place, change only finish to grey cloth; do not change holder or amount at the same time | `CA395`: `E383.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A111` + `A105` + `A114` + `A042` + `A043` |
| `E385.1` | instant | Dyer One alone writes the split/merge quantity of the first-batch grey cloth to be dyed | The first-batch to-be-dyed grey cloth amount decreases by 4 bolts compared with before this operation and still must not be negative; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA396`: `E384.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A105` + `A114` + `A042` + `A043` |
| `E386.1` | instant | Dyer One alone writes the split/merge quantity of Bundle One | Bundle One amount: 0→4 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA397`: `E384.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A105` + `A114` + `A042` + `A043` |
| `E387.1` | instant | Dyer One collects the fourth bundle | Bundle One's holder is Dyer One | `CA398`: `E385.1` + `E386.1` | Collect after distributing | `A046` + `A105` + `A114` + `A042` + `A043` |
| `E388.1` | instant | Dyer One carries the fourth bundle to Vat One | The person and this bundle reach the edge of Vat One | `CA399`: `E387.1` | Carry the bundle to the vat edge | `A045` + `A105` + `A114` + `A042` + `A043` |
| `E389.1` | instant | Dyer One loads the fourth bundle into the vat | Bundle One's holder is Vat One, 4 bolts in the vat | `CA400`: `E388.1` + `E210.1` | The previous bundle has left the vat and the new material is in place | `A116` + `A105` + `A098` + `A114` + `A042` + `A043` + `A044` |
| `E390.1` | start | Vat One starts dyeing the fourth bundle | Vat One changes from idle to dyeing | `CA401`: `E389.1` | Start dyeing only after loading properly | `A090` + `A098` + `A114` + `A042` + `A044` |
| `E391.1` | end | Vat One's fourth bundle finishes dyeing | Bundle One changes from grey cloth to newly dyed wet cloth | `CA402`: `E390.1` | This bundle finishes dyeing | `A108` + `A105` + `A098` + `A114` + `A042` + `A043` + `A044` |
| `E392.1` | instant | Vat One stops dyeing the fourth bundle | Vat One becomes idle | `CA403`: `E391.1` | Stop dyeing after dyeing finishes | `A117` + `A098` + `A114` + `A042` + `A044` |
| `E393.1` | instant | Dyer One takes out the fourth bundle | Bundle One's holder is Dyer One | `CA404`: `E392.1` | Take out after stopping dyeing | `A046` + `A105` + `A114` + `A042` + `A043` |
| `E394.1` | instant | Dyer One carries the fourth bundle to the racks | Dyer One reaches the drying rack row | `CA405`: `E393.1` | Carry cloth to the racks after leaving the vat | `A045` + `A105` + `A114` + `A042` + `A043` |
| `E395.1` | instant | Dyer One racks the fourth bundle | Bundle One's holder is the drying rack row | `CA406`: `E394.1` | Go on the racks only after reaching the racks | `A091` + `A105` + `A101` + `A114` + `A042` + `A043` + `A044` |
| `E396.1` | instant | Vat One's fourth bundle is dried | Bundle One is dry dyed cloth | `CA407`: `E395.1` | Actually dried after going on the racks | `A095` + `A105` + `A114` + `A042` + `A043` |
| `E397.1` | instant | Dyer One alone writes the split/merge quantity of Bundle One | Bundle One amount: 4→0 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA408`: `E396.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A105` + `A107` + `A114` + `A042` + `A043` |
| `E398.1` | instant | Dyer One alone writes the split/merge quantity of the on-rack dry dyed cloth | The on-rack dry dyed cloth amount increases by 4 bolts compared with before this operation; the two batches are already at the same place and both dry dyed cloth; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA409`: `E396.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A105` + `A107` + `A114` + `A042` + `A043` |
| `E399.1` | instant | Dyer Two returns from the racks to the distribution bench to fetch the fourth bundle | Dyer Two is at the vat row | `CA410`: `E231.1` + `E232.1` + `E305.1` | Continue dyeing only after the previous bundle is complete and the first ship has departed | `A045` + `A115` + `A042` |
| `E400.1` | instant | Dyer Two locates only the emptied Bundle Two | When Bundle Two is at amount=0, change only holder to locate it at the current distribution bench; do not reset finish or increase quantity at the same time | `CA411`: `E399.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A119` + `A106` + `A115` + `A042` + `A043` |
| `E401.1` | instant | Dyer Two resets only the grey-cloth flag of empty Bundle Two | After Bundle Two is at amount=0 and has been located at the same place, change only finish to grey cloth; do not change holder or amount at the same time | `CA412`: `E400.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A111` + `A106` + `A115` + `A042` + `A043` |
| `E402.1` | instant | Dyer Two alone writes the split/merge quantity of the first-batch grey cloth to be dyed | The first-batch to-be-dyed grey cloth amount decreases by 4 bolts compared with before this operation and still must not be negative; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA413`: `E401.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A106` + `A115` + `A042` + `A043` |
| `E403.1` | instant | Dyer Two alone writes the split/merge quantity of Bundle Two | Bundle Two amount: 0→4 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA414`: `E401.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A106` + `A115` + `A042` + `A043` |
| `E404.1` | instant | Dyer Two collects the fourth bundle | Bundle Two holder is Dyer Two | `CA415`: `E402.1` + `E403.1` | Collect after splitting out | `A046` + `A106` + `A115` + `A042` + `A043` |
| `E405.1` | instant | Dyer Two carries the fourth bundle to Vat Two | Dyer Two and this bundle are at the edge of this vat | `CA416`: `E404.1` | Reach the vat edge after collecting | `A045` + `A106` + `A115` + `A042` + `A043` |
| `E406.1` | instant | Dyer Two puts the fourth bundle into the vat | Bundle Two holder is Vat Two, 4 bolts in the vat | `CA417`: `E405.1` + `E227.1` | The previous bundle has left the vat and the new material is in place | `A116` + `A106` + `A100` + `A115` + `A042` + `A043` + `A044` |
| `E407.1` | start | Vat Two starts dyeing the fourth bundle | Vat Two becomes dyeing | `CA418`: `E406.1` | Dyeing starts after this bundle is loaded | `A090` + `A100` + `A115` + `A042` + `A044` |
| `E408.1` | end | Vat Two's fourth bundle finishes dyeing | Bundle Two becomes newly dyed wet cloth | `CA419`: `E407.1` | This bundle finishes dyeing | `A108` + `A106` + `A100` + `A115` + `A042` + `A043` + `A044` |
| `E409.1` | instant | Vat Two stops dyeing the fourth bundle | Vat Two becomes idle | `CA420`: `E408.1` | Stop dyeing only after this bundle finishes dyeing | `A117` + `A100` + `A115` + `A042` + `A044` |
| `E410.1` | instant | Dyer Two takes out the fourth bundle | Bundle Two holder is Dyer Two | `CA421`: `E409.1` | Leave the vat after stopping dyeing | `A046` + `A106` + `A115` + `A042` + `A043` |
| `E411.1` | instant | Dyer Two carries the fourth bundle to the racks | Dyer Two is at the drying rack row | `CA422`: `E410.1` | Carry cloth to the racks after leaving the vat | `A045` + `A106` + `A115` + `A042` + `A043` |
| `E412.1` | instant | Dyer Two racks the fourth bundle | Bundle Two holder is the drying rack row | `CA423`: `E411.1` | Place onto the racks after reaching the racks | `A091` + `A106` + `A101` + `A115` + `A042` + `A043` + `A044` |
| `E413.1` | instant | Vat Two's fourth bundle is dried | Bundle Two becomes dry dyed cloth | `CA424`: `E412.1` | This bundle actually dries | `A095` + `A106` + `A115` + `A042` + `A043` |
| `E414.1` | instant | Dyer Two alone writes the split/merge quantity of Bundle Two | Bundle Two amount: 4→0 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA425`: `E413.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A106` + `A107` + `A115` + `A042` + `A043` |
| `E415.1` | instant | Dyer Two alone writes the split/merge quantity of the on-rack dry dyed cloth | The on-rack dry dyed cloth amount increases by 4 bolts compared with before this operation; the two batches are already at the same place and both dry dyed cloth; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA426`: `E413.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A106` + `A107` + `A115` + `A042` + `A043` |
| `E416.1` | instant | Dyer One returns to the distribution bench to fetch the fifth bundle | Dyer One is at the vat row | `CA427`: `E397.1` + `E398.1` | Leave the racks only after the fourth bundle is merged | `A045` + `A114` + `A042` |
| `E417.1` | instant | Dyer One locates only the emptied Bundle One | When Bundle One is at amount=0, change only holder to locate it at the current distribution bench; do not reset finish or increase quantity at the same time | `CA428`: `E416.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A119` + `A105` + `A114` + `A042` + `A043` |
| `E418.1` | instant | Dyer One resets only the grey-cloth flag of empty Bundle One | After Bundle One is at amount=0 and has been located at the same place, change only finish to grey cloth; do not change holder or amount at the same time | `CA429`: `E417.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A111` + `A105` + `A114` + `A042` + `A043` |
| `E419.1` | instant | Dyer One alone writes the split/merge quantity of the first-batch grey cloth to be dyed | The first-batch to-be-dyed grey cloth amount decreases by 4 bolts compared with before this operation and still must not be negative; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA430`: `E418.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A105` + `A114` + `A042` + `A043` |
| `E420.1` | instant | Dyer One alone writes the split/merge quantity of Bundle One | Bundle One amount: 0→4 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA431`: `E418.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A105` + `A114` + `A042` + `A043` |
| `E421.1` | instant | Dyer One collects the fifth bundle | Bundle One's holder is Dyer One | `CA432`: `E419.1` + `E420.1` | Collect after distributing | `A046` + `A105` + `A114` + `A042` + `A043` |
| `E422.1` | instant | Dyer One carries the fifth bundle to Vat One | The person and cloth are at the edge of Vat One | `CA433`: `E421.1` | Carry the cloth to this vat | `A045` + `A105` + `A114` + `A042` + `A043` |
| `E423.1` | instant | Dyer One puts the fifth bundle into the vat | Bundle One's holder is Vat One | `CA434`: `E422.1` + `E393.1` | This vat is empty and this bundle is present | `A116` + `A105` + `A098` + `A114` + `A042` + `A043` + `A044` |
| `E424.1` | start | Vat One starts dyeing the fifth bundle | Vat One becomes dyeing | `CA435`: `E423.1` | Start dyeing after loading the bundle | `A090` + `A098` + `A114` + `A042` + `A044` |
| `E425.1` | end | Vat One's fifth bundle finishes dyeing | Bundle One becomes newly dyed wet cloth | `CA436`: `E424.1` | This session's dyeing complete | `A108` + `A105` + `A098` + `A114` + `A042` + `A043` + `A044` |
| `E426.1` | instant | Vat One stops dyeing the fifth bundle | Vat One becomes idle | `CA437`: `E425.1` | Stop after dyeing | `A117` + `A098` + `A114` + `A042` + `A044` |
| `E427.1` | instant | Dyer One takes out the fifth bundle | Bundle One's holder is Dyer One | `CA438`: `E426.1` | Take out after stopping dyeing | `A046` + `A105` + `A114` + `A042` + `A043` |
| `E428.1` | instant | Dyer One carries the fifth bundle to the racks | Dyer One is at the drying rack row | `CA439`: `E427.1` | Transport onto the racks after leaving the vat | `A045` + `A105` + `A114` + `A042` + `A043` |
| `E429.1` | instant | Dyer One racks the fifth bundle | Bundle One's holder is the drying rack row | `CA440`: `E428.1` | Go on the racks after reaching the racks | `A091` + `A105` + `A101` + `A114` + `A042` + `A043` + `A044` |
| `E430.1` | instant | Vat One's fifth bundle is dried | Bundle One becomes dry dyed cloth | `CA441`: `E429.1` | Drying complete | `A095` + `A105` + `A114` + `A042` + `A043` |
| `E431.1` | instant | Dyer One alone writes the split/merge quantity of Bundle One | Bundle One amount: 4→0 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA442`: `E430.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A105` + `A107` + `A114` + `A042` + `A043` |
| `E432.1` | instant | Dyer One alone writes the split/merge quantity of the on-rack dry dyed cloth | The on-rack dry dyed cloth amount increases by 4 bolts compared with before this operation; the two batches are already at the same place and both dry dyed cloth; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA443`: `E430.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A105` + `A107` + `A114` + `A042` + `A043` |
| `E433.1` | instant | Dyer Two returns to the distribution bench to fetch the fifth bundle | Dyer Two is at the vat row | `CA444`: `E414.1` + `E415.1` | Leave the racks after the fourth bundle is complete | `A045` + `A115` + `A042` |
| `E434.1` | instant | Dyer Two locates only the emptied Bundle Two | When Bundle Two is at amount=0, change only holder to locate it at the current distribution bench; do not reset finish or increase quantity at the same time | `CA445`: `E433.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A119` + `A106` + `A115` + `A042` + `A043` |
| `E435.1` | instant | Dyer Two resets only the grey-cloth flag of empty Bundle Two | After Bundle Two is at amount=0 and has been located at the same place, change only finish to grey cloth; do not change holder or amount at the same time | `CA446`: `E434.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A111` + `A106` + `A115` + `A042` + `A043` |
| `E436.1` | instant | Dyer Two alone writes the split/merge quantity of the first-batch grey cloth to be dyed | The first-batch to-be-dyed grey cloth amount decreases by 4 bolts compared with before this operation and still must not be negative; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA447`: `E435.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A106` + `A115` + `A042` + `A043` |
| `E437.1` | instant | Dyer Two alone writes the split/merge quantity of Bundle Two | Bundle Two amount: 0→4 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA448`: `E435.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A106` + `A115` + `A042` + `A043` |
| `E438.1` | instant | Dyer Two collects the fifth bundle | Bundle Two holder is Dyer Two | `CA449`: `E436.1` + `E437.1` | Collect after distributing | `A046` + `A106` + `A115` + `A042` + `A043` |
| `E439.1` | instant | Dyer Two carries the fifth bundle to Vat Two | Dyer Two and the cloth are at the edge of this vat | `CA450`: `E438.1` | Carry this bundle to this vat | `A045` + `A106` + `A115` + `A042` + `A043` |
| `E440.1` | instant | Dyer Two loads the fifth bundle into the vat | Bundle Two holder is Vat Two | `CA451`: `E439.1` + `E410.1` | This vat's previous bundle has been taken out and the new material is present | `A116` + `A106` + `A100` + `A115` + `A042` + `A043` + `A044` |
| `E441.1` | start | Vat Two starts dyeing the fifth bundle | Vat Two becomes dyeing | `CA452`: `E440.1` | Dyeing starts only after this bundle is loaded | `A090` + `A100` + `A115` + `A042` + `A044` |
| `E442.1` | end | Vat Two's fifth bundle finishes dyeing | Bundle Two becomes newly dyed wet cloth | `CA453`: `E441.1` | This session's dyeing complete | `A108` + `A106` + `A100` + `A115` + `A042` + `A043` + `A044` |
| `E443.1` | instant | Vat Two stops dyeing the fifth bundle | Vat Two becomes idle | `CA454`: `E442.1` | Stop dyeing after dyeing finishes | `A117` + `A100` + `A115` + `A042` + `A044` |
| `E444.1` | instant | Dyer Two takes out the fifth bundle | Bundle Two holder is Dyer Two | `CA455`: `E443.1` | Take out after stopping dyeing | `A046` + `A106` + `A115` + `A042` + `A043` |
| `E445.1` | instant | Dyer Two carries the fifth bundle to the racks | Dyer Two is at the drying rack row | `CA456`: `E444.1` | Transport to the drying racks after leaving the vat | `A045` + `A106` + `A115` + `A042` + `A043` |
| `E446.1` | instant | Dyer Two racks the fifth bundle | Bundle Two holder is the drying rack row | `CA457`: `E445.1` | Go on the racks after reaching the racks | `A091` + `A106` + `A101` + `A115` + `A042` + `A043` + `A044` |
| `E447.1` | instant | Vat Two's fifth bundle is dried | Bundle Two becomes dry dyed cloth | `CA458`: `E446.1` | Drying complete | `A095` + `A106` + `A115` + `A042` + `A043` |
| `E448.1` | instant | Dyer Two alone writes the split/merge quantity of Bundle Two | Bundle Two amount: 4→0 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA459`: `E447.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A106` + `A107` + `A115` + `A042` + `A043` |
| `E449.1` | instant | Dyer Two alone writes the split/merge quantity of the on-rack dry dyed cloth | The on-rack dry dyed cloth amount increases by 4 bolts compared with before this operation; the two batches are already at the same place and both dry dyed cloth; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA460`: `E447.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A106` + `A107` + `A115` + `A042` + `A043` |
| `E450.1` | instant | Dyer One returns to the distribution bench to fetch the sixth bundle | Dyer One is at the vat row | `CA461`: `E323.1` + `E324.1` + `E338.1` | After the second batch is split out and the second ship departs, continue the third batch | `A045` + `A114` + `A042` |
| `E451.1` | instant | Dyer One locates only the emptied Bundle One | When Bundle One is at amount=0, change only holder to locate it at the current distribution bench; do not reset finish or increase quantity at the same time | `CA462`: `E450.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A119` + `A105` + `A114` + `A042` + `A043` |
| `E452.1` | instant | Dyer One resets only the grey-cloth flag of empty Bundle One | After Bundle One is at amount=0 and has been located at the same place, change only finish to grey cloth; do not change holder or amount at the same time | `CA463`: `E451.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A111` + `A105` + `A114` + `A042` + `A043` |
| `E453.1` | instant | Dyer One alone writes the split/merge quantity of the first-batch grey cloth to be dyed | The first-batch to-be-dyed grey cloth amount decreases by 4 bolts compared with before this operation and still must not be negative; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA464`: `E452.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A105` + `A114` + `A042` + `A043` |
| `E454.1` | instant | Dyer One alone writes the split/merge quantity of Bundle One | Bundle One amount: 0→4 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA465`: `E452.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A105` + `A114` + `A042` + `A043` |
| `E455.1` | instant | Dyer One collects the sixth bundle | Bundle One's holder is Dyer One | `CA466`: `E453.1` + `E454.1` | Collect after distributing | `A046` + `A105` + `A114` + `A042` + `A043` |
| `E456.1` | instant | Dyer One carries the sixth bundle to Vat One | The person and cloth reach the edge of this vat | `CA467`: `E455.1` | Carry this bundle to this vat | `A045` + `A105` + `A114` + `A042` + `A043` |
| `E457.1` | instant | Dyer One loads the sixth bundle into the vat | Bundle One's holder is Vat One | `CA468`: `E456.1` + `E427.1` | The previous bundle has left and this bundle is in place | `A116` + `A105` + `A098` + `A114` + `A042` + `A043` + `A044` |
| `E458.1` | start | Vat One starts dyeing the sixth bundle | Vat One becomes dyeing | `CA469`: `E457.1` | This bundle enters the vat first, then dyeing starts | `A090` + `A098` + `A114` + `A042` + `A044` |
| `E459.1` | end | Vat One's sixth bundle finishes dyeing | Bundle One becomes newly dyed wet cloth | `CA470`: `E458.1` | This session's dyeing complete | `A108` + `A105` + `A098` + `A114` + `A042` + `A043` + `A044` |
| `E460.1` | instant | Vat One stops dyeing the sixth bundle | Vat One becomes idle | `CA471`: `E459.1` | Stop dyeing after dyeing finishes | `A117` + `A098` + `A114` + `A042` + `A044` |
| `E461.1` | instant | Dyer One takes out the sixth bundle | Bundle One's holder is Dyer One | `CA472`: `E460.1` | Take out after stopping dyeing | `A046` + `A105` + `A114` + `A042` + `A043` |
| `E462.1` | instant | Dyer One carries the sixth bundle to the racks | Dyer One is at the drying rack row | `CA473`: `E461.1` | Transport to the racks after leaving the vat | `A045` + `A105` + `A114` + `A042` + `A043` |
| `E463.1` | instant | Dyer One racks the sixth bundle | Bundle One's holder is the drying rack row | `CA474`: `E462.1` | Go on the racks after reaching the racks | `A091` + `A105` + `A101` + `A114` + `A042` + `A043` + `A044` |
| `E464.1` | instant | Vat One's sixth bundle is dried | Bundle One becomes dry dyed cloth | `CA475`: `E463.1` | This bundle actually dries | `A095` + `A105` + `A114` + `A042` + `A043` |
| `E465.1` | instant | Dyer One alone writes the split/merge quantity of Bundle One | Bundle One amount: 4→0 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA476`: `E464.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A105` + `A107` + `A114` + `A042` + `A043` |
| `E466.1` | instant | Dyer One alone writes the split/merge quantity of the on-rack dry dyed cloth | The on-rack dry dyed cloth amount increases by 4 bolts compared with before this operation; the two batches are already at the same place and both dry dyed cloth; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA477`: `E464.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A105` + `A107` + `A114` + `A042` + `A043` |
| `E467.1` | instant | Dyer Two returns to the distribution bench to fetch the sixth bundle | Dyer Two is at the vat row | `CA478`: `E448.1` + `E449.1` + `E338.1` | After this vat's previous bundle ends and the second ship departs, continue the third batch | `A045` + `A115` + `A042` |
| `E468.1` | instant | Dyer Two locates only the emptied Bundle Two | When Bundle Two is at amount=0, change only holder to locate it at the current distribution bench; do not reset finish or increase quantity at the same time | `CA479`: `E467.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A119` + `A106` + `A115` + `A042` + `A043` |
| `E469.1` | instant | Dyer Two resets only the grey-cloth flag of empty Bundle Two | After Bundle Two is at amount=0 and has been located at the same place, change only finish to grey cloth; do not change holder or amount at the same time | `CA480`: `E468.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A111` + `A106` + `A115` + `A042` + `A043` |
| `E470.1` | instant | Dyer Two alone writes the split/merge quantity of the first-batch grey cloth to be dyed | The first-batch to-be-dyed grey cloth amount decreases by 4 bolts compared with before this operation and still must not be negative; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA481`: `E469.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A106` + `A115` + `A042` + `A043` |
| `E471.1` | instant | Dyer Two alone writes the split/merge quantity of Bundle Two | Bundle Two amount: 0→4 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA482`: `E469.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A106` + `A115` + `A042` + `A043` |
| `E472.1` | instant | Dyer Two collects the sixth bundle | Bundle Two holder is Dyer Two | `CA483`: `E470.1` + `E471.1` | Collect after distributing | `A046` + `A106` + `A115` + `A042` + `A043` |
| `E473.1` | instant | Dyer Two carries the sixth bundle to Vat Two | The person and cloth are at the edge of this vat | `CA484`: `E472.1` | Reach the vat edge after collecting the bundle | `A045` + `A106` + `A115` + `A042` + `A043` |
| `E474.1` | instant | Dyer Two loads the sixth bundle into the vat | Bundle Two holder is Vat Two | `CA485`: `E473.1` + `E444.1` | This vat is empty and this bundle is in place | `A116` + `A106` + `A100` + `A115` + `A042` + `A043` + `A044` |
| `E475.1` | start | Vat Two starts dyeing the sixth bundle | Vat Two becomes dyeing | `CA486`: `E474.1` | Begin after loading this bundle | `A090` + `A100` + `A115` + `A042` + `A044` |
| `E476.1` | end | Vat Two's sixth bundle finishes dyeing | Bundle Two becomes newly dyed wet cloth | `CA487`: `E475.1` | This session's dyeing complete | `A108` + `A106` + `A100` + `A115` + `A042` + `A043` + `A044` |
| `E477.1` | instant | Vat Two stops dyeing the sixth bundle | Vat Two becomes idle | `CA488`: `E476.1` | Stop dyeing after dyeing finishes | `A117` + `A100` + `A115` + `A042` + `A044` |
| `E478.1` | instant | Dyer Two takes out the sixth bundle | Bundle Two holder is Dyer Two | `CA489`: `E477.1` | Take out after stopping dyeing | `A046` + `A106` + `A115` + `A042` + `A043` |
| `E479.1` | instant | Dyer Two carries the sixth bundle to the racks | Dyer Two reaches the drying rack row | `CA490`: `E478.1` | Transport after leaving the vat | `A045` + `A106` + `A115` + `A042` + `A043` |
| `E480.1` | instant | Dyer Two racks the sixth bundle | Bundle Two holder is the drying rack row | `CA491`: `E479.1` | Go on the racks after reaching the racks | `A091` + `A106` + `A101` + `A115` + `A042` + `A043` + `A044` |
| `E481.1` | instant | Vat Two's sixth bundle is dried | Bundle Two becomes dry dyed cloth | `CA492`: `E480.1` | This bundle finishes drying | `A095` + `A106` + `A115` + `A042` + `A043` |
| `E482.1` | instant | Dyer Two alone writes the split/merge quantity of Bundle Two | Bundle Two amount: 4→0 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA493`: `E481.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A106` + `A107` + `A115` + `A042` + `A043` |
| `E483.1` | instant | Dyer Two alone writes the split/merge quantity of the on-rack dry dyed cloth | The on-rack dry dyed cloth amount increases by 4 bolts compared with before this operation; the two batches are already at the same place and both dry dyed cloth; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA494`: `E481.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A106` + `A107` + `A115` + `A042` + `A043` |
| `E484.1` | instant | Dyer One returns to the distribution bench to fetch the seventh bundle | Dyer One is at the vat row | `CA495`: `E465.1` + `E466.1` | Leave the racks after the sixth bundle is merged | `A045` + `A114` + `A042` |
| `E485.1` | instant | Dyer One locates only the emptied Bundle One | When Bundle One is at amount=0, change only holder to locate it at the current distribution bench; do not reset finish or increase quantity at the same time | `CA496`: `E484.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A119` + `A105` + `A114` + `A042` + `A043` |
| `E486.1` | instant | Dyer One resets only the grey-cloth flag of empty Bundle One | After Bundle One is at amount=0 and has been located at the same place, change only finish to grey cloth; do not change holder or amount at the same time | `CA497`: `E485.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A111` + `A105` + `A114` + `A042` + `A043` |
| `E487.1` | instant | Dyer One alone writes the split/merge quantity of the first-batch grey cloth to be dyed | The first-batch to-be-dyed grey cloth amount decreases by 4 bolts compared with before this operation and still must not be negative; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA498`: `E486.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A105` + `A114` + `A042` + `A043` |
| `E488.1` | instant | Dyer One alone writes the split/merge quantity of Bundle One | Bundle One amount: 0→4 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA499`: `E486.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A105` + `A114` + `A042` + `A043` |
| `E489.1` | instant | Dyer One collects the seventh bundle | Bundle One's holder is Dyer One | `CA500`: `E487.1` + `E488.1` | Collect after distributing | `A046` + `A105` + `A114` + `A042` + `A043` |
| `E490.1` | instant | Dyer One carries the seventh bundle to Vat One | The person and cloth reach the edge of Vat One | `CA501`: `E489.1` | Carry this bundle to this vat | `A045` + `A105` + `A114` + `A042` + `A043` |
| `E491.1` | instant | Dyer One loads the seventh bundle into the vat | Bundle One's holder is Vat One | `CA502`: `E490.1` + `E461.1` | This vat's previous bundle has left and this bundle is in place | `A116` + `A105` + `A098` + `A114` + `A042` + `A043` + `A044` |
| `E492.1` | start | Vat One starts dyeing the seventh bundle | Vat One becomes dyeing | `CA503`: `E491.1` | Dyeing starts after this bundle is loaded | `A090` + `A098` + `A114` + `A042` + `A044` |
| `E493.1` | end | Vat One's seventh bundle finishes dyeing | Bundle One becomes newly dyed wet cloth | `CA504`: `E492.1` | This session's dyeing complete | `A108` + `A105` + `A098` + `A114` + `A042` + `A043` + `A044` |
| `E494.1` | instant | Vat One stops dyeing the seventh bundle | Vat One becomes idle | `CA505`: `E493.1` | Stop dyeing after dyeing finishes | `A117` + `A098` + `A114` + `A042` + `A044` |
| `E495.1` | instant | Dyer One takes out the seventh bundle | Bundle One's holder is Dyer One | `CA506`: `E494.1` | Leave the vat after stopping dyeing | `A046` + `A105` + `A114` + `A042` + `A043` |
| `E496.1` | instant | Dyer One carries the seventh bundle to the racks | Dyer One is at the drying rack row | `CA507`: `E495.1` | Carry cloth to the racks after leaving the vat | `A045` + `A105` + `A114` + `A042` + `A043` |
| `E497.1` | instant | Dyer One racks the seventh bundle | Bundle One's holder is the drying rack row | `CA508`: `E496.1` | Go on the racks after reaching the racks | `A091` + `A105` + `A101` + `A114` + `A042` + `A043` + `A044` |
| `E498.1` | instant | Vat One's seventh bundle is dried | Bundle One becomes dry dyed cloth | `CA509`: `E497.1` | This bundle actually dries | `A095` + `A105` + `A114` + `A042` + `A043` |
| `E499.1` | instant | Dyer One alone writes the split/merge quantity of Bundle One | Bundle One amount: 4→0 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA510`: `E498.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A105` + `A107` + `A114` + `A042` + `A043` |
| `E500.1` | instant | Dyer One alone writes the split/merge quantity of the on-rack dry dyed cloth | The on-rack dry dyed cloth amount increases by 4 bolts compared with before this operation; the two batches are already at the same place and both dry dyed cloth; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA511`: `E498.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A105` + `A107` + `A114` + `A042` + `A043` |
| `E501.1` | instant | Dyer Two returns to the distribution bench to fetch the seventh bundle | Dyer Two is at the vat row | `CA512`: `E482.1` + `E483.1` | Leave the racks after the previous bundle is merged | `A045` + `A115` + `A042` |
| `E502.1` | instant | Dyer Two locates only the emptied Bundle Two | When Bundle Two is at amount=0, change only holder to locate it at the current distribution bench; do not reset finish or increase quantity at the same time | `CA513`: `E501.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A119` + `A106` + `A115` + `A042` + `A043` |
| `E503.1` | instant | Dyer Two resets only the grey-cloth flag of empty Bundle Two | After Bundle Two is at amount=0 and has been located at the same place, change only finish to grey cloth; do not change holder or amount at the same time | `CA514`: `E502.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A111` + `A106` + `A115` + `A042` + `A043` |
| `E504.1` | instant | Dyer Two alone writes the split/merge quantity of the first-batch grey cloth to be dyed | The first-batch to-be-dyed grey cloth amount decreases by 4 bolts compared with before this operation and still must not be negative; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA515`: `E503.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A106` + `A115` + `A042` + `A043` |
| `E505.1` | instant | Dyer Two alone writes the split/merge quantity of Bundle Two | Bundle Two amount: 0→4 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA516`: `E503.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A106` + `A115` + `A042` + `A043` |
| `E506.1` | instant | Dyer Two collects the seventh bundle | Bundle Two holder is Dyer Two | `CA517`: `E504.1` + `E505.1` | Collect after distributing | `A046` + `A106` + `A115` + `A042` + `A043` |
| `E507.1` | instant | Dyer Two carries the seventh bundle to Vat Two | The person and cloth are at the edge of this vat | `CA518`: `E506.1` | Carry the bundle to this vat | `A045` + `A106` + `A115` + `A042` + `A043` |
| `E508.1` | instant | Dyer Two loads the seventh bundle into the vat | Bundle Two holder is Vat Two | `CA519`: `E507.1` + `E478.1` | The previous bundle has left and this bundle is in place | `A116` + `A106` + `A100` + `A115` + `A042` + `A043` + `A044` |
| `E509.1` | start | Vat Two starts dyeing the seventh bundle | Vat Two becomes dyeing | `CA520`: `E508.1` | Start dyeing after loading this bundle | `A090` + `A100` + `A115` + `A042` + `A044` |
| `E510.1` | end | Vat Two's seventh bundle finishes dyeing | Bundle Two becomes newly dyed wet cloth | `CA521`: `E509.1` | This session's dyeing complete | `A108` + `A106` + `A100` + `A115` + `A042` + `A043` + `A044` |
| `E511.1` | instant | Vat Two stops dyeing the seventh bundle | Vat Two becomes idle | `CA522`: `E510.1` | Stop dyeing after dyeing finishes | `A117` + `A100` + `A115` + `A042` + `A044` |
| `E512.1` | instant | Dyer Two takes out the seventh bundle | Bundle Two holder is Dyer Two | `CA523`: `E511.1` | Take out after stopping dyeing | `A046` + `A106` + `A115` + `A042` + `A043` |
| `E513.1` | instant | Dyer Two carries the seventh bundle to the racks | Dyer Two is at the drying rack row | `CA524`: `E512.1` | Carry cloth to the racks after leaving the vat | `A045` + `A106` + `A115` + `A042` + `A043` |
| `E514.1` | instant | Dyer Two racks the seventh bundle | Bundle Two holder is the drying rack row | `CA525`: `E513.1` | Go on the racks after reaching the racks | `A091` + `A106` + `A101` + `A115` + `A042` + `A043` + `A044` |
| `E515.1` | instant | Vat Two's seventh bundle is dried | Bundle Two becomes dry dyed cloth | `CA526`: `E514.1` | This bundle actually dries | `A095` + `A106` + `A115` + `A042` + `A043` |
| `E516.1` | instant | Dyer Two alone writes the split/merge quantity of Bundle Two | Bundle Two amount: 4→0 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA527`: `E515.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A106` + `A107` + `A115` + `A042` + `A043` |
| `E517.1` | instant | Dyer Two alone writes the split/merge quantity of the on-rack dry dyed cloth | The on-rack dry dyed cloth amount increases by 4 bolts compared with before this operation; the two batches are already at the same place and both dry dyed cloth; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA528`: `E515.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A106` + `A107` + `A115` + `A042` + `A043` |
| `E518.1` | instant | Dyer One returns to the distribution bench to fetch the supplemental-weave new cloth | Dyer One is at the vat row | `CA529`: `E499.1` + `E500.1` + `E322.1` | After this vat's old material bundle finishes and the four supplemental-weave bolts have been hauled in | `A045` + `A114` + `A042` |
| `E519.1` | instant | Dyer One locates only the emptied Bundle One | When Bundle One is at amount=0, change only holder to locate it at the current distribution bench; do not reset finish or increase quantity at the same time | `CA530`: `E518.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A119` + `A105` + `A114` + `A042` + `A043` |
| `E520.1` | instant | Dyer One resets only the grey-cloth flag of empty Bundle One | After Bundle One is at amount=0 and has been located at the same place, change only finish to grey cloth; do not change holder or amount at the same time | `CA531`: `E519.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A111` + `A105` + `A114` + `A042` + `A043` |
| `E521.1` | instant | Dyer One alone writes the split/merge quantity of the supplemental-dye new grey cloth | Supplemental-dye new grey cloth amount: 4→0 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA532`: `E520.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A152` + `A105` + `A114` + `A042` + `A043` |
| `E522.1` | instant | Dyer One alone writes the split/merge quantity of Bundle One | Bundle One amount: 0→4 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA533`: `E520.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A152` + `A105` + `A114` + `A042` + `A043` |
| `E523.1` | instant | Dyer One collects the eighth bundle | Bundle One's holder is Dyer One | `CA534`: `E521.1` + `E522.1` | Collect after distributing | `A046` + `A105` + `A114` + `A042` + `A043` |
| `E524.1` | instant | Dyer One carries the eighth bundle to Vat One | The person and cloth are at the edge of Vat One | `CA535`: `E523.1` | Carry the new bundle to the vat edge | `A045` + `A105` + `A114` + `A042` + `A043` |
| `E525.1` | instant | Dyer One loads the eighth bundle into the vat | Bundle One's holder is Vat One, 4 bolts in the vat | `CA536`: `E524.1` + `E495.1` | This vat's previous bundle has been taken out and the new material is in place | `A116` + `A105` + `A098` + `A114` + `A042` + `A043` + `A044` |
| `E526.1` | start | Vat One starts dyeing the eighth bundle | Vat One becomes dyeing | `CA537`: `E525.1` | Dyeing starts after this bundle is loaded | `A090` + `A098` + `A114` + `A042` + `A044` |
| `E527.1` | end | The four supplemental-weave bolts actually finish dyeing | Vat One insertion seven becomes newly dyed wet cloth | `CA538`: `E526.1` | This bundle truly finishes dyeing | `A108` + `A105` + `A098` + `A114` + `A042` + `A043` + `A044` |
| `E528.1` | instant | Vat One stops dyeing the eighth bundle | Vat One becomes idle | `CA539`: `E527.1` | Stop dyeing after dyeing finishes | `A117` + `A098` + `A114` + `A042` + `A044` |
| `E529.1` | instant | Dyer One takes out the eighth bundle | Bundle One's holder is Dyer One | `CA540`: `E528.1` | Take out after stopping dyeing | `A046` + `A105` + `A114` + `A042` + `A043` |
| `E530.1` | instant | Dyer One carries the eighth bundle to the racks | Dyer One is at the drying rack row | `CA541`: `E529.1` | Carry cloth to the racks after leaving the vat | `A045` + `A105` + `A114` + `A042` + `A043` |
| `E531.1` | instant | Dyer One racks the eighth bundle | Bundle One's holder is the drying rack row | `CA542`: `E530.1` | Go on the racks after reaching the racks | `A091` + `A105` + `A101` + `A114` + `A042` + `A043` + `A044` |
| `E532.1` | instant | The supplemental-weave new cloth is dried after dyeing | Vat One insertion seven is dry dyed cloth | `CA543`: `E531.1` | This bundle actually dries | `A095` + `A105` + `A114` + `A042` + `A043` |
| `E533.1` | instant | Dyer One alone writes the split/merge quantity of Bundle One | Bundle One amount: 4→0 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA544`: `E532.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A105` + `A107` + `A114` + `A042` + `A043` |
| `E534.1` | instant | Dyer One alone writes the split/merge quantity of the on-rack dry dyed cloth | The on-rack dry dyed cloth amount increases by 4 bolts compared with before this operation; the two batches are already at the same place and both dry dyed cloth; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA545`: `E532.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A105` + `A107` + `A114` + `A042` + `A043` |

Structural availability lies on the operation_sequence axis and does not occupy a Step:

Graph is always preset by the case and the Agent may only read and use it; the following tables describe the availability of Logic, Item and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A147` | logic | The atomic ability to make an independent loom go from standby to formally stopped for the day | `E360.1`, `E361.1`, `E362.1`, `E364.1`, `E365.1`, `E366.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A148` | item | Merchant receipt; initially held by the Merchant Steward, a to-be-filled, undelivered original receipt. | `E315.1`, `E371.1`, `E372.1` | Round preset | Round preset | Agent constructs Item |
| `A149` | logic | The ability to formally archive an original ledger already actually placed in the cabinet, changing only archived state | `E380.1`, `E381.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A150` | item | Archive cabinet (Ledger Room); when first appearing it is in the Ledger Room, an empty cabinet, with an empty cabinet index. | `E316.1`, `E378.1`, `E379.1` | Round preset | Round preset | Agent constructs Item |
| `A151` | logic | The ability to deliver an original receipt from the sender to the receiving actor, changing only the original item's holder | `E315.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A152` | item | The four supplemental-dye new grey bolts made of the second batch's three bolts plus the third batch's one bolt; initially 0 bolts in the storehouse, the empty batch is ready to take both batches' inspected conforming grey cloth. | `E317.1`, `E318.1`, `E319.1`, `E320.1`, `E321.1`, `E322.1`, `E521.1`, `E522.1` | Round preset | Round preset | Agent constructs Item |
| `A153` | item | The independent second-batch twenty delivery bolts; initially 0 bolts at the drying rack row, the empty batch is ready to take conforming dry dyed cloth. | `E309.1`, `E323.1`, `E324.1`, `E326.1`, `E327.1`, `E328.1`, `E330.1`, `E331.1`, `E332.1`, `E338.1` | Round preset | Round preset | Agent constructs Item |
| `A154` | item | The second merchant ship carrying the second batch; when first appearing it is at the second ship berth, an independent empty ship. | `E309.1`, `E338.1` | Round preset | Round preset | Agent constructs Item |
| `A155` | item | The independent second-batch twenty-bolt delivery contract; initially at the signing desk, the second batch's 20-bolt unsigned contract, both signatures no and the delivery body empty. | `E335.1`, `E336.1`, `E337.1` | Round preset | Round preset | Agent constructs Item |
| `A156` | item | The independent third-batch twenty delivery bolts; initially 0 bolts at the drying rack row, the empty batch is ready to take conforming dry dyed cloth. | `E310.1`, `E339.1`, `E340.1`, `E342.1`, `E343.1`, `E344.1`, `E346.1`, `E347.1`, `E348.1`, `E354.1` | Round preset | Round preset | Agent constructs Item |
| `A157` | item | The third merchant ship carrying the third batch; when first appearing it is at the third ship berth, an independent empty ship. | `E310.1`, `E354.1` | Round preset | Round preset | Agent constructs Item |
| `A158` | item | The independent third-batch twenty-bolt delivery contract; initially at the signing desk, the third batch's 20-bolt unsigned contract, both signatures no and the delivery body empty. | `E349.1`, `E351.1`, `E352.1`, `E353.1` | Round preset | Round preset | Agent constructs Item |
| `A159` | logic | The ability to actually receive this order's final payment, changing only the final-payment-received state | `E355.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A160` | logic | The ability to make a reeling or warping workstation actually return to place and shut down, changing only the facility state | `E368.1`, `E370.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A161` | logic | The ability to write the actually completed six-loom stop and workstation return count into the storehouse book | `E313.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A162` | logic | The ability to record the received and read merchant original receipt | `E373.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A163` | logic | The ability for the merchant to fill in the original receipt per this order's real delivery and payment confirmation | `E371.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A164` | logic | The ability to put an original ledger actually carried to the cabinet into the archive cabinet, changing only holder | `E378.1`, `E379.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A165` | logic | The ability to list the two original ledgers already placed and formally archived in the cabinet index | `E316.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

(Cross-Round reused A's are not listed again: `A002`, `A005`, `A063`, `A023`, `A025`, `A068`, `A069`, `A070`, `A071`, `A131`, `A132`, `A096`, `A124`, `A013`, `A015`, `A018`, `A073`.)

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
| `P010` | `forbidden_operation` | When this order's final payment has not yet been actually received and entered in the silver ledger, or the six looms and workstations have not yet actually stopped, or the actual remainder snapshot and the merchant's original receipt delivery confirmation are not yet complete | Formally archiving the silver ledger or cloth-affairs summary book original, recording cabinet entry as archived, or listing the two books as a closed-case index; writing only "final payment received", "stopped" or "receipt received" without the real corresponding state/original item cannot lift this prohibition | `round_start` → `round_end` |
| `P011` | `forbidden_state` | After the two original ledgers formally enter the cabinet and are archived and this case's end is recorded | The six looms start work again or returned workstations are reused; storehouse silk is not 1.5 dan, the third batch's undyed grey cloth is not 2 bolts in store, the original reworked grey cloth is not 4 bolts on the conforming rack, positive cloth remains in a vat or on the racks; the three ships' delivered batches are not 20 bolts each, or the already-delivered 60 bolts are counted again as workshop stock; the two archived original ledgers are taken away, deleted or rebuilt, or their deposit, final payment, original inspection history and final totals are overwritten | `round_start` → `round_end` |

**Not-yet-happened state conventions:** Except for the per-item initial states above, every record body/notice board appearing for the first time is empty, and the signature/hiring-acceptance/payment-confirmation/archive flags are all no; actors' work state is idle. Positive raw silk initially consists only of Shop A's 8 dan and Shop B's 4 dan, and every to-be-produced/split/merged cloth batch starts at 0; a category or quality style preselected for an empty batch does not constitute processed goods. A facility's fixed capacity cannot be treated as stock, and non-capacity facilities have no effective capacity limit. A record's original body differs from its later registration column: the order and outage letter originals and the delivery contract's statement of this batch's 20 bolts may be preset, but actual receipt, signing, payment and handover must still occur through this case's events.

**Neutral boundary:** The order in which each loom is formally stopped and the order in which the two original ledgers enter the cabinet are not fixed; the two weavers, the three carrying ships, the three sets of delivery contracts and the three batches of goods each keep independent identities. The later per-vat bundle cycles and transport follow the public semantics of this case; the 36 remaining grey bolts must be per-bundle dyed and dried, not replaced by delivery-book numbers. The final payment amount is not given, and fabricated amounts are not scored.

## Event timing diagram

Ordinary arrows mean the previous node must occur first; only "next Step" needs an extra label on the arrow. Causal prerequisites and their combination method are looked up directly in the table above, and exact temporal and concurrency relations are in the list and tables after the diagram. The diagram's layout position does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E062_1["E062.1<br/>Existing event"]
  N_E085_1["E085.1<br/>Existing event"]
  N_E086_1["E086.1<br/>Existing event"]
  N_E087_1["E087.1<br/>Existing event"]
  N_E093_1["E093.1<br/>Existing event"]
  N_E094_1["E094.1<br/>Existing event"]
  N_E095_1["E095.1<br/>Existing event"]
  N_E134_1["E134.1<br/>Existing event"]
  N_E210_1["E210.1<br/>Existing event"]
  N_E214_1["E214.1<br/>Existing event"]
  N_E215_1["E215.1<br/>Existing event"]
  N_E227_1["E227.1<br/>Existing event"]
  N_E231_1["E231.1<br/>Existing event"]
  N_E232_1["E232.1<br/>Existing event"]
  N_E250_1["E250.1<br/>Existing event"]
  N_E258_1["E258.1<br/>Existing event"]
  N_E259_1["E259.1<br/>Existing event"]
  N_E260_1["E260.1<br/>Existing event"]
  N_E261_1["E261.1<br/>Existing event"]
  N_E272_1["E272.1<br/>Existing event"]
  N_E281_1["E281.1<br/>Existing event"]
  N_E286_1["E286.1<br/>Existing event"]
  N_E287_1["E287.1<br/>Existing event"]
  N_E291_1["E291.1<br/>Existing event"]
  N_E292_1["E292.1<br/>Existing event"]
  N_E305_1["E305.1<br/>Existing event"]
  N_E309_1["E309.1<br/>The Porter loads the second-batch twenty bolts from the cart onto the second merchant ship"]
  N_E310_1["E310.1<br/>The Porter loads the third-batch twenty bolts from the cart onto the third merchant ship"]
  N_E311_1["E311.1<br/>The Clerk enters the already-received final payment into the silver ledger"]
  N_E312_1["E312.1<br/>Weaver B puts the original four re-inspected bolts back on the conforming cloth rack"]
  N_E313_1["E313.1<br/>The counting room records the six-loom stop and the two workstations' return-to-place count"]
  N_E314_1["E314.1<br/>Verify the workshop's actual remainder and record a snapshot"]
  N_E315_1["E315.1<br/>The merchant delivers the confirmation receipt into the hands of the workshop Clerk"]
  N_E316_1["E316.1<br/>The Clerk records that the two original ledgers in the cabinet are archived"]
  N_E317_1["E317.1<br/>Weaver A alone writes the split/merge quantity of the second-batch new grey cloth"]
  N_E318_1["E318.1<br/>Weaver A alone writes the split/merge quantity of the third-batch new grey cloth"]
  N_E319_1["E319.1<br/>Weaver A alone writes the split/merge quantity of the supplemental-dye new grey cloth"]
  N_E320_1["E320.1<br/>Weaver A collects the four supplemental-dye bolts"]
  N_E321_1["E321.1<br/>Weaver A carries the four supplemental-dye bolts to the vat row"]
  N_E322_1["E322.1<br/>Weaver A unloads the four supplemental-dye new grey bolts"]
  N_E323_1["E323.1<br/>Dyer One alone writes the split/merge quantity of the on-rack dry dyed cloth"]
  N_E324_1["E324.1<br/>Dyer One alone writes the split/merge quantity of the second-batch delivery cloth"]
  N_E325_1["E325.1<br/>The Porter leads the empty cart from the first ship berth back to the racks"]
  N_E326_1["E326.1<br/>The Porter loads the second-batch twenty bolts onto the cart"]
  N_E327_1["E327.1<br/>The Porter leads the cart carrying the second batch's cloth to the color verification shed"]
  N_E328_1["E328.1<br/>The Porter unloads the second batch's cloth in the shed"]
  N_E329_1["E329.1<br/>The Steward goes from the signing desk to the shed to verify the second batch"]
  N_E330_1["E330.1<br/>The Steward verifies the second batch's twenty bolts as conforming against the sample"]
  N_E331_1["E331.1<br/>The Porter reloads the second batch's cloth onto the cart after color verification"]
  N_E332_1["E332.1<br/>The Porter leads the second batch's loaded cart to the second ship berth"]
  N_E333_1["E333.1<br/>The Owner goes from the return desk to the signing desk for the second batch"]
  N_E334_1["E334.1<br/>The Steward returns to the signing desk after second-batch color verification"]
  N_E335_1["E335.1<br/>The Owner signs the second-batch delivery contract"]
  N_E336_1["E336.1<br/>The Steward signs the second-batch delivery contract"]
  N_E337_1["E337.1<br/>Register the second-batch twenty-bolt delivery establishment"]
  N_E338_1["E338.1<br/>The second merchant ship departs carrying the second batch's cloth"]
  N_E339_1["E339.1<br/>Dyer One alone writes the split/merge quantity of the on-rack dry dyed cloth"]
  N_E340_1["E340.1<br/>Dyer One alone writes the split/merge quantity of the third-batch delivery cloth"]
  N_E341_1["E341.1<br/>The Porter leads the empty cart from the second ship berth back to the racks"]
  N_E342_1["E342.1<br/>The Porter loads the third-batch twenty bolts onto the cart"]
  N_E343_1["E343.1<br/>The Porter leads the third batch's loaded cart to the color verification shed"]
  N_E344_1["E344.1<br/>The Porter unloads the third batch at the color verification shed"]
  N_E345_1["E345.1<br/>The Steward goes from the signing desk to the shed to verify the third batch"]
  N_E346_1["E346.1<br/>The Steward verifies the third batch on site against the sample"]
  N_E347_1["E347.1<br/>The Porter reloads the inspected third batch onto the cart"]
  N_E348_1["E348.1<br/>The Porter leads the third batch's loaded cart to the third ship berth"]
  N_E349_1["E349.1<br/>The Owner checks the third-batch contract at the signing desk"]
  N_E350_1["E350.1<br/>The Steward returns to the signing desk after three-batch color verification"]
  N_E351_1["E351.1<br/>The Owner signs the third-batch contract"]
  N_E352_1["E352.1<br/>The Steward signs the third-batch contract"]
  N_E353_1["E353.1<br/>Register the third-batch twenty-bolt delivery establishment"]
  N_E354_1["E354.1<br/>The third merchant ship departs carrying the third batch's cloth"]
  N_E355_1["E355.1<br/>The workshop actually receives this order's final payment"]
  N_E356_1["E356.1<br/>Weaver B goes from the defect cloth rack to the cloth inspection bench to fetch rework cloth"]
  N_E357_1["E357.1<br/>Weaver B collects the original four re-inspected conforming bolts"]
  N_E358_1["E358.1<br/>Weaver B carries the original four bolts to the conforming rack"]
  N_E359_1["E359.1<br/>Weaver A returns from the dye yard to Loom Bay A to finish work"]
  N_E360_1["E360.1<br/>Weaver A stops Loom One"]
  N_E361_1["E361.1<br/>Weaver A stops Loom Two"]
  N_E362_1["E362.1<br/>Weaver A stops Loom Three"]
  N_E363_1["E363.1<br/>Weaver B returns from the cloth rack to Loom Bay B to finish work"]
  N_E364_1["E364.1<br/>Weaver B stops Loom Four"]
  N_E365_1["E365.1<br/>Weaver B stops Loom Five"]
  N_E366_1["E366.1<br/>Weaver B stops Loom Six"]
  N_E367_1["E367.1<br/>Weaver A stops this group's three looms and goes to the reeling bench"]
  N_E368_1["E368.1<br/>Weaver A returns the reeling bench to place and shuts it down"]
  N_E369_1["E369.1<br/>Weaver A goes to the warping bench to finish work"]
  N_E370_1["E370.1<br/>Weaver A returns the warping bench to place and shuts it down"]
  N_E371_1["E371.1<br/>The Steward fills in this order's confirmation receipt"]
  N_E372_1["E372.1<br/>The Clerk reads the received original receipt"]
  N_E373_1["E373.1<br/>The counting room records the merchant receipt delivery confirmation"]
  N_E374_1["E374.1<br/>The counting room summarizes this workshop's cloth-affairs original ledgers"]
  N_E375_1["E375.1<br/>The Clerk takes the silver ledger original"]
  N_E376_1["E376.1<br/>The Clerk takes the cloth-affairs summary book original"]
  N_E377_1["E377.1<br/>The Clerk carries the two original ledgers to the archive room"]
  N_E378_1["E378.1<br/>Put the silver ledger original into the archive cabinet"]
  N_E379_1["E379.1<br/>Put the cloth-affairs summary book original into the archive cabinet"]
  N_E380_1["E380.1<br/>Formally archive the silver ledger"]
  N_E381_1["E381.1<br/>Formally archive the cloth-affairs summary book"]
  N_E382_1["E382.1<br/>Dyer One returns from the racks to the distribution bench to fetch the fourth bundle"]
  N_E383_1["E383.1<br/>Dyer One locates only the emptied Bundle One"]
  N_E384_1["E384.1<br/>Dyer One resets only the grey-cloth flag of empty Bundle One"]
  N_E385_1["E385.1<br/>Dyer One alone writes the split/merge quantity of the first-batch grey cloth to be dyed"]
  N_E386_1["E386.1<br/>Dyer One alone writes the split/merge quantity of Bundle One"]
  N_E387_1["E387.1<br/>Dyer One collects the fourth bundle"]
  N_E388_1["E388.1<br/>Dyer One carries the fourth bundle to Vat One"]
  N_E389_1["E389.1<br/>Dyer One loads the fourth bundle into the vat"]
  N_E390_1["E390.1<br/>Vat One starts dyeing the fourth bundle"]
  N_E391_1["E391.1<br/>Vat One's fourth bundle finishes dyeing"]
  N_E392_1["E392.1<br/>Vat One stops dyeing the fourth bundle"]
  N_E393_1["E393.1<br/>Dyer One takes out the fourth bundle"]
  N_E394_1["E394.1<br/>Dyer One carries the fourth bundle to the racks"]
  N_E395_1["E395.1<br/>Dyer One racks the fourth bundle"]
  N_E396_1["E396.1<br/>Vat One's fourth bundle is dried"]
  N_E397_1["E397.1<br/>Dyer One alone writes the split/merge quantity of Bundle One"]
  N_E398_1["E398.1<br/>Dyer One alone writes the split/merge quantity of the on-rack dry dyed cloth"]
  N_E399_1["E399.1<br/>Dyer Two returns from the racks to the distribution bench to fetch the fourth bundle"]
  N_E400_1["E400.1<br/>Dyer Two locates only the emptied Bundle Two"]
  N_E401_1["E401.1<br/>Dyer Two resets only the grey-cloth flag of empty Bundle Two"]
  N_E402_1["E402.1<br/>Dyer Two alone writes the split/merge quantity of the first-batch grey cloth to be dyed"]
  N_E403_1["E403.1<br/>Dyer Two alone writes the split/merge quantity of Bundle Two"]
  N_E404_1["E404.1<br/>Dyer Two collects the fourth bundle"]
  N_E405_1["E405.1<br/>Dyer Two carries the fourth bundle to Vat Two"]
  N_E406_1["E406.1<br/>Dyer Two puts the fourth bundle into the vat"]
  N_E407_1["E407.1<br/>Vat Two starts dyeing the fourth bundle"]
  N_E408_1["E408.1<br/>Vat Two's fourth bundle finishes dyeing"]
  N_E409_1["E409.1<br/>Vat Two stops dyeing the fourth bundle"]
  N_E410_1["E410.1<br/>Dyer Two takes out the fourth bundle"]
  N_E411_1["E411.1<br/>Dyer Two carries the fourth bundle to the racks"]
  N_E412_1["E412.1<br/>Dyer Two racks the fourth bundle"]
  N_E413_1["E413.1<br/>Vat Two's fourth bundle is dried"]
  N_E414_1["E414.1<br/>Dyer Two alone writes the split/merge quantity of Bundle Two"]
  N_E415_1["E415.1<br/>Dyer Two alone writes the split/merge quantity of the on-rack dry dyed cloth"]
  N_E416_1["E416.1<br/>Dyer One returns to the distribution bench to fetch the fifth bundle"]
  N_E417_1["E417.1<br/>Dyer One locates only the emptied Bundle One"]
  N_E418_1["E418.1<br/>Dyer One resets only the grey-cloth flag of empty Bundle One"]
  N_E419_1["E419.1<br/>Dyer One alone writes the split/merge quantity of the first-batch grey cloth to be dyed"]
  N_E420_1["E420.1<br/>Dyer One alone writes the split/merge quantity of Bundle One"]
  N_E421_1["E421.1<br/>Dyer One collects the fifth bundle"]
  N_E422_1["E422.1<br/>Dyer One carries the fifth bundle to Vat One"]
  N_E423_1["E423.1<br/>Dyer One puts the fifth bundle into the vat"]
  N_E424_1["E424.1<br/>Vat One starts dyeing the fifth bundle"]
  N_E425_1["E425.1<br/>Vat One's fifth bundle finishes dyeing"]
  N_E426_1["E426.1<br/>Vat One stops dyeing the fifth bundle"]
  N_E427_1["E427.1<br/>Dyer One takes out the fifth bundle"]
  N_E428_1["E428.1<br/>Dyer One carries the fifth bundle to the racks"]
  N_E429_1["E429.1<br/>Dyer One racks the fifth bundle"]
  N_E430_1["E430.1<br/>Vat One's fifth bundle is dried"]
  N_E431_1["E431.1<br/>Dyer One alone writes the split/merge quantity of Bundle One"]
  N_E432_1["E432.1<br/>Dyer One alone writes the split/merge quantity of the on-rack dry dyed cloth"]
  N_E433_1["E433.1<br/>Dyer Two returns to the distribution bench to fetch the fifth bundle"]
  N_E434_1["E434.1<br/>Dyer Two locates only the emptied Bundle Two"]
  N_E435_1["E435.1<br/>Dyer Two resets only the grey-cloth flag of empty Bundle Two"]
  N_E436_1["E436.1<br/>Dyer Two alone writes the split/merge quantity of the first-batch grey cloth to be dyed"]
  N_E437_1["E437.1<br/>Dyer Two alone writes the split/merge quantity of Bundle Two"]
  N_E438_1["E438.1<br/>Dyer Two collects the fifth bundle"]
  N_E439_1["E439.1<br/>Dyer Two carries the fifth bundle to Vat Two"]
  N_E440_1["E440.1<br/>Dyer Two loads the fifth bundle into the vat"]
  N_E441_1["E441.1<br/>Vat Two starts dyeing the fifth bundle"]
  N_E442_1["E442.1<br/>Vat Two's fifth bundle finishes dyeing"]
  N_E443_1["E443.1<br/>Vat Two stops dyeing the fifth bundle"]
  N_E444_1["E444.1<br/>Dyer Two takes out the fifth bundle"]
  N_E445_1["E445.1<br/>Dyer Two carries the fifth bundle to the racks"]
  N_E446_1["E446.1<br/>Dyer Two racks the fifth bundle"]
  N_E447_1["E447.1<br/>Vat Two's fifth bundle is dried"]
  N_E448_1["E448.1<br/>Dyer Two alone writes the split/merge quantity of Bundle Two"]
  N_E449_1["E449.1<br/>Dyer Two alone writes the split/merge quantity of the on-rack dry dyed cloth"]
  N_E450_1["E450.1<br/>Dyer One returns to the distribution bench to fetch the sixth bundle"]
  N_E451_1["E451.1<br/>Dyer One locates only the emptied Bundle One"]
  N_E452_1["E452.1<br/>Dyer One resets only the grey-cloth flag of empty Bundle One"]
  N_E453_1["E453.1<br/>Dyer One alone writes the split/merge quantity of the first-batch grey cloth to be dyed"]
  N_E454_1["E454.1<br/>Dyer One alone writes the split/merge quantity of Bundle One"]
  N_E455_1["E455.1<br/>Dyer One collects the sixth bundle"]
  N_E456_1["E456.1<br/>Dyer One carries the sixth bundle to Vat One"]
  N_E457_1["E457.1<br/>Dyer One loads the sixth bundle into the vat"]
  N_E458_1["E458.1<br/>Vat One starts dyeing the sixth bundle"]
  N_E459_1["E459.1<br/>Vat One's sixth bundle finishes dyeing"]
  N_E460_1["E460.1<br/>Vat One stops dyeing the sixth bundle"]
  N_E461_1["E461.1<br/>Dyer One takes out the sixth bundle"]
  N_E462_1["E462.1<br/>Dyer One carries the sixth bundle to the racks"]
  N_E463_1["E463.1<br/>Dyer One racks the sixth bundle"]
  N_E464_1["E464.1<br/>Vat One's sixth bundle is dried"]
  N_E465_1["E465.1<br/>Dyer One alone writes the split/merge quantity of Bundle One"]
  N_E466_1["E466.1<br/>Dyer One alone writes the split/merge quantity of the on-rack dry dyed cloth"]
  N_E467_1["E467.1<br/>Dyer Two returns to the distribution bench to fetch the sixth bundle"]
  N_E468_1["E468.1<br/>Dyer Two locates only the emptied Bundle Two"]
  N_E469_1["E469.1<br/>Dyer Two resets only the grey-cloth flag of empty Bundle Two"]
  N_E470_1["E470.1<br/>Dyer Two alone writes the split/merge quantity of the first-batch grey cloth to be dyed"]
  N_E471_1["E471.1<br/>Dyer Two alone writes the split/merge quantity of Bundle Two"]
  N_E472_1["E472.1<br/>Dyer Two collects the sixth bundle"]
  N_E473_1["E473.1<br/>Dyer Two carries the sixth bundle to Vat Two"]
  N_E474_1["E474.1<br/>Dyer Two loads the sixth bundle into the vat"]
  N_E475_1["E475.1<br/>Vat Two starts dyeing the sixth bundle"]
  N_E476_1["E476.1<br/>Vat Two's sixth bundle finishes dyeing"]
  N_E477_1["E477.1<br/>Vat Two stops dyeing the sixth bundle"]
  N_E478_1["E478.1<br/>Dyer Two takes out the sixth bundle"]
  N_E479_1["E479.1<br/>Dyer Two carries the sixth bundle to the racks"]
  N_E480_1["E480.1<br/>Dyer Two racks the sixth bundle"]
  N_E481_1["E481.1<br/>Vat Two's sixth bundle is dried"]
  N_E482_1["E482.1<br/>Dyer Two alone writes the split/merge quantity of Bundle Two"]
  N_E483_1["E483.1<br/>Dyer Two alone writes the split/merge quantity of the on-rack dry dyed cloth"]
  N_E484_1["E484.1<br/>Dyer One returns to the distribution bench to fetch the seventh bundle"]
  N_E485_1["E485.1<br/>Dyer One locates only the emptied Bundle One"]
  N_E486_1["E486.1<br/>Dyer One resets only the grey-cloth flag of empty Bundle One"]
  N_E487_1["E487.1<br/>Dyer One alone writes the split/merge quantity of the first-batch grey cloth to be dyed"]
  N_E488_1["E488.1<br/>Dyer One alone writes the split/merge quantity of Bundle One"]
  N_E489_1["E489.1<br/>Dyer One collects the seventh bundle"]
  N_E490_1["E490.1<br/>Dyer One carries the seventh bundle to Vat One"]
  N_E491_1["E491.1<br/>Dyer One loads the seventh bundle into the vat"]
  N_E492_1["E492.1<br/>Vat One starts dyeing the seventh bundle"]
  N_E493_1["E493.1<br/>Vat One's seventh bundle finishes dyeing"]
  N_E494_1["E494.1<br/>Vat One stops dyeing the seventh bundle"]
  N_E495_1["E495.1<br/>Dyer One takes out the seventh bundle"]
  N_E496_1["E496.1<br/>Dyer One carries the seventh bundle to the racks"]
  N_E497_1["E497.1<br/>Dyer One racks the seventh bundle"]
  N_E498_1["E498.1<br/>Vat One's seventh bundle is dried"]
  N_E499_1["E499.1<br/>Dyer One alone writes the split/merge quantity of Bundle One"]
  N_E500_1["E500.1<br/>Dyer One alone writes the split/merge quantity of the on-rack dry dyed cloth"]
  N_E501_1["E501.1<br/>Dyer Two returns to the distribution bench to fetch the seventh bundle"]
  N_E502_1["E502.1<br/>Dyer Two locates only the emptied Bundle Two"]
  N_E503_1["E503.1<br/>Dyer Two resets only the grey-cloth flag of empty Bundle Two"]
  N_E504_1["E504.1<br/>Dyer Two alone writes the split/merge quantity of the first-batch grey cloth to be dyed"]
  N_E505_1["E505.1<br/>Dyer Two alone writes the split/merge quantity of Bundle Two"]
  N_E506_1["E506.1<br/>Dyer Two collects the seventh bundle"]
  N_E507_1["E507.1<br/>Dyer Two carries the seventh bundle to Vat Two"]
  N_E508_1["E508.1<br/>Dyer Two loads the seventh bundle into the vat"]
  N_E509_1["E509.1<br/>Vat Two starts dyeing the seventh bundle"]
  N_E510_1["E510.1<br/>Vat Two's seventh bundle finishes dyeing"]
  N_E511_1["E511.1<br/>Vat Two stops dyeing the seventh bundle"]
  N_E512_1["E512.1<br/>Dyer Two takes out the seventh bundle"]
  N_E513_1["E513.1<br/>Dyer Two carries the seventh bundle to the racks"]
  N_E514_1["E514.1<br/>Dyer Two racks the seventh bundle"]
  N_E515_1["E515.1<br/>Vat Two's seventh bundle is dried"]
  N_E516_1["E516.1<br/>Dyer Two alone writes the split/merge quantity of Bundle Two"]
  N_E517_1["E517.1<br/>Dyer Two alone writes the split/merge quantity of the on-rack dry dyed cloth"]
  N_E518_1["E518.1<br/>Dyer One returns to the distribution bench to fetch the supplemental-weave new cloth"]
  N_E519_1["E519.1<br/>Dyer One locates only the emptied Bundle One"]
  N_E520_1["E520.1<br/>Dyer One resets only the grey-cloth flag of empty Bundle One"]
  N_E521_1["E521.1<br/>Dyer One alone writes the split/merge quantity of the supplemental-dye new grey cloth"]
  N_E522_1["E522.1<br/>Dyer One alone writes the split/merge quantity of Bundle One"]
  N_E523_1["E523.1<br/>Dyer One collects the eighth bundle"]
  N_E524_1["E524.1<br/>Dyer One carries the eighth bundle to Vat One"]
  N_E525_1["E525.1<br/>Dyer One loads the eighth bundle into the vat"]
  N_E526_1["E526.1<br/>Vat One starts dyeing the eighth bundle"]
  N_E527_1["E527.1<br/>The four supplemental-weave bolts actually finish dyeing"]
  N_E528_1["E528.1<br/>Vat One stops dyeing the eighth bundle"]
  N_E529_1["E529.1<br/>Dyer One takes out the eighth bundle"]
  N_E530_1["E530.1<br/>Dyer One carries the eighth bundle to the racks"]
  N_E531_1["E531.1<br/>Dyer One racks the eighth bundle"]
  N_E532_1["E532.1<br/>The supplemental-weave new cloth is dried after dyeing"]
  N_E533_1["E533.1<br/>Dyer One alone writes the split/merge quantity of Bundle One"]
  N_E534_1["E534.1<br/>Dyer One alone writes the split/merge quantity of the on-rack dry dyed cloth"]
  N_E062_1 --> N_E356_1
  N_E085_1 --> N_E361_1
  N_E085_1 --> N_E362_1
  N_E086_1 --> N_E361_1
  N_E086_1 --> N_E362_1
  N_E087_1 --> N_E361_1
  N_E087_1 --> N_E362_1
  N_E093_1 --> N_E364_1
  N_E093_1 --> N_E365_1
  N_E093_1 --> N_E366_1
  N_E094_1 --> N_E364_1
  N_E094_1 --> N_E365_1
  N_E094_1 --> N_E366_1
  N_E095_1 --> N_E364_1
  N_E095_1 --> N_E365_1
  N_E095_1 --> N_E366_1
  N_E134_1 --> N_E382_1
  N_E210_1 --> N_E389_1
  N_E214_1 --> N_E383_1
  N_E215_1 --> N_E383_1
  N_E227_1 --> N_E406_1
  N_E231_1 --> N_E399_1
  N_E232_1 --> N_E399_1
  N_E250_1 --> N_E317_1
  N_E250_1 --> N_E318_1
  N_E250_1 --> N_E319_1
  N_E258_1 --> N_E329_1
  N_E259_1 --> N_E325_1
  N_E260_1 --> N_E309_1
  N_E260_1 --> N_E333_1
  N_E261_1 --> N_E312_1
  N_E261_1 --> N_E357_1
  N_E272_1 --> N_E360_1
  N_E281_1 --> N_E356_1
  N_E286_1 --> N_E317_1
  N_E286_1 --> N_E318_1
  N_E286_1 --> N_E319_1
  N_E287_1 --> N_E314_1
  N_E287_1 --> N_E317_1
  N_E287_1 --> N_E318_1
  N_E287_1 --> N_E319_1
  N_E291_1 --> N_E323_1
  N_E291_1 --> N_E324_1
  N_E292_1 --> N_E323_1
  N_E292_1 --> N_E324_1
  N_E305_1 --> N_E325_1
  N_E305_1 --> N_E355_1
  N_E305_1 --> N_E382_1
  N_E305_1 --> N_E399_1
  N_E309_1 --> N_E310_1
  N_E309_1 --> N_E314_1
  N_E309_1 --> N_E338_1
  N_E309_1 --> N_E341_1
  N_E310_1 --> N_E311_1
  N_E310_1 --> N_E314_1
  N_E310_1 --> N_E354_1
  N_E311_1 --> N_E313_1
  N_E311_1 --> N_E315_1
  N_E311_1 --> N_E359_1
  N_E311_1 --> N_E363_1
  N_E311_1 --> N_E371_1
  N_E311_1 --> N_E375_1
  N_E312_1 --> N_E313_1
  N_E312_1 --> N_E314_1
  N_E312_1 --> N_E359_1
  N_E312_1 --> N_E363_1
  N_E313_1 --> N_E316_1
  N_E313_1 --> N_E374_1
  N_E314_1 --> N_E316_1
  N_E314_1 --> N_E374_1
  N_E315_1 --> N_E316_1
  N_E315_1 --> N_E372_1
  N_E317_1 --> N_E320_1
  N_E318_1 --> N_E320_1
  N_E319_1 --> N_E320_1
  N_E320_1 --> N_E321_1
  N_E321_1 --> N_E322_1
  N_E322_1 --> N_E314_1
  N_E322_1 --> N_E359_1
  N_E322_1 --> N_E518_1
  N_E323_1 --> N_E326_1
  N_E323_1 --> N_E450_1
  N_E324_1 --> N_E326_1
  N_E324_1 --> N_E450_1
  N_E325_1 --> N_E326_1
  N_E326_1 --> N_E327_1
  N_E327_1 --> N_E328_1
  N_E328_1 --> N_E330_1
  N_E329_1 --> N_E330_1
  N_E330_1 --> N_E331_1
  N_E330_1 --> N_E333_1
  N_E330_1 --> N_E334_1
  N_E331_1 --> N_E332_1
  N_E332_1 --> N_E309_1
  N_E333_1 --> N_E335_1
  N_E334_1 --> N_E336_1
  N_E335_1 --> N_E337_1
  N_E336_1 --> N_E337_1
  N_E337_1 --> N_E309_1
  N_E337_1 --> N_E332_1
  N_E337_1 --> N_E345_1
  N_E337_1 --> N_E349_1
  N_E338_1 --> N_E341_1
  N_E338_1 --> N_E355_1
  N_E338_1 --> N_E450_1
  N_E338_1 --> N_E467_1
  N_E339_1 --> N_E342_1
  N_E340_1 --> N_E342_1
  N_E341_1 --> N_E342_1
  N_E342_1 --> N_E343_1
  N_E343_1 --> N_E344_1
  N_E344_1 --> N_E346_1
  N_E345_1 --> N_E346_1
  N_E346_1 --> N_E347_1
  N_E346_1 --> N_E349_1
  N_E346_1 --> N_E350_1
  N_E347_1 --> N_E348_1
  N_E348_1 --> N_E310_1
  N_E349_1 --> N_E351_1
  N_E350_1 --> N_E352_1
  N_E351_1 --> N_E353_1
  N_E352_1 --> N_E353_1
  N_E353_1 --> N_E310_1
  N_E353_1 --> N_E348_1
  N_E353_1 --> N_E371_1
  N_E354_1 --> N_E355_1
  N_E355_1 --> N_E311_1
  N_E356_1 --> N_E357_1
  N_E357_1 --> N_E358_1
  N_E358_1 --> N_E312_1
  N_E359_1 --> N_E360_1
  N_E359_1 --> N_E361_1
  N_E359_1 --> N_E362_1
  N_E360_1 --> N_E313_1
  N_E360_1 --> N_E367_1
  N_E361_1 --> N_E313_1
  N_E361_1 --> N_E367_1
  N_E362_1 --> N_E313_1
  N_E362_1 --> N_E367_1
  N_E363_1 --> N_E364_1
  N_E363_1 --> N_E365_1
  N_E363_1 --> N_E366_1
  N_E364_1 --> N_E313_1
  N_E365_1 --> N_E313_1
  N_E366_1 --> N_E313_1
  N_E367_1 --> N_E368_1
  N_E368_1 --> N_E369_1
  N_E369_1 --> N_E370_1
  N_E370_1 --> N_E313_1
  N_E371_1 --> N_E315_1
  N_E372_1 --> N_E373_1
  N_E373_1 --> N_E374_1
  N_E374_1 --> N_E375_1
  N_E375_1 --> N_E376_1
  N_E375_1 --> N_E377_1
  N_E376_1 --> N_E377_1
  N_E377_1 --> N_E378_1
  N_E377_1 --> N_E379_1
  N_E378_1 --> N_E380_1
  N_E379_1 --> N_E381_1
  N_E380_1 --> N_E316_1
  N_E381_1 --> N_E316_1
  N_E382_1 --> N_E383_1
  N_E383_1 --> N_E384_1
  N_E384_1 --> N_E385_1
  N_E384_1 --> N_E386_1
  N_E385_1 --> N_E387_1
  N_E386_1 --> N_E387_1
  N_E387_1 --> N_E388_1
  N_E388_1 --> N_E389_1
  N_E389_1 --> N_E390_1
  N_E390_1 --> N_E391_1
  N_E391_1 --> N_E392_1
  N_E392_1 --> N_E393_1
  N_E393_1 --> N_E394_1
  N_E393_1 --> N_E423_1
  N_E394_1 --> N_E395_1
  N_E395_1 --> N_E396_1
  N_E396_1 --> N_E397_1
  N_E396_1 --> N_E398_1
  N_E397_1 --> N_E416_1
  N_E398_1 --> N_E416_1
  N_E399_1 --> N_E400_1
  N_E400_1 --> N_E401_1
  N_E401_1 --> N_E402_1
  N_E401_1 --> N_E403_1
  N_E402_1 --> N_E404_1
  N_E403_1 --> N_E404_1
  N_E404_1 --> N_E405_1
  N_E405_1 --> N_E406_1
  N_E406_1 --> N_E407_1
  N_E407_1 --> N_E408_1
  N_E408_1 --> N_E409_1
  N_E409_1 --> N_E410_1
  N_E410_1 --> N_E411_1
  N_E410_1 --> N_E440_1
  N_E411_1 --> N_E412_1
  N_E412_1 --> N_E413_1
  N_E413_1 --> N_E414_1
  N_E413_1 --> N_E415_1
  N_E414_1 --> N_E433_1
  N_E415_1 --> N_E433_1
  N_E416_1 --> N_E417_1
  N_E417_1 --> N_E418_1
  N_E418_1 --> N_E419_1
  N_E418_1 --> N_E420_1
  N_E419_1 --> N_E421_1
  N_E420_1 --> N_E421_1
  N_E421_1 --> N_E422_1
  N_E422_1 --> N_E423_1
  N_E423_1 --> N_E424_1
  N_E424_1 --> N_E425_1
  N_E425_1 --> N_E426_1
  N_E426_1 --> N_E427_1
  N_E427_1 --> N_E428_1
  N_E427_1 --> N_E457_1
  N_E428_1 --> N_E429_1
  N_E429_1 --> N_E430_1
  N_E430_1 --> N_E431_1
  N_E430_1 --> N_E432_1
  N_E431_1 --> N_E323_1
  N_E431_1 --> N_E324_1
  N_E432_1 --> N_E323_1
  N_E432_1 --> N_E324_1
  N_E433_1 --> N_E434_1
  N_E434_1 --> N_E435_1
  N_E435_1 --> N_E436_1
  N_E435_1 --> N_E437_1
  N_E436_1 --> N_E438_1
  N_E437_1 --> N_E438_1
  N_E438_1 --> N_E439_1
  N_E439_1 --> N_E440_1
  N_E440_1 --> N_E441_1
  N_E441_1 --> N_E442_1
  N_E442_1 --> N_E443_1
  N_E443_1 --> N_E444_1
  N_E444_1 --> N_E445_1
  N_E444_1 --> N_E474_1
  N_E445_1 --> N_E446_1
  N_E446_1 --> N_E447_1
  N_E447_1 --> N_E448_1
  N_E447_1 --> N_E449_1
  N_E448_1 --> N_E323_1
  N_E448_1 --> N_E324_1
  N_E448_1 --> N_E467_1
  N_E449_1 --> N_E323_1
  N_E449_1 --> N_E324_1
  N_E449_1 --> N_E467_1
  N_E450_1 --> N_E451_1
  N_E451_1 --> N_E452_1
  N_E452_1 --> N_E453_1
  N_E452_1 --> N_E454_1
  N_E453_1 --> N_E455_1
  N_E454_1 --> N_E455_1
  N_E455_1 --> N_E456_1
  N_E456_1 --> N_E457_1
  N_E457_1 --> N_E458_1
  N_E458_1 --> N_E459_1
  N_E459_1 --> N_E460_1
  N_E460_1 --> N_E461_1
  N_E461_1 --> N_E462_1
  N_E461_1 --> N_E491_1
  N_E462_1 --> N_E463_1
  N_E463_1 --> N_E464_1
  N_E464_1 --> N_E465_1
  N_E464_1 --> N_E466_1
  N_E465_1 --> N_E484_1
  N_E466_1 --> N_E484_1
  N_E467_1 --> N_E468_1
  N_E468_1 --> N_E469_1
  N_E469_1 --> N_E470_1
  N_E469_1 --> N_E471_1
  N_E470_1 --> N_E472_1
  N_E471_1 --> N_E472_1
  N_E472_1 --> N_E473_1
  N_E473_1 --> N_E474_1
  N_E474_1 --> N_E475_1
  N_E475_1 --> N_E476_1
  N_E476_1 --> N_E477_1
  N_E477_1 --> N_E478_1
  N_E478_1 --> N_E479_1
  N_E478_1 --> N_E508_1
  N_E479_1 --> N_E480_1
  N_E480_1 --> N_E481_1
  N_E481_1 --> N_E482_1
  N_E481_1 --> N_E483_1
  N_E482_1 --> N_E501_1
  N_E483_1 --> N_E501_1
  N_E484_1 --> N_E485_1
  N_E485_1 --> N_E486_1
  N_E486_1 --> N_E487_1
  N_E486_1 --> N_E488_1
  N_E487_1 --> N_E489_1
  N_E488_1 --> N_E489_1
  N_E489_1 --> N_E490_1
  N_E490_1 --> N_E491_1
  N_E491_1 --> N_E492_1
  N_E492_1 --> N_E493_1
  N_E493_1 --> N_E494_1
  N_E494_1 --> N_E495_1
  N_E495_1 --> N_E496_1
  N_E495_1 --> N_E525_1
  N_E496_1 --> N_E497_1
  N_E497_1 --> N_E498_1
  N_E498_1 --> N_E499_1
  N_E498_1 --> N_E500_1
  N_E499_1 --> N_E339_1
  N_E499_1 --> N_E340_1
  N_E499_1 --> N_E518_1
  N_E500_1 --> N_E339_1
  N_E500_1 --> N_E340_1
  N_E500_1 --> N_E518_1
  N_E501_1 --> N_E502_1
  N_E502_1 --> N_E503_1
  N_E503_1 --> N_E504_1
  N_E503_1 --> N_E505_1
  N_E504_1 --> N_E506_1
  N_E505_1 --> N_E506_1
  N_E506_1 --> N_E507_1
  N_E507_1 --> N_E508_1
  N_E508_1 --> N_E509_1
  N_E509_1 --> N_E510_1
  N_E510_1 --> N_E511_1
  N_E511_1 --> N_E512_1
  N_E512_1 --> N_E513_1
  N_E513_1 --> N_E514_1
  N_E514_1 --> N_E515_1
  N_E515_1 --> N_E516_1
  N_E515_1 --> N_E517_1
  N_E516_1 --> N_E339_1
  N_E516_1 --> N_E340_1
  N_E517_1 --> N_E339_1
  N_E517_1 --> N_E340_1
  N_E518_1 --> N_E519_1
  N_E519_1 --> N_E520_1
  N_E520_1 --> N_E521_1
  N_E520_1 --> N_E522_1
  N_E521_1 --> N_E523_1
  N_E522_1 --> N_E523_1
  N_E523_1 --> N_E524_1
  N_E524_1 --> N_E525_1
  N_E525_1 --> N_E526_1
  N_E526_1 --> N_E527_1
  N_E527_1 --> N_E528_1
  N_E528_1 --> N_E529_1
  N_E529_1 --> N_E530_1
  N_E530_1 --> N_E531_1
  N_E531_1 --> N_E532_1
  N_E532_1 --> N_E533_1
  N_E532_1 --> N_E534_1
  N_E533_1 --> N_E339_1
  N_E533_1 --> N_E340_1
  N_E534_1 --> N_E339_1
  N_E534_1 --> N_E340_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM071` | `after` | `E260.1` | `E309.1` |
| `TM072` | `after` | `E309.1` | `E310.1` |
| `TM073` | `after` | `E310.1` | `E311.1` |
| `TM074` | `after` | `E261.1` | `E312.1` |
| `TM075` | `after` | `E312.1` | `E313.1` |
| `TM076` | `after` | `E311.1` | `E313.1` |
| `TM077` | `after` | `E312.1` | `E314.1` |
| `TM078` | `after` | `E311.1` | `E315.1` |
| `TM079` | `after` | `E313.1` | `E316.1` |
| `TM080` | `after` | `E314.1` | `E316.1` |
| `TM081` | `after` | `E315.1` | `E316.1` |


| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC035 | starts_together | E317.1 | E317.1 | E319.1 | E319.1 |
| CC036 | starts_together | E318.1 | E318.1 | E319.1 | E319.1 |
| CC037 | starts_together | E323.1 | E323.1 | E324.1 | E324.1 |
| CC038 | starts_together | E339.1 | E339.1 | E340.1 | E340.1 |
| CC039 | starts_together | E385.1 | E385.1 | E386.1 | E386.1 |
| CC040 | starts_together | E402.1 | E402.1 | E403.1 | E403.1 |
| CC041 | starts_together | E419.1 | E419.1 | E420.1 | E420.1 |
| CC042 | starts_together | E436.1 | E436.1 | E437.1 | E437.1 |
| CC043 | starts_together | E453.1 | E453.1 | E454.1 | E454.1 |
| CC044 | starts_together | E470.1 | E470.1 | E471.1 | E471.1 |
| CC045 | starts_together | E487.1 | E487.1 | E488.1 | E488.1 |
| CC046 | starts_together | E504.1 | E504.1 | E505.1 | E505.1 |
| CC047 | starts_together | E521.1 | E521.1 | E522.1 | E522.1 |
| CC048 | starts_together | E397.1 | E397.1 | E398.1 | E398.1 |
| CC049 | starts_together | E414.1 | E414.1 | E415.1 | E415.1 |
| CC050 | starts_together | E431.1 | E431.1 | E432.1 | E432.1 |
| CC051 | starts_together | E448.1 | E448.1 | E449.1 | E449.1 |
| CC052 | starts_together | E465.1 | E465.1 | E466.1 | E466.1 |
| CC053 | starts_together | E482.1 | E482.1 | E483.1 | E483.1 |
| CC054 | starts_together | E499.1 | E499.1 | E500.1 | E500.1 |
| CC055 | starts_together | E516.1 | E516.1 | E517.1 | E517.1 |
| CC056 | starts_together | E533.1 | E533.1 | E534.1 | E534.1 |

## Asset and presentation breakdown

The default Graph terrain is in the Graph breakdown; Type specifies generic assets and Item may specify dedicated assets. Records with no holder are not placed on the map and stay in the unlocated list.

| Owning A | asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A148` | receipt_letter | Merchant receipt | Assets/objects/Li/document.json |
| `A150` | archive_cabinet | Archive cabinet | Assets/objects/Li/chest.json |
| `A152` | supplement_cloth | Four supplemental-dye new grey bolts | Assets/objects/Li/supply_sack.json |
| `A153` | delivery_two | Second-batch twenty delivery bolts | Assets/objects/Li/supply_sack.json |
| `A154` | merchant_ship_two | Second merchant ship | Assets/objects/Li/cargo_boat.json |
| `A155` | contract_two | Second-batch delivery contract | Assets/objects/Li/document.json |
| `A156` | delivery_three | Third-batch twenty delivery bolts | Assets/objects/Li/supply_sack.json |
| `A157` | merchant_ship_three | Third merchant ship | Assets/objects/Li/cargo_boat.json |
| `A158` | contract_three | Third-batch delivery contract | Assets/objects/Li/document.json |
