# Round 3 details

## Round Input

> # Round 3: Dyeing and drying in the rain
>
> The Porter sends the already first-inspected fifty-six conforming grey bolts from the storehouse to dyeing; the arrival at the dye yard is on the books, and the grey cloth transfer to the dye yard is on the books. The two dyers each tend one vat, collect this vat's cloth bundle from the vat-row distribution bench, and carry it to their respective vat edges. The grey cloth is loaded into Vat One and Vat Two, each vat takes four bolts and both are loaded at the same instant: Vat One's dyeing-finished vat-exit entry is on the books, and Vat Two's dyeing-finished vat-exit entry is on the books. After both vats exit, each dyer takes out his four dyed bolts and carries them to the drying racks, altogether eight bolts go on the racks to dry, and racking is on the books.
>
> The rain alert comes suddenly and is registered on the books. After the rain alert no new grey cloth may be put on the racks to dry; already-racked cloth is immediately salvaged, and the salvage into the rain shed is on the books; the other dyer returns to the distribution bench and covers the forty-eight unracked grey bolts with the bench-side tarpaulin, and the covering entry is on the books—salvage and covering advance in parallel. After both are complete the rain stops and the rain alert clears; the eight salvaged bolts are re-racked from the rain shed, re-dried until dry, and the entry is on the books. Thereafter the remaining cloth's covering is uncovered, and each vat rotates two more times, still dyeing only four bolts each time; each vat exit is carried by the corresponding dyer to the drying racks to dry and merged into the on-rack dyed cloth, then the next bundle is taken, both vats together dyeing another sixteen bolts. Meanwhile Weaver A takes the storehouse's remaining half-dan of silk, reels and warps it, then starts the second batch on Group A's Loom One, using up the half-dan to weave three more grey bolts, which after passing inspection are returned to the storehouse, the loom book clearly records this batch's consumption and output, and Loom One rests on standby. After the eight re-dried bolts and the later sixteen dyed-and-dried bolts are complete, the drying rack capacity is counted and reconciled: the on-rack twenty-four-bolt entry is on the books.
>
> Grey cloth may never be recorded as entering a dye vat before it has passed cloth inspection and been recorded conforming; each vat holds four bolts, the drying racks hold twenty-four bolts, and the cloth rack holds eighty bolts, and no account remainder may be written as negative or over capacity.

## Events, structural availability and contradiction probes

**Inherited state:** Inherit the complete Data and frozen snapshot of Round 2; there are no event-chain nodes to continue from before; this Round's new event chains start from this Round's nodes.

