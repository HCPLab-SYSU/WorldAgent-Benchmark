# Round 4 Details

## Round Input

> # Round 4: Air Vent and Wind
>
> The two carry their gear along the west-bank passage and arrive at the inner air vent. Ayan looks back along the ventilation passage and confirms on site the vent and the outside ventilation direction, maps them and then separately records the exit direction. The rubble blockage has not yet been cleared, and seeing the outside direction does not mean they may leave the cave. Ayan fixes the main torch to the real vent socket, freeing both hands; at the same moment, Ache discovers the adjacent alcove branch entrance at the vent and separately marks this distantly viewed entrance on the map.
>
> At the same spot Ayan checks the spare torch in Ache's hands, consumes the only spare refuel pack, and then completes the torch refueling; he readies his own rubble-clearing tool in place and checks the coiled recovered rope rig together with Ache. The two begin resting separately, sharing two portions of rations and drinking two portions of their own water, with rations going from six portions to four and water from four portions to two, and the food and drink are recorded separately in the book. The two finish resting separately, and Ayan again measures the wind direction and airflow and records it. The wind is still strong and the lull interval has not yet occurred or been recorded, so no one may clear the rubble at the vent.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** Carry over the previous Round's actual complete state without resetting holding, consumption, exploration, installation or passage. There are no cross-Round chain nodes to continue in this round.

