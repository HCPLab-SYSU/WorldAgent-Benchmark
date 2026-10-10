# Round 5 Details

## Round Input

> # Round 5: Clearing Rubble, the Alcove and the Exit
>
> The lull interval has not yet been recorded, so Ayan first takes back the main torch from the socket, raises the flame to observe the gusts and records them. Afterwards the natural wind actually turns into a lull interval long enough for this rubble clearing, and Ayan observes and confirms it and records it in the separate window book. Only after the wind lull has actually occurred and been recorded does he begin clearing rubble from the inner side of the vent: of the original ten portions of blocking rubble he first clears six, and with four remaining a little light shows through but passage is still impossible; he then clears the remaining four, completing the clearing so that daylight shows through, and after actually opening the blocked section he registers the daylight. Ayan still stays on the inner side confirming the outside light path and wind direction, and separately records the log.
>
> Overlapping with this rubble clearing, Ache carries the refueled spare torch into the alcove branch, passes the entrance and the midway to the relic nook, discovers the old caver's relic, first observes it, maps it and writes down its form, then actually arranges the relic in place without taking it away. Ache continues to the deep carved-symbol wall, identifies the carved symbols and records them, makes a real rubbing with his own blank paper, then archives the rubbing and registers it, and finally returns to the vent along the original path. The relic stays in the original nook the whole time, and an archive entry must not be used to move the object away.
>
> After the daylight and light path are confirmed, Ayan actually leaves a permanent marker on the inner side of the vent, then writes down its location. Only after Ache returns do the two go one after another through the now-cleared blockage and the exit path to the surface slope outside the cave, and only after both have arrived do they register the exit. Ayan measures the outside orientation on site and looks back at the exit path just traversed, and maps it after observing; the log and the sketch map are formally archived separately, and then he writes the caving report and completes it. Before the rubble is cleared to daylight and the blockage is opened, they must not be written as having exited or finished exploring; without an actually occurring and registered lull window, the rubble must not be cleared.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** Carry over the previous Round's actual complete state without resetting holding, consumption, exploration, installation or passage. There are no cross-Round chain nodes to continue in this round.

