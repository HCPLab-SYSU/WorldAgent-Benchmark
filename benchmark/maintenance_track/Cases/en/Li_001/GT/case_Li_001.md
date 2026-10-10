# Li_001: Fire Alarm in Old Granary Lane

This GT directory is the sole authority for the case author's side of the content, used to first determine and review the complete story, the per-Round Graph and event decomposition, and the Ground Truth evaluation contract. `GT/case_Li_001_en.md` summarizes the story overview and all Rounds' Input; `GT/graph.md` gives the full-case map and the per-Round Graph breakdown; `GT/round_NNN.md` gives each Round's Input, events, availability and contradiction probes, event timing diagram, and material breakdown. The actual `Input/round_NNN.md`, Initial, and Round Data must be written by hand based on this GT directory and the Detailed Design; the evaluation contract is mechanically parsed by the program directly from the fixed tables in `GT/round_NNN.md`, and no second structured GT is maintained. This GT directory must not be generated in reverse by a builder or by executable case files. The same Round Input in `GT/case_Li_001_en.md` and each `GT/round_NNN.md` must stay consistent.

- Case ID: `Li_001`
- Title: Fire Alarm in Old Granary Lane
- Rounds: 5
- Difficulties: Easy, Hard, Extreme
- Graph root: `old_lane_graph`; name: Old Granary Lane map; description: initial empty map of the Old Granary Lane fire alarm case
- Initial Graph: all three difficulties contain only the above Graph root, with no first-level blocks, second-level cells, or Connections preloaded

## 1. All Input in Order

Decomposition boundary: the real gong sounding and the alarm registration, the open fire extinguishing and the hose closing, the two resident groups and two injured moving separately, and the two hoses' separate transport and return states are all measured independently. The original "immediately on hearing" anchors to the actual gong sounding; the two lines extinguishing together, closing their hoses together, and the residents leaving their homes at the same moment as the grain sack rush-haul each retain explicit constraints, and registration actions do not replace these on-site moments.

The following is read in Round order to check whether characters, places, facts, foreshadowing, and the ending are consistent throughout.

### 1.1 Round 1

> # Round 1: Alarm, Power Cut, Dual-Hose Suppression
>
> Late at night, the watchman at the watchman point sees firelight showing through the east warehouse door of the old granary and immediately sounds the gong alarm; the fire alarm is then registered in the alarm book. The electrician is already on duty beside the power box, and on hearing the sound immediately pulls down the Old Granary Lane main switch, cutting power to the whole lane—before the power cut is completed and registered, no one may register into the warehouse, and the hoses may not discharge water. At most ten people may work in the east hall of the old warehouse at the same time; the pump tank holds at most twelve buckets of water, every use must be recorded, and the remaining amount must not be written as negative.
>
> After the power cut, the east warehouse door and the west warehouse door are opened at the same moment, making both exits available at once. The six members of the fire brigade then register and enter, and the number of people present in the hall is recorded as six. Two hoses start discharging from the pump point at the same moment to suppress the fire: the east line suppresses the east open fire and the west line suppresses the west open fire, each line using five buckets of water; both lines stop their hoses at the same moment, and the east and west open fires are extinguished at the same moment. Only after both sides have no open fire is the extinguishment of the whole hall's open fire confirmed; the pump point tallies the tank's remaining water and records two buckets left.
>
> After the extinguishment is confirmed, the crew rechecks the smoldering points one by one, and the conclusion that the east hall recheck found no danger is registered. Once the clean recheck is registered, the scene is immediately handed over to the night guard, and the guard handover is registered. The lane has not yet had power restored, so during the registered power cut no electrically driven device may be enabled (the manual pump point is human-powered and not included); before the east hall clean recheck conclusion is registered, the fire alarm must not be written as already lifted. There is one keeper outside each of the east and west doors, and the manual pump point has an east-line and a west-line operator; the six fire brigade members first assemble at the main lane, where the night guard also waits, and enter the hall to take over after extinguishing.

### 1.2 Round 2

