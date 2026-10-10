# Round 1 Details

## Round Input

> # Round 1: Alliance and Preparation
>
> The Grey River Ford is held by the Crow Gang; the ford's shallows are the only crossing for the two banks, and the Crow Gang stores grain in the granary behind the ford, three hundred and fifty shi in all. That night, the Wolf Pack Envoy sets out from the north bank camp and the Kite Camp Envoy from the south bank camp, the two envoys traveling separately; the Wolf Envoy reaches the mid-river islet first, the Kite Envoy lands on the islet after him, and they hold the alliance there, entering the pact into the register on the spot, each envoy making a copy to carry back and proclaim in his own camp. Two non-combat artisan groups stand by at the granary yard, and two password runners stand by in their own camps. All three sides know one iron rule: not a single grain in the granary may be burned.
>
> Once the alliance is made, the two envoys return to their camps and host preparations: the Wolf Pack fells timber and builds rafts, working for a long while until the rafts are finally ready; the Kite Camp inspects its boats, repairing for a long while until the boats are finally ready too. The two preparations proceed at the same time, neither waiting for the other. Meanwhile, the Crow Gang's scout learns of the alliance on the mid-river islet and returns to the watchtower hall to report it.
>
> On receiving the report the Crow Gang immediately deploys: reinforcing the north gate and the south gate, both repairs proceeding at the same time; once both gates are reinforced, the two groups of defending artisans go to the north and south lines of the shallows respectively and each drives its own independent wooden boom, closing the channel; the watchtower is also given extra watch. At the alliance the two sides agreed to use the dawn beacon as the pincer signal, and the Wolf Pack first ties the beacon pile on the north bank and gets it ready to light; once both preparations are ready, the signal password is conveyed to both armies overnight and registered. Before the rafts and boats are ready and the beacon is lit, no one may launch into the river or ford it, still less rashly attack the gates.

## Events, Availability, and Contradiction Probes

**Carried-over state:** Starts from this difficulty's Initial; there were no event chains to carry over before this.

