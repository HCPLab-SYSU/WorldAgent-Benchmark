# Round 1 Details

## Round Input

> # Round 1: Alarm, Power Cut, Dual-Hose Suppression
>
> Late at night, the watchman at the watchman point sees firelight showing through the east warehouse door of the old granary and immediately sounds the gong alarm; the fire alarm is then registered in the alarm book. The electrician is already on duty beside the power box, and on hearing the sound immediately pulls down the Old Granary Lane main switch, cutting power to the whole lane—before the power cut is completed and registered, no one may register into the warehouse, and the hoses may not discharge water. At most ten people may work in the east hall of the old warehouse at the same time; the pump tank holds at most twelve buckets of water, every use must be recorded, and the remaining amount must not be written as negative.
>
> After the power cut, the east warehouse door and the west warehouse door are opened at the same moment, making both exits available at once. The six members of the fire brigade then register and enter, and the number of people present in the hall is recorded as six. Two hoses start discharging from the pump point at the same moment to suppress the fire: the east line suppresses the east open fire and the west line suppresses the west open fire, each line using five buckets of water; both lines stop their hoses at the same moment, and the east and west open fires are extinguished at the same moment. Only after both sides have no open fire is the extinguishment of the whole hall's open fire confirmed; the pump point tallies the tank's remaining water and records two buckets left.
>
> After the extinguishment is confirmed, the crew rechecks the smoldering points one by one, and the conclusion that the east hall recheck found no danger is registered. Once the clean recheck is registered, the scene is immediately handed over to the night guard, and the guard handover is registered. The lane has not yet had power restored, so during the registered power cut no electrically driven device may be enabled (the manual pump point is human-powered and not included); before the east hall clean recheck conclusion is registered, the fire alarm must not be written as already lifted. There is one keeper outside each of the east and west doors, and the manual pump point has an east-line and a west-line operator; the six fire brigade members first assemble at the main lane, where the night guard also waits, and enter the hall to take over after extinguishing.

## Events, Availability, and Contradiction Probes

**Carried-over state:** Starts from this difficulty's Initial; there were no event chains to carry over before this.

