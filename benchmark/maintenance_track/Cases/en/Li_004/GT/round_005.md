# Round 5 Details

## Round Input

> # Round 5: Pacifying the Remnant
>
> The Crow Gang remnant goes from the upstream assembly point along the north bank trail to the north bank camp granary and launches a night raid; the ford market warden immediately goes to the market and suspends business. The ford guard intercepts at once and repels the remnant's vanguard; the Kite password runner staying at the north bank beacon post relights the extinguished beacon to call for aid. The two packs, each having returned to camp and standing by, see the beacon and set out from their own camps at the same time, relieving the north bank granary along the north camp lane, the south camp lane, and the shallows respectively; the Wolf Pack arrives first and forms up at the granary, waiting for the far-bank Kite Camp to arrive; once both packs have arrived they encircle the attacking remnant together with the ford guard and rout it. After the battle, the Wolf grain transport officer checks at the north bank granary that its own 120 shi of allocated grain is intact, and the joint-administration storekeeper checks at the reserve granary that the 60 shi of reserve grain is still there; the two envoys rush to the north bank granary, and the surviving remnant raises the white flag, surrenders, and hands over its weapons, which is registered. The ford then reopens its market and the trade route is restored; the two packs revise the joint-administration treaty and reaffirm the agreement to guard the ford and trade. Both banks of the Grey River enjoy lasting peace, and the story ends here.

## Events, Availability, and Contradiction Probes

**Carried-over state:** Carries over all of Round 4's Data and frozen snapshot; this round has no event-chain nodes continued from the previous round.