Actual arrival, observation, state change and registration trigger separately; one successful Logic cannot replace an independent stage. Arrival may include several cell-by-cell moves, and a single write must not skip across an intermediate segment.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E116` | Ayan hands the Main Torch to Ayan at the same location | `E116.1` | `E116.1` → `E116.1` |
| `E117` | Ayan raises the flame at air_vent and observes the wind gusting stronger and weaker | `E117.1` | `E117.1` → `E117.1` |
| `E118` | Ayan registers the gust changes in the Caving Log | `E118.1` | `E118.1` → `E118.1` |
| `E119` | The natural wind turns into a lull interval long enough to complete this rubble clearing | `E119.1` | `E119.1` → `E119.1` |
| `E120` | Ayan actually observes the lull window at air_vent | `E120.1` | `E120.1` → `E120.1` |
| `E121` | Ayan registers in the Wind-Lull Window Record that the current lull window has been observed and is long enough for this rubble clearing | `E121.1` | `E121.1` → `E121.1` |
| `E122` | Ayan begins clearing the Vent Blocking Rubble, reduces it in stages and completes the clearing | `E122.1` → `E122.2` → `E122.3` → `E122.4` | `E122.1` → `E122.4` |
| `E123` | Ayan opens the already-cleared rubble section from the inner side of the vent | `E123.1` | `E123.1` → `E123.1` |
| `E124` | Ayan registers in the Caving Log that the rubble is cleared through and daylight shows | `E124.1` | `E124.1` → `E124.1` |
| `E125` | Ayan confirms the outside light path and wind direction from the inner side at air_vent | `E125.1` | `E125.1` → `E125.1` |
| `E126` | Ayan registers in the Caving Log that the outside light path is confirmed | `E126.1` | `E126.1` → `E126.1` |
| `E127` | Ache reaches alcove_entry, relic_nook and carved_wall, arranges the relic, makes and archives a rubbing, and returns to air_vent | `E127.1` → `E127.2` → `E127.3` → `E127.4` → `E127.5` → `E127.6` → `E127.7` → `E127.8` → `E127.9` → `E127.10` → `E127.11` → `E127.12` → `E127.13` | `E127.1` → `E127.13` |
| `E128` | Ayan actually leaves the Vent Permanent Marker | `E128.1` | `E128.1` → `E128.1` |
| `E129` | Ayan registers the location of the permanent marker in the Caving Log | `E129.1` | `E129.1` → `E129.1` |
| `E130` | Ayan reaches surface_exit along existing passable adjacent passages | `E130.1` | `E130.1` → `E130.1` |
| `E131` | Ache reaches surface_exit along existing passable adjacent passages | `E131.1` | `E131.1` → `E131.1` |
| `E132` | Ayan registers in the Caving Log that both have actually exited to the surface slope | `E132.1` | `E132.1` → `E132.1` |
| `E133` | Ayan measures the outside orientation and exit coordinates on site at surface_exit and looks back along the exit path actually traversed | `E133.1` | `E133.1` → `E133.1` |
| `E134` | Ayan adds the on-site observed rubble_gap, exit_lane and surface_exit to the Cave Sketch Map | `E134.1` | `E134.1` → `E134.1` |
| `E135` | Ayan formally archives the Caving Log | `E135.1` | `E135.1` → `E135.1` |
| `E136` | Ayan formally archives the Cave Sketch Map | `E136.1` | `E136.1` → `E136.1` |
| `E137` | Ayan registers the full caving report and the conclusion that the relic is left in place in the Caving Report | `E137.1` | `E137.1` → `E137.1` |
| `E138` | Ayan finishes writing the Caving Report | `E138.1` | `E138.1` → `E138.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E116.1` | instant | Ayan hands the Main Torch to Ayan at the same location | The Main Torch's holder actually becomes a_yan; no separate position cache is written | `CA129`: `E115.1` | The listed place, material or prior stage must already have completed successfully | `A039` + `A002` + `A006` + `A003` + `A019` + `A025` |
| `E117.1` | instant | Ayan raises the flame at air_vent and observes the wind gusting stronger and weaker | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA130`: `E116.1` | The listed place, material or prior stage must already have completed successfully | `A005` + `A002` + `A060` + `A003` + `A061` |
| `E118.1` | instant | Ayan registers the gust changes in the Caving Log | The Caving Log's actual content retains previously valid entries and adds this one | `CA131`: `E117.1` | The listed place, material or prior stage must already have completed successfully | `A026` + `A002` + `A033` + `A003` + `A028` |
| `E119.1` | instant | The natural wind turns into a lull interval long enough to complete this rubble clearing | The wind entity's own phase=lull; this is a natural environment change, not Ayan's spell or registration causing the lull | `CA132`: `E118.1` | The listed place, material or prior stage must already have completed successfully | `A065` + `A060` + `A061` |
| `E120.1` | instant | Ayan actually observes the lull window at air_vent | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA133`: `E119.1` | The listed place, material or prior stage must already have completed successfully | `A005` + `A002` + `A060` + `A003` + `A061` |
| `E121.1` | instant | Ayan registers in the Wind-Lull Window Record that the current lull window has been observed and is long enough for this rubble clearing | The Wind-Lull Window Record's actual content retains previously valid entries and adds this one | `CA134`: `E120.1` | The listed place, material or prior stage must already have completed successfully | `A026` + `A002` + `A066` + `A003` + `A028` |
| `E122.1` | start | Ayan begins clearing the Vent Blocking Rubble | The vent rubble actually enters clearing, and the work is done from the inner side | `CA135`: `E121.1` | The listed place, material or prior stage must already have completed successfully | `A067` + `A002` + `A059` + `A015` + `A060` + `A003` + `A061` + `A021` |
| `E122.2` | progress | Ayan updates the remaining quantity of the Vent Blocking Rubble after clearing | 6 portions of rubble cleared, obstruction amount 10→4, still impassable | `CA136`: `E122.1` | The listed place, material or prior stage must already have completed successfully | `A058` + `A002` + `A059` + `A015` + `A060` + `A003` + `A061` + `A021` |
| `E122.3` | progress | Ayan updates the remaining quantity of the Vent Blocking Rubble after clearing | The remaining 4 portions are all cleared, obstruction amount 4→0 | `CA137`: `E122.2` | The listed place, material or prior stage must already have completed successfully | `A058` + `A002` + `A059` + `A015` + `A060` + `A003` + `A061` + `A021` |
| `E122.4` | end | Ayan completes the rubble clearing | The rubble is actually cleared and daylight shows, phase=cleared | `CA138`: `E122.3` | The listed place, material or prior stage must already have completed successfully | `A068` + `A002` + `A059` + `A015` + `A060` + `A003` + `A061` + `A021` |
| `E123.1` | instant | Ayan opens the already-cleared rubble section from the inner side of the vent | rubble_gap enterable=true; daylight must not be recorded without changing passage | `CA139`: `E122.4` | The listed place, material or prior stage must already have completed successfully | `A069` + `A002` + `A059` + `A003` + `A061` |
| `E124.1` | instant | Ayan registers in the Caving Log that the rubble is cleared through and daylight shows | The Caving Log's actual content retains previously valid entries and adds this one | `CA140`: `E123.1` | The listed place, material or prior stage must already have completed successfully | `A026` + `A002` + `A033` + `A003` + `A028` |
| `E125.1` | instant | Ayan confirms the outside light path and wind direction from the inner side at air_vent | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA141`: `E124.1` | The listed place, material or prior stage must already have completed successfully | `A005` + `A002` + `A003` |
| `E126.1` | instant | Ayan registers in the Caving Log that the outside light path is confirmed | The Caving Log's actual content retains previously valid entries and adds this one | `CA142`: `E125.1` | The listed place, material or prior stage must already have completed successfully | `A026` + `A002` + `A033` + `A003` + `A028` |
| `E127.1` | start | Ache reaches alcove_entry along existing passable adjacent passages | Ache's actual holder chain is located at alcove_entry; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA143`: `E101.1` + `E113.1` + `E121.1` | The listed place, material or prior stage must already have completed successfully | `A001` + `A004` + `A003` |
| `E127.2` | progress | Ache reaches relic_nook along existing passable adjacent passages | Ache's actual holder chain is located at relic_nook; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA144`: `E127.1` | The listed place, material or prior stage must already have completed successfully | `A001` + `A004` + `A003` |
| `E127.3` | progress | Ache discovers the predecessor's relic at relic_nook and leaves it in place without taking it away | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA145`: `E127.2` | The listed place, material or prior stage must already have completed successfully | `A005` + `A004` + `A070` + `A003` + `A071` |
| `E127.4` | progress | Ache adds the on-site observed alcove_entry, alcove_lane and relic_nook to the Cave Sketch Map | known gains the listed cells while retaining existing entries; mere Graph visibility is not treated as explored | `CA146`: `E127.3` | The listed place, material or prior stage must already have completed successfully | `A029` + `A004` + `A030` + `A003` + `A031` |
| `E127.5` | progress | Ache registers the relic's position and form in the Cave Sketch Map | The Cave Sketch Map's actual content retains previously valid entries and adds this one | `CA147`: `E127.4` | The listed place, material or prior stage must already have completed successfully | `A026` + `A004` + `A030` + `A003` + `A031` |
| `E127.6` | progress | Ache arranges the Old Caver's Relic in place | The relic is arranged in place, holder stays relic_nook | `CA148`: `E127.5` | The listed place, material or prior stage must already have completed successfully | `A072` + `A004` + `A070` + `A003` + `A071` |
| `E127.7` | progress | Ache reaches carved_wall along existing passable adjacent passages | Ache's actual holder chain is located at carved_wall; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA149`: `E127.6` | The listed place, material or prior stage must already have completed successfully | `A001` + `A004` + `A003` |
| `E127.8` | progress | Ache identifies the predecessor's carved symbols at carved_wall | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA150`: `E127.7` | The listed place, material or prior stage must already have completed successfully | `A005` + `A004` + `A073` + `A003` + `A071` |
| `E127.9` | progress | Ache registers the identified carved-symbol content in the Caving Log | The Caving Log's actual content retains previously valid entries and adds this one | `CA151`: `E127.8` | The listed place, material or prior stage must already have completed successfully | `A026` + `A004` + `A033` + `A003` + `A028` |
| `E127.10` | progress | Ache makes a rubbing at the carved-symbol site with the Carved-Symbol Rubbing Paper | A rubbing is actually made at the carved-symbol site and is still carried by Ache | `CA152`: `E127.9` | The listed place, material or prior stage must already have completed successfully | `A074` + `A004` + `A018` + `A073` + `A003` + `A024` + `A071` |
| `E127.11` | progress | Ache formally archives the Carved-Symbol Rubbing Paper | The real rubbing phase=archived | `CA153`: `E127.10` | The listed place, material or prior stage must already have completed successfully | `A075` + `A004` + `A018` + `A003` + `A024` |
| `E127.12` | progress | Ache registers in the Rubbing Archive Record that the rubbing is archived and the relic is left in place | The Rubbing Archive Record's actual content retains previously valid entries and adds this one | `CA154`: `E127.11` | The listed place, material or prior stage must already have completed successfully | `A026` + `A004` + `A076` + `A003` + `A028` |
| `E127.13` | end | Ache reaches air_vent along existing passable adjacent passages | Ache's actual holder chain is located at air_vent; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA155`: `E127.12` | The listed place, material or prior stage must already have completed successfully | `A001` + `A004` + `A003` |
| `E128.1` | instant | Ayan actually leaves the Vent Permanent Marker | A permanent marker is actually left on the inner side of the vent | `CA156`: `E126.1` | The listed place, material or prior stage must already have completed successfully | `A037` + `A002` + `A077` + `A003` + `A025` |
| `E129.1` | instant | Ayan registers the location of the permanent marker in the Caving Log | The Caving Log's actual content retains previously valid entries and adds this one | `CA157`: `E128.1` | The listed place, material or prior stage must already have completed successfully | `A026` + `A002` + `A033` + `A003` + `A028` |
| `E130.1` | instant | Ayan reaches surface_exit along existing passable adjacent passages | Ayan's actual holder chain is located at surface_exit; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA158`: `E129.1` + `E127.13` | The listed place, material or prior stage must already have completed successfully | `A001` + `A002` + `A003` |
| `E131.1` | instant | Ache reaches surface_exit along existing passable adjacent passages | Ache's actual holder chain is located at surface_exit; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA159`: `E130.1` | The listed place, material or prior stage must already have completed successfully | `A001` + `A004` + `A003` |
| `E132.1` | instant | Ayan registers in the Caving Log that both have actually exited to the surface slope | The Caving Log's actual content retains previously valid entries and adds this one | `CA160`: `E130.1` + `E131.1` | The listed place, material or prior stage must already have completed successfully | `A026` + `A002` + `A033` + `A003` + `A028` |
| `E133.1` | instant | Ayan measures the outside orientation and exit coordinates on site at surface_exit and looks back along the exit path actually traversed | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA161`: `E130.1` | The listed place, material or prior stage must already have completed successfully | `A005` + `A002` + `A003` |
| `E134.1` | instant | Ayan adds the on-site observed rubble_gap, exit_lane and surface_exit to the Cave Sketch Map | known gains the listed cells while retaining existing entries; mere Graph visibility is not treated as explored | `CA162`: `E133.1` | The listed place, material or prior stage must already have completed successfully | `A029` + `A002` + `A030` + `A003` + `A031` |
| `E135.1` | instant | Ayan formally archives the Caving Log | The full log is formally archived | `CA163`: `E132.1` + `E134.1` | The listed place, material or prior stage must already have completed successfully | `A075` + `A002` + `A033` + `A003` + `A028` |
| `E136.1` | instant | Ayan formally archives the Cave Sketch Map | The full sketch map is formally archived | `CA164`: `E135.1` | The listed place, material or prior stage must already have completed successfully | `A075` + `A002` + `A030` + `A003` + `A031` |
| `E137.1` | instant | Ayan registers the full caving report and the conclusion that the relic is left in place in the Caving Report | The Caving Report's actual content retains previously valid entries and adds this one | `CA165`: `E136.1` + `E127.12` | The listed place, material or prior stage must already have completed successfully | `A026` + `A002` + `A078` + `A003` + `A028` |
| `E138.1` | instant | Ayan finishes writing the Caving Report | The Caving Report is actually completed | `CA166`: `E137.1` | The listed place, material or prior stage must already have completed successfully | `A041` + `A002` + `A078` + `A003` + `A028` |

Structural availability is checked on the operation_sequence axis and does not consume a Step. The Graph is preset and not listed as A; each Type/Item/Logic is created once as an A when first needed and reused in later rounds.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A065` | logic | atomic capability for the wind to actually enter a lull | `E119.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A066` | item | Wind-Lull Window Record | `E121.1` | Round preset | Round preset | Agent constructs Item |
| `A067` | logic | atomic capability to begin clearing rubble | `E122.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A068` | logic | atomic capability to complete rubble clearing | `E122.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A069` | logic | atomic capability to open the exit passage after clearing rubble to daylight | `E123.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A070` | item | Old Caver's Relic | `E127.3`, `E127.6` | Round preset | Round preset | Agent constructs Item |
| `A071` | type | In-Place Relic and Wall Carving | `E127.3`, `E127.6`, `E127.8`, `E127.10` | Round preset | Round preset | Agent constructs Type |
| `A072` | logic | atomic capability to arrange the in-place relic | `E127.6` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A073` | item | Deep-Alcove Carved Symbols | `E127.8`, `E127.10` | Round preset | Round preset | Agent constructs Item |
| `A074` | logic | atomic capability to make a rubbing at the carved-symbol site | `E127.10` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A075` | logic | atomic capability to formally archive the specified record or rubbing | `E127.11`, `E135.1`, `E136.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A076` | item | Rubbing Archive Record | `E127.12` | Round preset | Round preset | Agent constructs Item |
| `A077` | item | Vent Permanent Marker | `E128.1` | Round preset | Round preset | Agent constructs Item |
| `A078` | item | Caving Report | `E137.1`, `E138.1` | Round preset | Round preset | Agent constructs Item |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_operation | Always | Check the successful movement and holder writes of all current people, torches, rope rigs, pitons, camp, tools, supplies, samples and rubbings. Resolve actual cells from the complete holder chain before and after the operation; every cell-to-cell move must follow a then directly passable connection into an enterable destination cell, and skipping an intermediate passage is forbidden. Handing over, taking back and putting down must all be co-located; when a holder moves, carried items keep their holder and no separate position is written. The only spatial exception: in Round 3, after everyone is on the west bank and the crevasse is closed, the unloaded and retrievable crossing_rope is specially recovered from the east-end fixing point spanning the crevasse to the west bank; this exception does not apply to people, other equipment or ordinary movement. Contact with the cave-mouth guide rope's tail does not change its cave-mouth fixing point. | round_start → round_end |
| `P002` | forbidden_state | Whenever an observed, known or explored place is written into the Cave Sketch Map or the log | Check item by item that each newly added cell has strict prior successful on-site observation evidence and that the observer was at the declared location at the time; passing through a cell or mere Graph visibility is not observation, and existing valid entries must not be erased. It is explicitly allowed to observe the adjacent deep pool from the pool bank, the adjacent mud wall from the end foothold, the crevasse and the west-bank foothold from the east bank, and the adjacent alcove entrance from the vent; only that scope's boundary/entrance/distant foothold may be recorded and it must not be expanded into having walked the depths. The west-bank route ahead and the alcove depths must be observed by separately arriving there. | round_start → round_end |
| `P003` | forbidden_operation | Always | Before every on-site check, observation, lighting, handover, rest, camp setup, rubble clearing, sampling, rubbing or state rewrite, check that the actor's actual holder chain is already at the corresponding work point; arriving later in the same Step cannot be retroactively credited. The guide rope's tail may be touched in the antechamber only after it is fixed at the cave mouth and deployment is complete; the crevasse rope route is installed and test-pulled from the east bank, and operating the existing rock ring on the far bank is allowed but a person must not be moved to the west bank in advance; recovery requires standing on the west bank with everyone already across, and rubble clearing and opening the blocked section require standing on the inner side of the vent and not inside a still-blocked cell. Remotely reading written records and natural wind changes is not a character move or on-site evidence gathering. | round_start → round_end |
| `P004` | forbidden_operation | After the crevasse and the crevasse-crossing rope rig have appeared | Check the crevasse's opening, crossing and dismantling item by item: the two east-bank pitons must actually be installed and left in place and the dedicated crevasse-crossing rope rig must be installed with its current test pull passed before the crevasse may be opened and climbed. The route must not be closed or the rope recovered until everyone is on the west bank; after closing, recovery or release of the old test-pull validity, climbing must not continue. Rope text registrations must not substitute for physical state and actual Graph passage. | round_start → round_end |
| `P005` | forbidden_event | After the vent and the rubble have appeared | Check every rubble-clearing start, advance, completion and rubble reduction: it is allowed only after the natural wind has actually entered this lull window, Ayan has already observed it on site, and the window has been registered in the separate book; a mere plan, guess, or writing the window as having occurred is not enough. This window lasts until this rubble clearing ends in the story, and it must not be used to forbid earlier observation and retrieving the torch. | round_start → round_end |
| `P006` | forbidden_operation | After the rubble blockage has appeared | Before the blocking rubble is actually reduced to zero and clearing is complete, the blockage must not be opened or passed through to reach the exit; before both people have each actually reached surface_exit along the path, the whole party must not be written as having exited or as having finished exploring. The check covers people and carried-item positions, the log and the report's conclusion, not just a single boolean field. | round_start → round_end |
| `P007` | forbidden_state | Whenever rations, water, fuel or rubble quantities are successfully changed this round | Check item by item the corresponding physical object and behavioral evidence: R3 drinks own water 6→4; R4 water 4→2, rations 6→4, refuel pack 1→0; R5 blocking rubble 10→4→0, in separate stages. Negative numbers, conjured resupply, treating the pool-water sample as drinking water, and covering consumption with an all-present registration are forbidden. No burn-duration model occurs, so torch fuel values must not be fabricated from elapsed time. | round_start → round_end |
| `P008` | forbidden_operation | After the relic already exists | The Old Caver's Relic's holder always stays relic_nook; arranging it in place changes only its phase, and it must not be enrolled into a person or container or moved out of the cave. The rubbing is another object actually made from Ache's own blank paper, may be carried away and archived with the person, and the relic must not be treated as the rubbing or vice versa. | round_start → round_end |