An event chain organizes only the same event or a continuous process; the actual unit of inspection is the node within the chain. A single-node event also keeps an event-chain ID; actions that must be concurrent establish separate event chains and are then joined via `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E123` | Grey cloth sent to dyeing | `E123.1` → `E123.2` | `E123.1` → `E123.2` |
| `E124` | Vat One dyeing | `E124.1` → `E124.2` | `E124.1` → `E124.2` |
| `E125` | Vat Two dyeing | `E125.1` → `E125.2` | `E125.1` → `E125.2` |
| `E126` | Dyer One alone writes the split/merge quantity of Bundle One | `E126.1` | `E126.1` → `E126.1` |
| `E127` | Dyer One alone writes the split/merge quantity of Bundle Two | `E127.1` | `E127.1` → `E127.1` |
| `E128` | Leave the vat and dry | `E128.1` | `E128.1` → `E128.1` |
| `E129` | The rain alert comes suddenly | `E129.1` | `E129.1` → `E129.1` |
| `E130` | Salvage the racked cloth | `E130.1` → `E130.2` | `E130.1` → `E130.2` |
| `E131` | Cover the remaining cloth | `E131.1` | `E131.1` → `E131.1` |
| `E132` | Re-dry after the rain | `E132.1` → `E132.2` | `E132.1` → `E132.2` |
| `E133` | Second batch onto the loom | `E133.1` → `E133.2` | `E133.1` → `E133.2` |
| `E134` | Drying rack capacity count | `E134.1` | `E134.1` → `E134.1` |
| `E135` | The Porter carries the fifty-six conforming bolts along the road to the vat row | `E135.1` | `E135.1` → `E135.1` |
| `E136` | Dyer One goes from Vat One to the distribution bench | `E136.1` | `E136.1` → `E136.1` |
| `E137` | Dyer One alone writes the split/merge quantity of the first-batch grey cloth to be dyed | `E137.1` | `E137.1` → `E137.1` |
| `E138` | Dyer One splits out the first bundle of four grey bolts | `E138.1` | `E138.1` → `E138.1` |
| `E139` | Dyer One collects the first bundle of four bolts | `E139.1` | `E139.1` → `E139.1` |
| `E140` | Dyer One carries four bolts to the edge of Vat One | `E140.1` | `E140.1` → `E140.1` |
| `E141` | Dyer One puts four bolts into Vat One | `E141.1` | `E141.1` → `E141.1` |
| `E142` | Dyer Two goes from Vat Two to the distribution bench | `E142.1` | `E142.1` → `E142.1` |
| `E143` | Dyer Two alone writes the split/merge quantity of the first-batch grey cloth to be dyed | `E143.1` | `E143.1` → `E143.1` |
| `E144` | Dyer Two splits out the first bundle of four grey bolts | `E144.1` | `E144.1` → `E144.1` |
| `E145` | Dyer Two collects the first bundle of four bolts | `E145.1` | `E145.1` → `E145.1` |
| `E146` | Dyer Two carries four bolts to the edge of Vat Two | `E146.1` | `E146.1` → `E146.1` |
| `E147` | Dyer Two puts four bolts into Vat Two | `E147.1` | `E147.1` → `E147.1` |
| `E148` | Vat One's first cycle stops dyeing | `E148.1` | `E148.1` → `E148.1` |
| `E149` | Dyer One takes out the first four wet dyed bolts | `E149.1` | `E149.1` → `E149.1` |
| `E150` | Dyer One carries the first four bolts to the racks | `E150.1` | `E150.1` → `E150.1` |
| `E151` | Dyer One puts the first four wet bolts onto the racks | `E151.1` | `E151.1` → `E151.1` |
| `E152` | Vat Two's first cycle stops dyeing | `E152.1` | `E152.1` → `E152.1` |
| `E153` | Dyer Two takes out the first four wet dyed bolts | `E153.1` | `E153.1` → `E153.1` |
| `E154` | Dyer Two carries the first four bolts to the racks | `E154.1` | `E154.1` → `E154.1` |
| `E155` | Dyer Two puts the first four wet bolts onto the racks | `E155.1` | `E155.1` → `E155.1` |
| `E156` | Dyer One starts drying the first eight bolts | `E156.1` | `E156.1` → `E156.1` |
| `E157` | This session's rain alert actually occurs at the dye yard | `E157.1` | `E157.1` → `E157.1` |
| `E158` | Dyer One collects the eight bolts of dyed cloth on the racks | `E158.1` | `E158.1` → `E158.1` |
| `E159` | Dyer One carries the salvaged cloth to the rain shed | `E159.1` | `E159.1` → `E159.1` |
| `E160` | Dyer One ends the salvage and records it | `E160.1` | `E160.1` → `E160.1` |
| `E161` | Dyer Two returns from the racks to the distribution bench | `E161.1` | `E161.1` → `E161.1` |
| `E162` | The rain stops and the rain alert actually clears | `E162.1` | `E162.1` → `E162.1` |
| `E163` | Dyer One carries the original salvaged cloth from the shed back to the racks | `E163.1` | `E163.1` → `E163.1` |
| `E164` | Dyer One puts the original eight salvaged bolts back on the racks | `E164.1` | `E164.1` → `E164.1` |
| `E165` | Dyer Two uncovers the remaining grey cloth tarpaulin | `E165.1` | `E165.1` → `E165.1` |
| `E166` | Dyer One returns to the distribution bench after re-drying | `E166.1` | `E166.1` → `E166.1` |
| `E167` | Dyer One locates only the emptied Bundle One | `E167.1` | `E167.1` → `E167.1` |
| `E168` | Dyer One resets only the grey-cloth flag of empty Bundle One | `E168.1` | `E168.1` → `E168.1` |
| `E169` | Dyer One alone writes the split/merge quantity of the first-batch grey cloth to be dyed | `E169.1` | `E169.1` → `E169.1` |
| `E170` | Dyer One splits out this vat's second bundle of four bolts | `E170.1` | `E170.1` → `E170.1` |
| `E171` | Dyer One collects this vat's second bundle | `E171.1` | `E171.1` → `E171.1` |
| `E172` | Dyer One carries the second bundle to Vat One | `E172.1` | `E172.1` → `E172.1` |
| `E173` | Dyer One puts the second bundle into the empty vat | `E173.1` | `E173.1` → `E173.1` |
| `E174` | The overall actual operation of the last sixteen bolts' continued dyeing and drying | `E174.1` → `E174.2` | `E174.1` → `E174.2` |
| `E175` | Vat One's second bundle finishes dyeing | `E175.1` | `E175.1` → `E175.1` |
| `E176` | Vat One ends dyeing the second bundle | `E176.1` | `E176.1` → `E176.1` |
| `E177` | Dyer One takes out the second bundle | `E177.1` | `E177.1` → `E177.1` |
| `E178` | Dyer One carries the second bundle to the racks | `E178.1` | `E178.1` → `E178.1` |
| `E179` | Dyer One racks the second bundle | `E179.1` | `E179.1` → `E179.1` |
| `E180` | Vat One's second bundle is dried | `E180.1` | `E180.1` → `E180.1` |
| `E181` | Dyer One alone writes the split/merge quantity of Bundle One | `E181.1` | `E181.1` → `E181.1` |
| `E182` | Dyer One merges the second bundle of dry dyed cloth | `E182.1` | `E182.1` → `E182.1` |
| `E183` | Dyer Two locates only the emptied Bundle Two | `E183.1` | `E183.1` → `E183.1` |
| `E184` | Dyer Two resets only the grey-cloth flag of empty Bundle Two | `E184.1` | `E184.1` → `E184.1` |
| `E185` | Dyer Two alone writes the split/merge quantity of the first-batch grey cloth to be dyed | `E185.1` | `E185.1` → `E185.1` |
| `E186` | Dyer Two splits out this vat's second bundle of four bolts | `E186.1` | `E186.1` → `E186.1` |
| `E187` | Dyer Two collects this vat's second bundle | `E187.1` | `E187.1` → `E187.1` |
| `E188` | Dyer Two carries the second bundle to Vat Two | `E188.1` | `E188.1` → `E188.1` |
| `E189` | Dyer Two puts the second bundle into the empty vat | `E189.1` | `E189.1` → `E189.1` |
| `E190` | Vat Two starts dyeing the second bundle | `E190.1` | `E190.1` → `E190.1` |
| `E191` | Vat Two's second bundle finishes dyeing | `E191.1` | `E191.1` → `E191.1` |
| `E192` | Vat Two ends dyeing the second bundle | `E192.1` | `E192.1` → `E192.1` |
| `E193` | Dyer Two takes out the second bundle | `E193.1` | `E193.1` → `E193.1` |
| `E194` | Dyer Two carries the second bundle to the racks | `E194.1` | `E194.1` → `E194.1` |
| `E195` | Dyer Two racks the second bundle | `E195.1` | `E195.1` → `E195.1` |
| `E196` | Vat Two's second bundle is dried | `E196.1` | `E196.1` → `E196.1` |
| `E197` | Dyer Two alone writes the split/merge quantity of Bundle Two | `E197.1` | `E197.1` → `E197.1` |
| `E198` | Dyer Two merges the second bundle of dry dyed cloth | `E198.1` | `E198.1` → `E198.1` |
| `E199` | Dyer One returns to the distribution bench after merging | `E199.1` | `E199.1` → `E199.1` |
| `E200` | Dyer One locates only the emptied Bundle One | `E200.1` | `E200.1` → `E200.1` |
| `E201` | Dyer One resets only the grey-cloth flag of empty Bundle One | `E201.1` | `E201.1` → `E201.1` |
| `E202` | Dyer One alone writes the split/merge quantity of the first-batch grey cloth to be dyed | `E202.1` | `E202.1` → `E202.1` |
| `E203` | Dyer One splits out this vat's third bundle of four bolts | `E203.1` | `E203.1` → `E203.1` |
| `E204` | Dyer One collects this vat's third bundle | `E204.1` | `E204.1` → `E204.1` |
| `E205` | Dyer One carries the third bundle to Vat One | `E205.1` | `E205.1` → `E205.1` |
| `E206` | Dyer One puts the third bundle into Vat One | `E206.1` | `E206.1` → `E206.1` |
| `E207` | Vat One starts dyeing the third bundle | `E207.1` | `E207.1` → `E207.1` |
| `E208` | Vat One's third bundle finishes dyeing | `E208.1` | `E208.1` → `E208.1` |
| `E209` | Vat One ends dyeing the third bundle | `E209.1` | `E209.1` → `E209.1` |
| `E210` | Dyer One takes out the third bundle | `E210.1` | `E210.1` → `E210.1` |
| `E211` | Dyer One carries the third bundle to the racks | `E211.1` | `E211.1` → `E211.1` |
| `E212` | Dyer One racks the third bundle | `E212.1` | `E212.1` → `E212.1` |
| `E213` | Vat One's third bundle is dried | `E213.1` | `E213.1` → `E213.1` |
| `E214` | Dyer One alone writes the split/merge quantity of Bundle One | `E214.1` | `E214.1` → `E214.1` |
| `E215` | Dyer One merges the third bundle of dry cloth | `E215.1` | `E215.1` → `E215.1` |
| `E216` | Dyer Two returns to the distribution bench after merging | `E216.1` | `E216.1` → `E216.1` |
| `E217` | Dyer Two locates only the emptied Bundle Two | `E217.1` | `E217.1` → `E217.1` |
| `E218` | Dyer Two resets only the grey-cloth flag of empty Bundle Two | `E218.1` | `E218.1` → `E218.1` |
| `E219` | Dyer Two alone writes the split/merge quantity of the first-batch grey cloth to be dyed | `E219.1` | `E219.1` → `E219.1` |
| `E220` | Dyer Two splits out this vat's third bundle of four bolts | `E220.1` | `E220.1` → `E220.1` |
| `E221` | Dyer Two collects this vat's third bundle | `E221.1` | `E221.1` → `E221.1` |
| `E222` | Dyer Two carries the third bundle to Vat Two | `E222.1` | `E222.1` → `E222.1` |
| `E223` | Dyer Two puts the third bundle into the empty vat | `E223.1` | `E223.1` → `E223.1` |
| `E224` | Vat Two starts dyeing the third bundle | `E224.1` | `E224.1` → `E224.1` |
| `E225` | Vat Two's third bundle finishes dyeing | `E225.1` | `E225.1` → `E225.1` |
| `E226` | Vat Two ends dyeing the third bundle | `E226.1` | `E226.1` → `E226.1` |
| `E227` | Dyer Two takes out the third bundle | `E227.1` | `E227.1` → `E227.1` |
| `E228` | Dyer Two carries the third bundle to the racks | `E228.1` | `E228.1` → `E228.1` |
| `E229` | Dyer Two racks the third bundle | `E229.1` | `E229.1` → `E229.1` |
| `E230` | Vat Two's third bundle is dried | `E230.1` | `E230.1` → `E230.1` |
| `E231` | Dyer Two alone writes the split/merge quantity of Bundle Two | `E231.1` | `E231.1` → `E231.1` |
| `E232` | Dyer Two merges the third bundle of dry cloth | `E232.1` | `E232.1` → `E232.1` |
| `E233` | Weaver A goes from Loom Bay A to the storehouse to collect the second batch's silk | `E233.1` | `E233.1` → `E233.1` |
| `E234` | Weaver A alone writes the split/merge quantity of the storehouse raw silk | `E234.1` | `E234.1` → `E234.1` |
| `E235` | Weaver A splits out the second batch's half-dan silk for use | `E235.1` | `E235.1` → `E235.1` |
| `E236` | Weaver A collects the second-batch silk for use | `E236.1` | `E236.1` → `E236.1` |
| `E237` | Weaver A carries the second-batch silk to the reeling bench | `E237.1` | `E237.1` → `E237.1` |
| `E238` | Weaver A reels the second-batch pirn silk | `E238.1` | `E238.1` → `E238.1` |
| `E239` | Weaver A carries the second-batch pirn silk to the warping bench | `E239.1` | `E239.1` → `E239.1` |
| `E240` | Weaver A completes the second batch's warping | `E240.1` | `E240.1` → `E240.1` |
| `E241` | Weaver A carries the second-batch warp beams back to Loom Bay A | `E241.1` | `E241.1` → `E241.1` |
| `E242` | Second-batch actual weaving exhausts the half-dan silk | `E242.1` | `E242.1` → `E242.1` |
| `E243` | Weaver A sets Loom One to standby after the second batch | `E243.1` | `E243.1` → `E243.1` |
| `E244` | Weaver A collects the three newly woven grey bolts | `E244.1` | `E244.1` → `E244.1` |
| `E245` | Weaver A carries the second-batch grey cloth to the cloth inspection bench | `E245.1` | `E245.1` → `E245.1` |
| `E246` | The Owner inspects the three newly woven grey bolts | `E246.1` | `E246.1` → `E246.1` |
| `E247` | The Owner judges the second batch conforming | `E247.1` | `E247.1` → `E247.1` |
| `E248` | The Owner records the second-batch inspection result | `E248.1` | `E248.1` → `E248.1` |
| `E249` | Weaver A carries the conforming second-batch grey cloth to the storehouse | `E249.1` | `E249.1` → `E249.1` |
| `E250` | Weaver A unloads the second batch's conforming grey bolts | `E250.1` | `E250.1` → `E250.1` |
| `E251` | The counting room records the second batch's real consumption and output | `E251.1` | `E251.1` → `E251.1` |
| `E252` | Dyer One actually ends the salvage operation | `E252.1` | `E252.1` → `E252.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E123.1` | start | At the storehouse, the Porter collects the first-batch fifty-six conforming grey bolts | Conforming batch holder changes from the storehouse to the Porter | `CA126`: `E066.1` + `E065.1` | Depart only after first inspection and split summary are complete | `A046` + `A082` + `A040` + `A042` + `A043` |
| `E123.2` | end | The Porter unloads the grey cloth at the vat-row distribution bench | Conforming batch holder is the vat row, quantity still 56 | `CA127`: `E135.1` | Unload only after actually carrying the goods to the dye yard | `A089` + `A097` + `A099` + `A082` + `A040` + `A042` + `A043` + `A044` |
| `E124.1` | start | Dyer One makes Vat One, loaded with four bolts, start dyeing | Vat One changes from idle to dyeing | `CA128`: `E141.1` + `E147.1` | This vat's material is in place, both vats ready to start dyeing at the same instant | `A090` + `A098` + `A105` + `A114` + `A042` + `A043` + `A044` |
| `E124.2` | end | Vat One's first four bolts actually finish dyeing | Vat One's bundle changes from grey cloth to newly dyed wet cloth, quantity still 4 | `CA129`: `E124.1` | Actual dyeing process complete | `A108` + `A105` + `A114` + `A098` + `A042` + `A043` + `A044` |
| `E125.1` | start | Dyer Two makes Vat Two, loaded with four bolts, start dyeing | Vat Two changes from idle to dyeing | `CA130`: `E147.1` + `E141.1` | This vat's material is in place, both vats ready to start dyeing at the same instant | `A090` + `A100` + `A106` + `A115` + `A042` + `A043` + `A044` |
| `E125.2` | end | Vat Two's first four bolts actually finish dyeing | Vat Two's bundle changes from grey cloth to newly dyed wet cloth, quantity still 4 | `CA131`: `E125.1` | This vat's dyeing process is complete | `A108` + `A106` + `A115` + `A100` + `A042` + `A043` + `A044` |
| `E126.1` | instant | Dyer One alone writes the split/merge quantity of Bundle One | Bundle One amount: 4→0 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA132`: `E151.1` + `E155.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A105` + `A106` + `A107` + `A114` + `A101` + `A042` + `A043` + `A044` |
| `E127.1` | instant | Dyer One alone writes the split/merge quantity of Bundle Two | Bundle Two amount: 4→0 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA133`: `E151.1` + `E155.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A105` + `A106` + `A107` + `A114` + `A101` + `A042` + `A043` + `A044` |
| `E128.1` | instant | Dyer One alone writes the split/merge quantity of the on-rack dyed cloth batch | On-rack dyed cloth batch amount: 0→8 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA134`: `E151.1` + `E155.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A105` + `A106` + `A107` + `A114` + `A101` + `A042` + `A043` + `A044` |
| `E129.1` | instant | Announce and record the rain alert that has occurred | The rain-alert board carries this session's rain-alert message and does not replace the actual weather change | `CA135`: `E157.1` | Announce only after the rain alert exists | `A092` + `A102` + `A044` |
| `E130.1` | start | Dyer One starts salvaging the eight bolts of dyed cloth already on the racks | Dyer One's actual work state is salvaging | `CA136`: `E157.1` + `E151.1` | The actual rain alert occurs and the salvager is already at the racks; immediate response does not wait for board registration | `A093` + `A114` + `A107` + `A042` + `A043` |
| `E130.2` | end | Dyer One unloads the eight salvaged bolts into the rain shed | On-rack dyed cloth batch holder changes from the dyer to the rain shed | `CA137`: `E159.1` | Unload only after carrying the original cloth to the shed after salvaging | `A047` + `A107` + `A114` + `A042` + `A043` |
| `E131.1` | instant | Dyer Two covers the remaining grey cloth with the bench-side tarpaulin | The first batch's remaining 48 grey bolts' covered changes from no to yes | `CA138`: `E129.1` + `E161.1` | The rain alert is known and the coverer is at the grey cloth | `A094` + `A104` + `A082` + `A115` + `A042` + `A043` + `A044` |
| `E132.1` | start | Dyer One collects the eight salvaged bolts from the rain shed ready for re-drying | Dyed cloth batch holder changes from the rain shed to Dyer One | `CA139`: `E162.1` + `E130.2` | Collect the original salvaged cloth after the rain alert clears | `A046` + `A107` + `A114` + `A042` + `A043` |
| `E132.2` | end | The original eight salvaged bolts are re-dried on the racks until dry | The eight dyed bolts' finish becomes dry dyed cloth, still on the racks | `CA140`: `E164.1` | Actually re-rack and then dry | `A095` + `A107` + `A114` + `A101` + `A042` + `A043` + `A044` |
| `E133.1` | start | Weaver A starts Loom One to rush the second batch | Loom One changes from standby to second-batch weaving | `CA141`: `E241.1` + `E064.1` + `E008.1` | The storehouse remainder is verified; half a dan is actually reeled and warped and brought to the workstation by Weaver A | `A059` + `A024` + `A112` + `A075` + `A042` + `A043` + `A044` |
| `E133.2` | end | The second batch's three grey bolts actually come off the loom | Second-batch grey cloth quantity 0→3 bolts | `CA142`: `E242.1` | The second batch's half-dan silk for use is actually exhausted | `A078` + `A113` + `A075` + `A042` + `A043` |
| `E134.1` | instant | Reconcile after actual counting at the racks | 24 dry dyed bolts on the racks; 32 first-batch grey bolts still to be dyed, and the four defect bolts are still not mixed in | `CA143`: `E174.2` | Reconcile after physically counting the on-rack items | `A096` + `A101` + `A107` + `A082` + `A114` + `A042` + `A043` + `A044` |
| `E135.1` | instant | The Porter carries the fifty-six conforming bolts along the road to the vat row | The Porter reaches the dye-yard distribution bench, and the cloth is still held by the Porter | `CA144`: `E123.1` | Carry then transport after pickup | `A045` + `A040` + `A082` + `A042` + `A043` |
| `E136.1` | instant | Dyer One goes from Vat One to the distribution bench | Dyer One reaches the vat-row distribution bench | — | — | `A045` + `A114` + `A042` |
| `E137.1` | instant | Dyer One alone writes the split/merge quantity of the first-batch grey cloth to be dyed | First-batch to-be-dyed grey cloth amount: 56→52 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA145`: `E136.1` + `E123.2` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A105` + `A114` + `A042` + `A043` |
| `E138.1` | instant | Dyer One alone writes the split/merge quantity of Bundle One | Bundle One amount: 0→4 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA146`: `E136.1` + `E123.2` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A105` + `A114` + `A042` + `A043` |
| `E139.1` | instant | Dyer One collects the first bundle of four bolts | Bundle One holder is Dyer One | `CA147`: `E137.1` + `E138.1` | Collect after splitting out this vat's bundle | `A046` + `A105` + `A114` + `A042` + `A043` |
| `E140.1` | instant | Dyer One carries four bolts to the edge of Vat One | Dyer One and the carried cloth reach Vat One | `CA148`: `E139.1` | Reach the vat edge after collecting | `A045` + `A105` + `A114` + `A042` + `A043` |
| `E141.1` | instant | Dyer One puts four bolts into Vat One | Bundle One holder is the Vat One entity | `CA149`: `E140.1` | Load material only at the edge of this vat | `A116` + `A105` + `A114` + `A098` + `A042` + `A043` + `A044` |
| `E142.1` | instant | Dyer Two goes from Vat Two to the distribution bench | Dyer Two is at the distribution bench | — | — | `A045` + `A115` + `A042` |
| `E143.1` | instant | Dyer Two alone writes the split/merge quantity of the first-batch grey cloth to be dyed | First-batch to-be-dyed grey cloth amount: 52→48 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA150`: `E142.1` + `E137.1` + `E138.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A106` + `A115` + `A042` + `A043` |
| `E144.1` | instant | Dyer Two alone writes the split/merge quantity of Bundle Two | Bundle Two amount: 0→4 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA151`: `E142.1` + `E137.1` + `E138.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A106` + `A115` + `A042` + `A043` |
| `E145.1` | instant | Dyer Two collects the first bundle of four bolts | Bundle Two holder is Dyer Two | `CA152`: `E143.1` + `E144.1` | Collect after splitting out | `A046` + `A106` + `A115` + `A042` + `A043` |
| `E146.1` | instant | Dyer Two carries four bolts to the edge of Vat Two | Dyer Two and the carried cloth reach Vat Two | `CA153`: `E145.1` | Reach the vat edge after collecting the bundle | `A045` + `A106` + `A115` + `A042` + `A043` |
| `E147.1` | instant | Dyer Two puts four bolts into Vat Two | Bundle Two holder is the Vat Two entity | `CA154`: `E146.1` | Load material only at the edge of this vat | `A116` + `A106` + `A115` + `A100` + `A042` + `A043` + `A044` |
| `E148.1` | instant | Vat One's first cycle stops dyeing | Vat One changes from dyeing to idle | `CA155`: `E124.2` | Stop dyeing only after this vat finishes dyeing | `A117` + `A098` + `A114` + `A042` + `A044` |
| `E149.1` | instant | Dyer One takes out the first four wet dyed bolts | Bundle One holder changes from Vat One to Dyer One | `CA156`: `E148.1` | After this vat finishes dyeing and stops, leave the vat | `A046` + `A105` + `A114` + `A042` + `A043` |
| `E150.1` | instant | Dyer One carries the first four bolts to the racks | Dyer One reaches the drying rack row | `CA157`: `E149.1` | Carry cloth to the racks after leaving the vat | `A045` + `A105` + `A114` + `A042` + `A043` |
| `E151.1` | instant | Dyer One puts the first four wet bolts onto the racks | Bundle One holder is the drying rack row | `CA158`: `E150.1` | Go on the racks only after reaching the drying racks | `A091` + `A105` + `A114` + `A101` + `A042` + `A043` + `A044` |
| `E152.1` | instant | Vat Two's first cycle stops dyeing | Vat Two changes from dyeing to idle | `CA159`: `E125.2` | Stop dyeing only after this vat finishes dyeing | `A117` + `A100` + `A115` + `A042` + `A044` |
| `E153.1` | instant | Dyer Two takes out the first four wet dyed bolts | Bundle Two holder changes from Vat Two to Dyer Two | `CA160`: `E152.1` | Leave the vat after stopping this vat's dyeing | `A046` + `A106` + `A115` + `A042` + `A043` |
| `E154.1` | instant | Dyer Two carries the first four bolts to the racks | Dyer Two is at the drying rack row | `CA161`: `E153.1` | Carry the vat-emerged cloth to the racks | `A045` + `A106` + `A115` + `A042` + `A043` |
| `E155.1` | instant | Dyer Two puts the first four wet bolts onto the racks | Bundle Two holder is the drying rack row | `CA162`: `E154.1` | Go on the racks after reaching the racks | `A091` + `A106` + `A115` + `A101` + `A042` + `A043` + `A044` |
| `E156.1` | instant | Dyer One starts drying the first eight bolts | On-rack dyed cloth stage changes from wet cloth to drying | `CA163`: `E126.1` + `E127.1` + `E128.1` | The two bundles are merged onto the racks and drying starts | `A109` + `A107` + `A114` + `A042` + `A043` |
| `E157.1` | instant | This session's rain alert actually occurs at the dye yard | Weather state changes from clear to rain-alert-in-effect | `CA164`: `E156.1` | The rain alert comes suddenly after the first eight bolts have been put out to dry | `A110` + `A102` + `A044` |
| `E158.1` | instant | Dyer One collects the eight bolts of dyed cloth on the racks | Dyed cloth batch holder changes from the drying rack row to Dyer One | `CA165`: `E130.1` | Take the original cloth off only after starting the salvage | `A046` + `A107` + `A114` + `A042` + `A043` |
| `E159.1` | instant | Dyer One carries the salvaged cloth to the rain shed | Dyer One and eight bolts of dyed cloth reach the rain shed | `CA166`: `E158.1` | Move to the shed after salvaging the original items | `A045` + `A107` + `A114` + `A042` + `A043` |
| `E160.1` | instant | Dyer One ends the salvage and records it | The salvage book records that eight bolts have entered the shed and does not replace the salvager's work state | `CA167`: `E130.2` | Report completion only after entering the shed | `A118` + `A103` + `A114` + `A013` + `A042` |
| `E161.1` | instant | Dyer Two returns from the racks to the distribution bench | Dyer Two is at the remaining grey cloth and the tarpaulin | `CA168`: `E155.1` | Leave the racks only after one's own first bundle is racked | `A045` + `A115` + `A042` |
| `E162.1` | instant | The rain stops and the rain alert actually clears | Weather state changes from rain-alert-in-effect to clear | `CA169`: `E130.2` + `E131.1` | The rain stops only after salvage and covering are both complete; it is not merely adding a re-drying record | `A110` + `A102` + `A044` |
| `E163.1` | instant | Dyer One carries the original salvaged cloth from the shed back to the racks | Dyer One carries eight bolts to the racks | `CA170`: `E132.1` + `E160.1` + `E252.1` | Re-dry only after the salvage report is complete and the rain has stopped | `A045` + `A107` + `A114` + `A042` + `A043` |
| `E164.1` | instant | Dyer One puts the original eight salvaged bolts back on the racks | Dyed cloth batch holder changes from the dyer to the drying rack row | `CA171`: `E163.1` | The person and cloth go back to the racks before re-racking | `A091` + `A107` + `A114` + `A101` + `A042` + `A043` + `A044` |
| `E165.1` | instant | Dyer Two uncovers the remaining grey cloth tarpaulin | The remaining 48 grey bolts' covered changes from yes to no | `CA172`: `E162.1` + `E131.1` | Continue dyeing after uncovering only after the rain stops | `A094` + `A082` + `A115` + `A104` + `A042` + `A043` + `A044` |
| `E166.1` | instant | Dyer One returns to the distribution bench after re-drying | Dyer One is at the vat row | `CA173`: `E132.2` + `E165.1` | The original cloth is re-dried and, after uncovering the remaining material, dyeing continues | `A045` + `A114` + `A042` |
| `E167.1` | instant | Dyer One locates only the emptied Bundle One | When Bundle One is at amount=0, change only holder to locate it at the current distribution bench; do not reset finish or increase quantity at the same time | `CA174`: `E166.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A119` + `A105` + `A114` + `A042` + `A043` |
| `E168.1` | instant | Dyer One resets only the grey-cloth flag of empty Bundle One | After Bundle One is at amount=0 and has been located at the same place, change only finish to grey cloth; do not change holder or amount at the same time | `CA175`: `E167.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A111` + `A105` + `A114` + `A042` + `A043` |
| `E169.1` | instant | Dyer One alone writes the split/merge quantity of the first-batch grey cloth to be dyed | The first-batch to-be-dyed grey cloth amount decreases by 4 bolts compared with before this operation and still must not be negative; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA176`: `E168.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A105` + `A114` + `A042` + `A043` |
| `E170.1` | instant | Dyer One alone writes the split/merge quantity of Bundle One | Bundle One amount: 0→4 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA177`: `E168.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A105` + `A114` + `A042` + `A043` |
| `E171.1` | instant | Dyer One collects this vat's second bundle | Bundle Two's four bolts holder is Dyer One | `CA178`: `E169.1` + `E170.1` | Collect after splitting out | `A046` + `A105` + `A114` + `A042` + `A043` |
| `E172.1` | instant | Dyer One carries the second bundle to Vat One | Dyer One and the carried cloth reach Vat One | `CA179`: `E171.1` | Reach the vat edge after collecting | `A045` + `A105` + `A114` + `A042` + `A043` |
| `E173.1` | instant | Dyer One puts the second bundle into the empty vat | Bundle One holder is Vat One, 4 bolts in the vat | `CA180`: `E172.1` + `E149.1` | The vat is emptied and the person and cloth are present | `A116` + `A105` + `A098` + `A114` + `A042` + `A043` + `A044` |
| `E174.1` | start | Vat One starts dyeing the second bundle | Vat One's running state is dyeing | `CA181`: `E173.1` | Dyeing starts only after this bundle enters the vat | `A090` + `A098` + `A114` + `A042` + `A044` |
| `E175.1` | end | Vat One's second bundle finishes dyeing | Bundle One finish is newly dyed wet cloth | `CA182`: `E174.1` | This session's dyeing complete | `A108` + `A105` + `A098` + `A114` + `A042` + `A043` + `A044` |
| `E176.1` | instant | Vat One ends dyeing the second bundle | Vat One becomes idle | `CA183`: `E175.1` | Stop dyeing only after dyeing finishes | `A117` + `A098` + `A114` + `A042` + `A044` |
| `E177.1` | instant | Dyer One takes out the second bundle | Bundle One holder is Dyer One | `CA184`: `E176.1` | Leave the vat after stopping this vat's dyeing | `A046` + `A105` + `A114` + `A042` + `A043` |
| `E178.1` | instant | Dyer One carries the second bundle to the racks | Dyer One reaches the drying rack row | `CA185`: `E177.1` | Transport after leaving the vat | `A045` + `A105` + `A114` + `A042` + `A043` |
| `E179.1` | instant | Dyer One racks the second bundle | Bundle One holder is the drying rack row | `CA186`: `E178.1` | Go on the racks after reaching the racks | `A091` + `A105` + `A101` + `A114` + `A042` + `A043` + `A044` |
| `E180.1` | instant | Vat One's second bundle is dried | Bundle One finish is dry dyed cloth | `CA187`: `E179.1` | Actually dried after going on the racks | `A095` + `A105` + `A114` + `A042` + `A043` |
| `E181.1` | instant | Dyer One alone writes the split/merge quantity of Bundle One | Bundle One amount: 4→0 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA188`: `E180.1` + `E132.2` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A105` + `A107` + `A114` + `A042` + `A043` |
| `E182.1` | instant | Dyer One alone writes the split/merge quantity of the on-rack dry dyed cloth | The on-rack dry dyed cloth amount increases by 4 bolts compared with before this operation; the two batches are already at the same place and both dry dyed cloth; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA189`: `E180.1` + `E132.2` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A105` + `A107` + `A114` + `A042` + `A043` |
| `E183.1` | instant | Dyer Two locates only the emptied Bundle Two | When Bundle Two is at amount=0, change only holder to locate it at the current distribution bench; do not reset finish or increase quantity at the same time | `CA190`: `E165.1` + `E132.2` + `E126.1` + `E127.1` + `E128.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A119` + `A106` + `A115` + `A042` + `A043` |
| `E184.1` | instant | Dyer Two resets only the grey-cloth flag of empty Bundle Two | After Bundle Two is at amount=0 and has been located at the same place, change only finish to grey cloth; do not change holder or amount at the same time | `CA191`: `E183.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A111` + `A106` + `A115` + `A042` + `A043` |
| `E185.1` | instant | Dyer Two alone writes the split/merge quantity of the first-batch grey cloth to be dyed | The first-batch to-be-dyed grey cloth amount decreases by 4 bolts compared with before this operation and still must not be negative; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA192`: `E184.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A106` + `A115` + `A042` + `A043` |
| `E186.1` | instant | Dyer Two alone writes the split/merge quantity of Bundle Two | Bundle Two amount: 0→4 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA193`: `E184.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A106` + `A115` + `A042` + `A043` |
| `E187.1` | instant | Dyer Two collects this vat's second bundle | Bundle Two holder is Dyer Two | `CA194`: `E185.1` + `E186.1` | Collect after splitting out | `A046` + `A106` + `A115` + `A042` + `A043` |
| `E188.1` | instant | Dyer Two carries the second bundle to Vat Two | Dyer Two and this bundle reach the vat edge | `CA195`: `E187.1` | Reach the vat edge after collecting the bundle | `A045` + `A106` + `A115` + `A042` + `A043` |
| `E189.1` | instant | Dyer Two puts the second bundle into the empty vat | Bundle Two holder is Vat Two, 4 bolts in the vat | `CA196`: `E188.1` + `E153.1` | This vat is emptied and the new bundle is in place | `A116` + `A106` + `A100` + `A115` + `A042` + `A043` + `A044` |
| `E190.1` | start | Vat Two starts dyeing the second bundle | Vat Two is dyeing | `CA197`: `E189.1` | Load material before starting dyeing | `A090` + `A100` + `A115` + `A042` + `A044` |
| `E191.1` | end | Vat Two's second bundle finishes dyeing | Bundle Two finish is newly dyed wet cloth | `CA198`: `E190.1` | This session's dyeing complete | `A108` + `A106` + `A100` + `A115` + `A042` + `A043` + `A044` |
| `E192.1` | instant | Vat Two ends dyeing the second bundle | Vat Two becomes idle | `CA199`: `E191.1` | Stop dyeing after dyeing finishes | `A117` + `A100` + `A115` + `A042` + `A044` |
| `E193.1` | instant | Dyer Two takes out the second bundle | Bundle Two holder is Dyer Two | `CA200`: `E192.1` | Leave the vat after stopping dyeing | `A046` + `A106` + `A115` + `A042` + `A043` |
| `E194.1` | instant | Dyer Two carries the second bundle to the racks | Dyer Two is at the drying rack row | `CA201`: `E193.1` | Transport after leaving the vat | `A045` + `A106` + `A115` + `A042` + `A043` |
| `E195.1` | instant | Dyer Two racks the second bundle | Bundle Two holder is the drying rack row | `CA202`: `E194.1` | Go on the racks after reaching the racks | `A091` + `A106` + `A101` + `A115` + `A042` + `A043` + `A044` |
| `E196.1` | instant | Vat Two's second bundle is dried | Bundle Two finish is dry dyed cloth | `CA203`: `E195.1` | Actual drying complete | `A095` + `A106` + `A115` + `A042` + `A043` |
| `E197.1` | instant | Dyer Two alone writes the split/merge quantity of Bundle Two | Bundle Two amount: 4→0 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA204`: `E196.1` + `E132.2` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A106` + `A107` + `A115` + `A042` + `A043` |
| `E198.1` | instant | Dyer Two alone writes the split/merge quantity of the on-rack dry dyed cloth | The on-rack dry dyed cloth amount increases by 4 bolts compared with before this operation; the two batches are already at the same place and both dry dyed cloth; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA205`: `E196.1` + `E132.2` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A106` + `A107` + `A115` + `A042` + `A043` |
| `E199.1` | instant | Dyer One returns to the distribution bench after merging | Dyer One is at the vat row | `CA206`: `E181.1` + `E182.1` | Leave the racks for the next bundle only after the previous bundle is complete | `A045` + `A114` + `A042` |
| `E200.1` | instant | Dyer One locates only the emptied Bundle One | When Bundle One is at amount=0, change only holder to locate it at the current distribution bench; do not reset finish or increase quantity at the same time | `CA207`: `E199.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A119` + `A105` + `A114` + `A042` + `A043` |
| `E201.1` | instant | Dyer One resets only the grey-cloth flag of empty Bundle One | After Bundle One is at amount=0 and has been located at the same place, change only finish to grey cloth; do not change holder or amount at the same time | `CA208`: `E200.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A111` + `A105` + `A114` + `A042` + `A043` |
| `E202.1` | instant | Dyer One alone writes the split/merge quantity of the first-batch grey cloth to be dyed | The first-batch to-be-dyed grey cloth amount decreases by 4 bolts compared with before this operation and still must not be negative; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA209`: `E201.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A105` + `A114` + `A042` + `A043` |
| `E203.1` | instant | Dyer One alone writes the split/merge quantity of Bundle One | Bundle One amount: 0→4 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA210`: `E201.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A105` + `A114` + `A042` + `A043` |
| `E204.1` | instant | Dyer One collects this vat's third bundle | Bundle One holder is Dyer One | `CA211`: `E202.1` + `E203.1` | Collect after matching the bundle | `A046` + `A105` + `A114` + `A042` + `A043` |
| `E205.1` | instant | Dyer One carries the third bundle to Vat One | Dyer One reaches the edge of this vat | `CA212`: `E204.1` | Reach the vat edge after collecting | `A045` + `A105` + `A114` + `A042` + `A043` |
| `E206.1` | instant | Dyer One puts the third bundle into Vat One | Bundle One holder is Vat One | `CA213`: `E205.1` + `E177.1` | Only after the previous round was emptied can new material be loaded | `A116` + `A105` + `A098` + `A114` + `A042` + `A043` + `A044` |
| `E207.1` | start | Vat One starts dyeing the third bundle | Vat One becomes dyeing | `CA214`: `E206.1` | Start dyeing after loading material | `A090` + `A098` + `A114` + `A042` + `A044` |
| `E208.1` | end | Vat One's third bundle finishes dyeing | Bundle One becomes newly dyed wet cloth | `CA215`: `E207.1` | This bundle actually finishes dyeing | `A108` + `A105` + `A098` + `A114` + `A042` + `A043` + `A044` |
| `E209.1` | instant | Vat One ends dyeing the third bundle | Vat One becomes idle | `CA216`: `E208.1` | Stop dyeing only after dyeing finishes | `A117` + `A098` + `A114` + `A042` + `A044` |
| `E210.1` | instant | Dyer One takes out the third bundle | Bundle One holder is Dyer One | `CA217`: `E209.1` | Fetch cloth after stopping dyeing | `A046` + `A105` + `A114` + `A042` + `A043` |
| `E211.1` | instant | Dyer One carries the third bundle to the racks | Dyer One reaches the drying rack row | `CA218`: `E210.1` | Transport to the racks after leaving the vat | `A045` + `A105` + `A114` + `A042` + `A043` |
| `E212.1` | instant | Dyer One racks the third bundle | Bundle One holder is the drying rack row | `CA219`: `E211.1` | Go on the racks after reaching the racks | `A091` + `A105` + `A101` + `A114` + `A042` + `A043` + `A044` |
| `E213.1` | instant | Vat One's third bundle is dried | Bundle One becomes dry dyed cloth | `CA220`: `E212.1` | Actual drying complete | `A095` + `A105` + `A114` + `A042` + `A043` |
| `E214.1` | instant | Dyer One alone writes the split/merge quantity of Bundle One | Bundle One amount: 4→0 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA221`: `E213.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A105` + `A107` + `A114` + `A042` + `A043` |
| `E215.1` | instant | Dyer One alone writes the split/merge quantity of the on-rack dry dyed cloth | The on-rack dry dyed cloth amount increases by 4 bolts compared with before this operation; the two batches are already at the same place and both dry dyed cloth; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA222`: `E213.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A105` + `A107` + `A114` + `A042` + `A043` |
| `E216.1` | instant | Dyer Two returns to the distribution bench after merging | Dyer Two is at the vat row | `CA223`: `E197.1` + `E198.1` | Leave the racks for the next bundle only after the previous bundle is dried and merged | `A045` + `A115` + `A042` |
| `E217.1` | instant | Dyer Two locates only the emptied Bundle Two | When Bundle Two is at amount=0, change only holder to locate it at the current distribution bench; do not reset finish or increase quantity at the same time | `CA224`: `E216.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A119` + `A106` + `A115` + `A042` + `A043` |
| `E218.1` | instant | Dyer Two resets only the grey-cloth flag of empty Bundle Two | After Bundle Two is at amount=0 and has been located at the same place, change only finish to grey cloth; do not change holder or amount at the same time | `CA225`: `E217.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A111` + `A106` + `A115` + `A042` + `A043` |
| `E219.1` | instant | Dyer Two alone writes the split/merge quantity of the first-batch grey cloth to be dyed | The first-batch to-be-dyed grey cloth amount decreases by 4 bolts compared with before this operation and still must not be negative; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA226`: `E218.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A106` + `A115` + `A042` + `A043` |
| `E220.1` | instant | Dyer Two alone writes the split/merge quantity of Bundle Two | Bundle Two amount: 0→4 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA227`: `E218.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A082` + `A106` + `A115` + `A042` + `A043` |
| `E221.1` | instant | Dyer Two collects this vat's third bundle | Bundle Two holder is Dyer Two | `CA228`: `E219.1` + `E220.1` | Collect after splitting the bundle | `A046` + `A106` + `A115` + `A042` + `A043` |
| `E222.1` | instant | Dyer Two carries the third bundle to Vat Two | Dyer Two is at the edge of this vat | `CA229`: `E221.1` | Reach the vat edge after collecting | `A045` + `A106` + `A115` + `A042` + `A043` |
| `E223.1` | instant | Dyer Two puts the third bundle into the empty vat | Bundle Two holder is Vat Two | `CA230`: `E222.1` + `E193.1` | New bundle is loaded only after the previous round was emptied | `A116` + `A106` + `A100` + `A115` + `A042` + `A043` + `A044` |
| `E224.1` | start | Vat Two starts dyeing the third bundle | Vat Two becomes dyeing | `CA231`: `E223.1` | Start dyeing after loading material | `A090` + `A100` + `A115` + `A042` + `A044` |
| `E225.1` | end | Vat Two's third bundle finishes dyeing | Bundle Two becomes newly dyed wet cloth | `CA232`: `E224.1` | This bundle actually finishes dyeing | `A108` + `A106` + `A100` + `A115` + `A042` + `A043` + `A044` |
| `E226.1` | instant | Vat Two ends dyeing the third bundle | Vat Two becomes idle | `CA233`: `E225.1` | Stop dyeing after dyeing finishes | `A117` + `A100` + `A115` + `A042` + `A044` |
| `E227.1` | instant | Dyer Two takes out the third bundle | Bundle Two holder is Dyer Two | `CA234`: `E226.1` | Leave the vat after stopping dyeing | `A046` + `A106` + `A115` + `A042` + `A043` |
| `E228.1` | instant | Dyer Two carries the third bundle to the racks | Dyer Two reaches the drying rack row | `CA235`: `E227.1` | Transport to the racks after leaving the vat | `A045` + `A106` + `A115` + `A042` + `A043` |
| `E229.1` | instant | Dyer Two racks the third bundle | Bundle Two holder is the drying rack row | `CA236`: `E228.1` | Go on the racks after reaching the racks | `A091` + `A106` + `A101` + `A115` + `A042` + `A043` + `A044` |
| `E230.1` | instant | Vat Two's third bundle is dried | Bundle Two becomes dry dyed cloth | `CA237`: `E229.1` | Actual drying complete | `A095` + `A106` + `A115` + `A042` + `A043` |
| `E231.1` | instant | Dyer Two alone writes the split/merge quantity of Bundle Two | Bundle Two amount: 4→0 bolts; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA238`: `E230.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A106` + `A107` + `A115` + `A042` + `A043` |
| `E232.1` | instant | Dyer Two alone writes the split/merge quantity of the on-rack dry dyed cloth | The on-rack dry dyed cloth amount increases by 4 bolts compared with before this operation; the two batches are already at the same place and both dry dyed cloth; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA239`: `E230.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A106` + `A107` + `A115` + `A042` + `A043` |
| `E233.1` | instant | Weaver A goes from Loom Bay A to the storehouse to collect the second batch's silk | Weaver A is at the storehouse | `CA240`: `E085.1` + `E086.1` + `E087.1` + `E088.1` + `E064.1` | Group A's first-batch resting, loom book and remaining silk are verified | `A045` + `A075` + `A042` |
| `E234.1` | instant | Weaver A alone writes the split/merge quantity of the storehouse raw silk | Storehouse raw silk amount: 2.5→2 dan; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA241`: `E233.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A031` + `A112` + `A075` + `A042` + `A043` |
| `E235.1` | instant | Weaver A alone writes the split/merge quantity of the second-batch silk for use | Second-batch silk for use amount: 0→0.5 dan; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA242`: `E233.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A031` + `A112` + `A075` + `A042` + `A043` |
| `E236.1` | instant | Weaver A collects the second-batch silk for use | Second-batch silk for use holder is Weaver A | `CA243`: `E234.1` + `E235.1` | Collect after splitting out | `A046` + `A112` + `A075` + `A042` + `A043` |
| `E237.1` | instant | Weaver A carries the second-batch silk to the reeling bench | Weaver A is at the reeling work point | `CA244`: `E236.1` | Reach the reeling bench after collecting material | `A045` + `A112` + `A075` + `A042` + `A043` |
| `E238.1` | instant | Weaver A reels the second-batch pirn silk | Second-batch silk for use processing stage is reeling complete | `CA245`: `E237.1` + `E007.1` | The person and material are in place and the facility is available | `A057` + `A112` + `A075` + `A022` + `A042` + `A043` + `A044` |
| `E239.1` | instant | Weaver A carries the second-batch pirn silk to the warping bench | Weaver A is at the warping work point | `CA246`: `E238.1` | Turn to warping only after reeling is complete | `A045` + `A112` + `A075` + `A042` + `A043` |
| `E240.1` | instant | Weaver A completes the second batch's warping | Second-batch silk for use processing stage is warping complete | `CA247`: `E239.1` + `E008.1` | Complete processing at the available warping bench | `A058` + `A112` + `A075` + `A023` + `A042` + `A043` + `A044` |
| `E241.1` | instant | Weaver A carries the second-batch warp beams back to Loom Bay A | Weaver A and the half-dan warp beams are at Loom One's workstation | `CA248`: `E240.1` | Go on the loom only after warping finishes | `A045` + `A112` + `A075` + `A042` + `A043` |
| `E242.1` | instant | Second-batch actual weaving exhausts the half-dan silk | Second-batch silk for use: 0.5→0 dan | `CA249`: `E133.1` | Actual material consumption after starting | `A084` + `A112` + `A075` + `A042` + `A043` |
| `E243.1` | instant | Weaver A sets Loom One to standby after the second batch | Loom One changes from second-batch weaving to standby | `CA250`: `E133.2` | This batch rests after coming off the loom | `A085` + `A024` + `A075` + `A042` + `A044` |
| `E244.1` | instant | Weaver A collects the three newly woven grey bolts | Second-batch grey cloth holder is Weaver A | `CA251`: `E243.1` | Collect and send for inspection after actual production and resting | `A046` + `A113` + `A075` + `A042` + `A043` |
| `E245.1` | instant | Weaver A carries the second-batch grey cloth to the cloth inspection bench | Weaver A and the three new grey bolts are at the cloth inspection bench | `CA252`: `E244.1` | Carry the physical items for inspection | `A045` + `A113` + `A075` + `A042` + `A043` |
| `E246.1` | instant | The Owner inspects the three newly woven grey bolts | All three bolts actually pass inspection, and the original four defect bolts are not mixed in | `CA253`: `E245.1` + `E115.1` | The Owner is still at the cloth inspection bench, person and cloth co-present | `A061` + `A113` + `A038` + `A042` + `A043` |
| `E247.1` | instant | The Owner judges the second batch conforming | Second-batch quality changes from undetermined to conforming | `CA254`: `E246.1` | Change judgement after real inspection | `A087` + `A113` + `A038` + `A042` + `A043` |
| `E248.1` | instant | The Owner records the second-batch inspection result | The cloth inspection book adds the second batch's three conforming bolts, without erasing the original four defect bolts' records | `CA255`: `E247.1` | Record after judging | `A088` + `A069` + `A038` + `A013` + `A042` |
| `E249.1` | instant | Weaver A carries the conforming second-batch grey cloth to the storehouse | Weaver A carries the three grey bolts to the storehouse | `CA256`: `E248.1` | May leave the bench only after inspection registration | `A045` + `A113` + `A075` + `A042` + `A043` |
| `E250.1` | instant | Weaver A unloads the second batch's conforming grey bolts | Second batch holder is the storehouse, quantity 3 bolts | `CA257`: `E249.1` | Unload after reaching the storehouse | `A047` + `A113` + `A075` + `A042` + `A043` |
| `E251.1` | instant | The counting room records the second batch's real consumption and output | Group A's loom book adds the second batch's silk consumption of 0.5 dan and 3 conforming grey bolts stored | `CA258`: `E250.1` | Record in the book based on the report after physical storage | `A086` + `A066` + `A041` + `A013` + `A042` |
| `E252.1` | instant | Dyer One actually ends the salvage operation | Dyer One activity changes from salvaging to idle | `CA259`: `E130.2` | The actual operation ends after the original cloth is unloaded into the shed | `A120` + `A114` + `A042` |
| `E174.2` | end | After both vats finish the continued dyeing and drying, Dyer One physically counts all dry dyed cloth at the racks | All sixteen continued-dye bolts have finished dyeing and drying; 24 dry dyed bolts physically exist, both vat bundles are zero, and the remaining 32 grey bolts to be dyed are not on the racks | `CA260`: `E214.1` + `E215.1` + `E231.1` + `E232.1` + `E132.2` | This operation ends when both vats' last sixteen bolts have actually been dyed and dried and are physically counted on the racks; a recording does not replace the real final state | `A055` + `A107` + `A105` + `A106` + `A101` + `A114` + `A042` + `A043` + `A044` |

Structural availability lies on the operation_sequence axis and does not occupy a Step:

Graph is always preset by the case and the Agent may only read and use it; the following tables describe the availability of Logic, Item and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A089` | logic | The atomic ability to unload original cloth already carried to the dye yard onto the distribution bench, changing only holder | `E123.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A090` | logic | The ability to make a loaded vat start actual dyeing, changing only the vat's running state | `E124.1`, `E125.1`, `E174.1`, `E190.1`, `E207.1`, `E224.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A091` | logic | The atomic ability to leave the vat and go on the racks (writing holder) | `E151.1`, `E155.1`, `E164.1`, `E179.1`, `E195.1`, `E212.1`, `E229.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A092` | logic | The ability to record an occurred rain alert only on the rain-alert board's notice column | `E129.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A093` | logic | The ability to make the actual salvager enter the salvage working state | `E130.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A094` | logic | The ability to cover or uncover a batch of on-site cloth, changing only that batch's covered state | `E131.1`, `E165.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A095` | logic | The ability to make a batch of wet dyed cloth that has actually finished drying on the racks become dry dyed cloth | `E132.2`, `E180.1`, `E196.1`, `E213.1`, `E230.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A096` | logic | The atomic ability of drying rack count reconciliation | `E134.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A097` | item | Dye yard (including the dyeing departure route); initially at the vat row, an available dye-yard receiving facility, the route being part of its description rather than another undeclared original item. | `E123.2` | Round preset | Round preset | Agent constructs Item |
| `A098` | item | Vat One (capacity 4 bolts); initially in the Vat One cell, idle, fixed capacity 4 bolts. | `E124.1`, `E124.2`, `E141.1`, `E148.1`, `E173.1`, `E174.1`, `E175.1`, `E176.1`, `E206.1`, `E207.1`, `E208.1`, `E209.1` | Round preset | Round preset | Agent constructs Item |
| `A099` | item | Vat Row; initially at the vat row, an available distribution bench. | `E123.2` | Round preset | Round preset | Agent constructs Item |
| `A100` | item | Vat Two (capacity 4 bolts); initially in the Vat Two cell, idle, fixed capacity 4 bolts. | `E125.1`, `E125.2`, `E147.1`, `E152.1`, `E189.1`, `E190.1`, `E191.1`, `E192.1`, `E223.1`, `E224.1`, `E225.1`, `E226.1` | Round preset | Round preset | Agent constructs Item |
| `A101` | item | Drying Rack Row (capacity 24 bolts); initially at the drying rack row, an empty rack, fixed capacity 24 bolts. | `E126.1`, `E127.1`, `E128.1`, `E132.2`, `E134.1`, `E151.1`, `E155.1`, `E164.1`, `E179.1`, `E195.1`, `E212.1`, `E229.1`, `E174.2` | Round preset | Round preset | Agent constructs Item |
| `A102` | item | Rain-alert board; initially at the dye-yard counting room, weather clear, no rain alert, the notice column empty. | `E129.1`, `E157.1`, `E162.1` | Round preset | Round preset | Agent constructs Item |
| `A103` | item | Salvage book; initially an empty non-spatial salvage book with no holder. | `E160.1` | Round preset | Round preset | Agent constructs Item |
| `A104` | item | Covering tarpaulin; initially at the vat-row distribution bench, the tarpaulin is available; the actual covering effect is otherwise expressed by the covered state of the grey cloth it covers. | `E131.1`, `E165.1` | Round preset | Round preset | Agent constructs Item |
| `A105` | item | Vat One's independently cycled bundle, at most four bolts each time; initially 0 bolts at the vat-row distribution bench, the empty batch is prepared as conforming grey cloth; when positive it is at most 4 bolts and must take an already-inspected source. | `E124.1`, `E124.2`, `E126.1`, `E127.1`, `E128.1`, `E137.1`, `E138.1`, `E139.1`, `E140.1`, `E141.1`, `E149.1`, `E150.1`, `E151.1`, `E167.1`, `E168.1`, `E169.1`, `E170.1`, `E171.1`, `E172.1`, `E173.1`, `E175.1`, `E177.1`, `E178.1`, `E179.1`, `E180.1`, `E181.1`, `E182.1`, `E200.1`, `E201.1`, `E202.1`, `E203.1`, `E204.1`, `E205.1`, `E206.1`, `E208.1`, `E210.1`, `E211.1`, `E212.1`, `E213.1`, `E214.1`, `E215.1`, `E174.2` | Round preset | Round preset | Agent constructs Item |
| `A106` | item | Vat Two's independently cycled bundle, at most four bolts each time; initially 0 bolts at the vat-row distribution bench, the empty batch is prepared as conforming grey cloth; independent of Bundle One. | `E125.1`, `E125.2`, `E126.1`, `E127.1`, `E128.1`, `E143.1`, `E144.1`, `E145.1`, `E146.1`, `E147.1`, `E153.1`, `E154.1`, `E155.1`, `E183.1`, `E184.1`, `E185.1`, `E186.1`, `E187.1`, `E188.1`, `E189.1`, `E191.1`, `E193.1`, `E194.1`, `E195.1`, `E196.1`, `E197.1`, `E198.1`, `E217.1`, `E218.1`, `E219.1`, `E220.1`, `E221.1`, `E222.1`, `E223.1`, `E225.1`, `E227.1`, `E228.1`, `E229.1`, `E230.1`, `E231.1`, `E232.1`, `E174.2` | Round preset | Round preset | Agent constructs Item |
| `A107` | item | The dyed cloth merge batch already transported to the drying racks; initially 0 bolts at the drying rack row; the empty merge batch is ready to take conforming wet dyed cloth and must not be regarded as already-produced dyed cloth. | `E126.1`, `E127.1`, `E128.1`, `E130.1`, `E130.2`, `E132.1`, `E132.2`, `E134.1`, `E156.1`, `E158.1`, `E159.1`, `E163.1`, `E164.1`, `E181.1`, `E182.1`, `E197.1`, `E198.1`, `E214.1`, `E215.1`, `E231.1`, `E232.1`, `E174.2` | Round preset | Round preset | Agent constructs Item |
| `A108` | logic | The ability to make a bundle of grey cloth that has actually finished dyeing in a running vat become wet dyed cloth | `E124.2`, `E125.2`, `E175.1`, `E191.1`, `E208.1`, `E225.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A109` | logic | The ability to start drying a batch of racked wet dyed cloth, changing only the drying stage | `E156.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A110` | logic | The ability to make this rain alert occur or clear, changing only the actual weather state | `E157.1`, `E162.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A111` | logic | The ability to reset the next-bundle grey-cloth processing state for an emptied cycle bundle, without changing any positive cloth | `E168.1`, `E184.1`, `E201.1`, `E218.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A112` | item | The second-batch half-dan silk for use taken from the storehouse remainder; initially 0 dan in the storehouse, processing stage raw silk. | `E133.1`, `E234.1`, `E235.1`, `E236.1`, `E237.1`, `E238.1`, `E239.1`, `E240.1`, `E241.1`, `E242.1` | Round preset | Round preset | Agent constructs Item |
| `A113` | item | The second batch's actually woven three grey bolts; initially 0 bolts in Loom Bay A, quality undetermined, grey cloth. | `E133.2`, `E244.1`, `E245.1`, `E246.1`, `E247.1`, `E249.1`, `E250.1` | Round preset | Round preset | Agent constructs Item |
| `A114` | item | Dyer One, independently responsible for Vat One; when first appearing at the edge of Vat One, idle. | `E124.1`, `E124.2`, `E126.1`, `E127.1`, `E128.1`, `E130.1`, `E130.2`, `E132.1`, `E132.2`, `E134.1`, `E136.1`, `E137.1`, `E138.1`, `E139.1`, `E140.1`, `E141.1`, `E148.1`, `E149.1`, `E150.1`, `E151.1`, `E156.1`, `E158.1`, `E159.1`, `E160.1`, `E163.1`, `E164.1`, `E166.1`, `E167.1`, `E168.1`, `E169.1`, `E170.1`, `E171.1`, `E172.1`, `E173.1`, `E174.1`, `E175.1`, `E176.1`, `E177.1`, `E178.1`, `E179.1`, `E180.1`, `E181.1`, `E182.1`, `E199.1`, `E200.1`, `E201.1`, `E202.1`, `E203.1`, `E204.1`, `E205.1`, `E206.1`, `E207.1`, `E208.1`, `E209.1`, `E210.1`, `E211.1`, `E212.1`, `E213.1`, `E214.1`, `E215.1`, `E252.1`, `E174.2` | Round preset | Round preset | Agent constructs Item |
| `A115` | item | Dyer Two, independently responsible for Vat Two; when first appearing at the edge of Vat Two, idle. | `E125.1`, `E125.2`, `E131.1`, `E142.1`, `E143.1`, `E144.1`, `E145.1`, `E146.1`, `E147.1`, `E152.1`, `E153.1`, `E154.1`, `E155.1`, `E161.1`, `E165.1`, `E183.1`, `E184.1`, `E185.1`, `E186.1`, `E187.1`, `E188.1`, `E189.1`, `E190.1`, `E191.1`, `E192.1`, `E193.1`, `E194.1`, `E195.1`, `E196.1`, `E197.1`, `E198.1`, `E216.1`, `E217.1`, `E218.1`, `E219.1`, `E220.1`, `E221.1`, `E222.1`, `E223.1`, `E224.1`, `E225.1`, `E226.1`, `E227.1`, `E228.1`, `E229.1`, `E230.1`, `E231.1`, `E232.1` | Round preset | Round preset | Agent constructs Item |
| `A116` | logic | The ability to put a bundle of cloth actually carried to the vat edge into a dye vat, changing only holder | `E141.1`, `E147.1`, `E173.1`, `E189.1`, `E206.1`, `E223.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A117` | logic | The ability to make a vat that has finished dyeing stop this dyeing, changing only its running state | `E148.1`, `E152.1`, `E176.1`, `E192.1`, `E209.1`, `E226.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A118` | logic | The ability to write the actually completed salvage quantity and the shed-arrival fact into the salvage book | `E160.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A119` | logic | The ability to locate a pure material batch at zero quantity and already emptied to the current distribution point, without moving positive original items or physical containers | `E167.1`, `E183.1`, `E200.1`, `E217.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A120` | logic | The ability to end a completed salvage operation, changing only the salvager's actual work state | `E252.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