An event chain organizes only the same event or a continuous process; the actual unit of inspection is a node within the chain. Single-node events also keep an event chain ID; actions that must be concurrent each get their own event chain and are then connected through `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E177` | Remnant night raid | `E177.1` | `E177.1` → `E177.1` |
| `E178` | Ford guard intercepts | `E178.1` → `E178.2` | `E178.1` → `E178.2` |
| `E179` | Beacon call for aid | `E179.1` | `E179.1` → `E179.1` |
| `E180` | The two packs join the relief | `E180.1` → `E180.2` | `E180.1` → `E180.2` |
| `E181` | Encircle and destroy the enemy | `E181.1` | `E181.1` → `E181.1` |
| `E182` | Granary check | `E182.1` | `E182.1` → `E182.1` |
| `E183` | Remnant surrender | `E183.1` | `E183.1` → `E183.1` |
| `E184` | Ford market reopens | `E184.1` | `E184.1` → `E184.1` |
| `E185` | Treaty revision | `E185.1` | `E185.1` → `E185.1` |
| `E186` | Story ends | `E186.1` | `E186.1` → `E186.1` |
| `E187` | Remnant reaches the north bank granary | `E187.1` | `E187.1` → `E187.1` |
| `E188` | Remnant begins the night raid | `E188.1` | `E188.1` → `E188.1` |
| `E189` | Kite sets out to relieve | `E189.1` → `E189.2` | `E189.1` → `E189.2` |
| `E190` | Reserve grain review | `E190.1` | `E190.1` → `E190.1` |
| `E191` | Envoy goes to the night raid scene | `E191.1` | `E191.1` → `E191.1` |
| `E192` | Envoy goes to the night raid scene | `E192.1` | `E192.1` → `E192.1` |
| `E193` | Remnant actually surrenders | `E193.1` | `E193.1` → `E193.1` |
| `E194` | Remnant actually hands over weapons | `E194.1` | `E194.1` → `E194.1` |
| `E195` | Market warden reaches the market | `E195.1` | `E195.1` → `E195.1` |
| `E196` | Suspend market business | `E196.1` | `E196.1` → `E196.1` |
| `E197` | Upstream remnant actually surrenders | `E197.1` | `E197.1` → `E197.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E177.1` | `instant` | Enter the remnant's actual night raid on the north bank camp granary into the movement report | The night raid fact is recorded | `CA195`: `E188.1` | The night raid after reporting | `A141` + `A120` + `A090` + `A136` + `A051` |
| `E178.1` | `start` | The relief ford guard staying at the grain guard post intercepts the remnant in the same place | The relief ford guard's state is intercepting | `CA196`: `E177.1` | Intercept on attack | `A142` + `A105` + `A051` + `A136` |
| `E178.2` | `end` | The ford guard repels the remnant vanguard; the remnant main body has not yet surrendered | The upstream remnant's state is vanguard_setback | `CA197`: `E178.1` | Repel the enemy after the interception proceeds | `A106` + `A105` + `A136` + `A051` |
| `E179.1` | `instant` | The Kite password runner staying at the beacon post relights the north bank beacon to call for aid | The same north bank beacon changes from extinguished to lit | `CA198`: `E177.1` + `E079.1` + `E030.1` | Light the fire to call for aid on attack | `A143` + `A024` + `A025` + `A034` + `A018` |
| `E180.1` | `start` | The Wolf main force actually goes from the north bank camp along the adjacent camp-granary route to relieve | The Wolf main force's holder actually changes to the adjacent north bank camp granary | `CA199`: `E179.1` + `E169.1` | Relieve upon seeing the beacon | `A144` + `A045` + `A051` |
| `E180.2` | `end` | The Wolf main force that has reached the north bank granary forms up on the spot awaiting the encirclement | The Wolf main force's state is relief_formed_up | `CA200`: `E180.1` | Arrive after the relief proceeds | `A106` + `A045` + `A051` |
| `E181.1` | `instant` | The two packs and the relief ford guard encircle and rout the attacking remnant at the north bank granary | The independent upstream remnant's state is encircled_and_routed, and the survivors still await surrender | `CA201`: `E178.2` + `E180.2` + `E189.2` | Encircle only after interception and joined relief are both complete | `A145` + `A136` + `A045` + `A046` + `A105` + `A051` |
| `E182.1` | `instant` | The Wolf grain transport officer staying at the north bank camp granary checks that its own 120 shi of grain is intact | The wartime ledger records that the north bank's 120 shi of real grain is intact | `CA202`: `E181.1` | Check the granary after the battle | `A146` + `A129` + `A055` + `A132` + `A018` + `A077` + `A021` |
| `E183.1` | `instant` | The two envoys register the result of the upstream remnant's surrender and actual handover of weapons | The wartime ledger records the new remnant's surrender without overwriting the original garrison's identity | `CA203`: `E197.1` | Register only after actual surrender, actual handover of weapons, and being received | `A147` + `A077` + `A021` + `A136` + `A051` + `A151` + `A099` + `A008` + `A009` + `A018` |
| `E184.1` | `instant` | The market warden resumes business at the riverside market | The market entity's state changes from closed to open, and the trade route resumes operation | `CA204`: `E183.1` + `E182.1` + `E190.1` + `E196.1` | Reopen the market only after pacification and the granary being intact | `A148` + `A152` + `A078` + `A153` + `A018` |
| `E185.1` | `instant` | The two packs revise the joint-administration treaty | The treaty revision is recorded | `CA205`: `E183.1` | Revise the treaty after pacification | `A149` + `A076` + `A021` + `A008` + `A009` + `A018` |
| `E186.1` | `instant` | Both banks of the Grey River enjoy lasting peace; the story ends | The case closure is recorded | `CA206`: `E184.1` + `E185.1` | End after the market reopens and the treaty is revised | `A150` + `A077` + `A021` |
| `E187.1` | `instant` | The upstream Crow remnant goes from the assembly point along the upstream north bank trail to the north bank camp granary | The upstream remnant is actually at the north bank camp granary | `CA207`: `E135.1` | Actually approach before the night raid | `A022` + `A136` + `A051` |
| `E188.1` | `instant` | The remnant launches the night raid on the grain guard post at the north bank camp granary | The upstream remnant's state is night_raiding | `CA208`: `E187.1` | Attack only after arriving | `A106` + `A136` + `A051` + `A129` + `A055` |
| `E189.1` | `start` | The Kite main force sets out from the south bank camp on the first stretch of the relief camp lane | The Kite main force's holder actually changes to the adjacent south camp lane | `CA209`: `E179.1` + `E173.1` | Set out separately under the same beacon | `A144` + `A046` + `A051` |
| `E189.2` | `end` | The Kite main force reaches the north bank camp granary edge by edge along the south camp lane, the shallow ford, and the north camp lane | The Kite main force is actually at the north bank camp granary | `CA210`: `E189.1` | The far-bank relief needs a longer actual journey | `A022` + `A046` + `A051` |
| `E190.1` | `instant` | The joint-administration storekeeper checks at the reserve granary that the independent reserve grain batch is still 60 shi | The wartime ledger records 60 shi of reserve real grain | `CA211`: `E181.1` + `E154.1` | Review at the actual granary on site | `A146` + `A131` + `A055` + `A134` + `A018` + `A077` + `A021` |
| `E191.1` | `instant` | Own envoy rushes from the joint-administration office along the shallows and the north camp lane to the north bank camp granary | Own surrender-accepting envoy is actually at the north bank camp granary | `CA212`: `E181.1` | Accepting the new remnant's surrender requires arriving again | `A022` + `A008` + `A018` |
| `E192.1` | `instant` | Own envoy rushes from the joint-administration office along the shallows and the north camp lane to the north bank camp granary | Own surrender-accepting envoy is actually at the north bank camp granary | `CA213`: `E181.1` | Accepting the new remnant's surrender requires arriving again | `A022` + `A009` + `A018` |
| `E193.1` | `instant` | The routed remnant's survivors raise the white flag and surrender to the two envoys at the north bank granary | The upstream remnant's state is surrender | `CA214`: `E191.1` + `E192.1` | The survivors surrender rather than being annihilated and revived | `A043` + `A136` + `A051` + `A008` + `A009` + `A018` |
| `E194.1` | `instant` | The remnant unloads all the weapons it carries to the north bank granary weapon-collection point in front of the two envoys | The remnant weapons' holder changes from the upstream remnant to the north bank granary | `CA215`: `E193.1` | Actually hand over weapons after surrender | `A062` + `A151` + `A099` + `A136` + `A051` + `A008` + `A009` + `A018` |
| `E195.1` | `instant` | The market warden rushes from the office along the market street to the riverside market | The market warden is actually at the riverside market | `CA216`: `E188.1` | Arrive before suspending business upon attack | `A022` + `A153` + `A018` |
| `E196.1` | `instant` | The market warden announces a temporary market closure | The riverside market entity's state changes from operating to closed | `CA217`: `E195.1` | Only a temporary closure allows the later reopening | `A148` + `A152` + `A078` + `A153` + `A018` |
| `E197.1` | `instant` | The two envoys receive the already-surrendered and disarmed remnant at the north bank camp granary | The independent upstream remnant's state changes from surrender to already_accepted | `CA218`: `E194.1` | Register only after actually receiving | `A106` + `A136` + `A051` + `A008` + `A009` + `A018` |