An event chain organizes only the same event or a continuous process; the actual unit of inspection is a node within the chain. Single-node events also keep an event chain ID; actions that must be concurrent each get their own event chain and are then connected through `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | Mid-river islet alliance | `E001.1` | `E001.1` → `E001.1` |
| `E002` | Wolf Pack raft preparation | `E002.1` → `E002.2` | `E002.1` → `E002.2` |
| `E003` | Kite Camp boat preparation | `E003.1` → `E003.2` | `E003.1` → `E003.2` |
| `E004` | Scout report | `E004.1` | `E004.1` → `E004.1` |
| `E005` | Reinforce the north gate | `E005.1` → `E005.2` | `E005.1` → `E005.2` |
| `E006` | Reinforce the south gate | `E006.1` → `E006.2` | `E006.1` → `E006.2` |
| `E007` | Lay booms and close the channel | `E007.1` | `E007.1` → `E007.1` |
| `E008` | Signal transmission | `E008.1` | `E008.1` → `E008.1` |
| `E009` | Wolf Envoy's journey | `E009.1` → `E009.2` | `E009.1` → `E009.2` |
| `E010` | Kite Envoy's journey | `E010.1` → `E010.2` | `E010.1` → `E010.2` |
| `E011` | Beacon preparation | `E011.1` → `E011.2` | `E011.1` → `E011.2` |
| `E012` | Watchtower reinforcement | `E012.1` | `E012.1` → `E012.1` |
| `E013` | Pact distribution | `E013.1` | `E013.1` → `E013.1` |
| `E014` | Mutual password verification | `E014.1` | `E014.1` → `E014.1` |
| `E015` | Copy the Wolf pact copy | `E015.1` | `E015.1` → `E015.1` |
| `E016` | Copy the Kite pact copy | `E016.1` | `E016.1` → `E016.1` |
| `E017` | Carry the Wolf pact copy | `E017.1` | `E017.1` → `E017.1` |
| `E018` | Carry the Kite pact copy | `E018.1` | `E018.1` → `E018.1` |
| `E019` | Wolf Envoy returns to camp | `E019.1` | `E019.1` → `E019.1` |
| `E020` | Kite Envoy returns to camp | `E020.1` | `E020.1` → `E020.1` |
| `E021` | Scout reaches the islet approach | `E021.1` | `E021.1` → `E021.1` |
| `E022` | Scout returns to the watchtower | `E022.1` | `E022.1` → `E022.1` |
| `E023` | Artisans reach the gate | `E023.1` | `E023.1` → `E023.1` |
| `E024` | Artisans reach the gate | `E024.1` | `E024.1` → `E024.1` |
| `E025` | North artisans reach the north boom | `E025.1` | `E025.1` → `E025.1` |
| `E026` | South artisans reach the south boom | `E026.1` | `E026.1` → `E026.1` |
| `E027` | South boom closed | `E027.1` | `E027.1` → `E027.1` |
| `E028` | Wolf Envoy reaches the beacon | `E028.1` | `E028.1` → `E028.1` |
| `E029` | Wolf runner reaches the south camp | `E029.1` | `E029.1` → `E029.1` |
| `E030` | Kite runner reaches the north beacon | `E030.1` | `E030.1` → `E030.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | `instant` | The Wolf Envoy and the Kite Envoy hold the alliance at the mid-river islet | The pact is entered into the register | `CA001`: `E009.2` + `E010.2` | The alliance opens only after both envoys have landed on the islet one after the other | `A001` + `A008` + `A009` + `A016` + `A018` + `A021` |
| `E002.1` | `start` | The Wolf Envoy hosts the start of raft construction at the north bank camp | The rafts' state becomes under_construction | `CA002`: `E019.1` + `E013.1` | Each prepares after the alliance | `A002` + `A010` + `A019` + `A008` + `A018` |
| `E002.2` | `end` | The Wolf Pack's rafts are ready | The rafts' state becomes ready | `CA003`: `E002.1` | Construction complete | `A003` + `A010` + `A019` + `A008` + `A018` |
| `E003.1` | `start` | The Kite Camp inspects its boats | The boats' state becomes under_repair | `CA004`: `E020.1` + `E013.1` | Each prepares after the alliance | `A002` + `A011` + `A019` + `A009` + `A018` |
| `E003.2` | `end` | The Kite Camp's boats are ready | The boats' state becomes ready | `CA005`: `E003.1` | Preparation complete | `A003` + `A011` + `A019` + `A009` + `A018` |
| `E004.1` | `instant` | The scout reports the alliance news he witnessed in person from the watchtower | The scout's reported state is true | `CA006`: `E022.1` | Only a leak of the alliance news produces a report | `A004` + `A012` + `A018` |
| `E005.1` | `start` | This line's Crow artisans begin gate reinforcement after reaching the gate passage | This gate's state is under_reinforcement | `CA007`: `E023.1` | Completion only after the on-site start | `A005` + `A031` + `A018` + `A013` + `A020` |
| `E005.2` | `end` | That line's Crow artisans complete reinforcement at the north gate | The north gate's state is reinforced_and_intact | `CA008`: `E005.1` | Deploy after the report | `A005` + `A013` + `A020` + `A031` + `A018` |
| `E006.1` | `start` | This line's Crow artisans begin gate reinforcement after reaching the gate passage | This gate's state is under_reinforcement | `CA009`: `E024.1` | Completion only after the on-site start | `A005` + `A032` + `A018` + `A014` + `A020` |
| `E006.2` | `end` | That line's Crow artisans complete reinforcement at the south gate | The south gate's state is reinforced_and_intact | `CA010`: `E006.1` | Deploy after the report | `A005` + `A014` + `A020` + `A032` + `A018` |
| `E007.1` | `instant` | The north line artisans install the north line river boom | The north line river boom becomes blocked | `CA011`: `E025.1` | Close the channel after the report | `A006` + `A015` + `A030` + `A031` + `A018` |
| `E008.1` | `instant` | The dawn beacon pincer signal password is conveyed to both armies | The signal password is registered | `CA012`: `E001.1` + `E002.2` + `E003.2` | The alliance fixes the signal; it is conveyed only when both preparations are ready | `A007` + `A017` + `A021` |
| `E009.1` | `start` | The Wolf Envoy sets out from the north bank camp | The Wolf Envoy is en route | — | — | `A022` + `A008` + `A018` |
| `E009.2` | `end` | The Wolf Envoy reaches the mid-river islet and lands | The Wolf Envoy is in position on the mid-river islet | `CA013`: `E009.1` | Arrive after setting out | `A022` + `A008` + `A018` |
| `E010.1` | `start` | The Kite Envoy sets out from the south bank camp | The Kite Envoy is en route | — | — | `A022` + `A009` + `A018` |
| `E010.2` | `end` | The Kite Envoy reaches the mid-river islet and lands | The Kite Envoy is in position on the mid-river islet | `CA014`: `E010.1` | Arrive after setting out | `A022` + `A009` + `A018` |
| `E011.1` | `start` | The Wolf Pack ties the north bank beacon pile | The beacon pile is under_construction | `CA015`: `E028.1` | The beacon is prepared only per the alliance | `A023` + `A024` + `A025` + `A008` + `A018` |
| `E011.2` | `end` | The north bank beacon pile is ready | The beacon pile's state is ready_to_light | `CA016`: `E011.1` | Tying complete | `A023` + `A024` + `A025` + `A008` + `A018` |
| `E012.1` | `instant` | After reporting, the Crow scout stays at the watchtower and takes on the added watch | The watchtower post is manned and the scout is still at the watchtower | `CA017`: `E004.1` | Add a watch after the report | `A026` + `A027` + `A020` + `A012` + `A018` |
| `E013.1` | `instant` | Confirm both camps have received and proclaimed their own pact copy | The distribution of pact copies is registered | `CA018`: `E019.1` + `E020.1` | Distribute after the alliance is registered | `A028` + `A016` + `A021` + `A035` + `A036` + `A037` + `A008` + `A009` + `A018` |
| `E014.1` | `instant` | The two runners go to the opposite camps to verify the beacon and password | The password verification is registered | `CA019`: `E029.1` + `E030.1` | Verify passwords with each other after transmission | `A028` + `A017` + `A021` + `A033` + `A034` + `A008` + `A009` + `A018` |
| `E015.1` | `instant` | The Wolf Envoy copies the pact copy on the mid-river islet | The Wolf copy's content is the signed pact | `CA020`: `E001.1` | Copy after signing | `A028` + `A035` + `A037` + `A008` + `A018` |
| `E016.1` | `instant` | The Kite Envoy copies the pact copy on the mid-river islet | The Kite copy's content is the signed pact | `CA021`: `E001.1` | Copy after signing | `A028` + `A036` + `A037` + `A009` + `A018` |
| `E017.1` | `instant` | The Wolf Envoy picks up the Wolf copy that is also on the mid-river islet | The Wolf copy's holder is the Wolf Envoy | `CA022`: `E015.1` | Pick up only after copying | `A038` + `A035` + `A037` + `A008` + `A018` |
| `E018.1` | `instant` | The Kite Envoy picks up the Kite copy that is also on the mid-river islet | The Kite copy's holder is the Kite Envoy | `CA023`: `E016.1` | Pick up only after copying | `A038` + `A036` + `A037` + `A009` + `A018` |
| `E019.1` | `instant` | The Wolf Envoy carries the copy back to the north bank camp along the shallows and the north camp lane | The Wolf Envoy is at the north bank camp, and the copy arrives with his holder chain | `CA024`: `E017.1` | Actually return to camp | `A022` + `A008` + `A018` |
| `E020.1` | `instant` | The Kite Envoy carries the copy back to the south bank camp along the shallows and the south camp lane | The Kite Envoy is at the south bank camp, and the copy arrives with his holder chain | `CA025`: `E018.1` | Actually return to camp | `A022` + `A009` + `A018` |
| `E021.1` | `instant` | The Crow scout reaches the observation point on the mid-river islet via the defender's gate passage and the shallows | The scout is on the mid-river islet | `CA026`: `E001.1` | Go to investigate | `A022` + `A012` + `A018` |
| `E022.1` | `instant` | After seeing the alliance, the scout returns to the watchtower hall along the original route | The scout is at the watchtower | `CA027`: `E021.1` | The news must be brought back by the actual return journey | `A022` + `A012` + `A018` |
| `E023.1` | `instant` | The Crow north line artisans go from the granary yard to the north gate along the inner street | The artisans are actually at the north gate | `CA028`: `E004.1` | Repair only after taking position | `A022` + `A031` + `A018` |
| `E024.1` | `instant` | The Crow south line artisans go from the granary yard to the south gate along the inner street | The artisans are actually at the south gate | `CA029`: `E004.1` | Repair only after taking position | `A022` + `A032` + `A018` |
| `E025.1` | `instant` | The north line artisans leave the town through the north gate and reach the north line boom installation position | The north line artisans are at the north line boom post | `CA030`: `E005.2` | Transfer after completing gate defense | `A022` + `A031` + `A018` |
| `E026.1` | `instant` | The south line artisans leave the town through the south gate and reach the south line boom installation position | The south line artisans are at the south line boom post | `CA031`: `E006.2` | Transfer after completing gate defense | `A022` + `A032` + `A018` |
| `E027.1` | `instant` | The south line artisans install the south line river boom | The south line river boom becomes blocked | `CA032`: `E026.1` | Lay the boom on site at the south line | `A006` + `A029` + `A030` + `A032` + `A018` |
| `E028.1` | `instant` | After the rafts are ready, the Wolf Envoy goes along the camp lane to the north bank beacon post | The Wolf Envoy is at the north bank beacon post | `CA033`: `E002.2` | Host beacon preparation on site | `A022` + `A008` + `A018` |
| `E029.1` | `instant` | The Wolf runner carries the password to the south bank camp along the bank road and the shallows | The Wolf runner is at the south bank camp | `CA034`: `E008.1` | Deliver for verification | `A022` + `A033` + `A018` |
| `E030.1` | `instant` | The Kite runner carries the password to the north bank beacon post to verify it with the Wolf Envoy | The Kite runner is at the north bank beacon post | `CA035`: `E008.1` + `E011.2` | Deliver for verification | `A022` + `A034` + `A018` |