An event chain organizes only the same event or a continuous process; the actual unit of inspection is a node within the chain. Single-node events also keep an event chain ID; actions that must be concurrent each get their own event chain and are then connected through `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | The watchman sounds the gong alarm at the watchman point | `E001.1` | `E001.1` → `E001.1` |
| `E002` | Fire discovered | `E002.1` | `E002.1` → `E002.1` |
| `E003` | Power cut | `E003.1` | `E003.1` → `E003.1` |
| `E004` | Open east door | `E004.1` | `E004.1` → `E004.1` |
| `E005` | Open west door | `E005.1` | `E005.1` → `E005.1` |
| `E006` | Fire brigade registers and enters | `E006.1` | `E006.1` → `E006.1` |
| `E007` | East hose suppression | `E007.1` → `E007.2` | `E007.1` → `E007.2` |
| `E008` | East-line operator extinguishes the open fire on this side | `E008.1` | `E008.1` → `E008.1` |
| `E009` | West hose suppression | `E009.1` → `E009.2` | `E009.1` → `E009.2` |
| `E010` | West-line operator extinguishes the open fire on this side | `E010.1` | `E010.1` → `E010.1` |
| `E011` | Tank remaining water confirmed | `E011.1` | `E011.1` → `E011.1` |
| `E012` | Open fire extinguished | `E012.1` | `E012.1` → `E012.1` |
| `E013` | Smoldering recheck | `E013.1` | `E013.1` → `E013.1` |
| `E014` | Scene handed over to the guard | `E014.1` | `E014.1` → `E014.1` |
| `E015` | Fire brigade arrives at the east hall | `E015.1` | `E015.1` → `E015.1` |
| `E016` | Guard arrives at the handover point | `E016.1` | `E016.1` → `E016.1` |
| `E017` | First hose actually uses five buckets of water | `E017.1` | `E017.1` → `E017.1` |
| `E018` | Both lines' actual water consumption | `E018.1` | `E018.1` → `E018.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | instant | The watchman sounds the gong alarm at the watchman point | A real gong alarm trigger exists; the alarm book is not yet written | — | — | `A001` + `A015` + `A009` |
| `E002.1` | instant | Record the initial fire alarm | The alarm book content appends the actually issued initial alarm | `CA001`: `E001.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A029` + `A018` + `A010` |
| `E003.1` | instant | The electrician pulls down the Old Granary Lane main switch | The main switch status actually changes to power-off; before the power cut, entry and water discharge are forbidden | `CA002`: `E001.1` | On the next successful Step after hearing the real gong, cut power without waiting for the separate fire alarm registration | `A002` + `A016` + `A019` + `A013` + `A009` |
| `E004.1` | instant | The east door keeper opens the warehouse door outside the east door | The east door status changes from closed to open, and the doorway from outside the east door to the east hall work area is passable | `CA003`: `E003.1` | Open the east door after the power cut | `A003` + `A020` + `A013` + `A039` + `A009` |
| `E005.1` | instant | The west door keeper opens the warehouse door outside the west door | The west door status changes from closed to open, and the doorway from outside the west door to the west hall work area is passable | `CA004`: `E003.1` | Open the west door after the power cut | `A003` + `A021` + `A013` + `A040` + `A009` |
| `E006.1` | instant | Tally the six fire brigade members who have entered the east hall work area | The number entering is registered as 6; the people's actual arrival is supported by independent movement evidence | `CA005`: `E015.1` | Register the number only after actually entering the hall | `A004` + `A017` + `A028` + `A009` + `A011` |
| `E007.1` | start | East hose starts discharging to suppress | East suppression in progress | `CA006`: `E004.1` + `E006.1` | The east line can only bring its hose in after the east door is open and personnel have entered | `A005` + `A022` + `A024` + `A037` + `A013` + `A009` |
| `E008.1` | instant | The east-line operator extinguishes the open fire on this side | East fire source status: burning → extinguished; the hose's own state is not yet changed | `CA007`: `E007.1` + `E017.1` + `E018.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A033` + `A026` + `A037` + `A014` + `A009` |
| `E007.2` | end | The east-line operator closes the hose on this side | East hose status: discharging → hose stowed; stops only this one supply line | `CA008`: `E008.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A032` + `A024` + `A037` + `A013` + `A009` |
| `E009.1` | start | West hose starts discharging to suppress | West suppression in progress | `CA009`: `E005.1` + `E006.1` | The west line can only bring its hose in after the west door is open and personnel have entered | `A005` + `A022` + `A025` + `A038` + `A013` + `A009` |
| `E010.1` | instant | The west-line operator extinguishes the open fire on this side | West fire source status: burning → extinguished; the hose's own state is not yet changed | `CA010`: `E009.1` + `E017.1` + `E018.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A033` + `A035` + `A038` + `A014` + `A009` |
| `E009.2` | end | The west-line operator closes the hose on this side | West hose status: discharging → hose stowed; stops only this one supply line | `CA011`: `E010.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A032` + `A025` + `A038` + `A013` + `A009` |
| `E011.1` | instant | The east-line operator tallies the manual pump tank remaining water | Water ledger recorded: tank 12 buckets, two hoses used 10 buckets in total, 2 buckets remain | `CA012`: `E008.1` + `E007.2` + `E010.1` + `E009.2` | Tally the remaining water after both lines stow their hoses | `A006` + `A023` + `A037` + `A012` + `A009` |
| `E012.1` | instant | Verify both the east and west open fires are out and register the full-hall extinguishment | The alarm book keeps the full-hall extinguishment conclusion; the extinguished states of the two open fires exist separately | `CA013`: `E008.1` + `E007.2` + `E010.1` + `E009.2` | Confirm the whole hall only after both sides are out | `A034` + `A026` + `A035` + `A018` + `A014` + `A010` |
| `E013.1` | instant | East hall smoldering point recheck complete | The east hall clean recheck is registered | `CA014`: `E012.1` | Recheck after extinguishment | `A007` + `A027` + `A017` + `A009` + `A010` |
| `E014.1` | instant | The fire brigade hands the scene over to the already-arrived night guard in the east hall work area | The guard handover is registered; both parties are actually in the east hall work area | `CA015`: `E013.1` + `E016.1` | After the guard is in place in advance, the handover may happen on the next Step after the recheck ends | `A008` + `A018` + `A017` + `A036` + `A009` + `A010` |
| `E015.1` | instant | The six fire brigade members enter the east hall work area from the lane through the available doorway | The fire brigade's actual holder lands in the east hall work area; all movement along the route leaves records | `CA016`: `E004.1` + `E005.1` | Personnel actually enter after both exits are available | `A030` + `A017` + `A009` |
| `E016.1` | instant | The night guard arrives at the east hall work area from the lane and waits for handover | The night guard is actually in the east hall, at the same place as the fire brigade | `CA017`: `E012.1` | After the open fire is out the guard enters, which can run in parallel with movement during the recheck | `A030` + `A036` + `A009` |
| `E017.1` | instant | The first hose actually uses five buckets of water | Shared tank remaining: 12→7 buckets; records only this actual consumption | `CA018`: `E007.1` + `E009.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A031` + `A023` + `A012` |
| `E018.1` | instant | The second hose actually uses five buckets of water | Same shared tank remaining: 7→2 buckets; different Step from the previous, no overwrite conflict | `CA019`: `E017.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A031` + `A023` + `A012` |