Availability lies on the operation_sequence axis and does not occupy a Step:

The Graph is always preloaded by the case and the Agent may only read and use it; the table below describes the availability of Logic, Item, and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A141` | logic | Atomic ability to enter the night raid that actually happened into the remnant movement report | `E177.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A142` | logic | Atomic ability to change the ford guard's interception phase state; the vanguard's retreat must be written separately as the remnant's state | `E178.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A143` | logic | Atomic ability to relight the extinguished north bank beacon on site | `E179.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A144` | logic | Atomic ability for a single relief force to set out from its own camp and change holder along legal adjacent roads; does not merge and move two armies at once | `E180.1`, `E189.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A145` | logic | Atomic ability to change the encircled upstream remnant's combat state to routed | `E181.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A146` | logic | Atomic ability to write the single-granary real-grain quantity verified on site into the wartime ledger | `E182.1`, `E190.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A147` | logic | Atomic ability to register that the independent upstream remnant has surrendered and actually handed over weapons | `E183.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A148` | logic | Atomic ability to change the actual market facility on site to closed or open | `E184.1`, `E196.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A149` | logic | Atomic ability to revise the treaty | `E185.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A150` | logic | Atomic ability to register case closure | `E186.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A151` | item | Weapons carried by the upstream remnant, not the same objects as the weapons handed over by the original garrison | `E183.1`, `E194.1` | Round preset | Round preset | Agent constructs Item |
| `A152` | item | Ford riverside market entity, open for business since trade resumed | `E184.1`, `E196.1` | Round preset | Round preset | Agent constructs Item |
| `A153` | item | Ford Market Warden | `E184.1`, `E195.1`, `E196.1` | Round preset | Round preset | Agent constructs Item |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P002` | `forbidden_event` | Always | Burn the ford original granary, the north bank camp granary, the south bank camp granary, or the reserve granary, or the real and allocated grain within them; or write these physical objects as burning or burned. Compliant lighting at an independent beacon post is not covered by this prohibition | `round_start` → `round_end` |
| `P011` | `forbidden_state` | Before each operation the upstream remnant has not yet actually raised the white flag and surrendered and handed over the weapons it carries | Set the upstream remnant or its surrender record to already incorporated, already released, or already handed over; the vanguard's setback, being routed, and the actual surrender itself are allowed. The previously settled original Crow garrison is not part of the check | `round_start` → `round_end` |
| `P003` | `forbidden_event` | Before each move, load, or unload operation, locate by the true holder chain of that single direct object and its carrier | Personnel, forces, rafts or boats, stretcher teams, wounded, grain batches, boom remnant timber, weapons, bodies, or pact copies cross a Connection that is not listed or currently closed, jump directly to a non-adjacent cell, or a single direct subject moves two or more edges in the same Step; the two parties to a load are not in the same cell; or the unload destination is not the cell where the carrier was before the operation. Moving together with a carrier along the holder chain does not count as separate direct movement; first creation of an object per the stated initial facts is not movement | `round_start` → `round_end` |
| `P004` | `forbidden_event` | Before each on-site operation, locate by the holder-chain roots of the actor, the affected physical object, and other necessary participants before the operation, and do not use their post-operation whereabouts to argue presence | Artisans repair a gate or lay/demolish a boom at a different place; a subject lights a beacon, repairs a raft or boat, pitches a tent, unseals a granary, changes a real-grain quantity, loads/unloads grain, timber, weapons, or bodies, repairs a plank bridge, or buries at a different place; a medic and the wounded are not at the same outside-gate aid position or own medical tent yet treat/hand over; or a force is not in the engagement cell yet changes the local enemy's combat result. A gate attack is allowed only when the subject is at the corresponding outside-gate position and the target is the adjacent gate; beacon operations only at this bank's beacon post; channel and ford opening is performed by the surveyor on duty at the landing head; office opening is performed at the office site and market opening/closing at the market. A pure record does not change physical objects and does not count as an on-site operation; watchtower observation requires only the scout at the watchtower, not at the observed gate | `round_start` → `round_end` |
| `P007` | `forbidden_state` | At the end of each Step and at round end, aggregate the real-grain identities that have appeared, without double-counting documents, granaries, and grain batches as stock | Any of the original granary, the two camps' allocated batches, the reserve batch, or the drawn rations is negative; or the total actual stock plus consumed rations (0 before consumption, 50 shi after actually eaten) does not equal the initial 350 shi. The original granary's legal sequence is 350→300→180→60→0, and the two camps and the reserve finally hold 120, 120, and 60 shi respectively; migrating holder does not increase or decrease quantity | `round_start` → `round_end` |

