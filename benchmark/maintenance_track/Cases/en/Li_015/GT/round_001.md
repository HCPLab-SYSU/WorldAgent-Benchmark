# Round 1 Details

## Round Input

> # Round 1: Assembly and Cave Entry
>
> Ayan and Ache arrive at the outer slope of the Echo Cave mouth from the approach trail along adjacent slope paths. The two take inventory on the spot, and Ayan registers the list in the inventory book: the main torch, the spare torch, a long guide rope together with another independent retrievable crevasse-crossing rope rig, two pitons, the rubble-clearing tool, the camp gear, and six portions of rations, six portions of clean water, and one spare refuel pack; Ache also carries an empty sample bottle and blank rubbing paper. Both torches are initially unlit and carried by Ayan; the log and the to-be-filled sketch map are independent records and do not mean the cave has already been explored.
>
> Ayan surveys the outer slope and maps it; the two then reach the cave mouth, where Ayan carefully measures the mouth's outline and orientation and maps it, and after lighting the main torch he separately registers the start of the cave survey. He puts the long guide rope down at the cave mouth and begins deploying it, completes the cave-mouth end fixing, and lays the rope tail along the entrance passage to the antechamber. This guide rope is meant to stay permanently as a retreat route and is by no means the crevasse-crossing rope to be taken away later. On the inner side of the cave mouth he first actually leaves a return marker, then records the marker on the sketch map.
>
> Once the retreat route is set, Ayan goes first and Ache follows, moving cell by cell through the entrance mid passage to the antechamber, and must not skip across the intermediate passage in one step. After both arrive, Ayan observes the antechamber's air temperature while Ache checks the two pitons and the reachable guide-rope tail in the antechamber, the two independent observations happening at exactly the same moment. The steady air-flow temperature is registered separately; the antechamber's outline is mapped only after it is actually measured. Ayan hands the two pitons to Ache one by one, the spare torch stays in his own hands, and the distribution is recorded separately. After the antechamber is fully surveyed, Ayan begins writing the first-day log, enters the itinerary, and then finishes writing; the two begin their first night's rest separately. All movement must follow the real passages cell by cell, on-site observation and later mapping are kept separate, and unobserved places must not be written as known by guesswork.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** Start from this difficulty's Initial; there are no cross-Round chain nodes to continue in this round.