Actual arrival, observation, state change and registration trigger separately; one successful Logic cannot replace an independent stage. Arrival may include several cell-by-cell moves, and a single write must not skip across an intermediate segment.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E094` | Ayan reaches air_vent along existing passable adjacent passages | `E094.1` | `E094.1` → `E094.1` |
| `E095` | Ache reaches air_vent along existing passable adjacent passages | `E095.1` | `E095.1` → `E095.1` |
| `E096` | Ayan confirms on site the vent and the outside ventilation direction at air_vent, but the rubble still blocks the way | `E096.1` | `E096.1` → `E096.1` |
| `E097` | Ayan adds the on-site observed vent_lane and air_vent to the Cave Sketch Map | `E097.1` | `E097.1` → `E097.1` |
| `E098` | Ayan registers in the Caving Log the outside ventilation and exit direction, and that exiting is not yet possible | `E098.1` | `E098.1` → `E098.1` |
| `E099` | Ayan hands the Main Torch to the Vent Torch Socket at the same location | `E099.1` | `E099.1` → `E099.1` |
| `E100` | Ache discovers the adjacent alcove branch entrance at air_vent | `E100.1` | `E100.1` → `E100.1` |
| `E101` | Ache adds the on-site observed alcove_entry (entrance distant view only) to the Cave Sketch Map | `E101.1` | `E101.1` → `E101.1` |
| `E102` | Ayan checks at air_vent that the Spare Torch in Ache's hands is currently usable | `E102.1` | `E102.1` → `E102.1` |
| `E103` | Ayan updates the remaining quantity of the Spare Torch Refuel Pack after consumption | `E103.1` | `E103.1` → `E103.1` |
| `E104` | Ayan completes torch refueling on the Spare Torch | `E104.1` | `E104.1` → `E104.1` |
| `E105` | Ayan readies the Rubble-Clearing Tool in place | `E105.1` | `E105.1` → `E105.1` |
| `E106` | Ayan checks together with Ache at air_vent that the recovered rope rig is coiled and held by Ache | `E106.1` | `E106.1` → `E106.1` |
| `E107` | Ayan begins rest | `E107.1` | `E107.1` → `E107.1` |
| `E108` | Ache begins rest | `E108.1` | `E108.1` → `E108.1` |
| `E109` | Ayan updates the remaining quantity of Party Rations after consumption | `E109.1` | `E109.1` → `E109.1` |
| `E110` | Ayan updates the remaining quantity of Party Water after consumption | `E110.1` | `E110.1` → `E110.1` |
| `E111` | Ayan registers the vent rest, food and drink, and actual remaining quantities in the Caving Log | `E111.1` | `E111.1` → `E111.1` |
| `E112` | Ayan finishes rest and resumes action | `E112.1` | `E112.1` → `E112.1` |
| `E113` | Ache finishes rest and resumes action | `E113.1` | `E113.1` → `E113.1` |
| `E114` | Ayan re-measures the vent wind direction and airflow at air_vent, and the wind is still strong | `E114.1` | `E114.1` → `E114.1` |
| `E115` | Ayan registers the wind direction and that there is still no lull window in the Caving Log | `E115.1` | `E115.1` → `E115.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E094.1` | instant | Ayan reaches air_vent along existing passable adjacent passages | Ayan's actual holder chain is located at air_vent; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA107`: `E093.1` | The listed place, material or prior stage must already have completed successfully | `A001` + `A002` + `A003` |
| `E095.1` | instant | Ache reaches air_vent along existing passable adjacent passages | Ache's actual holder chain is located at air_vent; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA108`: `E093.1` | The listed place, material or prior stage must already have completed successfully | `A001` + `A004` + `A003` |
| `E096.1` | instant | Ayan confirms on site the vent and the outside ventilation direction at air_vent, but the rubble still blocks the way | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA109`: `E094.1` | The listed place, material or prior stage must already have completed successfully | `A005` + `A002` + `A059` + `A060` + `A003` + `A061` |
| `E097.1` | instant | Ayan adds the on-site observed vent_lane and air_vent to the Cave Sketch Map | known gains the listed cells while retaining existing entries; mere Graph visibility is not treated as explored | `CA110`: `E096.1` | The listed place, material or prior stage must already have completed successfully | `A029` + `A002` + `A030` + `A003` + `A031` |
| `E098.1` | instant | Ayan registers in the Caving Log the outside ventilation and exit direction, and that exiting is not yet possible | The Caving Log's actual content retains previously valid entries and adds this one | `CA111`: `E097.1` | The listed place, material or prior stage must already have completed successfully | `A026` + `A002` + `A033` + `A003` + `A028` |
| `E099.1` | instant | Ayan hands the Main Torch to the Vent Torch Socket at the same location | The Main Torch's holder actually becomes vent_socket; no separate position cache is written | `CA112`: `E098.1` | The listed place, material or prior stage must already have completed successfully | `A039` + `A002` + `A006` + `A062` + `A003` + `A019` + `A025` |
| `E100.1` | instant | Ache discovers the adjacent alcove branch entrance at air_vent | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA113`: `E095.1` + `E098.1` | The listed place, material or prior stage must already have completed successfully | `A005` + `A004` + `A003` |
| `E101.1` | instant | Ache adds the on-site observed alcove_entry (entrance distant view only) to the Cave Sketch Map | known gains the listed cells while retaining existing entries; mere Graph visibility is not treated as explored | `CA114`: `E100.1` | The listed place, material or prior stage must already have completed successfully | `A029` + `A004` + `A030` + `A003` + `A031` |
| `E102.1` | instant | Ayan checks at air_vent that the Spare Torch in Ache's hands is currently usable | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA115`: `E099.1` + `E095.1` | The listed place, material or prior stage must already have completed successfully | `A005` + `A002` + `A007` + `A004` + `A003` + `A019` + `A025` |
| `E103.1` | instant | Ayan updates the remaining quantity of the Spare Torch Refuel Pack after consumption | One refuel pack is actually used up, quantity 1→0 | `CA116`: `E102.1` | The listed place, material or prior stage must already have completed successfully | `A058` + `A002` + `A014` + `A003` + `A022` |
| `E104.1` | instant | Ayan completes torch refueling on the Spare Torch | The Spare Torch fuel=refilled | `CA117`: `E103.1` | The listed place, material or prior stage must already have completed successfully | `A063` + `A002` + `A007` + `A014` + `A004` + `A003` + `A019` + `A022` + `A025` |
| `E105.1` | instant | Ayan readies the Rubble-Clearing Tool in place | The Rubble-Clearing Tool is readied in place | `CA118`: `E104.1` | The listed place, material or prior stage must already have completed successfully | `A064` + `A002` + `A015` + `A003` + `A021` |
| `E106.1` | instant | Ayan checks together with Ache at air_vent that the recovered rope rig is coiled and held by Ache | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA119`: `E105.1` | The listed place, material or prior stage must already have completed successfully | `A005` + `A002` + `A009` + `A004` + `A003` + `A020` |
| `E107.1` | instant | Ayan begins rest | Ayan begins resting on the inner side of the vent | `CA120`: `E106.1` | The listed place, material or prior stage must already have completed successfully | `A042` + `A002` + `A003` |
| `E108.1` | instant | Ache begins rest | Ache begins resting on the inner side of the vent | `CA121`: `E101.1` + `E104.1` | The listed place, material or prior stage must already have completed successfully | `A042` + `A004` + `A003` |
| `E109.1` | instant | Ayan updates the remaining quantity of Party Rations after consumption | The two eat 2 portions, Party Rations 6→4 | `CA122`: `E107.1` + `E108.1` | The listed place, material or prior stage must already have completed successfully | `A058` + `A002` + `A012` + `A003` + `A022` |
| `E110.1` | instant | Ayan updates the remaining quantity of Party Water after consumption | The two drink 2 portions, Party Water 4→2 | `CA123`: `E109.1` | The listed place, material or prior stage must already have completed successfully | `A058` + `A002` + `A013` + `A003` + `A022` |
| `E111.1` | instant | Ayan registers the vent rest, food and drink, and actual remaining quantities in the Caving Log | The Caving Log's actual content retains previously valid entries and adds this one | `CA124`: `E110.1` | The listed place, material or prior stage must already have completed successfully | `A026` + `A002` + `A033` + `A003` + `A028` |
| `E112.1` | instant | Ayan finishes rest and resumes action | Ayan's rest ends | `CA125`: `E111.1` | The listed place, material or prior stage must already have completed successfully | `A043` + `A002` + `A003` |
| `E113.1` | instant | Ache finishes rest and resumes action | Ache's rest ends | `CA126`: `E111.1` | The listed place, material or prior stage must already have completed successfully | `A043` + `A004` + `A003` |
| `E114.1` | instant | Ayan re-measures the vent wind direction and airflow at air_vent, and the wind is still strong | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA127`: `E112.1` | The listed place, material or prior stage must already have completed successfully | `A005` + `A002` + `A060` + `A003` + `A061` |
| `E115.1` | instant | Ayan registers the wind direction and that there is still no lull window in the Caving Log | The Caving Log's actual content retains previously valid entries and adds this one | `CA128`: `E114.1` | The listed place, material or prior stage must already have completed successfully | `A026` + `A002` + `A033` + `A003` + `A028` |

