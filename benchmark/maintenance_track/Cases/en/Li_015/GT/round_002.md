# Round 2 Details

## Round Input

> # Round 2: Main Hall and East Fork
>
> The two finish resting in the antechamber separately and come to the main hall through the hall connector passage. Ayan inserts the already-lit main torch into the real main-hall socket, measures the outline by its light and then records it on the map; he then lights the spare torch and hands it to Ache, who has already reached the hall. Once the hall is mapped and Ache has a torch in hand, Ache enters the east fork, moves segment by segment until he finds old caving traces midway, and after observing them marks the fork and the traces on the map; he then reaches the end foothold, sees the adjacent inaccessible mud wall, confirms there is no way through, records the end and the mud wall, and returns to the hall along the original path.
>
> While Ache explores the east fork, Ayan chooses a campsite on site in the main hall, puts down the gear, begins and completes the setup, and then records it in the log. He separately takes inventory of the carried supplies and registers them, and this inventory process also overlaps with the east-fork exploration. The hall's air is re-measured and its flow recorded as normal. Once Ache is back in the hall, the camp is ready and the supply inventory is complete, the two begin resting separately and, one night later, finish resting separately, and Ayan registers that the whole party is ready to set out. This round has no supply consumption or extra water drawing, the inventory does not fabricate quantity changes, and marks on the map must be backed by prior real observation.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** Carry over the previous Round's actual complete state without resetting holding, consumption, exploration, installation or passage. There are no cross-Round chain nodes to continue in this round.