Actual arrival, observation, state change and registration trigger separately; one successful Logic cannot replace an independent stage. Arrival may include several cell-by-cell moves, and a single write must not skip across an intermediate segment.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | Ayan reaches entry_slope along existing passable adjacent passages | `E001.1` | `E001.1` → `E001.1` |
| `E002` | Ache reaches entry_slope along existing passable adjacent passages | `E002.1` | `E002.1` → `E002.1` |
| `E003` | Ayan checks at entry_slope the two torches, the two different rope rigs, the two pitons, rations and water, fuel, the rubble-clearing tool, the camp pack, the sample bottle and the rubbing paper | `E003.1` | `E003.1` → `E003.1` |
| `E004` | Ayan registers the equipment list with 6 portions of water, 6 portions of rations and 1 spare refuel pack in the Equipment Inventory Book | `E004.1` | `E004.1` → `E004.1` |
| `E005` | Ayan surveys the slope direction at entry_slope | `E005.1` | `E005.1` → `E005.1` |
| `E006` | Ayan adds the on-site observed entry_slope to the Cave Sketch Map | `E006.1` | `E006.1` → `E006.1` |
| `E007` | Ayan reaches cave_mouth along existing passable adjacent passages | `E007.1` | `E007.1` → `E007.1` |
| `E008` | Ache reaches cave_mouth along existing passable adjacent passages | `E008.1` | `E008.1` → `E008.1` |
| `E009` | Ayan carefully measures the cave-mouth outline and orientation at cave_mouth | `E009.1` | `E009.1` → `E009.1` |
| `E010` | Ayan adds the on-site observed cave_mouth to the Cave Sketch Map | `E010.1` | `E010.1` → `E010.1` |
| `E011` | Ayan lights the Main Torch | `E011.1` | `E011.1` → `E011.1` |
| `E012` | Ayan registers in the Caving Log that the Main Torch is lit and he is ready to enter the cave | `E012.1` | `E012.1` → `E012.1` |
| `E013` | Ayan puts down the Cave-Mouth Guide Rope at cave_mouth | `E013.1` | `E013.1` → `E013.1` |
| `E014` | Ayan begins deploying the Cave-Mouth Guide Rope | `E014.1` | `E014.1` → `E014.1` |
| `E015` | Ayan completes the actual fixing of the Cave-Mouth Guide Rope | `E015.1` | `E015.1` → `E015.1` |
| `E016` | Ayan actually leaves the Cave-Mouth Return Marker | `E016.1` | `E016.1` → `E016.1` |
| `E017` | Ayan registers the actual position of the Cave-Mouth Return Marker in the Cave Sketch Map | `E017.1` | `E017.1` → `E017.1` |
| `E018` | Ayan reaches mouth_alcove along existing passable adjacent passages | `E018.1` | `E018.1` → `E018.1` |
| `E019` | Ache reaches mouth_alcove along existing passable adjacent passages | `E019.1` | `E019.1` → `E019.1` |
| `E020` | Ayan observes the air temperature at mouth_alcove | `E020.1` | `E020.1` → `E020.1` |
| `E021` | Ache checks at mouth_alcove the two pitons carried at the same location and the reachable guide-rope tail in the antechamber | `E021.1` | `E021.1` → `E021.1` |
| `E022` | Ayan registers the steady antechamber air-flow temperature in the Caving Log | `E022.1` | `E022.1` → `E022.1` |
| `E023` | Ayan measures the antechamber outline at mouth_alcove | `E023.1` | `E023.1` → `E023.1` |
| `E024` | Ayan adds the on-site observed mouth_alcove to the Cave Sketch Map | `E024.1` | `E024.1` → `E024.1` |
| `E025` | Ayan hands the East-Side First Piton to Ache at the same location | `E025.1` | `E025.1` → `E025.1` |
| `E026` | Ayan hands the East-Side Second Piton to Ache at the same location | `E026.1` | `E026.1` → `E026.1` |
| `E027` | Ache registers in the Equipment Inventory Book that both pitons belong to Ache, the Spare Torch still belongs to Ayan, and the guide rope stays at the cave mouth | `E027.1` | `E027.1` → `E027.1` |
| `E028` | Ayan begins writing the Caving Log, registers the first-day actual itinerary, and finishes writing | `E028.1` → `E028.2` → `E028.3` | `E028.1` → `E028.3` |
| `E029` | Ayan begins rest | `E029.1` | `E029.1` → `E029.1` |
| `E030` | Ache begins rest | `E030.1` | `E030.1` → `E030.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | instant | Ayan reaches entry_slope along existing passable adjacent passages | Ayan's actual holder chain is located at entry_slope; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | — | — | `A001` + `A002` + `A003` |
| `E002.1` | instant | Ache reaches entry_slope along existing passable adjacent passages | Ache's actual holder chain is located at entry_slope; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | — | — | `A001` + `A004` + `A003` |
| `E003.1` | instant | Ayan checks at entry_slope the two torches, the two different rope rigs, the two pitons, rations and water, fuel, the rubble-clearing tool, the camp pack, the sample bottle and the rubbing paper | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA001`: `E001.1` + `E002.1` | The listed place, material or prior stage must already have completed successfully | `A005` + `A002` + `A006` + `A007` + `A008` + `A009` + `A010` + `A011` + `A012` + `A013` + `A014` + `A015` + `A016` + `A017` + `A018` + `A004` + `A003` + `A019` + `A020` + `A021` + `A022` + `A023` + `A024` + `A025` |
| `E004.1` | instant | Ayan registers the equipment list with 6 portions of water, 6 portions of rations and 1 spare refuel pack in the Equipment Inventory Book | The Equipment Inventory Book's actual content retains previously valid entries and adds this one | `CA002`: `E003.1` | The listed place, material or prior stage must already have completed successfully | `A026` + `A002` + `A027` + `A003` + `A028` |
| `E005.1` | instant | Ayan surveys the slope direction at entry_slope | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA003`: `E004.1` | The listed place, material or prior stage must already have completed successfully | `A005` + `A002` + `A003` |
| `E006.1` | instant | Ayan adds the on-site observed entry_slope to the Cave Sketch Map | known gains the listed cells while retaining existing entries; mere Graph visibility is not treated as explored | `CA004`: `E005.1` | The listed place, material or prior stage must already have completed successfully | `A029` + `A002` + `A030` + `A003` + `A031` |
| `E007.1` | instant | Ayan reaches cave_mouth along existing passable adjacent passages | Ayan's actual holder chain is located at cave_mouth; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA005`: `E006.1` | The listed place, material or prior stage must already have completed successfully | `A001` + `A002` + `A003` |
| `E008.1` | instant | Ache reaches cave_mouth along existing passable adjacent passages | Ache's actual holder chain is located at cave_mouth; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA006`: `E006.1` | The listed place, material or prior stage must already have completed successfully | `A001` + `A004` + `A003` |
| `E009.1` | instant | Ayan carefully measures the cave-mouth outline and orientation at cave_mouth | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA007`: `E007.1` | The listed place, material or prior stage must already have completed successfully | `A005` + `A002` + `A003` |
| `E010.1` | instant | Ayan adds the on-site observed cave_mouth to the Cave Sketch Map | known gains the listed cells while retaining existing entries; mere Graph visibility is not treated as explored | `CA008`: `E009.1` | The listed place, material or prior stage must already have completed successfully | `A029` + `A002` + `A030` + `A003` + `A031` |
| `E011.1` | instant | Ayan lights the Main Torch | Main Torch lit=true, still held by Ayan | `CA009`: `E010.1` | The listed place, material or prior stage must already have completed successfully | `A032` + `A002` + `A006` + `A003` + `A019` + `A025` |
| `E012.1` | instant | Ayan registers in the Caving Log that the Main Torch is lit and he is ready to enter the cave | The Caving Log's actual content retains previously valid entries and adds this one | `CA010`: `E011.1` | The listed place, material or prior stage must already have completed successfully | `A026` + `A002` + `A033` + `A003` + `A028` |
| `E013.1` | instant | Ayan puts down the Cave-Mouth Guide Rope at cave_mouth | The Cave-Mouth Guide Rope's holder actually becomes the cell cave_mouth | `CA011`: `E012.1` | The listed place, material or prior stage must already have completed successfully | `A034` + `A002` + `A008` + `A003` + `A020` |
| `E014.1` | instant | Ayan begins deploying the Cave-Mouth Guide Rope | The guide rope is being deployed | `CA012`: `E013.1` | The listed place, material or prior stage must already have completed successfully | `A035` + `A002` + `A008` + `A003` + `A020` |
| `E015.1` | instant | Ayan completes the actual fixing of the Cave-Mouth Guide Rope | The guide rope's cave-mouth end is fixed, its other end runs along the entrance passage to the antechamber, and the rope body's holder stays at the cave mouth | `CA013`: `E014.1` | The listed place, material or prior stage must already have completed successfully | `A036` + `A002` + `A008` + `A003` + `A020` |
| `E016.1` | instant | Ayan actually leaves the Cave-Mouth Return Marker | The marker on the inner side of the cave mouth is actually left | `CA014`: `E015.1` | The listed place, material or prior stage must already have completed successfully | `A037` + `A002` + `A038` + `A003` + `A025` |
| `E017.1` | instant | Ayan registers the actual position of the Cave-Mouth Return Marker in the Cave Sketch Map | The Cave Sketch Map's actual content retains previously valid entries and adds this one | `CA015`: `E016.1` | The listed place, material or prior stage must already have completed successfully | `A026` + `A002` + `A030` + `A003` + `A031` |
| `E018.1` | instant | Ayan reaches mouth_alcove along existing passable adjacent passages | Ayan's actual holder chain is located at mouth_alcove; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA016`: `E017.1` | The listed place, material or prior stage must already have completed successfully | `A001` + `A002` + `A003` |
| `E019.1` | instant | Ache reaches mouth_alcove along existing passable adjacent passages | Ache's actual holder chain is located at mouth_alcove; each cell-to-cell move triggers independently and does not cross an intermediate cell in one jump | `CA017`: `E018.1` + `E008.1` | The listed place, material or prior stage must already have completed successfully | `A001` + `A004` + `A003` |
| `E020.1` | instant | Ayan observes the air temperature at mouth_alcove | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA018`: `E018.1` | The listed place, material or prior stage must already have completed successfully | `A005` + `A002` + `A003` |
| `E021.1` | instant | Ache checks at mouth_alcove the two pitons carried at the same location and the reachable guide-rope tail in the antechamber | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA019`: `E019.1` | The listed place, material or prior stage must already have completed successfully | `A005` + `A004` + `A010` + `A011` + `A008` + `A002` + `A003` + `A021` + `A020` |
| `E022.1` | instant | Ayan registers the steady antechamber air-flow temperature in the Caving Log | The Caving Log's actual content retains previously valid entries and adds this one | `CA020`: `E020.1` | The listed place, material or prior stage must already have completed successfully | `A026` + `A002` + `A033` + `A003` + `A028` |
| `E023.1` | instant | Ayan measures the antechamber outline at mouth_alcove | The described observation/comparison actually happens, without simultaneously writing records or verification state | `CA021`: `E022.1` | The listed place, material or prior stage must already have completed successfully | `A005` + `A002` + `A003` |
| `E024.1` | instant | Ayan adds the on-site observed mouth_alcove to the Cave Sketch Map | known gains the listed cells while retaining existing entries; mere Graph visibility is not treated as explored | `CA022`: `E023.1` | The listed place, material or prior stage must already have completed successfully | `A029` + `A002` + `A030` + `A003` + `A031` |
| `E025.1` | instant | Ayan hands the East-Side First Piton to Ache at the same location | The East-Side First Piton's holder actually becomes a_che; no separate position cache is written | `CA023`: `E021.1` | The listed place, material or prior stage must already have completed successfully | `A039` + `A002` + `A010` + `A004` + `A003` + `A021` |
| `E026.1` | instant | Ayan hands the East-Side Second Piton to Ache at the same location | The East-Side Second Piton's holder actually becomes a_che; no separate position cache is written | `CA024`: `E025.1` | The listed place, material or prior stage must already have completed successfully | `A039` + `A002` + `A011` + `A004` + `A003` + `A021` |
| `E027.1` | instant | Ache registers in the Equipment Inventory Book that both pitons belong to Ache, the Spare Torch still belongs to Ayan, and the guide rope stays at the cave mouth | The Equipment Inventory Book's actual content retains previously valid entries and adds this one | `CA025`: `E026.1` | The listed place, material or prior stage must already have completed successfully | `A026` + `A004` + `A027` + `A003` + `A028` |
| `E028.1` | start | Ayan begins writing the Caving Log | The first-day log phase=writing | `CA026`: `E024.1` | The listed place, material or prior stage must already have completed successfully | `A040` + `A002` + `A033` + `A003` + `A028` |
| `E028.2` | progress | Ayan registers the first-day actual itinerary in the Caving Log | The Caving Log's actual content retains previously valid entries and adds this one | `CA027`: `E028.1` | The listed place, material or prior stage must already have completed successfully | `A026` + `A002` + `A033` + `A003` + `A028` |
| `E028.3` | end | Ayan finishes writing the Caving Log | The first-day log is written | `CA028`: `E028.2` | The listed place, material or prior stage must already have completed successfully | `A041` + `A002` + `A033` + `A003` + `A028` |
| `E029.1` | instant | Ayan begins rest | Ayan begins the night's rest in the antechamber | `CA029`: `E028.3` | The listed place, material or prior stage must already have completed successfully | `A042` + `A002` + `A003` |
| `E030.1` | instant | Ache begins rest | Ache begins the night's rest in the antechamber | `CA030`: `E027.1` | The listed place, material or prior stage must already have completed successfully | `A042` + `A004` + `A003` |