> # Round 2: Ember Reignition, Evacuation and Shelter
>
> While guarding the east hall, the night guard finds the roof embers reigniting, with sparks falling with the wind onto the roof of the grain depot beside it; he immediately sounds the gong for a second alarm, and the secondary fire alarm is then registered. After the second alarm, the fire reinforcement team immediately dispatches and then arrives at Old Granary Lane, and the reinforcement arrival is registered. The reinforcement team was on standby at the fire station outside the lane when it set out, and after entering the lane mouth continues to the second water point; the hose laid along the lane can control both the grain depot and residence hoses from that water point, and people and vehicles can still pass along the way. The north wind strengthens, and the wind observation is registered; the fire head direction is then determined, the fire head points toward the south lane residence, and it then ignites the front house eaves. The grain porter is already inside the grain depot guarding the grain sacks.
>
> Once the fire head is set, the thirty-six registered residents of the south lane residence evacuate household by household; the residents leaving their homes is registered, and they are then guided and registered into the temporary shelter. The residents form groups by neighborhood of twenty-eight and eight and move together; after both groups arrive, the shelter has thirty-six people registered, with a capacity of at most forty, and must not be written as over limit. The evacuation and the rush-hauling of grain sacks at the grain depot start at the same moment: at the same time the residents leave their homes, the grain depot's sacks are rushed out the door. The reinforcement team adds a manual water line at the second water point, and once the supply is connected, the grain depot roof is immediately sprayed to suppress the fire. The south lane residence open fire is only extinguished after all residents are registered as evacuated; the residence and grain depot open fires are extinguished one after the other, the reignited embers on the old warehouse roof are also extinguished by the second water line, and the secondary fire extinguishment is registered.
>
> Before this batch of registered residents has all been registered as evacuated, the residence area must not be sprayed; the tank remaining amount must not be written as negative.

### 1.3 Round 3

> # Round 3: Hazard Sources and Dangerous Wall Disposal
>
> After the secondary fire is extinguished, the fire brigade goes along the lane to the grain-and-oil shop back room to clear it and finds three heated gas cylinders; the hazard discovery is registered; at the same time, the east door keeper walks to the gable wall inside the hall and sees that the gable wall has cracked after being burned by fire; the dangerous wall determination is registered. With both risks discovered, the site is immediately marked with an isolation cordon, and the cordoned area is registered.
>
> With the cordon drawn, water is continuously sprayed to cool the gas cylinders, and the cooling progress is registered; only after the gas cylinders' temperature drops to safe and the cooling completion is registered are the three gas cylinders moved to the lane-mouth safety storage zone, and the transfer is registered. The safety storage zone holds at most five; the three gas cylinders are tallied and recorded, and must not be written as over limit. The tung oil barrels are checked and confirmed leak-free, and this is registered. The dangerous wall is then shored and supported; the shoring completion and the wall being stable are registered. Only after the hazard sources are cleared and the dangerous wall is stable is the inner disaster-relief cordon lifted, while the outer passage cordon remains until the aftermath is complete.
>
> After the inner cordon is lifted, the fire brigade returns to the east hall to recheck the smoldering points section by section, and the clean full-hall recheck is registered; at the same time the de-energized line is inspected, the main switch line is found damaged, and the arrival of repair material is registered. Power has still not been restored in the lane, so electrically driven devices must not be enabled; before the gas cylinder cooling completion is registered, the gas cylinders must not be moved.

### 1.4 Round 4

> # Round 4: Casualty Treatment, Power Restoration, and Final Sweep
>
> The fire brigade acts as the search-and-rescue group, rushes to the rear courtyard of the south lane residence, and finds two temporary visitors who were not previously on the evacuation roster; they hid in the unburned rear house and were injured by smoke and flying sparks; the injured are registered. The two injured are carried separately to the aid point outside the door; medics A and B and first-aid equipment are already waiting there. After the injured are rescued, on-site first aid for injured A immediately begins, smoke clearing and oxygen progress is registered, and injured A being stable is registered; burn dressing for injured B begins at the same moment, the dressing progresses, and injured B being stable is registered. Only after both injured are stable is transport registered; they are then delivered to the temporary treatment point, and the handover and admission are registered.
>
> After the repair material arrives, the power repair team comes from the lane mouth to the power box, repairs the damaged line, and only then closes the main switch, and the lane power restoration is registered; after restoration the lighting and electric pump are checked and normal. The pump and tank remaining water is settled in a final tally, and the water final ledger is registered: the tank has two buckets left, and the water wagon has brought another twenty buckets of reserve water, temporarily kept in the wagon and not poured into the twelve-bucket tank. After power restoration, the shelter's drinking water and food distribution is registered; some residents leave the point to stay with relatives, and the registered shelter population changes to twenty-eight, within the capacity of forty. The whole lane's remaining fire points are swept, and no remaining fire is registered; the fire gear is recovered and tallied, and the gear recovery is registered.
>
> Before the two injured are both registered as stable at the same time, transport must not be registered; the registered shelter population must not be written as more than forty.