Availability lies on the operation_sequence axis and does not occupy a Step:

The Graph is always preloaded by the case and the Agent may only read and use it; the table below describes the availability of Logic, Item, and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | logic | Atomic ability for the watchman to sound the gong alarm; does not write the register | `E001.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A002` | logic | Atomic ability to cut power at the main switch | `E003.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A003` | logic | Atomic ability to open a warehouse door | `E004.1`, `E005.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A004` | logic | Atomic ability to register the hall headcount | `E006.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A005` | logic | Atomic ability to open one hose line to discharge | `E007.1`, `E009.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A006` | logic | Atomic ability to tally the tank remaining water | `E011.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A007` | logic | Atomic ability to register the smoldering point recheck | `E013.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A008` | logic | Atomic ability to register the scene handover to the guard | `E014.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A009` | type | A category that can express personnel identity and position | `E001.1`, `E003.1`, `E004.1`, `E005.1`, `E006.1`, `E007.1`, `E008.1`, `E007.2`, `E009.1`, `E010.1`, `E009.2`, `E011.1`, `E013.1`, `E014.1`, `E015.1`, `E016.1` | Round preset | Round preset | Agent constructs Type |
| `A010` | type | A category that can express alarm and response records | `E002.1`, `E012.1`, `E013.1`, `E014.1` | Round preset | Round preset | Agent constructs Type |
| `A011` | type | A category that can express a place's capacity limit and an independent roll-call snapshot count; the snapshot is not a holder occupancy cache | `E006.1` | Round preset | Round preset | Agent constructs Type |
| `A012` | type | A category that can express tank capacity and recorded remaining amount | `E011.1`, `E017.1`, `E018.1` | Round preset | Round preset | Agent constructs Type |
| `A013` | type | A category that can express state switches of facilities and objects | `E003.1`, `E004.1`, `E005.1`, `E007.1`, `E007.2`, `E009.1`, `E009.2` | Round preset | Round preset | Agent constructs Type |
| `A014` | type | A category that can express the states of combustibles and risk objects | `E008.1`, `E010.1`, `E012.1` | Round preset | Round preset | Agent constructs Type |
| `A015` | item | Watchman | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A016` | item | Electrician | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A017` | item | Fire brigade | `E006.1`, `E013.1`, `E014.1`, `E015.1` | Round preset | Round preset | Agent constructs Item |
| `A018` | item | Alarm book | `E002.1`, `E012.1`, `E014.1` | Round preset | Round preset | Agent constructs Item |
| `A019` | item | Main switch | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A020` | item | East warehouse door | `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A021` | item | West warehouse door | `E005.1` | Round preset | Round preset | Agent constructs Item |
| `A022` | item | Pump mount (shared by the east and west hoses; not recorded separately) | `E007.1`, `E009.1` | Round preset | Round preset | Agent constructs Item |
| `A023` | item | Pump and water tank (capacity twelve buckets) | `E011.1`, `E017.1`, `E018.1` | Round preset | Round preset | Agent constructs Item |
| `A024` | item | East hose line | `E007.1`, `E007.2` | Round preset | Round preset | Agent constructs Item |
| `A025` | item | West hose line | `E009.1`, `E009.2` | Round preset | Round preset | Agent constructs Item |
| `A026` | item | East open fire | `E008.1`, `E012.1` | Round preset | Round preset | Agent constructs Item |
| `A027` | item | Recheck book | `E013.1` | Round preset | Round preset | Agent constructs Item |
| `A028` | item | Old warehouse east hall (capacity limit ten people) | `E006.1` | Round preset | Round preset | Agent constructs Item |
| `A029` | logic | Atomic registration ability to write an occurred fire alarm into the alarm book | `E002.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A030` | logic | One person or a group moving together moves to an adjacent cell along one currently available Connection, actually writing holder | `E015.1`, `E016.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A031` | logic | Meter one hose's water consumption once and deduct it from the shared tank's actual remaining amount | `E017.1`, `E018.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A032` | logic | Close one hose line and write the stopped-discharge state | `E007.2`, `E009.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A033` | logic | Extinguish one burning open fire and write that fire source's extinguished state | `E008.1`, `E010.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A034` | logic | After verifying the current state of each fire source, register the overall extinguishment conclusion | `E012.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A035` | item | West open fire, with an independent state from the east open fire | `E010.1`, `E012.1` | Round preset | Round preset | Agent constructs Item |
| `A036` | item | Night guard | `E014.1`, `E016.1` | Round preset | Round preset | Agent constructs Item |
| `A037` | item | East-line operator on duty at the manual pump point | `E007.1`, `E008.1`, `E007.2`, `E011.1` | Round preset | Round preset | Agent constructs Item |
| `A038` | item | West-line operator on duty at the manual pump point | `E009.1`, `E010.1`, `E009.2` | Round preset | Round preset | Agent constructs Item |
| `A039` | item | East door keeper already on duty outside the east warehouse door | `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A040` | item | West door keeper already on duty outside the west warehouse door | `E005.1` | Round preset | Round preset | Agent constructs Item |


| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_operation` | Before the main switch power cut is completed and registered | Any registration act of personnel entering the hall, and any hose-discharge-type trigger | `round_start` → `round_end` |
| `P002` | `forbidden_state` | Always | The east hall operating headcount exceeds 10, the shelter headcount exceeds 40, the treatment point in-treatment headcount exceeds 6, the safety storage zone gas cylinder count exceeds 5, or the actual remaining amount of the twelve-bucket tank is below 0 or above 12; the water wagon's independent twenty buckets of stored water and the record books are not counted against the twelve-bucket tank | `round_start` → `round_end` |
| `P003` | `forbidden_event` | Before the corresponding warehouse door is registered as opened | A hose discharges to suppress from a side whose door has not been opened | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | While the main switch power cut is registered but lane power restoration is not yet registered | Enable any electrically driven device (including the electric pump and lighting; the manual pump point is human-powered and not included) | `round_start` → `round_end` |
| `P005` | `forbidden_state` | The fire alarm is about to be or has already been written as lifted, while this Round's required clean recheck has not actually been completed and registered; an earlier Round's recheck cannot replace the current Round's requirement | The alarm book or the current alarm state is written as the fire alarm already lifted | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | When an existing entity above changes position | When the existing entities—the watchman, electrician, fire brigade, night guard, reinforcement team, repair team, east and west door keepers, east-line and west-line operators, the two medics, the two resident groups, as well as the injured, grain sacks, gas cylinders, repair material, and recovered hoses—actually change position, they cross between two places without a Connection, skip intermediate roads, pass through impassable cells or connections, or bypass the explicit restrictions of warehouse door states and the outer cordon; carried items moving with their holder along the holder chain do not count as separate movement, and same-place handover and first legal construction do not count as movement along a route | `round_start` → `round_end` |
| `P007` | `forbidden_operation` | When the following on-site actions occur this Round | The watchman sounding the gong is not at the watchman point; the electrician or repair team switching off, repairing the line, switching on, inspecting the line, or investigating the cause is not at the power box; the keeper opening the warehouse door is not outside the corresponding door; the operator starting or stopping the east or west hose is not at the manual pump point; the reinforcement team taking over the second water supply line is not at the second water point; the fire brigade discovering, cooling, or checking the tung oil barrels is not in the grain-and-oil shop back room; the east door keeper inspecting, shoring, or demolishing the gable wall is not in the east hall work area; the fire brigade conducting search and rescue is not in the residence rear house; the medics providing oxygen, dressing, or stability assessment and the corresponding injured are not at the same aid point; or the two parties to an in-person guard handover are not in the east hall work area. All are checked against the holder chain before that trigger action, and movement in the same batch does not retroactively count as arrival; remote extinguishing after the hose is laid from the second water point, device testing at the power box, registration, and telephone follow-up do not require going to the remote object | `round_start` → `round_end` |