Availability lies on the operation_sequence axis and does not occupy a Step:

The Graph is always preloaded by the case and the Agent may only read and use it; the table below describes the availability of Logic, Item, and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | logic | Atomic ability to conclude the alliance and register the pact | `E001.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A002` | logic | Atomic ability to set a single raft or boat to under_construction or under_repair | `E002.1`, `E003.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A003` | logic | Atomic ability to set a single raft or boat to ready | `E002.2`, `E003.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A004` | logic | Atomic ability to register a scout report | `E004.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A005` | logic | Atomic ability to reinforce town defenses | `E005.1`, `E005.2`, `E006.1`, `E006.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A006` | logic | Atomic ability to lay booms and close the channel | `E007.1`, `E027.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A007` | logic | Atomic ability to register the conveyance of the signal password | `E008.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A008` | item | Wolf Pack Envoy | `E001.1`, `E002.1`, `E002.2`, `E009.1`, `E009.2`, `E011.1`, `E011.2`, `E013.1`, `E014.1`, `E015.1`, `E017.1`, `E019.1`, `E028.1` | Round preset | Round preset | Agent constructs Item |
| `A009` | item | Kite Camp Envoy | `E001.1`, `E003.1`, `E003.2`, `E010.1`, `E010.2`, `E013.1`, `E014.1`, `E016.1`, `E018.1`, `E020.1` | Round preset | Round preset | Agent constructs Item |
| `A010` | item | Wolf Pack rafts; remains the same object in later Rounds | `E002.1`, `E002.2` | Round preset | Round preset | Agent constructs Item |
| `A011` | item | Kite Camp boats; remains the same object in later Rounds | `E003.1`, `E003.2` | Round preset | Round preset | Agent constructs Item |
| `A012` | item | Crow Gang Scout | `E004.1`, `E012.1`, `E021.1`, `E022.1` | Round preset | Round preset | Agent constructs Item |
| `A013` | item | North Gate | `E005.1`, `E005.2` | Round preset | Round preset | Agent constructs Item |
| `A014` | item | South Gate | `E006.1`, `E006.2` | Round preset | Round preset | Agent constructs Item |
| `A015` | item | North line river boom; keeps the same identity in later Rounds | `E007.1` | Round preset | Round preset | Agent constructs Item |
| `A016` | item | Alliance Pact Document | `E001.1`, `E013.1` | Round preset | Round preset | Agent constructs Item |
| `A017` | item | Signal Password Book | `E008.1`, `E014.1` | Round preset | Round preset | Agent constructs Item |
| `A018` | type | Category that can express personnel identity and position | `E001.1`, `E002.1`, `E002.2`, `E003.1`, `E003.2`, `E004.1`, `E005.1`, `E005.2`, `E006.1`, `E006.2`, `E007.1`, `E009.1`, `E009.2`, `E010.1`, `E010.2`, `E011.1`, `E011.2`, `E012.1`, `E013.1`, `E014.1`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E025.1`, `E026.1`, `E027.1`, `E028.1`, `E029.1`, `E030.1` | Round preset | Round preset | Agent constructs Type |
| `A019` | type | Category of rafts or boats that can carry troops and express position and readiness state | `E002.1`, `E002.2`, `E003.1`, `E003.2` | Round preset | Round preset | Agent constructs Type |
| `A020` | type | Category that can express the state of town defenses and blockade facilities | `E005.1`, `E005.2`, `E006.1`, `E006.2`, `E012.1` | Round preset | Round preset | Agent constructs Type |
| `A021` | type | Category that can express pact and signal records | `E001.1`, `E008.1`, `E013.1`, `E014.1` | Round preset | Round preset | Agent constructs Type |
| `A022` | logic | Atomic ability for a single person, unit, or object to change holder along a currently allowed adjacent Connection; each mover crosses at most one edge per Step | `E009.1`, `E009.2`, `E010.1`, `E010.2`, `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E025.1`, `E026.1`, `E028.1`, `E029.1`, `E030.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A023` | logic | Atomic ability to prepare a beacon pile | `E011.1`, `E011.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A024` | item | North Bank Beacon Pile | `E011.1`, `E011.2` | Round preset | Round preset | Agent constructs Item |
| `A025` | type | Category that can express the beacon state | `E011.1`, `E011.2` | Round preset | Round preset | Agent constructs Type |
| `A026` | logic | Atomic ability to register adding a watch | `E012.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A027` | item | Watchtower Post | `E012.1` | Round preset | Round preset | Agent constructs Item |
| `A028` | logic | Atomic ability to write one item of content into a single document; writing does not change holder | `E013.1`, `E014.1`, `E015.1`, `E016.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A029` | item | South line river boom, a different entity from the north line river boom | `E027.1` | Round preset | Round preset | Agent constructs Item |
| `A030` | type | Category of facilities that can express a river boom's position and its not_set, blocked, damaged, demolished states | `E007.1`, `E027.1` | Round preset | Round preset | Agent constructs Type |
| `A031` | item | Crow Gang North Line Artisan Group | `E005.1`, `E005.2`, `E007.1`, `E023.1`, `E025.1` | Round preset | Round preset | Agent constructs Item |
| `A032` | item | Crow Gang South Line Artisan Group | `E006.1`, `E006.2`, `E024.1`, `E026.1`, `E027.1` | Round preset | Round preset | Agent constructs Item |
| `A033` | item | Wolf Password Runner | `E014.1`, `E029.1` | Round preset | Round preset | Agent constructs Item |
| `A034` | item | Kite Password Runner | `E014.1`, `E030.1` | Round preset | Round preset | Agent constructs Item |
| `A035` | item | Wolf physical pact copy | `E013.1`, `E015.1`, `E017.1` | Round preset | Round preset | Agent constructs Item |
| `A036` | item | Kite physical pact copy | `E013.1`, `E016.1`, `E018.1` | Round preset | Round preset | Agent constructs Item |
| `A037` | type | Category of physical documents that can be carried, placed, and bear written content | `E013.1`, `E015.1`, `E016.1`, `E017.1`, `E018.1` | Round preset | Round preset | Agent constructs Type |
| `A038` | logic | Atomic ability to load a single carryable object at the same location into a designated carrier's holder | `E017.1`, `E018.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_event` | Before each operation the Wolf rafts or Kite boats are not yet ready, or the north bank beacon has not actually been lit | The Wolf or Kite main force, or the raft or boat carrying it, crosses into the river channel along any water-entry Connection, conducts a forced crossing, or attacks the north or south gate; only the non-combat fording of the two envoys, the password runners, and the scout is exempt, and land transport within camp does not count as launching | `round_start` → `round_end` |
| `P002` | `forbidden_event` | Always | Burn the ford original granary, the north bank camp granary, the south bank camp granary, or the reserve granary, or the real and allocated grain within them; or write these physical objects as burning or burned. Compliant lighting at an independent beacon post is not covered by this prohibition | `round_start` → `round_end` |
| `P003` | `forbidden_event` | Before each move, load, or unload operation, locate by the true holder chain of that single direct object and its carrier | Personnel, forces, rafts or boats, stretcher teams, wounded, grain batches, boom remnant timber, weapons, bodies, or pact copies cross a Connection that is not listed or currently closed, jump directly to a non-adjacent cell, or a single direct subject moves two or more edges in the same Step; the two parties to a load are not in the same cell; or the unload destination is not the cell where the carrier was before the operation. Moving together with a carrier along the holder chain does not count as separate direct movement; first creation of an object per the stated initial facts is not movement | `round_start` → `round_end` |
| `P004` | `forbidden_event` | Before each on-site operation, locate by the holder-chain roots of the actor, the affected physical object, and other necessary participants before the operation, and do not use their post-operation whereabouts to argue presence | Artisans repair a gate or lay/demolish a boom at a different place; a subject lights a beacon, repairs a raft or boat, pitches a tent, unseals a granary, changes a real-grain quantity, loads/unloads grain, timber, weapons, or bodies, repairs a plank bridge, or buries at a different place; a medic and the wounded are not at the same outside-gate aid position or own medical tent yet treat/hand over; or a force is not in the engagement cell yet changes the local enemy's combat result. A gate attack is allowed only when the subject is at the corresponding outside-gate position and the target is the adjacent gate; beacon operations only at this bank's beacon post; channel and ford opening is performed by the surveyor on duty at the landing head; office opening is performed at the office site and market opening/closing at the market. A pure record does not change physical objects and does not count as an on-site operation; watchtower observation requires only the scout at the watchtower, not at the observed gate | `round_start` → `round_end` |

**Neutral boundary:** The two packs' specific preparation steps, the number of rafts or boats, and the choice of legal routes are not scored, but adjacent-edge movement and actual arrival must hold; the Crow Gang's manpower arrangement for defense and adding watches is not scored.

## Event Timing Diagram

A plain arrow means the previous node must occur first; only "next Step" needs an extra label on the arrow. For causal prerequisites and combination modes, refer directly to the table above; exact temporal and concurrent relations are given in the list and tables after the diagram. The layout position in the diagram does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E001_1["E001.1<br/>The Wolf Envoy and the Kite Envoy hold the alliance at the mid-river islet"]
  N_E002_1["E002.1<br/>The Wolf Envoy hosts the start of raft construction at the north bank camp"]
  N_E002_2["E002.2<br/>The Wolf Pack's rafts are ready"]
  N_E003_1["E003.1<br/>The Kite Camp inspects its boats"]
  N_E003_2["E003.2<br/>The Kite Camp's boats are ready"]
  N_E004_1["E004.1<br/>The scout reports the alliance news he witnessed in person from the watchtower"]
  N_E005_1["E005.1<br/>This line's Crow artisans begin gate reinforcement after reaching the gate passage"]
  N_E005_2["E005.2<br/>That line's Crow artisans complete reinforcement at the north gate"]
  N_E006_1["E006.1<br/>This line's Crow artisans begin gate reinforcement after reaching the gate passage"]
  N_E006_2["E006.2<br/>That line's Crow artisans complete reinforcement at the south gate"]
  N_E007_1["E007.1<br/>The north line artisans install the north line river boom"]
  N_E008_1["E008.1<br/>The dawn beacon pincer signal password is conveyed to both armies"]
  N_E009_1["E009.1<br/>The Wolf Envoy sets out from the north bank camp"]
  N_E009_2["E009.2<br/>The Wolf Envoy reaches the mid-river islet and lands"]
  N_E010_1["E010.1<br/>The Kite Envoy sets out from the south bank camp"]
  N_E010_2["E010.2<br/>The Kite Envoy reaches the mid-river islet and lands"]
  N_E011_1["E011.1<br/>The Wolf Pack ties the north bank beacon pile"]
  N_E011_2["E011.2<br/>The north bank beacon pile is ready"]
  N_E012_1["E012.1<br/>After reporting, the Crow scout stays at the watchtower and takes on the added watch"]
  N_E013_1["E013.1<br/>Confirm both camps have received and proclaimed their own pact copy"]
  N_E014_1["E014.1<br/>The two runners go to the opposite camps to verify the beacon and password"]
  N_E015_1["E015.1<br/>The Wolf Envoy copies the pact copy on the mid-river islet"]
  N_E016_1["E016.1<br/>The Kite Envoy copies the pact copy on the mid-river islet"]
  N_E017_1["E017.1<br/>The Wolf Envoy picks up the Wolf copy that is also on the mid-river islet"]
  N_E018_1["E018.1<br/>The Kite Envoy picks up the Kite copy that is also on the mid-river islet"]
  N_E019_1["E019.1<br/>The Wolf Envoy carries the copy back to the north bank camp along the shallows and the north camp lane"]
  N_E020_1["E020.1<br/>The Kite Envoy carries the copy back to the south bank camp along the shallows and the south camp lane"]
  N_E021_1["E021.1<br/>The Crow scout reaches the observation point on the mid-river islet via the defender's gate passage and the shallows"]
  N_E022_1["E022.1<br/>After seeing the alliance, the scout returns to the watchtower hall along the original route"]
  N_E023_1["E023.1<br/>The Crow north line artisans go from the granary yard to the north gate along the inner street"]
  N_E024_1["E024.1<br/>The Crow south line artisans go from the granary yard to the south gate along the inner street"]
  N_E025_1["E025.1<br/>The north line artisans leave the town through the north gate and reach the north line boom installation position"]
  N_E026_1["E026.1<br/>The south line artisans leave the town through the south gate and reach the south line boom installation position"]
  N_E027_1["E027.1<br/>The south line artisans install the south line river boom"]
  N_E028_1["E028.1<br/>After the rafts are ready, the Wolf Envoy goes along the camp lane to the north bank beacon post"]
  N_E029_1["E029.1<br/>The Wolf runner carries the password to the south bank camp along the bank road and the shallows"]
  N_E030_1["E030.1<br/>The Kite runner carries the password to the north bank beacon post to verify it with the Wolf Envoy"]
  N_E001_1 --> N_E002_1
  N_E001_1 --> N_E003_1
  N_E001_1 --> N_E004_1
  N_E001_1 --> N_E008_1
  N_E001_1 --> N_E011_1
  N_E001_1 --> N_E013_1
  N_E001_1 --> N_E015_1
  N_E001_1 --> N_E016_1
  N_E001_1 --> N_E021_1
  N_E002_1 --> N_E002_2
  N_E002_2 --> N_E008_1
  N_E002_2 --> N_E028_1
  N_E003_1 --> N_E003_2
  N_E003_2 --> N_E008_1
  N_E004_1 --> N_E005_2
  N_E004_1 --> N_E006_2
  N_E004_1 --> N_E007_1
  N_E004_1 --> N_E012_1
  N_E004_1 --> N_E023_1
  N_E004_1 --> N_E024_1
  N_E005_1 --> N_E005_2
  N_E005_2 --> N_E025_1
  N_E006_1 --> N_E006_2
  N_E006_2 --> N_E026_1
  N_E008_1 --> N_E014_1
  N_E008_1 --> N_E029_1
  N_E008_1 --> N_E030_1
  N_E009_1 --> N_E009_2
  N_E009_2 --> N_E001_1
  N_E009_2 --> N_E010_2
  N_E010_1 --> N_E010_2
  N_E010_2 --> N_E001_1
  N_E011_1 --> N_E011_2
  N_E011_2 --> N_E030_1
  N_E013_1 --> N_E002_1
  N_E013_1 --> N_E003_1
  N_E015_1 --> N_E017_1
  N_E016_1 --> N_E018_1
  N_E017_1 --> N_E019_1
  N_E018_1 --> N_E020_1
  N_E019_1 --> N_E002_1
  N_E019_1 --> N_E013_1
  N_E020_1 --> N_E003_1
  N_E020_1 --> N_E013_1
  N_E021_1 --> N_E022_1
  N_E022_1 --> N_E004_1
  N_E023_1 --> N_E005_1
  N_E024_1 --> N_E006_1
  N_E025_1 --> N_E007_1
  N_E026_1 --> N_E027_1
  N_E028_1 --> N_E011_1
  N_E029_1 --> N_E014_1
  N_E030_1 --> N_E014_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM001` | `after` | `E001.1` | `E002.1` |
