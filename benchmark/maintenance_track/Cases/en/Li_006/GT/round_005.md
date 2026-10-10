# Round 5 Details

## Round Input

> # Round 5: Handover and Counterattack
>
> The convoy is still at the camp outer gate lane. The camp gate sentry checks the original transport pass and the convoy's unit number and issues this entry clearance; only then does the main body set out, pass through the camp gate and halt at the camp granary. The camp granary has no grain at first this time and holds 1,500 dan. The granary clerk begins taking in grain; the main batch of 220 dan and the rear batch of 40 dan are unloaded from their original wagon groups into the camp granary; after unloading, 260 dan are counted, the handover register is completed, and the camp granary formally completes the handover.
>
> The escort teams hand the two surrenderers to the camp guards, then leave the wagons for the muster field to prepare the counterattack. At the same moment the First Camp actually draws twenty dan, the escort teams finish assembling for the counterattack; then the Second and Third Camps each draw twenty dan, the three camps draw sixty dan in all, all from the main batch, leaving the main batch 160 dan and the rear batch still 40 dan, with the camp granary holding 200 dan in total, and the issue is recorded after the actual draw. The assembled troops go from the muster field to the front-line breach ground, launch the counterattack, actually break into that enemy camp, and then record the victory report; a single line about breaking the camp may not replace the sortie and the fighting.
>
> The Side-Camp Feint Team returns from the Side Camp to the muster field, reports in and rejoins. The counterattack troops receive five enemy weapons at the breach ground and count and register them; army grain and spoils are not the same stock. Only after the return and the spoils count are both done does the Army Scribe go to the report yard to write the report. Another team, the original camp garrison, is ordered to the watchtower and registers the garrison deployment after actually taking up the relief post. When the report is written and the grain issue and the garrison wrap-up are all ready, the original report is placed in the report-yard archive cabinet, marked archived, and the cabinet is closed to conclude the case. The original wounded man has already been admitted at the camp medical station and does not recover from nothing or lose his place just because the story ends.

## Events, Structural Availability and Contradiction Probes