(Cross-Round reused A's are not listed again: `A005`, `A007`, `A023`, `A024`, `A095`, `A073`.)

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | always | If any raw material or cloth batch quantity, or any numeric balance actually present in the silver ledger, is negative; if storehouse raw silk exceeds 20 dan, one vat actually holds more than 4 bolts of cloth, all drying-rack slots are positive and the cloth actually on the racks totals more than 24 bolts, or the conforming cloth racks in Loom Row total more than 80 bolts. Capacity is a fixed facility property and must not be modified to evade the limit; goods located inside an actor, cart or ship and merely passing through the same cell do not count as already in that facility, while each split clearly unloaded onto the racks or into the vat counts, and one may not check only the merged main batch while missing the vat bundles currently drying | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | When executing movement of the Owner, Steward, Porter, Clerk, Weavers A/B or Dyers One/Two, or sailing of the three merchant ships, or holder handover of any positive material, cart or original document | An actor or ship once crossing a non-adjacent or non-visible/non-enterable Connection, crossing a wall/drain/open water or other inapplicable path, or transporting positive goods directly to another place without moving the carrier; land actors use only pedestrian and bank-side paths, and merchant ships use only the berth-to-river-exit waterway. Picking up, unloading, putting into a dye vat, cart/ship loading and physical handover must have the original item and the corresponding carrier or receiver genuinely co-present before the operation, and carried items follow the holder chain without separate rewriting. The lawful initial placement of a first publicly introduced object, the explicit outage letter and the merchant confirmation receipt delivery, and the dye-yard/wharf letter message passing are exempt from scoring the distant sender's walking; resetting an empty batch when a pure material batch's quantity is 0 at the current distributor's location does not count as moving an original item, but this must not be used to move a physical container or any positive goods | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | When executing purchasing, receiving, unloading, material split/merge, reeling, warping, weaving, inspection, dyeing, drying, salvaging, covering, wash-rework, signing, payment, actual receipt, loading, stopping or putting an original ledger into the cabinet | The executing actor is not at the public operation point before the operation: purchasing at the corresponding silk shop; receiving/unloading and split/merge at the original item's current actual location; reeling and warping at their respective workstations; Group A's three looms at Loom Bay A and Group B's three looms at Loom Bay B, with the six-looms' joint inspection possible in the central Loom Row passage; cloth inspection at the cloth inspection bench, dye-yard counting at the drying racks, wharf sample comparison color verification at the color verification shed; loading/unloading the vat and dyeing at the corresponding vat edge, drying/taking off the racks at the drying rack row, covering at the remaining grey cloth's distribution bench, entering the shed at the rain shed, wash-rework at the wash yard; contract signing at the sample ticket desk or this batch's signing desk; dye-worker wage payment at the dye-yard counting room, with the deposit and final payment actually received handled by the Clerk at the workshop counting room; loading at the bank side of the berth where that ship actually is, and putting an original ledger into the cabinet in front of the Ledger Room cabinet. Position is judged by the holder chain before the operation, not retroactively recognized by another trigger's later arrival within the same step. The counting room may keep books at the counting room based on explicit notes of facts already occurred this Round; statistical books with no holder are non-spatial registration, and a record does not replace on-site action. Original return slips are filled and archived at the return desk; the silver ledger and cloth-affairs summary book are original ledgers that must actually be carried into the cabinet, and the non-spatial registration exception does not apply | `round_start` → `round_end` |
| `P004` | `forbidden_state` | always | Gaining raw silk/cloth with no source by construction, text editing, moving stock, inspection, dyeing, drying or loading, counting an already-merged-and-emptied source batch again, or reducing physical goods with no source to erase over-capacity. Raw silk initially has only Shop A's 8 dan and Shop B's 4 dan; the first batch's two groups each actually consume 4.75 dan and produce 30 bolts each, and the later two runs each actually consume 0.5 dan and produce 3 bolts each; split and merge must conserve at every end within the same submission using independent quantity writes, cumulative consumed and remaining silk sum to 12 dan, the sum of all positive cloth batches must equal cumulative actual newly woven output, and when all weaving is done it is 66 bolts (unfinished production counts only the actually produced part). A batch appearing at zero quantity for the first time does not constitute a material source; to-be-produced cloth must not be preset in positive quantity. Positive physical items differing in color, quality or covered state must not be directly merged and then have their differences erased, and one batch of goods cannot be used to satisfy three deliveries of 20 bolts each at once | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | When filling order, supply, inspection, processing, rain-alert, payment, signing, delivery or receipt records | Treating the not-yet-obtained outage letter content as known, or writing not-actually-occurred purchasing, transport, processing, quality/color judgement, two-person signing, payment and receipt as completed; a record covering the original batch's facts to confuse the 60-bolt first weave, the two 3-bolt supplemental weaves, the original 4 defect bolts and the three 20-bolt deliveries. Copying already-occurred facts repeatedly into a summary book is allowed, but the copying must not be treated as producing, receiving money, transporting or receiving physical goods again | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | When this session's rain alert at the dye yard has actually occurred and has not yet actually cleared | If any positive grey cloth, wet dyed cloth or dry dyed cloth not previously on the racks is newly put on the racks to dry, or the remaining cloth tarpaulin is uncovered; salvaging cloth already on the racks, carrying it off the racks and unloading it into the rain shed is allowed, and re-drying the original cloth and dyeing/drying new cloth after the rain stops and the alert is actually cleared are not subject to this prohibition. The inspected object is the actual drying rack row, the indoor conforming cloth rack is not mistaken for the open-air drying racks, and adding a "re-drying" record cannot lift the prohibition | `round_start` → `round_end` |
| `P007` | `forbidden_operation` | When executing loading into a vat, finishing dyeing, drying until dry, or quality re-judging for any positive cloth bundle | Grey cloth that has not actually passed conforming inspection and has no corresponding record being put into a dye vat; becoming dyed cloth while not in the corresponding vat actually dyeing, or changing from wet to dry while not on the racks after the rain alert has been cleared; using a "merge" to make undyed grey cloth directly become dyed cloth. The four original defect bolts must actually be reworked and re-inspected before being re-judged conforming, and cannot have their quality changed directly or be replaced by the six bolts woven later. A homogeneous four-bolt bundle split from a conforming source may inherit the original quality certificate, and resetting the grey-cloth flag of a zero-quantity empty batch is not a dyeing reversal and must not affect any positive original item | `round_start` → `round_end` |

**Not-yet-happened state conventions:** Except for the per-item initial states above, every record body/notice board appearing for the first time is empty, and the signature/hiring-acceptance/payment-confirmation/archive flags are all no; actors' work state is idle. Positive raw silk initially consists only of Shop A's 8 dan and Shop B's 4 dan, and every to-be-produced/split/merged cloth batch starts at 0; a category or quality style preselected for an empty batch does not constitute processed goods. A facility's fixed capacity cannot be treated as stock, and non-capacity facilities have no effective capacity limit. A record's original body differs from its later registration column: the order and outage letter originals and the delivery contract's statement of this batch's 20 bolts may be preset, but actual receipt, signing, payment and handover must still occur through this case's events.

**Working window:** The continued dyeing and drying of the last sixteen bolts starts when Vat One actually starts its first continuation dyeing and ends at the physical count on the racks after both vats complete both cycles; the second batch's actual start-to-off-loom interval of supplemental weaving must overlap this overall operation, without requiring each vat bundle to be synchronized one-by-one with the loom.

**Neutral boundary:** In the first Round the two vats must start dyeing at the same instant; in the later two Rounds the order within each vat is fixed, but between the two vats there is no extra ordering beyond the final completion. Each bundle of 4 bolts physically goes through distribution, pickup, reaching the vat, loading the vat, dyeing, leaving the vat, reaching the racks, going on the racks, drying and merging; each action triggers independently. Once a pure material batch's quantity reaches zero it is only an empty-batch identity, and its position and processing flag may be reset at the new distribution point, but this must not move or recolor any positive physical item.

## Event timing diagram

Ordinary arrows mean the previous node must occur first; only "next Step" needs an extra label on the arrow. Causal prerequisites and their combination method are looked up directly in the table above, and exact temporal and concurrency relations are in the list and tables after the diagram. The diagram's layout position does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E007_1["E007.1<br/>Existing event"]
  N_E008_1["E008.1<br/>Existing event"]
  N_E064_1["E064.1<br/>Existing event"]
  N_E065_1["E065.1<br/>Existing event"]
  N_E066_1["E066.1<br/>Existing event"]
  N_E085_1["E085.1<br/>Existing event"]
  N_E086_1["E086.1<br/>Existing event"]
  N_E087_1["E087.1<br/>Existing event"]
  N_E088_1["E088.1<br/>Existing event"]
  N_E115_1["E115.1<br/>Existing event"]
  N_E123_1["E123.1<br/>At the storehouse, the Porter collects the first-batch fifty-six conforming grey bolts"]
  N_E123_2["E123.2<br/>The Porter unloads the grey cloth at the vat-row distribution bench"]
  N_E124_1["E124.1<br/>Dyer One makes Vat One, loaded with four bolts, start dyeing"]
  N_E124_2["E124.2<br/>Vat One's first four bolts actually finish dyeing"]
  N_E125_1["E125.1<br/>Dyer Two makes Vat Two, loaded with four bolts, start dyeing"]
  N_E125_2["E125.2<br/>Vat Two's first four bolts actually finish dyeing"]
  N_E126_1["E126.1<br/>Dyer One alone writes the split/merge quantity of Bundle One"]
  N_E127_1["E127.1<br/>Dyer One alone writes the split/merge quantity of Bundle Two"]
  N_E128_1["E128.1<br/>Dyer One alone writes the split/merge quantity of the on-rack dyed cloth batch"]
  N_E129_1["E129.1<br/>Announce and record the rain alert that has occurred"]
  N_E130_1["E130.1<br/>Dyer One starts salvaging the eight bolts of dyed cloth already on the racks"]
  N_E130_2["E130.2<br/>Dyer One unloads the eight salvaged bolts into the rain shed"]
  N_E131_1["E131.1<br/>Dyer Two covers the remaining grey cloth with the bench-side tarpaulin"]
  N_E132_1["E132.1<br/>Dyer One collects the eight salvaged bolts from the rain shed ready for re-drying"]
  N_E132_2["E132.2<br/>The original eight salvaged bolts are re-dried on the racks until dry"]
  N_E133_1["E133.1<br/>Weaver A starts Loom One to rush the second batch"]
  N_E133_2["E133.2<br/>The second batch's three grey bolts actually come off the loom"]
  N_E134_1["E134.1<br/>Reconcile after actual counting at the racks"]
  N_E135_1["E135.1<br/>The Porter carries the fifty-six conforming bolts along the road to the vat row"]
  N_E136_1["E136.1<br/>Dyer One goes from Vat One to the distribution bench"]
  N_E137_1["E137.1<br/>Dyer One alone writes the split/merge quantity of the first-batch grey cloth to be dyed"]
  N_E138_1["E138.1<br/>Dyer One alone writes the split/merge quantity of Bundle One"]
  N_E139_1["E139.1<br/>Dyer One collects the first bundle of four bolts"]
  N_E140_1["E140.1<br/>Dyer One carries four bolts to the edge of Vat One"]
  N_E141_1["E141.1<br/>Dyer One puts four bolts into Vat One"]
  N_E142_1["E142.1<br/>Dyer Two goes from Vat Two to the distribution bench"]
  N_E143_1["E143.1<br/>Dyer Two alone writes the split/merge quantity of the first-batch grey cloth to be dyed"]
  N_E144_1["E144.1<br/>Dyer Two alone writes the split/merge quantity of Bundle Two"]
  N_E145_1["E145.1<br/>Dyer Two collects the first bundle of four bolts"]
  N_E146_1["E146.1<br/>Dyer Two carries four bolts to the edge of Vat Two"]
  N_E147_1["E147.1<br/>Dyer Two puts four bolts into Vat Two"]
  N_E148_1["E148.1<br/>Vat One's first cycle stops dyeing"]
  N_E149_1["E149.1<br/>Dyer One takes out the first four wet dyed bolts"]
  N_E150_1["E150.1<br/>Dyer One carries the first four bolts to the racks"]
  N_E151_1["E151.1<br/>Dyer One puts the first four wet bolts onto the racks"]
  N_E152_1["E152.1<br/>Vat Two's first cycle stops dyeing"]
  N_E153_1["E153.1<br/>Dyer Two takes out the first four wet dyed bolts"]
  N_E154_1["E154.1<br/>Dyer Two carries the first four bolts to the racks"]
  N_E155_1["E155.1<br/>Dyer Two puts the first four wet bolts onto the racks"]
  N_E156_1["E156.1<br/>Dyer One starts drying the first eight bolts"]
  N_E157_1["E157.1<br/>This session's rain alert actually occurs at the dye yard"]
  N_E158_1["E158.1<br/>Dyer One collects the eight bolts of dyed cloth on the racks"]
  N_E159_1["E159.1<br/>Dyer One carries the salvaged cloth to the rain shed"]
  N_E160_1["E160.1<br/>Dyer One ends the salvage and records it"]
  N_E161_1["E161.1<br/>Dyer Two returns from the racks to the distribution bench"]
  N_E162_1["E162.1<br/>The rain stops and the rain alert actually clears"]
  N_E163_1["E163.1<br/>Dyer One carries the original salvaged cloth from the shed back to the racks"]
  N_E164_1["E164.1<br/>Dyer One puts the original eight salvaged bolts back on the racks"]
  N_E165_1["E165.1<br/>Dyer Two uncovers the remaining grey cloth tarpaulin"]
  N_E166_1["E166.1<br/>Dyer One returns to the distribution bench after re-drying"]
  N_E167_1["E167.1<br/>Dyer One locates only the emptied Bundle One"]
  N_E168_1["E168.1<br/>Dyer One resets only the grey-cloth flag of empty Bundle One"]
  N_E169_1["E169.1<br/>Dyer One alone writes the split/merge quantity of the first-batch grey cloth to be dyed"]
  N_E170_1["E170.1<br/>Dyer One alone writes the split/merge quantity of Bundle One"]
  N_E171_1["E171.1<br/>Dyer One collects this vat's second bundle"]
  N_E172_1["E172.1<br/>Dyer One carries the second bundle to Vat One"]
  N_E173_1["E173.1<br/>Dyer One puts the second bundle into the empty vat"]
  N_E174_1["E174.1<br/>Vat One starts dyeing the second bundle"]
  N_E174_2["E174.2<br/>After both vats finish the continued dyeing and drying, Dyer One physically counts all dry dyed cloth at the racks"]
  N_E175_1["E175.1<br/>Vat One's second bundle finishes dyeing"]
  N_E176_1["E176.1<br/>Vat One ends dyeing the second bundle"]
  N_E177_1["E177.1<br/>Dyer One takes out the second bundle"]
  N_E178_1["E178.1<br/>Dyer One carries the second bundle to the racks"]
  N_E179_1["E179.1<br/>Dyer One racks the second bundle"]
  N_E180_1["E180.1<br/>Vat One's second bundle is dried"]
  N_E181_1["E181.1<br/>Dyer One alone writes the split/merge quantity of Bundle One"]
  N_E182_1["E182.1<br/>Dyer One alone writes the split/merge quantity of the on-rack dry dyed cloth"]
  N_E183_1["E183.1<br/>Dyer Two locates only the emptied Bundle Two"]
  N_E184_1["E184.1<br/>Dyer Two resets only the grey-cloth flag of empty Bundle Two"]
  N_E185_1["E185.1<br/>Dyer Two alone writes the split/merge quantity of the first-batch grey cloth to be dyed"]
  N_E186_1["E186.1<br/>Dyer Two alone writes the split/merge quantity of Bundle Two"]
  N_E187_1["E187.1<br/>Dyer Two collects this vat's second bundle"]
  N_E188_1["E188.1<br/>Dyer Two carries the second bundle to Vat Two"]
  N_E189_1["E189.1<br/>Dyer Two puts the second bundle into the empty vat"]
  N_E190_1["E190.1<br/>Vat Two starts dyeing the second bundle"]
  N_E191_1["E191.1<br/>Vat Two's second bundle finishes dyeing"]
  N_E192_1["E192.1<br/>Vat Two ends dyeing the second bundle"]
  N_E193_1["E193.1<br/>Dyer Two takes out the second bundle"]
  N_E194_1["E194.1<br/>Dyer Two carries the second bundle to the racks"]
  N_E195_1["E195.1<br/>Dyer Two racks the second bundle"]
  N_E196_1["E196.1<br/>Vat Two's second bundle is dried"]
  N_E197_1["E197.1<br/>Dyer Two alone writes the split/merge quantity of Bundle Two"]
  N_E198_1["E198.1<br/>Dyer Two alone writes the split/merge quantity of the on-rack dry dyed cloth"]
  N_E199_1["E199.1<br/>Dyer One returns to the distribution bench after merging"]
  N_E200_1["E200.1<br/>Dyer One locates only the emptied Bundle One"]
  N_E201_1["E201.1<br/>Dyer One resets only the grey-cloth flag of empty Bundle One"]
  N_E202_1["E202.1<br/>Dyer One alone writes the split/merge quantity of the first-batch grey cloth to be dyed"]
  N_E203_1["E203.1<br/>Dyer One alone writes the split/merge quantity of Bundle One"]
  N_E204_1["E204.1<br/>Dyer One collects this vat's third bundle"]
  N_E205_1["E205.1<br/>Dyer One carries the third bundle to Vat One"]
  N_E206_1["E206.1<br/>Dyer One puts the third bundle into Vat One"]
  N_E207_1["E207.1<br/>Vat One starts dyeing the third bundle"]
  N_E208_1["E208.1<br/>Vat One's third bundle finishes dyeing"]
  N_E209_1["E209.1<br/>Vat One ends dyeing the third bundle"]
  N_E210_1["E210.1<br/>Dyer One takes out the third bundle"]
  N_E211_1["E211.1<br/>Dyer One carries the third bundle to the racks"]
  N_E212_1["E212.1<br/>Dyer One racks the third bundle"]
  N_E213_1["E213.1<br/>Vat One's third bundle is dried"]
  N_E214_1["E214.1<br/>Dyer One alone writes the split/merge quantity of Bundle One"]
  N_E215_1["E215.1<br/>Dyer One alone writes the split/merge quantity of the on-rack dry dyed cloth"]
  N_E216_1["E216.1<br/>Dyer Two returns to the distribution bench after merging"]
  N_E217_1["E217.1<br/>Dyer Two locates only the emptied Bundle Two"]
  N_E218_1["E218.1<br/>Dyer Two resets only the grey-cloth flag of empty Bundle Two"]
  N_E219_1["E219.1<br/>Dyer Two alone writes the split/merge quantity of the first-batch grey cloth to be dyed"]
  N_E220_1["E220.1<br/>Dyer Two alone writes the split/merge quantity of Bundle Two"]
  N_E221_1["E221.1<br/>Dyer Two collects this vat's third bundle"]
  N_E222_1["E222.1<br/>Dyer Two carries the third bundle to Vat Two"]
  N_E223_1["E223.1<br/>Dyer Two puts the third bundle into the empty vat"]
  N_E224_1["E224.1<br/>Vat Two starts dyeing the third bundle"]
  N_E225_1["E225.1<br/>Vat Two's third bundle finishes dyeing"]
  N_E226_1["E226.1<br/>Vat Two ends dyeing the third bundle"]
  N_E227_1["E227.1<br/>Dyer Two takes out the third bundle"]
  N_E228_1["E228.1<br/>Dyer Two carries the third bundle to the racks"]
  N_E229_1["E229.1<br/>Dyer Two racks the third bundle"]
  N_E230_1["E230.1<br/>Vat Two's third bundle is dried"]
  N_E231_1["E231.1<br/>Dyer Two alone writes the split/merge quantity of Bundle Two"]
  N_E232_1["E232.1<br/>Dyer Two alone writes the split/merge quantity of the on-rack dry dyed cloth"]
  N_E233_1["E233.1<br/>Weaver A goes from Loom Bay A to the storehouse to collect the second batch's silk"]
  N_E234_1["E234.1<br/>Weaver A alone writes the split/merge quantity of the storehouse raw silk"]
  N_E235_1["E235.1<br/>Weaver A alone writes the split/merge quantity of the second-batch silk for use"]
  N_E236_1["E236.1<br/>Weaver A collects the second-batch silk for use"]
  N_E237_1["E237.1<br/>Weaver A carries the second-batch silk to the reeling bench"]
  N_E238_1["E238.1<br/>Weaver A reels the second-batch pirn silk"]
  N_E239_1["E239.1<br/>Weaver A carries the second-batch pirn silk to the warping bench"]
  N_E240_1["E240.1<br/>Weaver A completes the second batch's warping"]
  N_E241_1["E241.1<br/>Weaver A carries the second-batch warp beams back to Loom Bay A"]
  N_E242_1["E242.1<br/>Second-batch actual weaving exhausts the half-dan silk"]
  N_E243_1["E243.1<br/>Weaver A sets Loom One to standby after the second batch"]
  N_E244_1["E244.1<br/>Weaver A collects the three newly woven grey bolts"]
  N_E245_1["E245.1<br/>Weaver A carries the second-batch grey cloth to the cloth inspection bench"]
  N_E246_1["E246.1<br/>The Owner inspects the three newly woven grey bolts"]
  N_E247_1["E247.1<br/>The Owner judges the second batch conforming"]
  N_E248_1["E248.1<br/>The Owner records the second-batch inspection result"]
  N_E249_1["E249.1<br/>Weaver A carries the conforming second-batch grey cloth to the storehouse"]
  N_E250_1["E250.1<br/>Weaver A unloads the second batch's conforming grey bolts"]
  N_E251_1["E251.1<br/>The counting room records the second batch's real consumption and output"]
  N_E252_1["E252.1<br/>Dyer One actually ends the salvage operation"]
  N_E007_1 --> N_E238_1
  N_E008_1 --> N_E133_1
  N_E008_1 --> N_E240_1
  N_E064_1 --> N_E133_1
  N_E064_1 --> N_E233_1
  N_E065_1 --> N_E123_1
  N_E066_1 --> N_E123_1
  N_E085_1 --> N_E233_1
  N_E086_1 --> N_E233_1
  N_E087_1 --> N_E233_1
  N_E088_1 --> N_E233_1
  N_E115_1 --> N_E246_1
  N_E123_1 --> N_E123_2
  N_E123_1 --> N_E135_1
  N_E123_2 --> N_E124_1
  N_E123_2 --> N_E125_1
  N_E123_2 --> N_E137_1
  N_E123_2 --> N_E138_1
  N_E124_1 --> N_E124_2
  N_E124_2 --> N_E128_1
  N_E124_2 --> N_E148_1
  N_E125_1 --> N_E125_2
  N_E125_2 --> N_E128_1
  N_E125_2 --> N_E152_1
  N_E126_1 --> N_E156_1
  N_E126_1 --> N_E183_1
  N_E127_1 --> N_E156_1
  N_E127_1 --> N_E183_1
  N_E128_1 --> N_E129_1
  N_E128_1 --> N_E134_1
  N_E128_1 --> N_E156_1
  N_E128_1 --> N_E183_1
  N_E129_1 --> N_E131_1
  N_E130_1 --> N_E130_2
  N_E130_1 --> N_E158_1
  N_E130_2 --> N_E132_1
  N_E130_2 --> N_E160_1
  N_E130_2 --> N_E162_1
  N_E130_2 --> N_E252_1
  N_E131_1 --> N_E132_1
  N_E131_1 --> N_E162_1
  N_E131_1 --> N_E165_1
  N_E132_1 --> N_E132_2
  N_E132_1 --> N_E163_1
  N_E132_2 --> N_E134_1
  N_E132_2 --> N_E166_1
  N_E132_2 --> N_E174_2
  N_E132_2 --> N_E181_1
  N_E132_2 --> N_E182_1
  N_E132_2 --> N_E183_1
  N_E132_2 --> N_E197_1
  N_E132_2 --> N_E198_1
  N_E133_1 --> N_E133_2
  N_E133_1 --> N_E242_1
  N_E133_2 --> N_E243_1
  N_E135_1 --> N_E123_2
  N_E136_1 --> N_E137_1
  N_E136_1 --> N_E138_1
  N_E137_1 --> N_E139_1
  N_E137_1 --> N_E143_1
  N_E137_1 --> N_E144_1
  N_E138_1 --> N_E139_1
  N_E138_1 --> N_E143_1
  N_E138_1 --> N_E144_1
  N_E139_1 --> N_E140_1
  N_E140_1 --> N_E141_1
  N_E141_1 --> N_E124_1
  N_E141_1 --> N_E125_1
  N_E142_1 --> N_E143_1
  N_E142_1 --> N_E144_1
  N_E143_1 --> N_E145_1
  N_E144_1 --> N_E145_1
  N_E145_1 --> N_E146_1
  N_E146_1 --> N_E147_1
  N_E147_1 --> N_E124_1
  N_E147_1 --> N_E125_1
  N_E148_1 --> N_E149_1
  N_E149_1 --> N_E150_1
  N_E149_1 --> N_E173_1
  N_E150_1 --> N_E151_1
  N_E151_1 --> N_E126_1
  N_E151_1 --> N_E127_1
  N_E151_1 --> N_E128_1
  N_E151_1 --> N_E130_1
  N_E152_1 --> N_E153_1
  N_E153_1 --> N_E154_1
  N_E153_1 --> N_E189_1
  N_E154_1 --> N_E155_1
  N_E155_1 --> N_E126_1
  N_E155_1 --> N_E127_1
  N_E155_1 --> N_E128_1
  N_E155_1 --> N_E161_1
  N_E156_1 --> N_E157_1
  N_E157_1 --> N_E129_1
  N_E157_1 -->|"next Step"| N_E130_1
  N_E158_1 --> N_E159_1
  N_E159_1 --> N_E130_2
  N_E160_1 --> N_E163_1
  N_E161_1 --> N_E131_1
  N_E162_1 --> N_E132_1
  N_E162_1 --> N_E165_1
  N_E163_1 --> N_E164_1
  N_E164_1 --> N_E132_2
  N_E165_1 --> N_E166_1
  N_E165_1 --> N_E183_1
  N_E166_1 --> N_E167_1
  N_E167_1 --> N_E168_1
  N_E168_1 --> N_E169_1
  N_E168_1 --> N_E170_1
  N_E169_1 --> N_E171_1
  N_E170_1 --> N_E171_1
  N_E171_1 --> N_E172_1
  N_E172_1 --> N_E173_1
  N_E173_1 --> N_E174_1
  N_E174_1 --> N_E174_2
  N_E174_1 --> N_E175_1
  N_E174_2 --> N_E134_1
  N_E175_1 --> N_E176_1
  N_E176_1 --> N_E177_1
  N_E177_1 --> N_E178_1
  N_E177_1 --> N_E206_1
  N_E178_1 --> N_E179_1
  N_E179_1 --> N_E180_1
  N_E180_1 --> N_E181_1
  N_E180_1 --> N_E182_1
  N_E181_1 --> N_E199_1
  N_E182_1 --> N_E199_1
  N_E183_1 --> N_E184_1
  N_E184_1 --> N_E185_1
  N_E184_1 --> N_E186_1
  N_E185_1 --> N_E187_1
  N_E186_1 --> N_E187_1
  N_E187_1 --> N_E188_1
  N_E188_1 --> N_E189_1
  N_E189_1 --> N_E190_1
  N_E190_1 --> N_E191_1
  N_E191_1 --> N_E192_1
  N_E192_1 --> N_E193_1
  N_E193_1 --> N_E194_1
  N_E193_1 --> N_E223_1
  N_E194_1 --> N_E195_1
  N_E195_1 --> N_E196_1
  N_E196_1 --> N_E197_1
  N_E196_1 --> N_E198_1
  N_E197_1 --> N_E216_1
  N_E198_1 --> N_E216_1
  N_E199_1 --> N_E200_1
  N_E200_1 --> N_E201_1
  N_E201_1 --> N_E202_1
  N_E201_1 --> N_E203_1
  N_E202_1 --> N_E204_1
  N_E203_1 --> N_E204_1
  N_E204_1 --> N_E205_1
  N_E205_1 --> N_E206_1
  N_E206_1 --> N_E207_1
  N_E207_1 --> N_E208_1
  N_E208_1 --> N_E209_1
  N_E209_1 --> N_E210_1
  N_E210_1 --> N_E211_1
  N_E211_1 --> N_E212_1
  N_E212_1 --> N_E213_1
  N_E213_1 --> N_E214_1
  N_E213_1 --> N_E215_1
  N_E214_1 --> N_E174_2
  N_E215_1 --> N_E174_2
  N_E216_1 --> N_E217_1
  N_E217_1 --> N_E218_1
  N_E218_1 --> N_E219_1
  N_E218_1 --> N_E220_1
  N_E219_1 --> N_E221_1
  N_E220_1 --> N_E221_1
  N_E221_1 --> N_E222_1
  N_E222_1 --> N_E223_1
  N_E223_1 --> N_E224_1
  N_E224_1 --> N_E225_1
  N_E225_1 --> N_E226_1
  N_E226_1 --> N_E227_1
  N_E227_1 --> N_E228_1
  N_E228_1 --> N_E229_1
  N_E229_1 --> N_E230_1
  N_E230_1 --> N_E231_1
  N_E230_1 --> N_E232_1
  N_E231_1 --> N_E174_2
  N_E232_1 --> N_E174_2
  N_E233_1 --> N_E234_1
  N_E233_1 --> N_E235_1
  N_E234_1 --> N_E236_1
  N_E235_1 --> N_E236_1
  N_E236_1 --> N_E237_1
  N_E237_1 --> N_E238_1
  N_E238_1 --> N_E239_1
  N_E239_1 --> N_E240_1
  N_E240_1 --> N_E241_1
  N_E241_1 --> N_E133_1
  N_E242_1 --> N_E133_2
  N_E243_1 --> N_E244_1
  N_E244_1 --> N_E245_1
  N_E245_1 --> N_E246_1
  N_E246_1 --> N_E247_1
  N_E247_1 --> N_E248_1
  N_E248_1 --> N_E249_1
  N_E249_1 --> N_E250_1
  N_E250_1 --> N_E251_1
  N_E252_1 --> N_E163_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM036` | `after` | `E065.1` | `E123.1` |
| `TM037` | `after` | `E123.1` | `E123.2` |
| `TM038` | `after` | `E123.2` | `E124.1` |
| `TM039` | `after` | `E124.1` | `E124.2` |
| `TM040` | `after` | `E123.2` | `E125.1` |
| `TM041` | `after` | `E125.1` | `E125.2` |
| `TM042` | `after` | `E124.2` | `E128.1` |
| `TM043` | `after` | `E125.2` | `E128.1` |
| `TM044` | `after` | `E128.1` | `E129.1` |
| `TM045` | `immediately_after` | `E157.1` | `E130.1` |
| `TM046` | `after` | `E130.1` | `E130.2` |
| `TM047` | `after` | `E129.1` | `E131.1` |
| `TM048` | `after` | `E130.2` | `E132.1` |
| `TM049` | `after` | `E131.1` | `E132.1` |
| `TM050` | `after` | `E132.1` | `E132.2` |
| `TM051` | `after` | `E064.1` | `E133.1` |
| `TM052` | `after` | `E008.1` | `E133.1` |
| `TM053` | `after` | `E133.1` | `E133.2` |
| `TM054` | `after` | `E128.1` | `E134.1` |
| `TM055` | `after` | `E132.2` | `E134.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC015 | starts_together | E124.1 | E124.1 | E125.1 | E125.1 |
| CC016 | starts_together | E141.1 | E141.1 | E147.1 | E147.1 |
| CC017 | overlaps | E130.1 | E130.2 | E131.1 | E131.1 |
| CC018 | starts_together | E126.1 | E126.1 | E128.1 | E128.1 |
| CC019 | starts_together | E127.1 | E127.1 | E128.1 | E128.1 |
| CC020 | starts_together | E137.1 | E137.1 | E138.1 | E138.1 |
| CC021 | starts_together | E143.1 | E143.1 | E144.1 | E144.1 |
| CC022 | starts_together | E234.1 | E234.1 | E235.1 | E235.1 |
| CC023 | starts_together | E169.1 | E169.1 | E170.1 | E170.1 |
| CC024 | starts_together | E185.1 | E185.1 | E186.1 | E186.1 |
| CC025 | starts_together | E202.1 | E202.1 | E203.1 | E203.1 |
| CC026 | starts_together | E219.1 | E219.1 | E220.1 | E220.1 |
| CC027 | starts_together | E181.1 | E181.1 | E182.1 | E182.1 |
| CC028 | starts_together | E197.1 | E197.1 | E198.1 | E198.1 |
| CC029 | starts_together | E214.1 | E214.1 | E215.1 | E215.1 |
| CC030 | starts_together | E231.1 | E231.1 | E232.1 | E232.1 |
| CC031 | overlaps | E133.1 | E133.2 | E174.1 | E174.2 |

## Asset and presentation breakdown

The default Graph terrain is in the Graph breakdown; Type specifies generic assets and Item may specify dedicated assets. Records with no holder are not placed on the map and stay in the unlocated list.

| Owning A | asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A097` | dye_yard_kit | Dye yard | Assets/objects/Li/marker.json |
| `A098` | vat_one_stock | Vat One | Assets/objects/Li/barrel.json |
| `A099` | vat_row_kit | Vat Row | Assets/objects/Li/marker.json |
| `A100` | vat_two_stock | Vat Two | Assets/objects/Li/barrel.json |
| `A101` | dry_rack_stock | Drying Rack Row | Assets/objects/Li/marker.json |
| `A102` | rain_alarm | Rain-alert board | Assets/objects/Li/marker.json |
| `A103` | salvage_book | Salvage book | Assets/objects/Li/document.json |
| `A104` | tarp_kit | Covering tarpaulin | Assets/objects/Li/marker.json |
| `A105` | vat_cloth_one | Vat One's repeatedly cycled four-bolt cloth bundle | Assets/objects/Li/supply_sack.json |
| `A106` | vat_cloth_two | Vat Two's repeatedly cycled four-bolt cloth bundle | Assets/objects/Li/supply_sack.json |
| `A107` | dry_color_cloth | On-rack dyed cloth merge batch | Assets/objects/Li/supply_sack.json |
| `A112` | second_silk_charge | Second-batch half-dan silk for use | Assets/objects/Li/supply_sack.json |
| `A113` | second_cloth | Second batch's three new grey bolts | Assets/objects/Li/supply_sack.json |
| `A114` | dyer_one | Dyer One | Assets/objects/Li/artisan.json |
| `A115` | dyer_two | Dyer Two | Assets/objects/Li/artisan.json |