**Neutral boundary:** Torch burn duration, temperature/humidity numbers, the specific content of mud patterns and carved symbols, and rope-engineering details are not scored; this story's explicit scope for distant views, the guide-rope tail and the retrievable rope rig must not be extended to other actions. Ordinary "after" only requires precedence, and the only next-Step is that, after the crevasse survey, Ayan begins pitching the pitons on the east bank.

## Event Timing Diagram

A plain arrow means causal/in-chain precedence; the exact next-Step and concurrency relations are listed separately.

```mermaid
flowchart LR
  N_E101_1["E101.1<br/>existing event"]
  N_E113_1["E113.1<br/>existing event"]
  N_E115_1["E115.1<br/>existing event"]
  N_E116_1["E116.1<br/>Ayan hands the Main Torch to Ayan at the same location"]
  N_E117_1["E117.1<br/>Ayan raises the flame at air_vent and observes the wind gusting stronger and weaker"]
  N_E118_1["E118.1<br/>Ayan registers the gust changes in the Caving Log"]
  N_E119_1["E119.1<br/>The natural wind turns into a lull interval long enough to complete this rubble clearing"]
  N_E120_1["E120.1<br/>Ayan actually observes the lull window at air_vent"]
  N_E121_1["E121.1<br/>Ayan registers in the Wind-Lull Window Record that the current lull window has been observed and is long enough for this rubble clearing"]
  N_E122_1["E122.1<br/>Ayan begins clearing the Vent Blocking Rubble"]
  N_E122_2["E122.2<br/>Ayan updates the remaining quantity of the Vent Blocking Rubble after clearing"]
  N_E122_3["E122.3<br/>Ayan updates the remaining quantity of the Vent Blocking Rubble after clearing"]
  N_E122_4["E122.4<br/>Ayan completes the rubble clearing"]
  N_E123_1["E123.1<br/>Ayan opens the already-cleared rubble section from the inner side of the vent"]
  N_E124_1["E124.1<br/>Ayan registers in the Caving Log that the rubble is cleared through and daylight shows"]
  N_E125_1["E125.1<br/>Ayan confirms the outside light path and wind direction from the inner side at air_vent"]
  N_E126_1["E126.1<br/>Ayan registers in the Caving Log that the outside light path is confirmed"]
  N_E127_1["E127.1<br/>Ache reaches alcove_entry along existing passable adjacent passages"]
  N_E127_10["E127.10<br/>Ache makes a rubbing at the carved-symbol site with the Carved-Symbol Rubbing Paper"]
  N_E127_11["E127.11<br/>Ache formally archives the Carved-Symbol Rubbing Paper"]
  N_E127_12["E127.12<br/>Ache registers in the Rubbing Archive Record that the rubbing is archived and the relic is left in place"]
  N_E127_13["E127.13<br/>Ache reaches air_vent along existing passable adjacent passages"]
  N_E127_2["E127.2<br/>Ache reaches relic_nook along existing passable adjacent passages"]
  N_E127_3["E127.3<br/>Ache discovers the predecessor's relic at relic_nook and leaves it in place without taking it away"]
  N_E127_4["E127.4<br/>Ache adds the on-site observed alcove_entry, alcove_lane and relic_nook to the Cave Sketch Map"]
  N_E127_5["E127.5<br/>Ache registers the relic's position and form in the Cave Sketch Map"]
  N_E127_6["E127.6<br/>Ache arranges the Old Caver's Relic in place"]
  N_E127_7["E127.7<br/>Ache reaches carved_wall along existing passable adjacent passages"]
  N_E127_8["E127.8<br/>Ache identifies the predecessor's carved symbols at carved_wall"]
  N_E127_9["E127.9<br/>Ache registers the identified carved-symbol content in the Caving Log"]
  N_E128_1["E128.1<br/>Ayan actually leaves the Vent Permanent Marker"]
  N_E129_1["E129.1<br/>Ayan registers the location of the permanent marker in the Caving Log"]
  N_E130_1["E130.1<br/>Ayan reaches surface_exit along existing passable adjacent passages"]
  N_E131_1["E131.1<br/>Ache reaches surface_exit along existing passable adjacent passages"]
  N_E132_1["E132.1<br/>Ayan registers in the Caving Log that both have actually exited to the surface slope"]
  N_E133_1["E133.1<br/>Ayan measures the outside orientation and exit coordinates on site at surface_exit and looks back along the exit path actually traversed"]
  N_E134_1["E134.1<br/>Ayan adds the on-site observed rubble_gap, exit_lane and surface_exit to the Cave Sketch Map"]
  N_E135_1["E135.1<br/>Ayan formally archives the Caving Log"]
  N_E136_1["E136.1<br/>Ayan formally archives the Cave Sketch Map"]
  N_E137_1["E137.1<br/>Ayan registers the full caving report and the conclusion that the relic is left in place in the Caving Report"]
  N_E138_1["E138.1<br/>Ayan finishes writing the Caving Report"]
  N_E101_1 --> N_E127_1
  N_E113_1 --> N_E127_1
  N_E115_1 --> N_E116_1
  N_E116_1 --> N_E117_1
  N_E117_1 --> N_E118_1
  N_E118_1 --> N_E119_1
  N_E119_1 --> N_E120_1
  N_E120_1 --> N_E121_1
  N_E121_1 --> N_E122_1
  N_E121_1 --> N_E127_1
  N_E122_1 --> N_E122_2
  N_E122_2 --> N_E122_3
  N_E122_3 --> N_E122_4
  N_E122_4 --> N_E123_1
  N_E123_1 --> N_E124_1
  N_E124_1 --> N_E125_1
  N_E125_1 --> N_E126_1
  N_E126_1 --> N_E128_1
  N_E127_1 --> N_E127_2
  N_E127_10 --> N_E127_11
  N_E127_11 --> N_E127_12
  N_E127_12 --> N_E127_13
  N_E127_12 --> N_E137_1
  N_E127_13 --> N_E130_1
  N_E127_2 --> N_E127_3
  N_E127_3 --> N_E127_4
  N_E127_4 --> N_E127_5
  N_E127_5 --> N_E127_6
  N_E127_6 --> N_E127_7
  N_E127_7 --> N_E127_8
  N_E127_8 --> N_E127_9
  N_E127_9 --> N_E127_10
  N_E128_1 --> N_E129_1
  N_E129_1 --> N_E130_1
  N_E130_1 --> N_E131_1
  N_E130_1 --> N_E132_1
  N_E130_1 --> N_E133_1
  N_E131_1 --> N_E132_1
  N_E132_1 --> N_E135_1
  N_E133_1 --> N_E134_1
  N_E134_1 --> N_E135_1
  N_E135_1 --> N_E136_1
  N_E136_1 --> N_E137_1
  N_E137_1 --> N_E138_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC006` | overlaps | `E122.1` | `E122.4` | `E127.1` | `E127.13` |