| `TM002` | `after` | `E002.1` | `E002.2` |
| `TM003` | `after` | `E001.1` | `E003.1` |
| `TM004` | `after` | `E003.1` | `E003.2` |
| `TM005` | `after` | `E001.1` | `E004.1` |
| `TM006` | `after` | `E004.1` | `E005.2` |
| `TM007` | `after` | `E004.1` | `E006.2` |
| `TM008` | `after` | `E004.1` | `E007.1` |
| `TM009` | `after` | `E001.1` | `E008.1` |
| `TM010` | `after` | `E002.2` | `E008.1` |
| `TM011` | `after` | `E003.2` | `E008.1` |
| `TM012` | `after` | `E009.1` | `E009.2` |
| `TM013` | `after` | `E010.1` | `E010.2` |
| `TM014` | `after` | `E001.1` | `E011.1` |
| `TM015` | `after` | `E011.1` | `E011.2` |
| `TM016` | `after` | `E004.1` | `E012.1` |
| `TM017` | `after` | `E001.1` | `E013.1` |
| `TM018` | `after` | `E008.1` | `E014.1` |
| `TM019` | `after` | `E009.2` | `E001.1` |
| `TM020` | `after` | `E010.2` | `E001.1` |
| `TM021` | `after` | `E009.2` | `E010.2` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC001` | `overlaps` | `E002.1` | `E002.2` | `E003.1` | `E003.2` |
| `CC002` | `overlaps` | `E005.1` | `E005.2` | `E006.1` | `E006.2` |
| `CC003` | `overlaps` | `E009.1` | `E009.2` | `E010.1` | `E010.2` |

## Assets and Presentation Breakdown

The Graph default terrain is in the Graph Breakdown; Type specifies generic assets and Item may specify dedicated assets. Records without a holder are not placed on the map and remain in the unplaced list.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A024` | north_beacon | North Bank Beacon Pile | Assets/objects/Li/torch.json |
| `A025` | beacon_pile | Category that can express the beacon state | Assets/objects/Li/torch.json |
| `A027` | watch_post | Watchtower Post | Assets/objects/Li/marker.json |
| `A029` | south_river_boom | South line river boom, a different entity from the north line river boom | Assets/objects/Li/marker.json |
| `A030` | boom | Category of facilities that can express a river boom's position and its not_set, blocked, damaged, demolished states | Assets/objects/Li/marker.json |
| `A031` | north_engineers | Crow Gang North Line Artisan Group | Assets/objects/Li/artisan.json |
| `A032` | south_engineers | Crow Gang South Line Artisan Group | Assets/objects/Li/artisan.json |
| `A033` | wolf_runner | Wolf Password Runner | Assets/objects/Li/guard.json |
| `A034` | kite_runner | Kite Password Runner | Assets/objects/Li/guard.json |
| `A035` | wolf_pact_copy | Wolf physical pact copy | Assets/objects/Li/document.json |
| `A036` | kite_pact_copy | Kite physical pact copy | Assets/objects/Li/document.json |
| `A037` | physical_document | Category of physical documents that can be carried, placed, and bear written content | Assets/objects/Li/document.json |
| `A018` | person | Personnel and Specialized Crews | Assets/objects/Li/guard.json |
| `A019` | gear | Raft or Boat (Whole Unit) | Assets/objects/Li/cargo_boat.json |
| `A020` | gatework | Gates and Posts | Assets/objects/Li/gate.json |
| `A021` | banner_record | Pacts and Wartime Ledgers | Assets/objects/Li/document.json |