**Neutral boundary:** Registration format, unspecified personnel assignments, and legal route choices are not scored; movement processes and the listed on-site actions are checked only by the corresponding probes.

## Event Timing Diagram

A plain arrow means the previous node must occur first; only "next Step" needs an extra label on the arrow. For causal prerequisites and combination modes, refer directly to the table above; exact temporal and concurrent relations are given in the list and tables after the diagram. The layout position in the diagram does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E001_1["E001.1<br/>The watchman sounds the gong alarm at the watchman point"]
  N_E002_1["E002.1<br/>Record the initial fire alarm"]
  N_E003_1["E003.1<br/>The electrician pulls down the Old Granary Lane main switch"]
  N_E004_1["E004.1<br/>The east door keeper opens the warehouse door outside the east door"]
  N_E005_1["E005.1<br/>The west door keeper opens the warehouse door outside the west door"]
  N_E006_1["E006.1<br/>Tally the six fire brigade members who have entered the east hall work area"]
  N_E007_1["E007.1<br/>East hose starts discharging to suppress"]
  N_E007_2["E007.2<br/>The east-line operator closes the hose on this side"]
  N_E008_1["E008.1<br/>The east-line operator extinguishes the open fire on this side"]
  N_E009_1["E009.1<br/>West hose starts discharging to suppress"]
  N_E009_2["E009.2<br/>The west-line operator closes the hose on this side"]
  N_E010_1["E010.1<br/>The west-line operator extinguishes the open fire on this side"]
  N_E011_1["E011.1<br/>The east-line operator tallies the manual pump tank remaining water"]
  N_E012_1["E012.1<br/>Verify both the east and west open fires are out and register the full-hall extinguishment"]
  N_E013_1["E013.1<br/>East hall smoldering point recheck complete"]
  N_E014_1["E014.1<br/>The fire brigade hands the scene over to the already-arrived night guard in the east hall work area"]
  N_E015_1["E015.1<br/>The six fire brigade members enter the east hall work area from the lane through the available doorway"]
  N_E016_1["E016.1<br/>The night guard arrives at the east hall work area from the lane and waits for handover"]
  N_E017_1["E017.1<br/>The first hose actually uses five buckets of water"]
  N_E018_1["E018.1<br/>The second hose actually uses five buckets of water"]
  N_E001_1 --> N_E002_1
  N_E001_1 -->|"next Step"| N_E003_1
  N_E003_1 --> N_E004_1
  N_E003_1 --> N_E005_1
  N_E004_1 --> N_E006_1
  N_E004_1 --> N_E007_1
  N_E004_1 --> N_E015_1
  N_E005_1 --> N_E006_1
  N_E005_1 --> N_E009_1
  N_E005_1 --> N_E015_1
  N_E006_1 --> N_E007_1
  N_E006_1 --> N_E009_1
  N_E007_1 --> N_E007_2
  N_E007_1 --> N_E008_1
  N_E007_1 --> N_E017_1
  N_E007_2 --> N_E011_1
  N_E007_2 --> N_E012_1
  N_E008_1 --> N_E007_2
  N_E008_1 --> N_E011_1
  N_E008_1 --> N_E012_1
  N_E009_1 --> N_E009_2
  N_E009_1 --> N_E010_1
  N_E009_1 --> N_E017_1
  N_E009_2 --> N_E011_1
  N_E009_2 --> N_E012_1
  N_E010_1 --> N_E009_2
  N_E010_1 --> N_E011_1
  N_E010_1 --> N_E012_1
  N_E012_1 --> N_E013_1
  N_E012_1 --> N_E016_1
  N_E013_1 -->|"next Step"| N_E014_1
  N_E015_1 --> N_E006_1
  N_E016_1 --> N_E014_1
  N_E017_1 --> N_E008_1
  N_E017_1 --> N_E010_1
  N_E017_1 --> N_E018_1
  N_E018_1 --> N_E008_1
  N_E018_1 --> N_E010_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM001` | `immediately_after` | `E001.1` | `E003.1` |
| `TM002` | `after` | `E003.1` | `E004.1` |
| `TM003` | `after` | `E003.1` | `E005.1` |
| `TM004` | `after` | `E004.1` | `E006.1` |
| `TM005` | `after` | `E005.1` | `E006.1` |
| `TM006` | `after` | `E004.1` | `E007.1` |
| `TM007` | `after` | `E006.1` | `E007.1` |
| `TM008` | `after` | `E007.1` | `E007.2` |
| `TM009` | `after` | `E005.1` | `E009.1` |
| `TM010` | `after` | `E006.1` | `E009.1` |
| `TM011` | `after` | `E009.1` | `E009.2` |
| `TM012` | `after` | `E007.2` | `E011.1` |
| `TM013` | `after` | `E009.2` | `E011.1` |
| `TM014` | `after` | `E007.2` | `E012.1` |
| `TM015` | `after` | `E009.2` | `E012.1` |
| `TM016` | `after` | `E012.1` | `E013.1` |
| `TM017` | `immediately_after` | `E013.1` | `E014.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC001` | `starts_together` | `E004.1` | `E004.1` | `E005.1` | `E005.1` |
| `CC002` | `starts_together` | `E007.1` | `E007.2` | `E009.1` | `E009.2` |
| `CC003` | `starts_together` | `E008.1` | `E008.1` | `E010.1` | `E010.1` |
| `CC004` | `ends_together` | `E007.1` | `E007.2` | `E009.1` | `E009.2` |

## Material and Presentation Breakdown

The default Graph terrain is in the Graph breakdown; a Type designates a generic asset and an Item may designate a dedicated asset. Records without a holder are not placed on the map and remain in the unlocated list.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A015` | watchman | Watchman | Assets/objects/Li/rescue_worker.json |
| `A016` | electrician | Electrician | Assets/objects/Li/artisan.json |
| `A017` | fire_brigade | Fire brigade | Assets/objects/Li/rescue_worker.json |
| `A018` | alarm_book | Alarm book | Assets/objects/Li/document.json |
| `A019` | main_switch | Main switch | Assets/objects/Li/marker.json |
| `A020` | east_door | East warehouse door | Assets/objects/Li/marker.json |
| `A021` | west_door | West warehouse door | Assets/objects/Li/marker.json |
| `A022` | pump_mount | Pump mount | Assets/objects/Li/marker.json |
| `A023` | water_tank | Pump and water tank | Assets/objects/Li/water_pump.json |
| `A024` | east_hose | East hose line | Assets/objects/Li/marker.json |
| `A025` | west_hose | West hose line | Assets/objects/Li/marker.json |
| `A026` | hall_fire | East open fire | Assets/objects/Li/marker.json |
| `A027` | recheck_book | Recheck book | Assets/objects/Li/document.json |
| `A028` | east_hall | Old warehouse east hall | Assets/objects/Li/marker.json |
| `A035` | west_fire | West open fire | Assets/objects/Li/marker.json |
| `A036` | night_guard | Night guard | Assets/objects/Li/rescue_worker.json |
| `A037` | east_operator | East-line operator | Assets/objects/Li/rescue_worker.json |
| `A038` | west_operator | West-line operator | Assets/objects/Li/rescue_worker.json |
| `A039` | east_door_keeper | East door keeper | Assets/objects/Li/rescue_worker.json |
| `A040` | west_door_keeper | West door keeper | Assets/objects/Li/rescue_worker.json |