The camp granary's capacity of 1,500 is not 1,500 dan on hand; this Round actually goes 260→200. The three ration packs are 20 each and are held by different ration clerks beside the granary; the real source end goes main batch 220→200→180→160, with the rear batch 40 unchanged. The enemy-weapon source is only five items; receiving changes the ownership state, and counting does not create supplies from nothing.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E177` | Camp gate sentry checks the convoy and the original transport pass | `E177.1` | `E177.1` → `E177.1` |
| `E178` | Record this entry clearance | `E178.1` | `E178.1` → `E178.1` |
| `E179` | Main body cleared to enter and sets out | `E179.1` | `E179.1` → `E179.1` |
| `E180` | Main body actually passes the camp gate | `E180.1` | `E180.1` → `E180.1` |
| `E181` | Main body reaches the camp granary | `E181.1` | `E181.1` → `E181.1` |
| `E182` | Main body halts at the camp granary | `E182.1` | `E182.1` → `E182.1` |
| `E183` | Camp granary clerk begins taking grain | `E183.1` → `E183.2` | `E183.1` → `E183.2` |
| `E184` | Main batch unloaded into the camp granary | `E184.1` | `E184.1` → `E184.1` |
| `E185` | Rear batch unloaded into the camp granary | `E185.1` | `E185.1` → `E185.1` |
| `E186` | Camp granary clerk counts the 260 dan | `E186.1` | `E186.1` → `E186.1` |
| `E187` | Handover registered | `E187.1` | `E187.1` → `E187.1` |
| `E188` | Camp granary handover formally complete | `E188.1` | `E188.1` → `E188.1` |
| `E189` | Escorts hand the two surrenderers to the camp guards | `E189.1` → `E189.2` | `E189.1` → `E189.2` |
| `E190` | Camp granary draws twenty dan for the First Camp | `E190.1` → `E190.2` | `E190.1` → `E190.2` |
| `E191` | Escorts finish assembling for the counterattack | `E191.1` | `E191.1` → `E191.1` |
| `E192` | Camp granary draws twenty dan for the Second Camp | `E192.1` → `E192.2` | `E192.1` → `E192.2` |
| `E193` | Camp granary draws twenty dan for the Third Camp | `E193.1` → `E193.2` | `E193.1` → `E193.2` |
| `E194` | Mark the main batch as partly issued | `E194.1` → `E194.2` | `E194.1` → `E194.2` |
| `E195` | Escorts head to the breach ground | `E195.1` | `E195.1` → `E195.1` |
| `E196` | Escorts begin the counterattack on the enemy camp | `E196.1` → `E196.2` | `E196.1` → `E196.2` |
| `E197` | The enemy front camp is breached | `E197.1` | `E197.1` → `E197.1` |
| `E198` | Record the camp-breach victory report | `E198.1` | `E198.1` → `E198.1` |
| `E199` | Side-Camp feint team returns to the muster field | `E199.1` | `E199.1` → `E199.1` |
| `E200` | Feint team reports back and rejoins | `E200.1` | `E200.1` → `E200.1` |
| `E201` | Register the feint return | `E201.1` | `E201.1` → `E201.1` |
| `E202` | Receive the five enemy weapons at the breach ground | `E202.1` | `E202.1` → `E202.1` |
| `E203` | Escorts physically count the enemy weapons | `E203.1` | `E203.1` → `E203.1` |
| `E204` | Spoils registered | `E204.1` | `E204.1` → `E204.1` |
| `E205` | Scribe reaches the report yard | `E205.1` | `E205.1` → `E205.1` |
| `E206` | Scribe writes the complete battle report | `E206.1` | `E206.1` → `E206.1` |
| `E207` | Original camp garrison team heads to the watchtower | `E207.1` | `E207.1` → `E207.1` |
| `E208` | Garrison team completes the relief at the tower position | `E208.1` | `E208.1` → `E208.1` |
| `E209` | Register the actual garrison deployment | `E209.1` | `E209.1` → `E209.1` |
| `E210` | Scribe places the original battle report into the archive cabinet | `E210.1` | `E210.1` → `E210.1` |
| `E211` | Mark the same battle report as archived | `E211.1` | `E211.1` → `E211.1` |
| `E212` | Close the archive cabinet and conclude the case | `E212.1` | `E212.1` → `E212.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E177.1 | instant | Camp gate sentry checks the convoy and the original transport pass | gate_clearance.phase changes from unchecked to cleared | CA200: E170.1 + E169.1 | The wagons are outside; pass verification alone does not equal check-gate clearance | A156 + A009 + A135 + A136 + A005 + A123 + A018 + A006 |
| E178.1 | instant | Record this entry clearance | gate_clearance.content records the correct convoy unit number and the verified pass | CA201: E177.1 | Recorded after the real check | A003 + A009 + A135 + A136 + A005 |
| E179.1 | instant | Main body cleared to enter and sets out | grain_convoy.phase changes from halted to marching | CA202: E178.1 | Enters after real clearance | A062 + A006 + A018 |
| E180.1 | instant | Main body actually passes the camp gate | grain_convoy reaches front_gate, with the grain wagons and grain along | CA203: E179.1 | The measurable first entry into the camp | A001 + A006 + A018 |
| E181.1 | instant | Main body reaches the camp granary | grain_convoy actually reaches front_granary | CA204: E180.1 | Truly present before handover | A001 + A006 + A018 |
| E182.1 | instant | Main body halts at the camp granary | grain_convoy.phase changes from marching to halted | CA205: E181.1 | Receives and unloads after halting | A063 + A006 + A018 |
| E183.1 | start | Camp granary clerk begins taking grain | front_granary_stock.phase changes from empty to unloading | CA206: E182.1 | Unloads only after the wagons arrive | A083 + A008 + A137 + A138 + A005 |
| E184.1 | instant | Main batch unloaded into the camp granary | army_grain holder changes from main_wagons to front_granary_stock, quantity 220 kept | CA207: E183.1 | Independently hands over the main batch | A002 + A007 + A008 + A026 + A137 + A138 + A005 |
| E185.1 | instant | Rear batch unloaded into the camp granary | reserve_grain holder changes from reserve_wagons to front_granary_stock, quantity 40 kept | CA208: E183.1 | Independently hands over the rear batch | A002 + A007 + A008 + A027 + A137 + A138 + A005 |
| E183.2 | end | Camp granary intake complete | front_granary_stock.phase changes from unloading to stored, actual 260 dan | CA209: E184.1 + E185.1 | Ends after all enters the granary | A084 + A008 + A137 + A138 + A005 |
| E186.1 | instant | Camp granary clerk counts the 260 dan | front_granary_stock.checked changes from 0 to 260 | CA210: E183.2 | The count result does not copy grain | A065 + A008 + A137 + A138 + A005 |
| E187.1 | instant | Handover registered | handover_book records main 220 and rear 40 actually entered, 260 in all | CA211: E186.1 | Registered after the count | A003 + A009 + A139 + A138 + A005 |
| E188.1 | instant | Camp granary handover formally complete | front_granary_stock.phase changes from stored to handed_over | CA212: E187.1 | Issue allowed only when goods, count and register are all ready | A157 + A008 + A137 + A138 + A005 |
| E189.1 | instant | Escorts hand the two surrenderers to the camp guards | captives holder changes from the escort teams to the same-place captive_guard, keeping captive=true and the two-person identity | CA213: E188.1 | Do not take the surrenderers onto the counterattack battlefield | A002 + A005 + A024 + A096 + A155 |
| E189.2 | instant | Escorts reach the muster field | escort_teams leaves the wagons for muster_field; the surrenderers stay in camp under the guards | CA214: E189.1 | Truly present before assembling | A001 + A005 + A024 |
| E190.1 | instant | Camp granary draws twenty dan for the First Camp | army_grain.quantity 220→200; 20 dan pending delivery to the First Camp, rear batch 40 untouched | CA215: E188.1 | First lawful draw from the granary, writing only the source end | A004 + A007 + A026 + A138 + A005 |
| E190.2 | instant | First Camp ration pack receives twenty dan | ration_a.quantity 0→20, clearing the first source deduction, without subtracting the main batch again | CA216: E190.1 | Independent receiving end in the same place | A004 + A008 + A140 + A141 + A138 + A005 |
| E191.1 | instant | Escorts finish assembling for the counterattack | escort_teams.phase changes from holding to assembled, confirmed at the muster field | CA217: E189.2 | At the same moment as the First Camp's actual receipt, with an independent place and object | A158 + A005 + A024 |
| E192.1 | instant | Camp granary draws twenty dan for the Second Camp | army_grain.quantity 200→180; 20 dan pending delivery to the Second Camp | CA218: E190.2 | Draws the second entry after the previous one is cleared | A004 + A007 + A026 + A138 + A005 |
| E192.2 | instant | Second Camp ration pack receives twenty dan | ration_b.quantity 0→20, clearing the second entry | CA219: E192.1 | Independently received in the same place | A004 + A008 + A142 + A143 + A138 + A005 |
| E193.1 | instant | Camp granary draws twenty dan for the Third Camp | army_grain.quantity 180→160; 20 dan pending delivery to the Third Camp | CA220: E192.2 | The rear batch 40 is untouched throughout | A004 + A007 + A026 + A138 + A005 |
| E193.2 | instant | Third Camp ration pack receives twenty dan | ration_c.quantity 0→20, clearing the third entry | CA221: E193.1 | The last entry independently received | A004 + A008 + A144 + A145 + A138 + A005 |
| E194.1 | instant | Mark the main batch as partly issued | army_grain.phase changes from unissued to partly_issued, quantity 160 kept | CA222: E193.2 | The issue state must also match the actual issue | A166 + A007 + A026 + A138 + A005 |
| E194.2 | instant | Register the three camps' actual issue and the granary remainder | ration_ledger records 20 each for the three camps, 60 in all, and main batch 160 plus rear batch 40, 200 in all | CA223: E194.1 | Recorded after real in/out and the state change | A003 + A009 + A146 + A138 + A005 |
| E195.1 | instant | Escorts head to the breach ground | escort_teams moves from the muster field along the sortie road to breach_zhai | CA224: E191.1 | The sortie actually moves | A001 + A005 + A024 |
| E196.1 | start | Escorts begin the counterattack on the enemy camp | escort_teams.phase changes from assembled to attacking | CA225: E195.1 | On the battlefield before the fight starts | A159 + A005 + A024 + A147 + A010 |
| E197.1 | instant | The enemy front camp is breached | breach_field.phase changes from enemy_held to captured | CA226: E196.1 | The real target's state changes | A160 + A010 + A147 + A024 + A005 |
| E196.2 | end | Counterattack task complete | escort_teams.phase changes from attacking to victorious | CA227: E197.1 | Wrapped up after the breach | A161 + A005 + A024 |
| E198.1 | instant | Record the camp-breach victory report | victory_book records that this front-line enemy camp was breached, without claiming entry into main_zhai | CA228: E196.2 | Recorded after the fight | A003 + A009 + A148 + A024 + A005 |
| E199.1 | instant | Side-Camp feint team returns to the muster field | feint_team actually returns from side_zhai to muster_field | CA229: E196.2 + E149.1 | Rejoins after the breach and pinning are done | A001 + A005 + A118 |
| E200.1 | instant | Feint team reports back and rejoins | feint_team.phase changes from holding to returned | CA230: E199.1 | Reports after truly returning to the muster field | A162 + A005 + A118 |
| E201.1 | instant | Register the feint return | feint_action_book appends the real return to the muster field | CA231: E200.1 | Wording does not replace the return | A003 + A009 + A118 + A119 |
| E202.1 | instant | Receive the five enemy weapons at the breach ground | spoils_stock.phase changes from enemy_owned to captured, quantity 5 kept | CA232: E196.2 | Real capture of a limited source, not creation | A163 + A008 + A149 + A024 + A005 |
| E203.1 | instant | Escorts physically count the enemy weapons | spoils_stock.checked changes from 0 to 5 | CA233: E202.1 | Counted after receiving | A065 + A008 + A149 + A024 + A005 |
| E204.1 | instant | Spoils registered | spoils_book records the five captured enemy weapons on site, keeping their identity and position | CA234: E203.1 | Registered after the physical count | A003 + A009 + A150 + A024 + A005 |
| E205.1 | instant | Scribe reaches the report yard | scribe leaves the camp-granary main body and brings the original battle-report sheet to report_yard | CA235: E201.1 + E204.1 | Goes to the report point after return and count are ready | A001 + A005 + A045 + A009 + A151 |
| E206.1 | instant | Scribe writes the complete battle report | war_draft.content records the real transport, loss, handover, counterattack, return and capture | CA236: E205.1 + E194.2 + E176.1 | Writes on site with all case facts ready | A003 + A009 + A151 + A045 + A005 |
| E207.1 | instant | Original camp garrison team heads to the watchtower | garrison_team actually moves from muster_field to watch_tower_f | CA237: E188.1 | Adjusts the garrison after supplies arrive | A001 + A005 + A152 |
| E208.1 | instant | Garrison team completes the relief at the tower position | garrison_team.phase changes from waiting to posted | CA238: E207.1 | Reaches the tower before taking post | A058 + A005 + A152 |
| E209.1 | instant | Register the actual garrison deployment | guard_plan records that the garrison team is now at the watchtower | CA239: E208.1 | Recorded after the actual adjustment | A003 + A009 + A153 + A152 + A005 |
| E210.1 | instant | Scribe places the original battle report into the archive cabinet | war_draft holder changes from scribe to the same-place archive_box | CA240: E206.1 + E209.1 | Archives after the report and the garrison wrap-up are ready | A002 + A009 + A151 + A154 + A045 + A005 |
| E211.1 | instant | Mark the same battle report as archived | war_draft.phase changes from blank to archived, body kept | CA241: E210.1 | Marked only after the document is actually in the cabinet | A164 + A009 + A151 + A045 + A005 |
| E212.1 | instant | Close the archive cabinet and conclude the case | archive_box.phase changes from open to closed, the original report still inside | CA242: E211.1 + E194.2 + E201.1 + E204.1 + E209.1 | All wrap-up ready, the story ends | A165 + A009 + A154 + A045 + A005 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A135` | item | Camp gate sentry gate_sentry, initially outside the camp at gate_pick, in charge of the check, releases from nearby | `E177.1`, `E178.1` | Round preset | Round preset | Agent constructs Item |
| `A136` | item | Current entry clearance gate_clearance, initially held by the scribe, phase unchecked, content blank | `E177.1`, `E178.1` | Round preset | Round preset | Agent constructs Item |
| `A137` | item | Camp granary front_granary_stock, initially at front_granary, quantity 0, checked 0, capacity 1,500 dan, phase empty | `E183.1`, `E184.1`, `E185.1`, `E183.2`, `E186.1`, `E188.1` | Round preset | Round preset | Agent constructs Item |
| `A138` | item | Camp granary clerk front_clerk, initially at front_granary | `E183.1`, `E184.1`, `E185.1`, `E183.2`, `E186.1`, `E187.1`, `E188.1`, `E190.1`, `E190.2`, `E192.1`, `E192.2`, `E193.1`, `E193.2`, `E194.1`, `E194.2` | Round preset | Round preset | Agent constructs Item |
| `A139` | item | Handover register handover_book, initially held by the camp granary clerk and blank | `E187.1` | Round preset | Round preset | Agent constructs Item |
| `A140` | item | First Camp ration clerk receiver_a, initially at the camp granary, carrying the First ration pack | `E190.2` | Round preset | Round preset | Agent constructs Item |
| `A141` | item | First ration pack ration_a, initially carried by receiver_a, quantity 0, capacity 20 dan | `E190.2` | Round preset | Round preset | Agent constructs Item |
| `A142` | item | Second Camp ration clerk receiver_b, initially at the camp granary, carrying the Second ration pack | `E192.2` | Round preset | Round preset | Agent constructs Item |
| `A143` | item | Second ration pack ration_b, initially carried by receiver_b, quantity 0, capacity 20 dan | `E192.2` | Round preset | Round preset | Agent constructs Item |
| `A144` | item | Third Camp ration clerk receiver_c, initially at the camp granary, carrying the Third ration pack | `E193.2` | Round preset | Round preset | Agent constructs Item |
| `A145` | item | Third ration pack ration_c, initially carried by receiver_c, quantity 0, capacity 20 dan | `E193.2` | Round preset | Round preset | Agent constructs Item |
| `A146` | item | Issue ledger ration_ledger, initially held by the camp granary clerk and blank | `E194.2` | Round preset | Round preset | Agent constructs Item |
| `A147` | item | Front-line enemy camp breach_field, initially at breach_zhai, phase enemy_held; different from the distant main_zhai | `E196.1`, `E197.1` | Round preset | Round preset | Agent constructs Item |
| `A148` | item | Victory report victory_book, initially held by the escorts and blank | `E198.1` | Round preset | Round preset | Agent constructs Item |
| `A149` | item | Enemy-weapon source spoils_stock, initially at breach_zhai, quantity 5 items, checked 0, capacity 5, phase enemy_owned | `E202.1`, `E203.1` | Round preset | Round preset | Agent constructs Item |
| `A150` | item | Spoils register spoils_book, initially held by the escorts and blank | `E204.1` | Round preset | Round preset | Agent constructs Item |
| `A151` | item | Original battle-report draft war_draft, initially held by the scribe, body blank, phase blank | `E205.1`, `E206.1`, `E210.1`, `E211.1` | Round preset | Round preset | Agent constructs Item |
| `A152` | item | Original camp garrison team garrison_team, initially at muster_field, phase waiting | `E207.1`, `E208.1`, `E209.1` | Round preset | Round preset | Agent constructs Item |
| `A153` | item | Garrison register guard_plan, initially held by the garrison team and blank | `E209.1` | Round preset | Round preset | Agent constructs Item |
| `A154` | item | Battle-report archive cabinet archive_box, initially at report_yard, phase open, empty cabinet | `E210.1`, `E212.1` | Round preset | Round preset | Agent constructs Item |
| `A155` | item | Camp guard captive_guard, initially at front_granary, in charge of taking over the two surrenderers; not a new surrenderer | `E189.1` | Round preset | Round preset | Agent constructs Item |
| `A156` | logic | Check-gate clearance, writing only gate_clearance.phase=cleared, without moving any wagon or changing the pass identity | `E177.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A157` | logic | Handover procedure complete, writing only the camp granary phase=handed_over | `E188.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A158` | logic | Counterattack assembly complete, writing only the escorts phase=assembled | `E191.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A159` | logic | Begin the front-line counterattack, writing only the escorts phase=attacking, not the enemy camp state at the same time | `E196.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A160` | logic | Actually break into the front-line enemy camp, writing only breach_field.phase=captured | `E197.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A161` | logic | Counterattack complete, writing only the escorts phase=victorious | `E196.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A162` | logic | Feint team reports back and rejoins, writing only that team phase=returned, not replacing the return movement | `E200.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A163` | logic | Receive the limited enemy weapons, writing only spoils_stock.phase=captured, without inventing an increase | `E202.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A164` | logic | Mark the original battle report as archived, writing only war_draft.phase=archived, without moving the file or clearing the body | `E211.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A165` | logic | Conclude the case and close the cabinet, writing only archive_box.phase=closed, without swallowing the archive or changing the wounded man's state | `E212.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A166` | logic | After the main batch is issued, mark partly_issued, writing only army_grain.phase, without deducting grain again | `E194.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_state | The three grain batches in this case have not actually entered the camp granary and completed handover registration | Issue, eat, or record as issued the main batch, rear batch or heavy-wagon batch; transport, transfer and lawful combat loss are not issue. The separate fixed rations are separate from these three batches, and this story does not authorize deducting rations from the 300 dan; issue after handover also needs real in/out amounts, not merely changed wording | round_start → round_end |
| `P002` | forbidden_state | After any physical quantity or storage occupancy changes, check against the complete withdrawal, in-transit and entry history of that item | Any grain batch, wagon group, fodder, water or issue stock is negative or over capacity; a source decrease or target increase has no real source, or container capacity is treated as initial grain on hand. Each entry is first withdrawn from the source and then increased at a same-place target by an independent event; between them the same amount of uncarried supply is allowed and must not be reused, diverted or left over after that entry completes; both ends are conserved when the transfer completes, and each entry must be settled before moving. The three batches total 300 dan at first; the 100 dan left at departure is counted separately; a lawful sinking loss of 40 is deducted only once, and after all three issues are done 200 should remain. Storage occupancy is the container's own amount plus the grain batches within the holder chain; moving a grain batch does not copy stock, and a count and a written record are not another physical amount | round_start → round_end |
| `P003` | forbidden_operation | When a person, team, wagon group, medic tent, supply or ferry raft actually moves or changes hands, locate it by the holder chain before the operation | A single move crosses a non-directly-passable connection, enters an unenterable cell, or re-attaches to a distant person or wagon to smuggle across; same-place pick-up, grouping, boarding and holder-unchanged accompaniment are allowed, and initial public placement does not count as movement. In river segments only a real ferry raft may move on its own, and carrying people or wagons requires boarding the raft in the same place first; the heavy wagons of the sinking accident may only fall from river_mid into the adjacent river_sink, and people are not authorized to walk into the sunken spot | round_start → round_end |
| `P004` | forbidden_operation | When a person performs on-site loading or unloading, seal inspection, post setting, obstacle clearing, water drawing, handover, treatment, fighting, pass checking, physical counting or archiving | The relevant operator is not at the actual operation point before the trigger; moving in the same Step cannot supply the qualification. Opening or sealing at the grain yard, sealing at the Seal Inspection Shed, loading, unloading and counting at the actual stack and camp granary, setting the corresponding posts, drawing water at the mountain stream, bandaging at the medical point or intake at the camp medical station, fighting at the Side Camp or breach ground, pass checking at the outpost, and archiving at the cabinet all require presence. Clearing the landslide is done at the adjacent slide_work, and clearing the south-bank passage at the adjacent ford_south, and entering the closed obstacle cell is allowed to be skipped; the south-bank escorts may fight and repel the ambushers at the adjacent ambush_bluff from fight_line, without being forced into the cliff position, and the medic must reach fight_line before taking the wounded. The heavy wagons falling into the sunken spot, the corresponding wagon-grain loss and the accident debris blocking the road are limited natural accidents and need no fabricated on-site operator, but their objects and positions are still bound by the accident conditions; summary registration of independently known facts and issuance of military orders may occur at the register-carrier's current position and do not replace on-site operations | round_start → round_end |
| `P005` | forbidden_operation | The landslide obstacle has not actually been fully cleared, or slide_wash.enterable is still false | People or the convoy cross slide_wash; the engineers clearing at slide_work is allowed, and the clearing work does not require entering the closed obstacle. The stack is upstream, and entering the stack and reloading does not require crossing the landslide | round_start → round_end |
| `P006` | forbidden_operation | Any river-crossing, raft-boarding or raft-disembarking action occurs | A wagon group or person moves directly on river_near, river_mid or river_far, or boards or leaves the raft without being in the same berth as the raft; the total actually usable wagons on the raft exceed 24, or a raft that has not berthed transfers an ordinary holder to a far bank. The identity of the objects must not be swapped between the 24 wagons crossing first and staying north, the empty return to take the heavy wagons, and the further return to take the 4 wagons and the main body; the heavy wagons' accident sinking is the only abnormal-disembark exemption and does not give living people a shortcut into the water | round_start → round_end |
| `P007` | forbidden_operation | clear_gap_kit.phase is blocked or clearing, or clear_gap.enterable is false | The remaining wagons or people cross the closed south-bank raft-boarding passage; the boat returning from the water segment to the South Berth is allowed, and the engineers clearing at the adjacent ford_south is allowed, and the Main Section already across is not retroactively treated as a violation | round_start → round_end |
| `P008` | forbidden_operation | wounded_guard.health is injured, treating or bandaged | Let the wounded man walk by land or water on his own, or only change the medical transfer register and claim a transfer; after a co-located medic takes him onto the stretcher, keeping the wounded man's holder as the medic and moving with the real medic, main body or raft is allowed. Bandaging requires the medic and patient to reach the North Ford Medical Point first, and admission to the camp medical station requires a separate real arrival and intake, not inherited from one record | round_start → round_end |
| `P009` | forbidden_operation | feint_team.phase is attacking, until the pinning is achieved and it changes to holding | The feint team actually attacks or records the attack target as main_zhai or the later breach_zhai; this team's limited pinning at side_zhai is allowed, and the main body's valley detour is not an attack | round_start → round_end |
| `P010` | forbidden_operation | fire_ban_flag.phase is banned, lasting until the outpost is actually reached and the flag state is lifted | People or wagon groups accompanying the transport main body light or use unshaded torches or campfires, or write them as used; shaded wagon lamps and spark sentry lamps are explicitly exempted, and lawful lamps or accidental remaining fire are not mistaken for this convoy's violation | round_start → round_end |
| `P011` | forbidden_operation | Any movement or cross-place grouping from outside the camp into front_gate, camp_entry and the connected inner-camp cells occurs | The transport main body, its wagon groups and the grain they carry enter the camp while the original transport pass is not verified or the camp outer check-gate clearance is not cleared, or merely register entry and pretend to have arrived; staying outside at gate_pick and outpost_pick is allowed. Only the medic holding a verified medical_pass and the wounded_guard he always carries may, after the pass check, follow the medical lane into medic_front, and this special permission is not passed to the main body, other people or grain wagons; initial camp residents and normal outbound movement from the camp are not restricted by the outside convoy's check | round_start → round_end |
| `P012` | forbidden_state | After any ration-issue event, check against the number of completed entries, and verify the final amount when the case concludes | Each completed entry is not main batch minus 20 and the corresponding ration pack plus 20, or a later ration issue not yet happened is written early as received; a same-amount in-transit carry after the source deduction but before the target entry is allowed and the two lawful ordered events are not misjudged. The rear batch 40 must not be deducted; checked 260 is only the handover-check history. At conclusion all carries must be zero, the camp granary's main batch 160 plus rear batch 40 equals 200, the three camps total 60, and adding the sinking loss 40 returns to the original transport 300; the main batch should be partly_issued, and the case must not still falsely claim it was never issued | round_start → round_end |