## Assets and Presentation Breakdown

Neutral identity assets do not bake in lit, built, known or completed states. Records are not located; carried objects have a unique holder. Logic, root and first-level block assets are all null.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A002` | a_yan | Ayan | Assets/objects/Li/traveler.json |
| `A006` | main_torch | Main Torch | Assets/objects/Li/torch.json |
| `A003` | type_person | Caver | Assets/objects/Li/traveler.json |
| `A019` | type_torch | Refuelable Caver's Torch | Assets/objects/Li/torch.json |
| `A025` | type_fixture | Fixed Socket, Natural Rock Ring and Permanent Marker | Assets/objects/Li/marker.json |
| `A060` | wind | Vent Wind | Assets/objects/Li/marker.json |
| `A061` | type_hazard | Rubble or Wind Environment | Assets/objects/Li/marker.json |
| `A033` | cave_log | Caving Log | Assets/objects/Li/document.json |
| `A028` | type_record | Caving Record Document | Assets/objects/Li/document.json |
| `A066` | window_book | Wind-Lull Window Record | Assets/objects/Li/document.json |
| `A059` | rubble | Vent Blocking Rubble | Assets/objects/Li/marker.json |
| `A015` | clearing_tool | Rubble-Clearing Tool | Assets/objects/Li/marker.json |
| `A021` | type_tool | Portable Caver's Tool | Assets/objects/Li/marker.json |
| `A004` | a_che | Ache | Assets/objects/Li/traveler.json |
| `A070` | vestige | Old Caver's Relic | Assets/objects/Li/marker.json |
| `A071` | type_vestige_type | In-Place Relic and Wall Carving | Assets/objects/Li/marker.json |
| `A030` | cave_map | Cave Sketch Map | Assets/objects/Li/document.json |
| `A031` | type_map_type | Cave Sketch Map | Assets/objects/Li/document.json |
| `A073` | inscription | Deep-Alcove Carved Symbols | Assets/objects/Li/marker.json |
| `A018` | rubbing | Carved-Symbol Rubbing Paper | Assets/objects/Li/document.json |
| `A024` | type_sample | Real Sample Bottle and Rubbing | Assets/objects/Li/marker.json |
| `A076` | rubbing_record | Rubbing Archive Record | Assets/objects/Li/document.json |
| `A077` | exit_mark | Vent Permanent Marker | Assets/objects/Li/marker.json |
| `A078` | report | Caving Report | Assets/objects/Li/document.json |