Structural availability is checked on the operation_sequence axis and does not consume a Step. The Graph is preset and not listed as A; each Type/Item/Logic is created once as an A when first needed and reused in later rounds.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A059` | item | Vent Blocking Rubble | `E096.1` | Round preset | Round preset | Agent constructs Item |
| `A060` | item | Vent Wind | `E096.1`, `E114.1` | Round preset | Round preset | Agent constructs Item |
| `A061` | type | Rubble or Wind Environment | `E096.1`, `E114.1` | Round preset | Round preset | Agent constructs Type |
| `A062` | item | Vent Torch Socket | `E099.1` | Round preset | Round preset | Agent constructs Item |
| `A063` | logic | atomic capability to complete torch refueling | `E104.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A064` | logic | atomic capability to ready the specified tool in place | `E105.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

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
  N_E093_1["E093.1<br/>existing event"]
  N_E094_1["E094.1<br/>Ayan reaches air_vent along existing passable adjacent passages"]
  N_E095_1["E095.1<br/>Ache reaches air_vent along existing passable adjacent passages"]
  N_E096_1["E096.1<br/>Ayan confirms on site the vent and the outside ventilation direction at air_vent, but the rubble still blocks the way"]
  N_E097_1["E097.1<br/>Ayan adds the on-site observed vent_lane and air_vent to the Cave Sketch Map"]
  N_E098_1["E098.1<br/>Ayan registers in the Caving Log the outside ventilation and exit direction, and that exiting is not yet possible"]
  N_E099_1["E099.1<br/>Ayan hands the Main Torch to the Vent Torch Socket at the same location"]
  N_E100_1["E100.1<br/>Ache discovers the adjacent alcove branch entrance at air_vent"]
  N_E101_1["E101.1<br/>Ache adds the on-site observed alcove_entry (entrance distant view only) to the Cave Sketch Map"]
  N_E102_1["E102.1<br/>Ayan checks at air_vent that the Spare Torch in Ache's hands is currently usable"]
  N_E103_1["E103.1<br/>Ayan updates the remaining quantity of the Spare Torch Refuel Pack after consumption"]
  N_E104_1["E104.1<br/>Ayan completes torch refueling on the Spare Torch"]
  N_E105_1["E105.1<br/>Ayan readies the Rubble-Clearing Tool in place"]
  N_E106_1["E106.1<br/>Ayan checks together with Ache at air_vent that the recovered rope rig is coiled and held by Ache"]
  N_E107_1["E107.1<br/>Ayan begins rest"]
  N_E108_1["E108.1<br/>Ache begins rest"]
  N_E109_1["E109.1<br/>Ayan updates the remaining quantity of Party Rations after consumption"]
  N_E110_1["E110.1<br/>Ayan updates the remaining quantity of Party Water after consumption"]
  N_E111_1["E111.1<br/>Ayan registers the vent rest, food and drink, and actual remaining quantities in the Caving Log"]
  N_E112_1["E112.1<br/>Ayan finishes rest and resumes action"]
  N_E113_1["E113.1<br/>Ache finishes rest and resumes action"]
  N_E114_1["E114.1<br/>Ayan re-measures the vent wind direction and airflow at air_vent, and the wind is still strong"]
  N_E115_1["E115.1<br/>Ayan registers the wind direction and that there is still no lull window in the Caving Log"]
  N_E093_1 --> N_E094_1
  N_E093_1 --> N_E095_1
  N_E094_1 --> N_E096_1
  N_E095_1 --> N_E100_1
  N_E095_1 --> N_E102_1
  N_E096_1 --> N_E097_1
  N_E097_1 --> N_E098_1
  N_E098_1 --> N_E099_1
  N_E098_1 --> N_E100_1
  N_E099_1 --> N_E102_1
  N_E100_1 --> N_E101_1
  N_E101_1 --> N_E108_1
  N_E102_1 --> N_E103_1
  N_E103_1 --> N_E104_1
  N_E104_1 --> N_E105_1
  N_E104_1 --> N_E108_1
  N_E105_1 --> N_E106_1
  N_E106_1 --> N_E107_1
  N_E107_1 --> N_E109_1
  N_E108_1 --> N_E109_1
  N_E109_1 --> N_E110_1
  N_E110_1 --> N_E111_1
  N_E111_1 --> N_E112_1
  N_E111_1 --> N_E113_1
  N_E112_1 --> N_E114_1
  N_E114_1 --> N_E115_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC005` | starts_together | `E099.1` | `E099.1` | `E100.1` | `E100.1` |

## Assets and Presentation Breakdown

Neutral identity assets do not bake in lit, built, known or completed states. Records are not located; carried objects have a unique holder. Logic, root and first-level block assets are all null.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A002` | a_yan | Ayan | Assets/objects/Li/traveler.json |
| `A003` | type_person | Caver | Assets/objects/Li/traveler.json |
| `A004` | a_che | Ache | Assets/objects/Li/traveler.json |
| `A059` | rubble | Vent Blocking Rubble | Assets/objects/Li/marker.json |
| `A060` | wind | Vent Wind | Assets/objects/Li/marker.json |
| `A061` | type_hazard | Rubble or Wind Environment | Assets/objects/Li/marker.json |
| `A030` | cave_map | Cave Sketch Map | Assets/objects/Li/document.json |
| `A031` | type_map_type | Cave Sketch Map | Assets/objects/Li/document.json |
| `A033` | cave_log | Caving Log | Assets/objects/Li/document.json |
| `A028` | type_record | Caving Record Document | Assets/objects/Li/document.json |
| `A006` | main_torch | Main Torch | Assets/objects/Li/torch.json |
| `A062` | vent_socket | Vent Torch Socket | Assets/objects/Li/marker.json |
| `A019` | type_torch | Refuelable Caver's Torch | Assets/objects/Li/torch.json |
| `A025` | type_fixture | Fixed Socket, Natural Rock Ring and Permanent Marker | Assets/objects/Li/marker.json |
| `A007` | spare_torch | Spare Torch | Assets/objects/Li/torch.json |
| `A014` | fuel_pack | Spare Torch Refuel Pack | Assets/objects/Li/supply_sack.json |
| `A022` | type_stock | Carried Independent Supply Batch | Assets/objects/Li/supply_sack.json |
| `A015` | clearing_tool | Rubble-Clearing Tool | Assets/objects/Li/marker.json |
| `A021` | type_tool | Portable Caver's Tool | Assets/objects/Li/marker.json |
| `A009` | crossing_rope | Independent Retrievable Crevasse-Crossing Rope | Assets/objects/Li/rope.json |
| `A020` | type_rope | Guide Rope and Independent Crevasse Rope | Assets/objects/Li/rope.json |
| `A012` | food | Party Rations | Assets/objects/Li/supply_sack.json |
| `A013` | water | Party Water | Assets/objects/Li/supply_sack.json |