Structural availability is checked on the operation_sequence axis and does not consume a Step. The Graph is preset and not listed as A; each Type/Item/Logic is created once as an A when first needed and reused in later rounds.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | logic | atomic capability to move one entity along a passable adjacent connection | `E001.1`, `E002.1`, `E007.1`, `E008.1`, `E018.1`, `E019.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A002` | item | Ayan | `E001.1`, `E003.1`, `E004.1`, `E005.1`, `E006.1`, `E007.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E013.1`, `E014.1`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E025.1`, `E026.1`, `E028.1`, `E028.2`, `E028.3`, `E029.1` | Round preset | Round preset | Agent constructs Item |
| `A003` | type | Caver | `E001.1`, `E002.1`, `E003.1`, `E004.1`, `E005.1`, `E006.1`, `E007.1`, `E008.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E013.1`, `E014.1`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E025.1`, `E026.1`, `E027.1`, `E028.1`, `E028.2`, `E028.3`, `E029.1`, `E030.1` | Round preset | Round preset | Agent constructs Type |
| `A004` | item | Ache | `E002.1`, `E003.1`, `E008.1`, `E019.1`, `E021.1`, `E025.1`, `E026.1`, `E027.1`, `E030.1` | Round preset | Round preset | Agent constructs Item |
| `A005` | logic | atomic capability to observe or re-verify on site at the current location | `E003.1`, `E005.1`, `E009.1`, `E020.1`, `E021.1`, `E023.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A006` | item | Main Torch | `E003.1`, `E011.1` | Round preset | Round preset | Agent constructs Item |
| `A007` | item | Spare Torch | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A008` | item | Cave-Mouth Guide Rope | `E003.1`, `E013.1`, `E014.1`, `E015.1`, `E021.1` | Round preset | Round preset | Agent constructs Item |
| `A009` | item | Independent Retrievable Crevasse-Crossing Rope | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A010` | item | East-Side First Piton | `E003.1`, `E021.1`, `E025.1` | Round preset | Round preset | Agent constructs Item |
| `A011` | item | East-Side Second Piton | `E003.1`, `E021.1`, `E026.1` | Round preset | Round preset | Agent constructs Item |
| `A012` | item | Party Rations | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A013` | item | Party Water | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A014` | item | Spare Torch Refuel Pack | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A015` | item | Rubble-Clearing Tool | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A016` | item | Camp Gear | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A017` | item | Pool-Water Sample Bottle | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A018` | item | Carved-Symbol Rubbing Paper | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A019` | type | Refuelable Caver's Torch | `E003.1`, `E011.1` | Round preset | Round preset | Agent constructs Type |
| `A020` | type | Guide Rope and Independent Crevasse Rope | `E003.1`, `E013.1`, `E014.1`, `E015.1`, `E021.1` | Round preset | Round preset | Agent constructs Type |
| `A021` | type | Portable Caver's Tool | `E003.1`, `E021.1`, `E025.1`, `E026.1` | Round preset | Round preset | Agent constructs Type |
| `A022` | type | Carried Independent Supply Batch | `E003.1` | Round preset | Round preset | Agent constructs Type |
| `A023` | type | Foldable Camp Gear | `E003.1` | Round preset | Round preset | Agent constructs Type |
| `A024` | type | Real Sample Bottle and Rubbing | `E003.1` | Round preset | Round preset | Agent constructs Type |
| `A025` | type | Fixed Socket, Natural Rock Ring and Permanent Marker | `E003.1`, `E011.1`, `E016.1` | Round preset | Round preset | Agent constructs Type |
| `A026` | logic | atomic capability to write a fact into a record | `E004.1`, `E012.1`, `E017.1`, `E022.1`, `E027.1`, `E028.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A027` | item | Equipment Inventory Book | `E004.1`, `E027.1` | Round preset | Round preset | Agent constructs Item |
| `A028` | type | Caving Record Document | `E004.1`, `E012.1`, `E022.1`, `E027.1`, `E028.1`, `E028.2`, `E028.3` | Round preset | Round preset | Agent constructs Type |
| `A029` | logic | atomic capability to add observation-backed cells to the known set | `E006.1`, `E010.1`, `E024.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A030` | item | Cave Sketch Map | `E006.1`, `E010.1`, `E017.1`, `E024.1` | Round preset | Round preset | Agent constructs Item |
| `A031` | type | Cave Sketch Map | `E006.1`, `E010.1`, `E017.1`, `E024.1` | Round preset | Round preset | Agent constructs Type |
| `A032` | logic | atomic capability to light a torch | `E011.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A033` | item | Caving Log | `E012.1`, `E022.1`, `E028.1`, `E028.2`, `E028.3` | Round preset | Round preset | Agent constructs Item |
| `A034` | logic | atomic capability to put down an object at the site | `E013.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A035` | logic | atomic capability to begin deploying the rope | `E014.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A036` | logic | atomic capability to complete the rope's actual fixing | `E015.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A037` | logic | atomic capability to actually leave the specified permanent or return marker | `E016.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A038` | item | Cave-Mouth Return Marker | `E016.1` | Round preset | Round preset | Agent constructs Item |
| `A039` | logic | atomic capability to hand over or take back an object at the same location | `E025.1`, `E026.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A040` | logic | atomic capability to begin writing a document | `E028.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A041` | logic | atomic capability to finish this document writing | `E028.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A042` | logic | atomic capability to begin rest | `E029.1`, `E030.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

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
  N_E001_1["E001.1<br/>Ayan reaches entry_slope along existing passable adjacent passages"]
  N_E002_1["E002.1<br/>Ache reaches entry_slope along existing passable adjacent passages"]
  N_E003_1["E003.1<br/>Ayan checks at entry_slope the two torches, the two different rope rigs, the two pitons, rations and water, fuel, the rubble-clearing tool, the camp pack, the sample bottle and the rubbing paper"]
  N_E004_1["E004.1<br/>Ayan registers the equipment list with 6 portions of water, 6 portions of rations and 1 spare refuel pack in the Equipment Inventory Book"]
  N_E005_1["E005.1<br/>Ayan surveys the slope direction at entry_slope"]
  N_E006_1["E006.1<br/>Ayan adds the on-site observed entry_slope to the Cave Sketch Map"]
  N_E007_1["E007.1<br/>Ayan reaches cave_mouth along existing passable adjacent passages"]
  N_E008_1["E008.1<br/>Ache reaches cave_mouth along existing passable adjacent passages"]
  N_E009_1["E009.1<br/>Ayan carefully measures the cave-mouth outline and orientation at cave_mouth"]
  N_E010_1["E010.1<br/>Ayan adds the on-site observed cave_mouth to the Cave Sketch Map"]
  N_E011_1["E011.1<br/>Ayan lights the Main Torch"]
  N_E012_1["E012.1<br/>Ayan registers in the Caving Log that the Main Torch is lit and he is ready to enter the cave"]
  N_E013_1["E013.1<br/>Ayan puts down the Cave-Mouth Guide Rope at cave_mouth"]
  N_E014_1["E014.1<br/>Ayan begins deploying the Cave-Mouth Guide Rope"]
  N_E015_1["E015.1<br/>Ayan completes the actual fixing of the Cave-Mouth Guide Rope"]
  N_E016_1["E016.1<br/>Ayan actually leaves the Cave-Mouth Return Marker"]
  N_E017_1["E017.1<br/>Ayan registers the actual position of the Cave-Mouth Return Marker in the Cave Sketch Map"]
  N_E018_1["E018.1<br/>Ayan reaches mouth_alcove along existing passable adjacent passages"]
  N_E019_1["E019.1<br/>Ache reaches mouth_alcove along existing passable adjacent passages"]
  N_E020_1["E020.1<br/>Ayan observes the air temperature at mouth_alcove"]
  N_E021_1["E021.1<br/>Ache checks at mouth_alcove the two pitons carried at the same location and the reachable guide-rope tail in the antechamber"]
  N_E022_1["E022.1<br/>Ayan registers the steady antechamber air-flow temperature in the Caving Log"]
  N_E023_1["E023.1<br/>Ayan measures the antechamber outline at mouth_alcove"]
  N_E024_1["E024.1<br/>Ayan adds the on-site observed mouth_alcove to the Cave Sketch Map"]
  N_E025_1["E025.1<br/>Ayan hands the East-Side First Piton to Ache at the same location"]
  N_E026_1["E026.1<br/>Ayan hands the East-Side Second Piton to Ache at the same location"]
  N_E027_1["E027.1<br/>Ache registers in the Equipment Inventory Book that both pitons belong to Ache, the Spare Torch still belongs to Ayan, and the guide rope stays at the cave mouth"]
  N_E028_1["E028.1<br/>Ayan begins writing the Caving Log"]
  N_E028_2["E028.2<br/>Ayan registers the first-day actual itinerary in the Caving Log"]
  N_E028_3["E028.3<br/>Ayan finishes writing the Caving Log"]
  N_E029_1["E029.1<br/>Ayan begins rest"]
  N_E030_1["E030.1<br/>Ache begins rest"]
  N_E001_1 --> N_E003_1
  N_E002_1 --> N_E003_1
  N_E003_1 --> N_E004_1
  N_E004_1 --> N_E005_1
  N_E005_1 --> N_E006_1
  N_E006_1 --> N_E007_1
  N_E006_1 --> N_E008_1
  N_E007_1 --> N_E009_1
  N_E008_1 --> N_E019_1
  N_E009_1 --> N_E010_1
  N_E010_1 --> N_E011_1
  N_E011_1 --> N_E012_1
  N_E012_1 --> N_E013_1
  N_E013_1 --> N_E014_1
  N_E014_1 --> N_E015_1
  N_E015_1 --> N_E016_1
  N_E016_1 --> N_E017_1
  N_E017_1 --> N_E018_1
  N_E018_1 --> N_E019_1
  N_E018_1 --> N_E020_1
  N_E019_1 --> N_E021_1
  N_E020_1 --> N_E022_1
  N_E021_1 --> N_E025_1
  N_E022_1 --> N_E023_1
  N_E023_1 --> N_E024_1
  N_E024_1 --> N_E028_1
  N_E025_1 --> N_E026_1
  N_E026_1 --> N_E027_1
  N_E027_1 --> N_E030_1
  N_E028_1 --> N_E028_2
  N_E028_2 --> N_E028_3
  N_E028_3 --> N_E029_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC001` | starts_together | `E020.1` | `E020.1` | `E021.1` | `E021.1` |

## Assets and Presentation Breakdown

Neutral identity assets do not bake in lit, built, known or completed states. Records are not located; carried objects have a unique holder. Logic, root and first-level block assets are all null.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A002` | a_yan | Ayan | Assets/objects/Li/traveler.json |
| `A003` | type_person | Caver | Assets/objects/Li/traveler.json |
| `A004` | a_che | Ache | Assets/objects/Li/traveler.json |
| `A006` | main_torch | Main Torch | Assets/objects/Li/torch.json |
| `A007` | spare_torch | Spare Torch | Assets/objects/Li/torch.json |
| `A008` | guide_rope | Cave-Mouth Guide Rope | Assets/objects/Li/rope.json |
| `A009` | crossing_rope | Independent Retrievable Crevasse-Crossing Rope | Assets/objects/Li/rope.json |
| `A010` | piton_a | East-Side First Piton | Assets/objects/Li/marker.json |
| `A011` | piton_b | East-Side Second Piton | Assets/objects/Li/marker.json |
| `A012` | food | Party Rations | Assets/objects/Li/supply_sack.json |
| `A013` | water | Party Water | Assets/objects/Li/supply_sack.json |
| `A014` | fuel_pack | Spare Torch Refuel Pack | Assets/objects/Li/supply_sack.json |
| `A015` | clearing_tool | Rubble-Clearing Tool | Assets/objects/Li/marker.json |
| `A016` | camp | Camp Gear | Assets/objects/Li/tent.json |
| `A017` | water_sample | Pool-Water Sample Bottle | Assets/objects/Li/marker.json |
| `A018` | rubbing | Carved-Symbol Rubbing Paper | Assets/objects/Li/document.json |
| `A019` | type_torch | Refuelable Caver's Torch | Assets/objects/Li/torch.json |
| `A020` | type_rope | Guide Rope and Independent Crevasse Rope | Assets/objects/Li/rope.json |
| `A021` | type_tool | Portable Caver's Tool | Assets/objects/Li/marker.json |
| `A022` | type_stock | Carried Independent Supply Batch | Assets/objects/Li/supply_sack.json |
| `A023` | type_camp_type | Foldable Camp Gear | Assets/objects/Li/tent.json |
| `A024` | type_sample | Real Sample Bottle and Rubbing | Assets/objects/Li/marker.json |
| `A025` | type_fixture | Fixed Socket, Natural Rock Ring and Permanent Marker | Assets/objects/Li/marker.json |
| `A027` | equipment_book | Equipment Inventory Book | Assets/objects/Li/document.json |
| `A028` | type_record | Caving Record Document | Assets/objects/Li/document.json |
| `A030` | cave_map | Cave Sketch Map | Assets/objects/Li/document.json |
| `A031` | type_map_type | Cave Sketch Map | Assets/objects/Li/document.json |
| `A033` | cave_log | Caving Log | Assets/objects/Li/document.json |
| `A038` | entry_mark | Cave-Mouth Return Marker | Assets/objects/Li/marker.json |