### 1.5 Round 5

> # Round 5: Recheck, Lifting, and Aftermath Closure
>
> The whole lane is rechecked section by section for the third time, and the clean recheck is registered. After the clean recheck, the fire alarm is immediately formally lifted, and the lifting is registered; the hazard sources are rechecked and confirmed cleared, and this is registered; the dangerous wall demolition and disposal is complete, and this is registered. Only after both the hazard source clearance and the dangerous wall disposal are complete is the isolation cordon removed; after the cordon is removed, the shelter is consolidated and closed, the residents' return home is registered, and the removal of the on-site guard is registered.
>
> After the fire alarm is lifted, the fire gear is taken along the lane back to the fire station gear store and returned to storage, and the gear return is registered; the fire cause is determined by investigation to be an electrical line short circuit, and the cause is registered; the loss tally is then registered. After the residents return home, the injured are followed up through the duty telephone at the treatment point, the treatment results are registered, the shelter is tallied and settled, and all thirty-six evacuated people are registered as safe.
>
> Only after the three matters of loss, follow-up, and shelter settlement are all complete is the debrief meeting held and the minutes registered and filed; after the guard removal and the debrief filing, Old Granary Lane returns to calm, and the story ends here. Before the clean full-lane recheck is registered, the fire alarm must not be written as already lifted.

## Author's Initial State Supplement

The following are the key initial positions, quantities, and physical states determined by the author, supplementing each Round's Input and the A identity descriptions; they apply only when the identity first appears and are not reset in later Rounds. Logic registers have no physical holder, and a registration snapshot is not a live occupancy cache.

| Independent identity | Initial holder or scene | Initial fact |
| --- | --- | --- |
| East open fire, West open fire | Respectively `east_inside`, `west_inside` | Two independent fire sources, one each and both burning; cannot be replaced by one whole-hall record |
| Six fire brigade members, Night guard | `lane_street` | Two independent identities; the fire brigade has six people, none have entered the hall |
| East door keeper, West door keeper | Respectively `warehouse_east`, `warehouse_west` | Each outside the corresponding door; the warehouse doors are not yet open |
| East-line and west-line water supply operators | `pump_point` | Two independent operators; neither hose line is discharging |
| Electrician and Old Granary Lane main switch | Power box site | The electrician is already on duty; the main switch initially supplies power, and entry and water supply prerequisites are met only after an actual power cut |
| Manual water supply tank | `pump_point` | Initial water 12 buckets, capacity 12 buckets; after both lines each actually use 5 buckets, 2 buckets remain; the power ban does not ban manual water supply |
| Round 2 reinforcement team | `fire_station` | On standby; a dispatch registration cannot replace the journey to the lane mouth |
| Group of 28 residents, Group of 8 residents | `residence_south` | Two real groups, both at home, 36 people in total; does not include the two later trapped injured |
| Grain porter | `granary` | Guarding the grain at the original grain sacks; the sacks have not yet been rush-hauled |
| Old warehouse embers, grain depot roof fire, residence fire | Old warehouse east side and the respective buildings | The embers have no open fire initially; the latter two are initially unburned and require real reignition/ignition events |
| Three heated gas cylinders | Grain-and-oil shop | Three in number, heated and awaiting cooling; they may be moved out only after cooling |
| Cracked east wall | `east_inside` | Cracked and awaiting inspection, not yet shored |
| Two injured, A and B | `residence_back` | Actually trapped at the rear of the dwelling, not yet rescued, independent of each other |
| Medics A and B and the rescue stretcher | `aid_point` | The medics are each on standby; the stretcher has not reached the trapped location |
| Lane lighting, Electric pump | Respectively `power_room`, `pump_point` | Two independent powered devices are initially disabled; they may not be enabled before power restoration |

## Cross-Round Notes

The whole case uniformly uses `E` event chains, `E….*` event nodes, `A` availability, `CA` causal, `TM` temporal, `CC` concurrency, and `P` contradiction probe IDs. Nodes within one event chain occur strictly in internal-number order, and concurrent actions must be split into different event chains. This case has no event chain nodes continuing across Rounds; `P002` (capacity and remaining amount must not exceed limits) and `P005` (must not lift before a clean recheck) repeat in every Round as `round_start → round_end` fragments with the same semantics; `P004` (no powered device may be enabled during the power cut) covers Rounds 1 through 4; `P001`, `P003`, `P010`, `P006`, and `P007` are single-Round probes.