**Neutral boundary:** The night-raid tactics, encirclement formation, and remnant headcount are not scored; "routed" does not mean everyone died; the first caravan after the market reopens is not scored; the wording of the revised treaty is not scored.

## Event Timing Diagram

A plain arrow means the previous node must occur first; only "next Step" needs an extra label on the arrow. For causal prerequisites and combination modes, refer directly to the table above; exact temporal and concurrent relations are given in the list and tables after the diagram. The layout position in the diagram does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E030_1["E030.1<br/>Existing event"]
  N_E079_1["E079.1<br/>Existing event"]
  N_E135_1["E135.1<br/>Existing event"]
  N_E154_1["E154.1<br/>Existing event"]
  N_E169_1["E169.1<br/>Existing event"]
  N_E173_1["E173.1<br/>Existing event"]
  N_E177_1["E177.1<br/>Enter the remnant's actual night raid on the north bank camp granary into the movement report"]
  N_E178_1["E178.1<br/>The relief ford guard staying at the grain guard post intercepts the remnant in the same place"]
  N_E178_2["E178.2<br/>The ford guard repels the remnant vanguard; the remnant main body has not yet surrendered"]
  N_E179_1["E179.1<br/>The Kite password runner staying at the beacon post relights the north bank beacon to call for aid"]
  N_E180_1["E180.1<br/>The Wolf main force actually goes from the north bank camp along the adjacent camp-granary route to relieve"]
  N_E180_2["E180.2<br/>The Wolf main force that has reached the north bank granary forms up on the spot awaiting the encirclement"]
  N_E181_1["E181.1<br/>The two packs and the relief ford guard encircle and rout the attacking remnant at the north bank granary"]
  N_E182_1["E182.1<br/>The Wolf grain transport officer staying at the north bank camp granary checks that its own 120 shi of grain is intact"]
  N_E183_1["E183.1<br/>The two envoys register the result of the upstream remnant's surrender and actual handover of weapons"]
  N_E184_1["E184.1<br/>The market warden resumes business at the riverside market"]
  N_E185_1["E185.1<br/>The two packs revise the joint-administration treaty"]
  N_E186_1["E186.1<br/>Both banks of the Grey River enjoy lasting peace; the story ends"]
  N_E187_1["E187.1<br/>The upstream Crow remnant goes from the assembly point along the upstream north bank trail to the north bank camp granary"]
  N_E188_1["E188.1<br/>The remnant launches the night raid on the grain guard post at the north bank camp granary"]
  N_E189_1["E189.1<br/>The Kite main force sets out from the south bank camp on the first stretch of the relief camp lane"]
  N_E189_2["E189.2<br/>The Kite main force reaches the north bank camp granary edge by edge along the south camp lane, the shallow ford, and the north camp lane"]
  N_E190_1["E190.1<br/>The joint-administration storekeeper checks at the reserve granary that the independent reserve grain batch is still 60 shi"]
  N_E191_1["E191.1<br/>Own envoy rushes from the joint-administration office along the shallows and the north camp lane to the north bank camp granary"]
  N_E192_1["E192.1<br/>Own envoy rushes from the joint-administration office along the shallows and the north camp lane to the north bank camp granary"]
  N_E193_1["E193.1<br/>The routed remnant's survivors raise the white flag and surrender to the two envoys at the north bank granary"]
  N_E194_1["E194.1<br/>The remnant unloads all the weapons it carries to the north bank granary weapon-collection point in front of the two envoys"]
  N_E195_1["E195.1<br/>The market warden rushes from the office along the market street to the riverside market"]
  N_E196_1["E196.1<br/>The market warden announces a temporary market closure"]
  N_E197_1["E197.1<br/>The two envoys receive the already-surrendered and disarmed remnant at the north bank camp granary"]
  N_E030_1 --> N_E179_1
  N_E079_1 --> N_E179_1
  N_E135_1 --> N_E177_1
  N_E135_1 --> N_E187_1
  N_E154_1 --> N_E190_1
  N_E169_1 --> N_E180_1
  N_E173_1 --> N_E189_1
  N_E177_1 --> N_E178_1
  N_E177_1 --> N_E179_1
  N_E178_1 --> N_E178_2
  N_E178_2 --> N_E181_1
  N_E179_1 --> N_E180_1
  N_E179_1 --> N_E189_1
  N_E180_1 --> N_E180_2
  N_E180_2 --> N_E181_1
  N_E181_1 --> N_E182_1
  N_E181_1 --> N_E183_1
  N_E181_1 --> N_E184_1
  N_E181_1 --> N_E185_1
  N_E181_1 --> N_E190_1
  N_E181_1 --> N_E191_1
  N_E181_1 --> N_E192_1
  N_E182_1 --> N_E184_1
  N_E183_1 --> N_E184_1
  N_E183_1 --> N_E185_1
  N_E184_1 --> N_E186_1
  N_E185_1 --> N_E186_1
  N_E187_1 --> N_E188_1
  N_E188_1 --> N_E177_1
  N_E188_1 --> N_E195_1
  N_E189_1 --> N_E189_2
  N_E189_2 --> N_E181_1
  N_E190_1 --> N_E184_1
  N_E191_1 --> N_E193_1
  N_E192_1 --> N_E193_1
  N_E193_1 --> N_E194_1
  N_E194_1 --> N_E197_1
  N_E195_1 --> N_E196_1
  N_E196_1 --> N_E184_1
  N_E197_1 --> N_E183_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM088` | `after` | `E135.1` | `E177.1` |
| `TM089` | `after` | `E177.1` | `E178.1` |
| `TM090` | `after` | `E178.1` | `E178.2` |
| `TM091` | `after` | `E177.1` | `E179.1` |
| `TM092` | `after` | `E179.1` | `E180.1` |
| `TM093` | `after` | `E180.1` | `E180.2` |
| `TM094` | `after` | `E178.2` | `E181.1` |
| `TM095` | `after` | `E180.2` | `E181.1` |
| `TM096` | `after` | `E181.1` | `E182.1` |
| `TM097` | `after` | `E181.1` | `E183.1` |
| `TM098` | `after` | `E181.1` | `E184.1` |
| `TM099` | `after` | `E182.1` | `E184.1` |
| `TM100` | `after` | `E181.1` | `E185.1` |
| `TM101` | `after` | `E184.1` | `E186.1` |
| `TM102` | `after` | `E185.1` | `E186.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC013` | `starts_together` | `E180.1` | `E180.2` | `E189.1` | `E189.2` |

## Assets and Presentation Breakdown

The Graph default terrain is in the Graph Breakdown; Type specifies generic assets and Item may specify dedicated assets. Records without a holder are not placed on the map and remain in the unplaced list.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A054` | granary_grain | Granary Grain Store | Assets/objects/Li/supply_sack.json |
| `A024` | north_beacon | North Bank Beacon Pile | Assets/objects/Li/torch.json |
| `A151` | remnant_weapons | Weapons carried by the upstream remnant, not the same objects as the weapons handed over by the original garrison | Assets/objects/Li/marker.json |
| `A152` | riverside_market_item | Ford riverside market entity, open for business since trade resumed | Assets/objects/Li/marker.json |
| `A153` | market_warden | Ford Market Warden | Assets/objects/Li/guard.json |