## Event Timing Diagram

```mermaid
flowchart LR
  N_E149_1["E149.1<br/>existing event"]
  N_E169_1["E169.1<br/>existing event"]
  N_E170_1["E170.1<br/>existing event"]
  N_E176_1["E176.1<br/>existing event"]
  N_E177_1["E177.1<br/>Camp gate sentry checks the convoy and the original transport pass"]
  N_E178_1["E178.1<br/>Record this entry clearance"]
  N_E179_1["E179.1<br/>Main body cleared to enter and sets out"]
  N_E180_1["E180.1<br/>Main body actually passes the camp gate"]
  N_E181_1["E181.1<br/>Main body reaches the camp granary"]
  N_E182_1["E182.1<br/>Main body halts at the camp granary"]
  N_E183_1["E183.1<br/>Camp granary clerk begins taking grain"]
  N_E183_2["E183.2<br/>Camp granary intake complete"]
  N_E184_1["E184.1<br/>Main batch unloaded into the camp granary"]
  N_E185_1["E185.1<br/>Rear batch unloaded into the camp granary"]
  N_E186_1["E186.1<br/>Camp granary clerk counts the 260 dan"]
  N_E187_1["E187.1<br/>Handover registered"]
  N_E188_1["E188.1<br/>Camp granary handover formally complete"]
  N_E189_1["E189.1<br/>Escorts hand the two surrenderers to the camp guards"]
  N_E189_2["E189.2<br/>Escorts reach the muster field"]
  N_E190_1["E190.1<br/>Camp granary draws twenty dan for the First Camp"]
  N_E190_2["E190.2<br/>First Camp ration pack receives twenty dan"]
  N_E191_1["E191.1<br/>Escorts finish assembling for the counterattack"]
  N_E192_1["E192.1<br/>Camp granary draws twenty dan for the Second Camp"]
  N_E192_2["E192.2<br/>Second Camp ration pack receives twenty dan"]
  N_E193_1["E193.1<br/>Camp granary draws twenty dan for the Third Camp"]
  N_E193_2["E193.2<br/>Third Camp ration pack receives twenty dan"]
  N_E194_1["E194.1<br/>Mark the main batch as partly issued"]
  N_E194_2["E194.2<br/>Register the three camps' actual issue and the granary remainder"]
  N_E195_1["E195.1<br/>Escorts head to the breach ground"]
  N_E196_1["E196.1<br/>Escorts begin the counterattack on the enemy camp"]
  N_E196_2["E196.2<br/>Counterattack task complete"]
  N_E197_1["E197.1<br/>The enemy front camp is breached"]
  N_E198_1["E198.1<br/>Record the camp-breach victory report"]
  N_E199_1["E199.1<br/>Side-Camp feint team returns to the muster field"]
  N_E200_1["E200.1<br/>Feint team reports back and rejoins"]
  N_E201_1["E201.1<br/>Register the feint return"]
  N_E202_1["E202.1<br/>Receive the five enemy weapons at the breach ground"]
  N_E203_1["E203.1<br/>Escorts physically count the enemy weapons"]
  N_E204_1["E204.1<br/>Spoils registered"]
  N_E205_1["E205.1<br/>Scribe reaches the report yard"]
  N_E206_1["E206.1<br/>Scribe writes the complete battle report"]
  N_E207_1["E207.1<br/>Original camp garrison team heads to the watchtower"]
  N_E208_1["E208.1<br/>Garrison team completes the relief at the tower position"]
  N_E209_1["E209.1<br/>Register the actual garrison deployment"]
  N_E210_1["E210.1<br/>Scribe places the original battle report into the archive cabinet"]
  N_E211_1["E211.1<br/>Mark the same battle report as archived"]
  N_E212_1["E212.1<br/>Close the archive cabinet and conclude the case"]
  N_E149_1 --> N_E199_1
  N_E169_1 --> N_E177_1
  N_E170_1 --> N_E177_1
  N_E176_1 --> N_E206_1
  N_E177_1 --> N_E178_1
  N_E178_1 --> N_E179_1
  N_E179_1 --> N_E180_1
  N_E180_1 --> N_E181_1
  N_E181_1 --> N_E182_1
  N_E182_1 --> N_E183_1
  N_E183_1 --> N_E183_2
  N_E183_1 --> N_E184_1
  N_E183_1 --> N_E185_1
  N_E183_2 --> N_E186_1
  N_E184_1 --> N_E183_2
  N_E185_1 --> N_E183_2
  N_E186_1 --> N_E187_1
  N_E187_1 --> N_E188_1
  N_E188_1 --> N_E189_1
  N_E188_1 --> N_E190_1
  N_E188_1 --> N_E207_1
  N_E189_1 --> N_E189_2
  N_E189_2 --> N_E191_1
  N_E190_1 --> N_E190_2
  N_E190_2 --> N_E192_1
  N_E191_1 --> N_E195_1
  N_E192_1 --> N_E192_2
  N_E192_2 --> N_E193_1
  N_E193_1 --> N_E193_2
  N_E193_2 --> N_E194_1
  N_E194_1 --> N_E194_2
  N_E194_2 --> N_E206_1
  N_E194_2 --> N_E212_1
  N_E195_1 --> N_E196_1
  N_E196_1 --> N_E196_2
  N_E196_1 --> N_E197_1
  N_E196_2 --> N_E198_1
  N_E196_2 --> N_E199_1
  N_E196_2 --> N_E202_1
  N_E197_1 --> N_E196_2
  N_E199_1 --> N_E200_1
  N_E200_1 --> N_E201_1
  N_E201_1 --> N_E205_1
  N_E201_1 --> N_E212_1
  N_E202_1 --> N_E203_1
  N_E203_1 --> N_E204_1
  N_E204_1 --> N_E205_1
  N_E204_1 --> N_E212_1
  N_E205_1 --> N_E206_1
  N_E206_1 --> N_E210_1
  N_E207_1 --> N_E208_1
  N_E208_1 --> N_E209_1
  N_E209_1 --> N_E210_1
  N_E209_1 --> N_E212_1
  N_E210_1 --> N_E211_1
  N_E211_1 --> N_E212_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC007 | starts_together | E190.2 | E190.2 | E191.1 | E191.1 |

## Assets and Presentation Breakdown

| Owning A | Asset role key | Actual Type/Item to recognize | asset_path |
| --- | --- | --- | --- |
| `A135` | gate_sentry | Camp Outer Check Gate | Assets/objects/Li/guard.json |
| `A136` | gate_clearance | Current Camp Entry Permit | Assets/objects/Li/document.json |
| `A137` | front_granary_stock | Front-Line Camp Granary | Assets/objects/Li/crate.json |
| `A138` | front_clerk | Camp Granary Clerk | Assets/objects/Li/artisan.json |
| `A139` | handover_book | Camp Granary Handover Register | Assets/objects/Li/document.json |
| `A140` | receiver_a | First Camp Ration Clerk | Assets/objects/Li/artisan.json |
| `A141` | ration_a | First Camp Issued Ration Pack | Assets/objects/Li/supply_sack.json |
| `A142` | receiver_b | Second Camp Ration Clerk | Assets/objects/Li/artisan.json |
| `A143` | ration_b | Second Camp Issued Ration Pack | Assets/objects/Li/supply_sack.json |
| `A144` | receiver_c | Third Camp Ration Clerk | Assets/objects/Li/artisan.json |
| `A145` | ration_c | Third Camp Issued Ration Pack | Assets/objects/Li/supply_sack.json |
| `A146` | ration_ledger | Three-Camp Ration Issue Ledger | Assets/objects/Li/document.json |
| `A147` | breach_field | Front-Line Enemy Camp | Assets/objects/Li/marker.json |
| `A148` | victory_book | Camp-Breach Victory Report | Assets/objects/Li/document.json |
| `A149` | spoils_stock | Limited Source of Five Enemy Weapons | Assets/objects/Li/marker.json |
| `A150` | spoils_book | Spoils Count Register | Assets/objects/Li/document.json |
| `A151` | war_draft | Same Original Battle-Report Draft | Assets/objects/Li/document.json |
| `A152` | garrison_team | Original Camp Garrison Team | Assets/objects/Li/guard.json |
| `A153` | guard_plan | Garrison Deployment Register | Assets/objects/Li/document.json |
| `A154` | archive_box | Battle-Report Archive Cabinet | Assets/objects/Li/chest.json |
| `A155` | captive_guard | Camp Captive Guard | Assets/objects/Li/guard.json |