Actual arrival, observation, state change and registration trigger separately; one successful Logic cannot replace an independent stage. Arrival may include several cell-by-cell moves, and a single write must not skip across an intermediate segment.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E031` | Ayan finishes rest and resumes action | `E031.1` | `E031.1` → `E031.1` |
| `E032` | Ache finishes rest and resumes action | `E032.1` | `E032.1` → `E032.1` |
| `E033` | Ayan reaches main_hall along existing passable adjacent passages | `E033.1` | `E033.1` → `E033.1` |
| `E034` | Ache reaches main_hall along existing passable adjacent passages | `E034.1` | `E034.1` → `E034.1` |
| `E035` | Ayan hands the Main Torch to the Main Hall Torch Socket at the same location | `E035.1` | `E035.1` → `E035.1` |
| `E036` | Ayan measures the main-hall outline at main_hall by the socket's light | `E036.1` | `E036.1` → `E036.1` |
| `E037` | Ayan adds the on-site observed main_hall to the Cave Sketch Map | `E037.1` | `E037.1` → `E037.1` |
| `E038` | Ayan lights the Spare Torch | `E038.1` | `E038.1` → `E038.1` |
| `E039` | Ayan hands the Spare Torch to Ache at the same location | `E039.1` | `E039.1` → `E039.1` |
| `E040` | Ache reaches east_fork, east_traces and east_end_pad, discovers old traces, observes the mud wall and returns to main_hall | `E040.1` → `E040.2` → `E040.3` → `E040.4` → `E040.5` → `E040.6` → `E040.7` → `E040.8` | `E040.1` → `E040.8` |
| `E041` | Ayan chooses a campsite on site at main_hall | `E041.1` | `E041.1` → `E041.1` |
| `E042` | Ayan puts down the Camp Gear at main_hall | `E042.1` | `E042.1` → `E042.1` |
| `E043` | Ayan begins setting up camp and completes camp setup | `E043.1` → `E043.2` | `E043.1` → `E043.2` |
| `E044` | Ayan registers the completion of camp setup in the Caving Log | `E044.1` | `E044.1` → `E044.1` |
| `E045` | Ayan takes inventory at main_hall to confirm the carried supplies are not lost and registers it | `E045.1` → `E045.2` | `E045.1` → `E045.2` |
| `E046` | Ayan re-measures the main-hall air flow at main_hall | `E046.1` | `E046.1` → `E046.1` |
| `E047` | Ayan registers the re-measured main-hall air flow in the Caving Log | `E047.1` | `E047.1` → `E047.1` |
| `E048` | Ayan begins rest | `E048.1` | `E048.1` → `E048.1` |
| `E049` | Ache begins rest | `E049.1` | `E049.1` → `E049.1` |
| `E050` | Ayan finishes rest and resumes action | `E050.1` | `E050.1` → `E050.1` |
| `E051` | Ache finishes rest and resumes action | `E051.1` | `E051.1` → `E051.1` |
| `E052` | Ayan registers in the Caving Log that both are ready to set out | `E052.1` | `E052.1` → `E052.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E031.1` | instant | Ayan finishes rest and resumes action | Ayan's rest ends | `CA031`: `E029.1` | The listed place, material or prior stage must already have completed successfully | `A043` + `A002` + `A003` |
| `E032.1` | instant | Ache finishes rest and resumes action | Ache's rest ends | `CA032`: `E030.1` | The listed place, material or prior stage must already have completed successfully | `A043` + `A004` + `A003` |
| `E033.1` | instant | Ayan reaches main_hall along existing passable adjacent passages | Ayan's actual holder chain is located at main_hall; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA033`: `E031.1` | The listed place, material or prior stage must already have completed successfully | `A001` + `A002` + `A003` |
| `E034.1` | instant | Ache reaches main_hall along existing passable adjacent passages | Ache's actual holder chain is located at main_hall; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA034`: `E032.1` | The listed place, material or prior stage must already have completed successfully | `A001` + `A004` + `A003` |
| `E035.1` | instant | Ayan hands the Main Torch to the Main Hall Torch Socket at the same location | The Main Torch's holder actually becomes hall_socket; no separate position cache is written | `CA035`: `E033.1` | The listed place, material or prior stage must already have completed successfully | `A039` + `A002` + `A006` + `A044` + `A003` + `A019` + `A025` |
| `E036.1` | instant | Ayan measures the main-hall outline at main_hall by the socket's light | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA036`: `E035.1` | The listed place, material or prior stage must already have completed successfully | `A005` + `A002` + `A006` + `A044` + `A003` + `A019` + `A025` |
| `E037.1` | instant | Ayan adds the on-site observed main_hall to the Cave Sketch Map | known gains the listed cells while retaining existing entries; mere Graph visibility is not treated as explored | `CA037`: `E036.1` | The listed place, material or prior stage must already have completed successfully | `A029` + `A002` + `A030` + `A003` + `A031` |
| `E038.1` | instant | Ayan lights the Spare Torch | The Spare Torch is actually lit | `CA038`: `E035.1` | The listed place, material or prior stage must already have completed successfully | `A032` + `A002` + `A007` + `A003` + `A019` + `A025` |
| `E039.1` | instant | Ayan hands the Spare Torch to Ache at the same location | The Spare Torch's holder actually becomes a_che; no separate position cache is written | `CA039`: `E038.1` + `E034.1` | The listed place, material or prior stage must already have completed successfully | `A039` + `A002` + `A007` + `A004` + `A003` + `A019` + `A025` |
| `E040.1` | start | Ache reaches east_fork along existing passable adjacent passages | Ache's actual holder chain is located at east_fork; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA040`: `E037.1` + `E039.1` | The listed place, material or prior stage must already have completed successfully | `A001` + `A004` + `A003` |
| `E040.2` | progress | Ache reaches east_traces along existing passable adjacent passages | Ache's actual holder chain is located at east_traces; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA041`: `E040.1` | The listed place, material or prior stage must already have completed successfully | `A001` + `A004` + `A003` |
| `E040.3` | progress | Ache actually discovers old caving traces at east_traces | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA042`: `E040.2` | The listed place, material or prior stage must already have completed successfully | `A005` + `A004` + `A003` |
| `E040.4` | progress | Ache adds the on-site observed east_fork and east_traces to the Cave Sketch Map | known gains the listed cells while retaining existing entries; mere Graph visibility is not treated as explored | `CA043`: `E040.3` | The listed place, material or prior stage must already have completed successfully | `A029` + `A004` + `A030` + `A003` + `A031` |
| `E040.5` | progress | Ache reaches east_end_pad along existing passable adjacent passages | Ache's actual holder chain is located at east_end_pad; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA044`: `E040.4` | The listed place, material or prior stage must already have completed successfully | `A001` + `A004` + `A003` |
| `E040.6` | progress | Ache observes the adjacent inaccessible mud wall at east_end_pad and confirms there is no way through | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA045`: `E040.5` | The listed place, material or prior stage must already have completed successfully | `A005` + `A004` + `A003` |
| `E040.7` | progress | Ache adds the on-site observed east_end_pad and east_mud_wall to the Cave Sketch Map | known gains the listed cells while retaining existing entries; mere Graph visibility is not treated as explored | `CA046`: `E040.6` | The listed place, material or prior stage must already have completed successfully | `A029` + `A004` + `A030` + `A003` + `A031` |
| `E040.8` | end | Ache reaches main_hall along existing passable adjacent passages | Ache's actual holder chain is located at main_hall; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA047`: `E040.7` | The listed place, material or prior stage must already have completed successfully | `A001` + `A004` + `A003` |
| `E041.1` | instant | Ayan chooses a campsite on site at main_hall | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA048`: `E037.1` | The listed place, material or prior stage must already have completed successfully | `A005` + `A002` + `A003` |
| `E042.1` | instant | Ayan puts down the Camp Gear at main_hall | The Camp Gear's holder actually becomes the cell main_hall | `CA049`: `E041.1` | The listed place, material or prior stage must already have completed successfully | `A034` + `A002` + `A016` + `A003` + `A023` |
| `E043.1` | start | Ayan begins setting up camp | The camp enters building | `CA050`: `E042.1` | The listed place, material or prior stage must already have completed successfully | `A045` + `A002` + `A016` + `A003` + `A023` |
| `E043.2` | end | Ayan completes camp setup | The camp is actually ready | `CA051`: `E043.1` | The listed place, material or prior stage must already have completed successfully | `A046` + `A002` + `A016` + `A003` + `A023` |
| `E044.1` | instant | Ayan registers the completion of camp setup in the Caving Log | The Caving Log's actual content retains previously valid entries and adds this one | `CA052`: `E043.2` | The listed place, material or prior stage must already have completed successfully | `A026` + `A002` + `A033` + `A003` + `A028` |
| `E045.1` | start | Ayan takes inventory at main_hall to confirm the carried supplies are not lost | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA053`: `E043.2` | The listed place, material or prior stage must already have completed successfully | `A005` + `A002` + `A012` + `A013` + `A014` + `A003` + `A022` |
| `E045.2` | end | Ayan registers that the physical supplies are complete in the Equipment Inventory Book | The Equipment Inventory Book's actual content retains previously valid entries and adds this one | `CA054`: `E045.1` | The listed place, material or prior stage must already have completed successfully | `A026` + `A002` + `A027` + `A003` + `A028` |
| `E046.1` | instant | Ayan re-measures the main-hall air flow at main_hall | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA055`: `E045.2` | The listed place, material or prior stage must already have completed successfully | `A005` + `A002` + `A003` |
| `E047.1` | instant | Ayan registers the re-measured main-hall air flow in the Caving Log | The Caving Log's actual content retains previously valid entries and adds this one | `CA056`: `E046.1` | The listed place, material or prior stage must already have completed successfully | `A026` + `A002` + `A033` + `A003` + `A028` |
| `E048.1` | instant | Ayan begins rest | Ayan rests at the main-hall camp | `CA057`: `E044.1` + `E047.1` + `E040.8` | The listed place, material or prior stage must already have completed successfully | `A042` + `A002` + `A003` |
| `E049.1` | instant | Ache begins rest | Ache rests at the main-hall camp | `CA058`: `E040.8` + `E044.1` | The listed place, material or prior stage must already have completed successfully | `A042` + `A004` + `A003` |
| `E050.1` | instant | Ayan finishes rest and resumes action | Ayan's overnight rest ends | `CA059`: `E048.1` | The listed place, material or prior stage must already have completed successfully | `A043` + `A002` + `A003` |
| `E051.1` | instant | Ache finishes rest and resumes action | Ache's overnight rest ends | `CA060`: `E049.1` | The listed place, material or prior stage must already have completed successfully | `A043` + `A004` + `A003` |
| `E052.1` | instant | Ayan registers in the Caving Log that both are ready to set out | The Caving Log's actual content retains previously valid entries and adds this one | `CA061`: `E050.1` + `E051.1` | The listed place, material or prior stage must already have completed successfully | `A026` + `A002` + `A033` + `A003` + `A028` |

Structural availability is checked on the operation_sequence axis and does not consume a Step. The Graph is preset and not listed as A; each Type/Item/Logic is created once as an A when first needed and reused in later rounds.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A043` | logic | atomic capability to finish rest and resume action | `E031.1`, `E032.1`, `E050.1`, `E051.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A044` | item | Main Hall Torch Socket | `E035.1`, `E036.1` | Round preset | Round preset | Agent constructs Item |
| `A045` | logic | atomic capability to begin setting up camp | `E043.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A046` | logic | atomic capability to complete camp setup | `E043.2` | Round preset | Agent constructs Logic | Agent constructs Logic |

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
  N_E029_1["E029.1<br/>existing event"]
  N_E030_1["E030.1<br/>existing event"]
  N_E031_1["E031.1<br/>Ayan finishes rest and resumes action"]
  N_E032_1["E032.1<br/>Ache finishes rest and resumes action"]
  N_E033_1["E033.1<br/>Ayan reaches main_hall along existing passable adjacent passages"]
  N_E034_1["E034.1<br/>Ache reaches main_hall along existing passable adjacent passages"]
  N_E035_1["E035.1<br/>Ayan hands the Main Torch to the Main Hall Torch Socket at the same location"]
  N_E036_1["E036.1<br/>Ayan measures the main-hall outline at main_hall by the socket's light"]
  N_E037_1["E037.1<br/>Ayan adds the on-site observed main_hall to the Cave Sketch Map"]
  N_E038_1["E038.1<br/>Ayan lights the Spare Torch"]
  N_E039_1["E039.1<br/>Ayan hands the Spare Torch to Ache at the same location"]
  N_E040_1["E040.1<br/>Ache reaches east_fork along existing passable adjacent passages"]
  N_E040_2["E040.2<br/>Ache reaches east_traces along existing passable adjacent passages"]
  N_E040_3["E040.3<br/>Ache actually discovers old caving traces at east_traces"]
  N_E040_4["E040.4<br/>Ache adds the on-site observed east_fork and east_traces to the Cave Sketch Map"]
  N_E040_5["E040.5<br/>Ache reaches east_end_pad along existing passable adjacent passages"]
  N_E040_6["E040.6<br/>Ache observes the adjacent inaccessible mud wall at east_end_pad and confirms there is no way through"]
  N_E040_7["E040.7<br/>Ache adds the on-site observed east_end_pad and east_mud_wall to the Cave Sketch Map"]
  N_E040_8["E040.8<br/>Ache reaches main_hall along existing passable adjacent passages"]
  N_E041_1["E041.1<br/>Ayan chooses a campsite on site at main_hall"]
  N_E042_1["E042.1<br/>Ayan puts down the Camp Gear at main_hall"]
  N_E043_1["E043.1<br/>Ayan begins setting up camp"]
  N_E043_2["E043.2<br/>Ayan completes camp setup"]
  N_E044_1["E044.1<br/>Ayan registers the completion of camp setup in the Caving Log"]
  N_E045_1["E045.1<br/>Ayan takes inventory at main_hall to confirm the carried supplies are not lost"]
  N_E045_2["E045.2<br/>Ayan registers that the physical supplies are complete in the Equipment Inventory Book"]
  N_E046_1["E046.1<br/>Ayan re-measures the main-hall air flow at main_hall"]
  N_E047_1["E047.1<br/>Ayan registers the re-measured main-hall air flow in the Caving Log"]
  N_E048_1["E048.1<br/>Ayan begins rest"]
  N_E049_1["E049.1<br/>Ache begins rest"]
  N_E050_1["E050.1<br/>Ayan finishes rest and resumes action"]
  N_E051_1["E051.1<br/>Ache finishes rest and resumes action"]
  N_E052_1["E052.1<br/>Ayan registers in the Caving Log that both are ready to set out"]
  N_E029_1 --> N_E031_1
  N_E030_1 --> N_E032_1
  N_E031_1 --> N_E033_1
  N_E032_1 --> N_E034_1
  N_E033_1 --> N_E035_1
  N_E034_1 --> N_E039_1
  N_E035_1 --> N_E036_1
  N_E035_1 --> N_E038_1
  N_E036_1 --> N_E037_1
  N_E037_1 --> N_E040_1
  N_E037_1 --> N_E041_1
  N_E038_1 --> N_E039_1
  N_E039_1 --> N_E040_1
  N_E040_1 --> N_E040_2
  N_E040_2 --> N_E040_3
  N_E040_3 --> N_E040_4
  N_E040_4 --> N_E040_5
  N_E040_5 --> N_E040_6
  N_E040_6 --> N_E040_7
  N_E040_7 --> N_E040_8
  N_E040_8 --> N_E048_1
  N_E040_8 --> N_E049_1
  N_E041_1 --> N_E042_1
  N_E042_1 --> N_E043_1
  N_E043_1 --> N_E043_2
  N_E043_2 --> N_E044_1
  N_E043_2 --> N_E045_1
  N_E044_1 --> N_E048_1
  N_E044_1 --> N_E049_1
  N_E045_1 --> N_E045_2
  N_E045_2 --> N_E046_1
  N_E046_1 --> N_E047_1
  N_E047_1 --> N_E048_1
  N_E048_1 --> N_E050_1
  N_E049_1 --> N_E051_1
  N_E050_1 --> N_E052_1
  N_E051_1 --> N_E052_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC002` | overlaps | `E040.1` | `E040.8` | `E043.1` | `E043.2` |
| `CC003` | overlaps | `E040.1` | `E040.8` | `E045.1` | `E045.2` |

## Assets and Presentation Breakdown

Neutral identity assets do not bake in lit, built, known or completed states. Records are not located; carried objects have a unique holder. Logic, root and first-level block assets are all null.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A002` | a_yan | Ayan | Assets/objects/Li/traveler.json |
| `A003` | type_person | Caver | Assets/objects/Li/traveler.json |
| `A004` | a_che | Ache | Assets/objects/Li/traveler.json |
| `A006` | main_torch | Main Torch | Assets/objects/Li/torch.json |
| `A044` | hall_socket | Main Hall Torch Socket | Assets/objects/Li/marker.json |
| `A019` | type_torch | Refuelable Caver's Torch | Assets/objects/Li/torch.json |
| `A025` | type_fixture | Fixed Socket, Natural Rock Ring and Permanent Marker | Assets/objects/Li/marker.json |
| `A030` | cave_map | Cave Sketch Map | Assets/objects/Li/document.json |
| `A031` | type_map_type | Cave Sketch Map | Assets/objects/Li/document.json |
| `A007` | spare_torch | Spare Torch | Assets/objects/Li/torch.json |
| `A016` | camp | Camp Gear | Assets/objects/Li/tent.json |
| `A023` | type_camp_type | Foldable Camp Gear | Assets/objects/Li/tent.json |
| `A033` | cave_log | Caving Log | Assets/objects/Li/document.json |
| `A028` | type_record | Caving Record Document | Assets/objects/Li/document.json |
| `A012` | food | Party Rations | Assets/objects/Li/supply_sack.json |
| `A013` | water | Party Water | Assets/objects/Li/supply_sack.json |
| `A014` | fuel_pack | Spare Torch Refuel Pack | Assets/objects/Li/supply_sack.json |
| `A022` | type_stock | Carried Independent Supply Batch | Assets/objects/Li/supply_sack.json |
| `A027` | equipment_book | Equipment Inventory Book | Assets/objects/Li/document.json |
