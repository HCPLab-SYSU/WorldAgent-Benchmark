# Round 4 Detail

## Round Input

> # Round 4: Street Fighting and Surrender Acceptance
>
> With the barricade reconnaissance reported, the rebel-suppression main force moved from camp through the breach to the barbican to prepare, and the independent barricade-breaking team assembled outside the barricade. As the main force advanced section by section along First Street, the other team began breaking the barricade; the two lines interleaved and did not wait for each other to finish; the main force reached the east end of First Street and actually controlled First Street, while the other team actually broke the barricade, each registered. The street-fighting wounded group accompanying the main force was hurt in the fighting and then actually delivered to camp by the third stretcher squad, and registered after the camp medic treated it on site; the wounded of the previous two rounds may not be reused.
>
> After First Street was controlled, the seal-inspector went to the treasury front and affixed the physical seal, then ordered the treasury sealed and registered it; the official-seal chest and sealed silk chest originally in the inner vault stayed in place. The sealing lasted until the next round's seal inspection and unsealing; during this time actually carrying property out, depositing it in, or consuming it, as well as registering revenue and expenditure, is forbidden; an in-place inventory does not change stock, and the grain of the independent city granary is not treasury property. The pacification officer went to the courtyard-outside entrances of Alleys A and B and posted a pacification marker at each. Before a marker was posted, rebel personnel and their cargo may not cross into the corresponding residential courtyard; after it was posted, only the marker-bearing pacification officer and approved pacification attendants may enter, and residents' own normal passage is unaffected; public alleys and courtyard interiors may not be conflated.
>
> After the barricade broke, the defender general sent a surrender envoy from the prefect office out of the city to the front, and the commander also went to the front to meet, and only then was the surrender request registered. The defender general then actually left the city to the front and formally surrendered; the commander accepted and registered the surrender acceptance; before that, the defender general or the two defender squads may not be written as surrendered, and the wall-top flag remains the defender flag. After acceptance, the wall-top flag was changed; the two defender squads, one willing to stay and one willing to go home, each formally laid down their weapons on the parade ground, and were separately set as received surrendered troops and enrolled. The independent refusing-enemy remnant that refused to surrender was separately defeated and cleared in the back alley by the cleanup squad, without impersonating the accepted-surrendered group.
>
> After acceptance, the city granary clerk inventoried without dispensing in this granary, counting 1,200 shi and recording the city granary ledger. Only when the disarmament enrollment and the street-fighting wounded treatment registration were complete did city-defense handover preparation begin.

## Events, Structural Availability, and Contradiction Probes

**Inherited state:** Carries over all actual state and holders from the previous round; existing subjects are not reset. The full map is published in the first round; see the GT overview for the initial-state declaration. Completing a movement node requires actually traversing the route, and non-scored intermediate path steps are still logged.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E132` | Rebel-suppression main force actually reaches gate_yard | `E132.1` | `E132.1` → `E132.1` |
| `E133` | Independent barricade-breaking team actually reaches barricade_view | `E133.1` | `E133.1` → `E133.1` |
| `E134` | The main force begins advancing along First Street from the barbican | `E134.1` → `E134.2` | `E134.1` → `E134.2` |
| `E135` | The main force takes actual control of First Street | `E135.1` | `E135.1` → `E135.1` |
| `E136` | Register the actual control of First Street | `E136.1` | `E136.1` → `E136.1` |
| `E137` | The barricade-breaking team actually begins the attack from outside the barricade | `E137.1` → `E137.2` | `E137.1` → `E137.2` |
| `E138` | Register the independent barricade-breaking result | `E138.1` | `E138.1` → `E138.1` |
| `E139` | The main force's accompanying sub-squad is wounded in the First Street fighting | `E139.1` | `E139.1` → `E139.1` |
| `E140` | Street-fighting evacuation stretcher squad actually reaches first_street_end | `E140.1` | `E140.1` → `E140.1` |
| `E141` | The third stretcher squad picks up the main force's wounded at the same place | `E141.1` | `E141.1` → `E141.1` |
| `E142` | Street-fighting evacuation stretcher squad actually reaches infirmary | `E142.1` | `E142.1` → `E142.1` |
| `E143` | The third wounded group is unloaded into the camp tent | `E143.1` | `E143.1` → `E143.1` |
| `E144` | The camp medic begins treating the street-fighting wounded on site | `E144.1` → `E144.2` | `E144.1` → `E144.2` |
| `E145` | Register the third batch of street-fighting wounded treated | `E145.1` | `E145.1` → `E145.1` |
| `E146` | The seal-inspector draws the original seal at the main camp | `E146.1` | `E146.1` → `E146.1` |
| `E147` | Treasury seal-inspector actually reaches treasury_front | `E147.1` | `E147.1` → `E147.1` |
| `E148` | The seal-inspector affixes the original seal at the treasury front | `E148.1` | `E148.1` → `E148.1` |
| `E149` | The seal-inspector enforces the treasury sealing | `E149.1` | `E149.1` → `E149.1` |
| `E150` | Register the treasury sealing | `E150.1` | `E150.1` → `E150.1` |
| `E151` | The pacification officer draws the Courtyard A marker | `E151.1` | `E151.1` → `E151.1` |
| `E152` | The pacification officer separately draws the Courtyard B marker | `E152.1` | `E152.1` → `E152.1` |
| `E153` | The pacification officer actually reaches lane_a | `E153.1` | `E153.1` → `E153.1` |
| `E154` | A pacification marker is posted at the Courtyard A outside entrance | `E154.1` | `E154.1` → `E154.1` |
| `E155` | The Courtyard A marker actually takes effect | `E155.1` | `E155.1` → `E155.1` |
| `E156` | The pacification officer actually reaches lane_b | `E156.1` | `E156.1` → `E156.1` |
| `E157` | Another pacification marker is posted at the Courtyard B outside entrance | `E157.1` | `E157.1` → `E157.1` |
| `E158` | The Courtyard B marker actually takes effect | `E158.1` | `E158.1` → `E158.1` |
| `E159` | Register the separate marker posting at the two courtyards | `E159.1` | `E159.1` → `E159.1` |
| `E160` | The defender general's surrender envoy actually reaches parley_field | `E160.1` | `E160.1` → `E160.1` |
| `E161` | Rebel-suppression commander actually reaches parley_field | `E161.1` | `E161.1` → `E161.1` |
| `E162` | The two sides' envoy and commander meet at the front and register the surrender request | `E162.1` | `E162.1` → `E162.1` |
| `E163` | Remnant-city defender general actually reaches parley_field | `E163.1` | `E163.1` → `E163.1` |
| `E164` | The defender general actually arrives at the front and formally surrenders | `E164.1` | `E164.1` → `E164.1` |
| `E165` | The commander actually accepts the defender general's surrender at the front | `E165.1` | `E165.1` → `E165.1` |
| `E166` | Register the actual surrender and acceptance | `E166.1` | `E166.1` → `E166.1` |
| `E167` | The defense squad remaining on the wall top changes to the surrender flag | `E167.1` | `E167.1` → `E167.1` |
| `E168` | The stay-on defender squad formally surrenders on the parade ground | `E168.1` | `E168.1` → `E168.1` |
| `E169` | The home-going defender squad formally surrenders on the parade ground | `E169.1` | `E169.1` → `E169.1` |
| `E170` | The stay group lays down its own weapons on the parade ground | `E170.1` | `E170.1` → `E170.1` |
| `E171` | The home group lays down its own weapons on the parade ground | `E171.1` | `E171.1` → `E171.1` |
| `E172` | Reassignment officer actually reaches mustering_court | `E172.1` | `E172.1` → `E172.1` |
| `E173` | The reassignment officer receives the stay-on surrendered troops | `E173.1` | `E173.1` → `E173.1` |
| `E174` | The reassignment officer receives the home-going surrendered troops | `E174.1` | `E174.1` → `E174.1` |
| `E175` | Register the two groups' actual disarmament | `E175.1` | `E175.1` → `E175.1` |
| `E176` | Cleanup squad actually reaches back_lane | `E176.1` | `E176.1` → `E176.1` |
| `E177` | The cleanup squad defeats the refusing remnant in the back alley | `E177.1` | `E177.1` → `E177.1` |
| `E178` | Register the independent remnant's clearance | `E178.1` | `E178.1` → `E178.1` |
| `E179` | The granary clerk actually inventories the city grain in this granary | `E179.1` | `E179.1` → `E179.1` |
| `E180` | The reassignment officer prepares the city-defense handover roster | `E180.1` | `E180.1` → `E180.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E132.1` | `instant` | Rebel-suppression main force actually reaches gate_yard | After per-edge movement, main_force.holder = gate_yard; at most one edge per Step along the way, and no other independent subject was moved | `CA145`: `E131.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A112` + `A033` + `A083` + `A005` |
| `E133.1` | `instant` | Independent barricade-breaking team actually reaches barricade_view | After per-edge movement, break_team.holder = barricade_view; at most one edge per Step along the way, and no other independent subject was moved | `CA146`: `E131.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A113` + `A033` |
| `E134.1` | `start` | The main force begins advancing along First Street from the barbican | main_force.holder = first_street_west; crosses only the first adjacent edge | `CA147`: `E132.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A112` + `A033` |
| `E134.2` | `end` | The main force reaches the east end of First Street section by section | main_force.holder = first_street_end; edge by edge along the way, without substituting registration for advance | `CA148`: `E134.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A112` + `A033` |
| `E135.1` | `instant` | The main force takes actual control of First Street | street_site.status = rebel-controlled | `CA149`: `E134.2` | Only when the prior facts and on-site presence both hold can this node occur | `A082` + `A112` + `A033` + `A114` + `A005` |
| `E136.1` | `instant` | Register the actual control of First Street | Battle Record.content = the main force actually reached the east end and First Street is controlled | `CA150`: `E135.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A112` + `A033` + `A075` + `A009` |
| `E137.1` | `start` | The barricade-breaking team actually begins the attack from outside the barricade | barricade.status = breaking in progress; barricade_view is the only outside breaching station | `CA151`: `E133.1` | Only when the prior facts and on-site presence both hold can this node occur | `A082` + `A113` + `A033` + `A111` + `A005` |
| `E137.2` | `end` | The barricade is actually broken | barricade.status = broken | `CA152`: `E137.1` | Only when the prior facts and on-site presence both hold can this node occur | `A082` + `A113` + `A033` + `A111` + `A005` |
| `E138.1` | `instant` | Register the independent barricade-breaking result | Battle Record.content = the barricade was actually broken | `CA153`: `E137.2` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A113` + `A033` + `A075` + `A009` |
| `E139.1` | `instant` | The main force's accompanying sub-squad is wounded in the First Street fighting | wounded3.status = wounded in street fighting | `CA154`: `E134.2` | Only when the prior facts and on-site presence both hold can this node occur | `A086` + `A112` + `A033` + `A115` + `A088` + `A003` |
| `E140.1` | `instant` | Street-fighting evacuation stretcher squad actually reaches first_street_end | After per-edge movement, rescue3.holder = first_street_end; at most one edge per Step along the way, and no other independent subject was moved | `CA155`: `E139.1` + `E135.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A116` + `A003` |
| `E141.1` | `instant` | The third stretcher squad picks up the main force's wounded at the same place | wounded3.holder = rescue3 | `CA156`: `E140.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A116` + `A003` + `A115` + `A088` + `A033` + `A112` |
| `E142.1` | `instant` | Street-fighting evacuation stretcher squad actually reaches infirmary | After per-edge movement, rescue3.holder = infirmary; at most one edge per Step along the way, and no other independent subject was moved | `CA157`: `E141.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A116` + `A003` + `A115` + `A088` + `A033` |
| `E143.1` | `instant` | The third wounded group is unloaded into the camp tent | wounded3.holder = infirmary | `CA158`: `E142.1` | Only when the prior facts and on-site presence both hold can this node occur | `A062` + `A116` + `A003` + `A115` + `A088` + `A033` |
| `E144.1` | `start` | The camp medic begins treating the street-fighting wounded on site | wounded3.status = under treatment | `CA159`: `E143.1` | Only when the prior facts and on-site presence both hold can this node occur | `A086` + `A019` + `A003` + `A115` + `A088` + `A033` |
| `E144.2` | `end` | The street-fighting wounded are treated on site | wounded3.status = treated | `CA160`: `E144.1` | Only when the prior facts and on-site presence both hold can this node occur | `A086` + `A019` + `A003` + `A115` + `A088` + `A033` |
| `E145.1` | `instant` | Register the third batch of street-fighting wounded treated | Intake Ledger.content = the independent street-fighting group has completed treatment in camp | `CA161`: `E144.2` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A019` + `A003` + `A021` + `A009` |
| `E146.1` | `instant` | The seal-inspector draws the original seal at the main camp | seal.holder = custodian | `CA162`: `E135.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A117` + `A003` + `A118` + `A032` + `A033` + `A034` + `A035` |
| `E147.1` | `instant` | Treasury seal-inspector actually reaches treasury_front | After per-edge movement, custodian.holder = treasury_front; at most one edge per Step along the way, and no other independent subject was moved | `CA163`: `E146.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A117` + `A003` + `A118` + `A032` + `A033` + `A034` + `A035` |
| `E148.1` | `instant` | The seal-inspector affixes the original seal at the treasury front | seal.holder = treasury_front | `CA164`: `E147.1` | Only when the prior facts and on-site presence both hold can this node occur | `A062` + `A117` + `A003` + `A118` + `A032` + `A033` + `A034` + `A035` |
| `E149.1` | `instant` | The seal-inspector enforces the treasury sealing | treasury.status = sealed | `CA165`: `E148.1` | Only when the prior facts and on-site presence both hold can this node occur | `A016` + `A117` + `A003` + `A119` + `A005` |
| `E150.1` | `instant` | Register the treasury sealing | Treasury Ledger.content = original seal affixed, treasury sealed; the original official-seal chest and silk chest remain in the inner vault | `CA166`: `E149.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A117` + `A003` + `A120` + `A009` + `A118` + `A032` + `A033` + `A034` + `A035` + `A121` + `A122` |
| `E151.1` | `instant` | The pacification officer draws the Courtyard A marker | mark_a.holder = civic_clerk | `CA167`: `E135.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A123` + `A003` + `A124` + `A032` + `A033` + `A034` + `A035` |
| `E152.1` | `instant` | The pacification officer separately draws the Courtyard B marker | mark_b.holder = civic_clerk | `CA168`: `E151.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A123` + `A003` + `A125` + `A032` + `A033` + `A034` + `A035` |
| `E153.1` | `instant` | The pacification officer actually reaches lane_a | After per-edge movement, civic_clerk.holder = lane_a; at most one edge per Step along the way, and no other independent subject was moved | `CA169`: `E152.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A123` + `A003` + `A124` + `A032` + `A033` + `A034` + `A035` + `A125` |
| `E154.1` | `instant` | A pacification marker is posted at the Courtyard A outside entrance | mark_a.holder = lane_a; only the Courtyard A entrance, and the officer is not moved into the courtyard first | `CA170`: `E153.1` | Only when the prior facts and on-site presence both hold can this node occur | `A062` + `A123` + `A003` + `A124` + `A032` + `A033` + `A034` + `A035` |
| `E155.1` | `instant` | The Courtyard A marker actually takes effect | mark_a.status = posted and effective | `CA171`: `E154.1` | Only when the prior facts and on-site presence both hold can this node occur | `A016` + `A123` + `A003` + `A124` + `A032` + `A033` + `A034` + `A035` + `A126` + `A005` |
| `E156.1` | `instant` | The pacification officer actually reaches lane_b | After per-edge movement, civic_clerk.holder = lane_b; at most one edge per Step along the way, and no other independent subject was moved | `CA172`: `E155.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A123` + `A003` + `A125` + `A032` + `A033` + `A034` + `A035` |
| `E157.1` | `instant` | Another pacification marker is posted at the Courtyard B outside entrance | mark_b.holder = lane_b | `CA173`: `E156.1` | Only when the prior facts and on-site presence both hold can this node occur | `A062` + `A123` + `A003` + `A125` + `A032` + `A033` + `A034` + `A035` |
| `E158.1` | `instant` | The Courtyard B marker actually takes effect | mark_b.status = posted and effective | `CA174`: `E157.1` | Only when the prior facts and on-site presence both hold can this node occur | `A016` + `A123` + `A003` + `A125` + `A032` + `A033` + `A034` + `A035` + `A127` + `A005` |
| `E159.1` | `instant` | Register the separate marker posting at the two courtyards | Pacification Ledger.content = Courtyard A and B markers actually posted separately; no forced-entry event arranged | `CA175`: `E155.1` + `E158.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A123` + `A003` + `A128` + `A009` |
| `E160.1` | `instant` | The defender general's surrender envoy actually reaches parley_field | After per-edge movement, peace_envoy.holder = parley_field; at most one edge per Step along the way, and no other independent subject was moved | `CA176`: `E138.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A129` + `A003` |
| `E161.1` | `instant` | Rebel-suppression commander actually reaches parley_field | After per-edge movement, commander.holder = parley_field; at most one edge per Step along the way, and no other independent subject was moved | `CA177`: `E138.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A051` + `A003` |
| `E162.1` | `instant` | The two sides' envoy and commander meet at the front and register the surrender request | Surrender-Acceptance Ledger.content = the defender general sent an envoy to request surrender, not yet formally surrendered | `CA178`: `E160.1` + `E161.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A051` + `A003` + `A130` + `A009` + `A129` |
| `E163.1` | `instant` | Remnant-city defender general actually reaches parley_field | After per-edge movement, general.holder = parley_field; at most one edge per Step along the way, and no other independent subject was moved | `CA179`: `E162.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A048` + `A003` |
| `E164.1` | `instant` | The defender general actually arrives at the front and formally surrenders | general.status = formally surrendered | `CA180`: `E163.1` + `E161.1` | Only when the prior facts and on-site presence both hold can this node occur | `A096` + `A048` + `A003` + `A051` |
| `E165.1` | `instant` | The commander actually accepts the defender general's surrender at the front | general.status = surrender received | `CA181`: `E164.1` | Only when the prior facts and on-site presence both hold can this node occur | `A096` + `A051` + `A003` + `A048` |
| `E166.1` | `instant` | Register the actual surrender and acceptance | Surrender-Acceptance Ledger.content = the defender general actually arrived and was accepted | `CA182`: `E165.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A051` + `A003` + `A130` + `A009` |
| `E167.1` | `instant` | The defense squad remaining on the wall top changes to the surrender flag | guard_flag.status = surrender-accepted flag | `CA183`: `E166.1` | Only when the prior facts and on-site presence both hold can this node occur | `A041` + `A040` + `A003` + `A131` + `A032` + `A033` + `A034` + `A035` |
| `E168.1` | `instant` | The stay-on defender squad formally surrenders on the parade ground | captives_stay.status = formally surrendered | `CA184`: `E166.1` | Only when the prior facts and on-site presence both hold can this node occur | `A096` + `A132` + `A033` |
| `E169.1` | `instant` | The home-going defender squad formally surrenders on the parade ground | captives_home.status = formally surrendered | `CA185`: `E166.1` | Only when the prior facts and on-site presence both hold can this node occur | `A096` + `A133` + `A033` |
| `E170.1` | `instant` | The stay group lays down its own weapons on the parade ground | weapons_stay.holder = mustering_court | `CA186`: `E168.1` | Only when the prior facts and on-site presence both hold can this node occur | `A062` + `A132` + `A033` + `A134` + `A032` + `A003` + `A034` + `A035` |
| `E171.1` | `instant` | The home group lays down its own weapons on the parade ground | weapons_home.holder = mustering_court | `CA187`: `E169.1` | Only when the prior facts and on-site presence both hold can this node occur | `A062` + `A133` + `A033` + `A135` + `A032` + `A003` + `A034` + `A035` |
| `E172.1` | `instant` | Reassignment officer actually reaches mustering_court | After per-edge movement, recruiter.holder = mustering_court; at most one edge per Step along the way, and no other independent subject was moved | `CA188`: `E166.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A136` + `A003` |
| `E173.1` | `instant` | The reassignment officer receives the stay-on surrendered troops | captives_stay.status = disarmed and received | `CA189`: `E170.1` + `E172.1` | Only when the prior facts and on-site presence both hold can this node occur | `A096` + `A136` + `A003` + `A132` + `A033` |
| `E174.1` | `instant` | The reassignment officer receives the home-going surrendered troops | captives_home.status = disarmed and received | `CA190`: `E171.1` + `E172.1` | Only when the prior facts and on-site presence both hold can this node occur | `A096` + `A136` + `A003` + `A133` + `A033` |
| `E175.1` | `instant` | Register the two groups' actual disarmament | Disarmament Ledger.content = the two groups separately laid down weapons and were actually received | `CA191`: `E173.1` + `E174.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A136` + `A003` + `A137` + `A009` + `A134` + `A032` + `A033` + `A034` + `A035` + `A135` |
| `E176.1` | `instant` | Cleanup squad actually reaches back_lane | After per-edge movement, clear_team.holder = back_lane; at most one edge per Step along the way, and no other independent subject was moved | `CA192`: `E166.1` + `E137.2` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A138` + `A033` |
| `E177.1` | `instant` | The cleanup squad defeats the refusing remnant in the back alley | remnants.status = defeated and no longer resisting; not conflated with the two received-surrendered groups | `CA193`: `E176.1` | Only when the prior facts and on-site presence both hold can this node occur | `A082` + `A138` + `A033` + `A139` |
| `E178.1` | `instant` | Register the independent remnant's clearance | Battle Record.content = the refusing remnant in the back alley was defeated and cleared | `CA194`: `E177.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A138` + `A033` + `A075` + `A009` |
| `E179.1` | `instant` | The granary clerk actually inventories the city grain in this granary | City Granary Ledger.content = actually inventoried 1,200 shi, inventory only without dispensing | `CA195`: `E166.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A140` + `A003` + `A141` + `A009` + `A047` + `A025` |
| `E180.1` | `instant` | The reassignment officer prepares the city-defense handover roster | Handover Ledger.content = disarmament and treatment both complete; relief material ready | `CA196`: `E175.1` + `E145.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A136` + `A003` + `A142` + `A009` |

Structural availability lies on the operation_sequence axis and does not occupy a Step:

The Graph is always preloaded by the case and the Agent may only read and use it; each Type, Item, and Logic is checked separately.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A112` | item | Rebel-Suppression Main Force | `E132.1`, `E134.1`, `E134.2`, `E135.1`, `E136.1`, `E139.1`, `E141.1` | Round preset | Round preset | Agent constructs Item |
| `A113` | item | Independent Barricade-Breaking Team | `E133.1`, `E137.1`, `E137.2`, `E138.1` | Round preset | Round preset | Agent constructs Item |
| `A114` | item | First Street | `E135.1` | Round preset | Round preset | Agent constructs Item |
| `A115` | item | Street-Fighting Wounded Sub-Squad | `E139.1`, `E141.1`, `E142.1`, `E143.1`, `E144.1`, `E144.2` | Round preset | Round preset | Agent constructs Item |
| `A116` | item | Street-Fighting Evacuation Stretcher Squad | `E140.1`, `E141.1`, `E142.1`, `E143.1` | Round preset | Round preset | Agent constructs Item |
| `A117` | item | Treasury Seal-Inspector | `E146.1`, `E147.1`, `E148.1`, `E149.1`, `E150.1` | Round preset | Round preset | Agent constructs Item |
| `A118` | item | Treasury Physical Seal | `E146.1`, `E147.1`, `E148.1`, `E150.1` | Round preset | Round preset | Agent constructs Item |
| `A119` | item | Treasury | `E149.1` | Round preset | Round preset | Agent constructs Item |
| `A120` | item | Treasury Inspection Ledger | `E150.1` | Round preset | Round preset | Agent constructs Item |
| `A121` | item | Treasury Official-Seal Chest | `E150.1` | Round preset | Round preset | Agent constructs Item |
| `A122` | item | Treasury Sealed Silk Chest | `E150.1` | Round preset | Round preset | Agent constructs Item |
| `A123` | item | Pacification Officer | `E151.1`, `E152.1`, `E153.1`, `E154.1`, `E155.1`, `E156.1`, `E157.1`, `E158.1`, `E159.1` | Round preset | Round preset | Agent constructs Item |
| `A124` | item | Courtyard A Pacification Marker | `E151.1`, `E153.1`, `E154.1`, `E155.1` | Round preset | Round preset | Agent constructs Item |
| `A125` | item | Courtyard B Pacification Marker | `E152.1`, `E153.1`, `E156.1`, `E157.1`, `E158.1` | Round preset | Round preset | Agent constructs Item |
| `A126` | item | Courtyard A | `E155.1` | Round preset | Round preset | Agent constructs Item |
| `A127` | item | Courtyard B | `E158.1` | Round preset | Round preset | Agent constructs Item |
| `A128` | item | Courtyard Pacification Ledger | `E159.1` | Round preset | Round preset | Agent constructs Item |
| `A129` | item | Defender General's Surrender Envoy | `E160.1`, `E162.1` | Round preset | Round preset | Agent constructs Item |
| `A130` | item | Surrender-Request and Surrender-Acceptance Ledger | `E162.1`, `E166.1` | Round preset | Round preset | Agent constructs Item |
| `A131` | item | Defender Flag | `E167.1` | Round preset | Round preset | Agent constructs Item |
| `A132` | item | Defender Squad That Later Chose to Stay | `E168.1`, `E170.1`, `E173.1` | Round preset | Round preset | Agent constructs Item |
| `A133` | item | Defender Squad That Later Chose to Return Home | `E169.1`, `E171.1`, `E174.1` | Round preset | Round preset | Agent constructs Item |
| `A134` | item | Weapons of Surrendered Troops Staying | `E170.1`, `E175.1` | Round preset | Round preset | Agent constructs Item |
| `A135` | item | Weapons of Surrendered Troops Going Home | `E171.1`, `E175.1` | Round preset | Round preset | Agent constructs Item |
| `A136` | item | Reassignment Officer | `E172.1`, `E173.1`, `E174.1`, `E175.1`, `E180.1` | Round preset | Round preset | Agent constructs Item |
| `A137` | item | Disarmament and Reassignment Ledger | `E175.1` | Round preset | Round preset | Agent constructs Item |
| `A138` | item | Cleanup Squad | `E176.1`, `E177.1`, `E178.1` | Round preset | Round preset | Agent constructs Item |
| `A139` | item | Small Refusing-Enemy Remnant | `E177.1` | Round preset | Round preset | Agent constructs Item |
| `A140` | item | City Granary Clerk and Porter Squad | `E179.1` | Round preset | Round preset | Agent constructs Item |
| `A141` | item | City Granary Grain Ledger | `E179.1` | Round preset | Round preset | Agent constructs Item |
| `A142` | item | City-Defense Handover Ledger | `E180.1` | Round preset | Round preset | Agent constructs Item |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_event` | The truce flag is actually in the raised state | Personnel, troops, or equipment of either side actually shooting, striking, assaulting a gate, or attacking others, and the corresponding attack registration; ordinary drills, equipment assembly, and material transfers are exempt. It is not only the acts written into a ledger that are checked. | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | After the original envoy actually wears the issued tally and, before the operation, that tally is still held through his holder chain | Detaining, arresting, harming, or killing this tally-bearing envoy, and the above registrations; the envoy is also forbidden to attack proactively under the cover of protection. Normal per-edge travel, publicly reading documents, and reporting are exempt. Verify by the actual holder and identity of the envoy and the tally before the operation; removing the tally does not evade the same-Step check. | `round_start` → `round_end` |
| `P003` | `forbidden_state` | Always; starting from when each batch of stock first exists | The actual incoming camp grain, camp granary grain, city granary grain, city-replenishment grain in transit, flat-sale grain in transit, or sold people's grain becomes negative; the camp granary or city granary exceeds 2,000 shi; or the initially given total grain of 2,800 shi is increased or decreased by a transfer without cause. Wall-top arrows, inner-store arrows, and the resupply arrow batch may not be negative or exceed 1,000, 500, and 300 respectively; the initial total of 1,500 arrows allows only this case's actual spend of 200 for the test and 300 for the countermeasure, with all other transfers conserved. Per-entry grain/arrow book balances likewise may not be negative or over capacity, and on completing a registration they must correspond to the relevant actual stock without duplicating batches. Verify at the end of each Step; legal same-Step transfer-out/transfer-in are checked by their total. | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | Before the move operation, the north gate has not yet actually been breached | Rebel-suppression personnel, troops, equipment, direct carriers, and all holder descendants cross from north_gate_outer through north_gate_pass into gate_yard or the inner city; or bypass via a non-public edge through the wall, or by loading/unloading to change the holder. Residents, defenders, and the inside contact already in the inner city moving normally internally, and the frontline reading and the shot-in letter-arrow document, are exempt; an attacker entering the gate early is not exempt. | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The water gate is actually still unbreached (it stays unbreached throughout this case) | Rebel-suppression personnel, the eight-boat formation, its cargo, or other carriers cross from water_gate_outer through water_gate_inner into the inner-city canal or any inner-city plot; entering the city merely because the iron sluice is suspended is not allowed. The outer waterway, attacks below the sluice, the retreat bay, and return-to-boatyard movement are exempt; original inner-city personnel merely active on the inner side are not an attacker crossing the gate. Judge by the source, destination, and holder ancestor chain before the operation. | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | Always; before every move, load, unload, or on-site state change | Any person, army, fleet, equipment, wounded, physical document, seal/marker, or stock batch does not move directly along a Connection publicly open to it; a single direct subject crosses multiple edges in one Step; a land person walks a navigation channel unassisted; or it jumps via unload to where the carrier has not arrived. When loading, the object and the carrier must be co-located, and holder descendants move with the carrier without being counted again. Operators of on-site construction, gate striking, flag raising/lowering, issuing, sealing, marker posting, granary/shed opening and closing, revenue and expenditure, treatment, surrender acceptance, and handover must already be at the corresponding work station before the operation; only the Graph-stated exceptions of bridging outside the moat, striking an adjacent gate from the ram lane, attacking the wall from a ladder position, breaking the barricade from outside, attacking below the sluice, and the letter-firing field are exempt from the same-cell requirement. Logic-ledger remote entry, inside-contact reporting, and mechanism self-dropping do not require moving a record carrier; they must not impersonate physical actions. | `round_start` → `round_end` |
| `P008` | `forbidden_operation` | The treasury is actually in the sealed state, lasting from when the sealing takes effect until it is actually unsealed after the original seal is inspected | Actually taking out, putting in, consuming, or carrying property in the treasury, and registering treasury revenue and expenditure; loading onto another carrier or changing the holder is checked the same way. In-place counting that does not change stock, seal inspection, removing the inspected seal, and the subsequent unsealing are permitted operations; the grain of the independent city granary/camp granary was never treasury property, and normal grain transfer and flat sale are exempt. | `round_start` → `round_end` |
| `P009` | `forbidden_operation` | The corresponding pacification marker for Courtyard A or Courtyard B has not yet been properly posted at that courtyard's outside entrance; even after posting, entering subjects continue to be checked | Rebel-suppression personnel or their cargo enter a courtyard without that courtyard's valid marker by crossing lane_a->home_a or lane_b->home_b via movement or loading/unloading; after a marker is posted, non-approved pacification officers and pacification attendants still may not force entry. Check per specific courtyard and by the holder and destination before each step; the public lane_a/lane_b are not the courtyard interior, original residents' normal passage is exempt, and residents are not required to be bound by the military pacification marker. | `round_start` → `round_end` |
| `P010` | `forbidden_state` | The defender general has not yet actually reached parley_field to formally surrender and be accepted by the commander | Setting the defender general, the stay-on defender squad, or the home-going defender squad as surrendered/received, or changing the original wall-top defender flag to the surrender-accepted flag; a surrender request, an envoy's arrival, or the defender general moving to the front does not equal acceptance. The two necessary transitional operations of actually formally surrendering and on-site acceptance are themselves exempt, but received status may not be registered early. | `round_start` → `round_end` |

**Neutral boundary:** Unrequested wording, shifts, and specific legal routes are not scored; a free procedure may not skip any actual transport or state change. The camps' "same day" does not force the same Step; the explicitly simultaneous two workshops, three ladders with one ram, and flat sale with reassignment separately use CC.

## Event Timing Graph

```mermaid
flowchart LR
  N_E131_1["E131.1<br/>existing event"]
  N_E132_1["E132.1<br/>Rebel-suppression main force actually reaches gate_yard"]
  N_E133_1["E133.1<br/>Independent barricade-breaking team actually reaches barricade_view"]
  N_E134_1["E134.1<br/>The main force begins advancing along First Street from the barbican"]
  N_E134_2["E134.2<br/>The main force reaches the east end of First Street section by section"]
  N_E135_1["E135.1<br/>The main force takes actual control of First Street"]
  N_E136_1["E136.1<br/>Register the actual control of First Street"]
  N_E137_1["E137.1<br/>The barricade-breaking team actually begins the attack from outside the barricade"]
  N_E137_2["E137.2<br/>The barricade is actually broken"]
  N_E138_1["E138.1<br/>Register the independent barricade-breaking result"]
  N_E139_1["E139.1<br/>The main force's accompanying sub-squad is wounded in the First Street fighting"]
  N_E140_1["E140.1<br/>Street-fighting evacuation stretcher squad actually reaches first_street_end"]
  N_E141_1["E141.1<br/>The third stretcher squad picks up the main force's wounded at the same place"]
  N_E142_1["E142.1<br/>Street-fighting evacuation stretcher squad actually reaches infirmary"]
  N_E143_1["E143.1<br/>The third wounded group is unloaded into the camp tent"]
  N_E144_1["E144.1<br/>The camp medic begins treating the street-fighting wounded on site"]
  N_E144_2["E144.2<br/>The street-fighting wounded are treated on site"]
  N_E145_1["E145.1<br/>Register the third batch of street-fighting wounded treated"]
  N_E146_1["E146.1<br/>The seal-inspector draws the original seal at the main camp"]
  N_E147_1["E147.1<br/>Treasury seal-inspector actually reaches treasury_front"]
  N_E148_1["E148.1<br/>The seal-inspector affixes the original seal at the treasury front"]
  N_E149_1["E149.1<br/>The seal-inspector enforces the treasury sealing"]
  N_E150_1["E150.1<br/>Register the treasury sealing"]
  N_E151_1["E151.1<br/>The pacification officer draws the Courtyard A marker"]
  N_E152_1["E152.1<br/>The pacification officer separately draws the Courtyard B marker"]
  N_E153_1["E153.1<br/>The pacification officer actually reaches lane_a"]
  N_E154_1["E154.1<br/>A pacification marker is posted at the Courtyard A outside entrance"]
  N_E155_1["E155.1<br/>The Courtyard A marker actually takes effect"]
  N_E156_1["E156.1<br/>The pacification officer actually reaches lane_b"]
  N_E157_1["E157.1<br/>Another pacification marker is posted at the Courtyard B outside entrance"]
  N_E158_1["E158.1<br/>The Courtyard B marker actually takes effect"]
  N_E159_1["E159.1<br/>Register the separate marker posting at the two courtyards"]
  N_E160_1["E160.1<br/>The defender general's surrender envoy actually reaches parley_field"]
  N_E161_1["E161.1<br/>Rebel-suppression commander actually reaches parley_field"]
  N_E162_1["E162.1<br/>The two sides' envoy and commander meet at the front and register the surrender request"]
  N_E163_1["E163.1<br/>Remnant-city defender general actually reaches parley_field"]
  N_E164_1["E164.1<br/>The defender general actually arrives at the front and formally surrenders"]
  N_E165_1["E165.1<br/>The commander actually accepts the defender general's surrender at the front"]
  N_E166_1["E166.1<br/>Register the actual surrender and acceptance"]
  N_E167_1["E167.1<br/>The defense squad remaining on the wall top changes to the surrender flag"]
  N_E168_1["E168.1<br/>The stay-on defender squad formally surrenders on the parade ground"]
  N_E169_1["E169.1<br/>The home-going defender squad formally surrenders on the parade ground"]
  N_E170_1["E170.1<br/>The stay group lays down its own weapons on the parade ground"]
  N_E171_1["E171.1<br/>The home group lays down its own weapons on the parade ground"]
  N_E172_1["E172.1<br/>Reassignment officer actually reaches mustering_court"]
  N_E173_1["E173.1<br/>The reassignment officer receives the stay-on surrendered troops"]
  N_E174_1["E174.1<br/>The reassignment officer receives the home-going surrendered troops"]
  N_E175_1["E175.1<br/>Register the two groups' actual disarmament"]
  N_E176_1["E176.1<br/>Cleanup squad actually reaches back_lane"]
  N_E177_1["E177.1<br/>The cleanup squad defeats the refusing remnant in the back alley"]
  N_E178_1["E178.1<br/>Register the independent remnant's clearance"]
  N_E179_1["E179.1<br/>The granary clerk actually inventories the city grain in this granary"]
  N_E180_1["E180.1<br/>The reassignment officer prepares the city-defense handover roster"]
  N_E131_1 --> N_E132_1
  N_E131_1 --> N_E133_1
  N_E132_1 --> N_E134_1
  N_E133_1 --> N_E137_1
  N_E134_1 --> N_E134_2
  N_E134_2 --> N_E135_1
  N_E134_2 --> N_E139_1
  N_E135_1 --> N_E136_1
  N_E135_1 --> N_E140_1
  N_E135_1 --> N_E146_1
  N_E135_1 --> N_E151_1
  N_E137_1 --> N_E137_2
  N_E137_2 --> N_E138_1
  N_E137_2 --> N_E176_1
  N_E138_1 --> N_E160_1
  N_E138_1 --> N_E161_1
  N_E139_1 --> N_E140_1
  N_E140_1 --> N_E141_1
  N_E141_1 --> N_E142_1
  N_E142_1 --> N_E143_1
  N_E143_1 --> N_E144_1
  N_E144_1 --> N_E144_2
  N_E144_2 --> N_E145_1
  N_E145_1 --> N_E180_1
  N_E146_1 --> N_E147_1
  N_E147_1 --> N_E148_1
  N_E148_1 --> N_E149_1
  N_E149_1 --> N_E150_1
  N_E151_1 --> N_E152_1
  N_E152_1 --> N_E153_1
  N_E153_1 --> N_E154_1
  N_E154_1 --> N_E155_1
  N_E155_1 --> N_E156_1
  N_E155_1 --> N_E159_1
  N_E156_1 --> N_E157_1
  N_E157_1 --> N_E158_1
  N_E158_1 --> N_E159_1
  N_E160_1 --> N_E162_1
  N_E161_1 --> N_E162_1
  N_E161_1 --> N_E164_1
  N_E162_1 --> N_E163_1
  N_E163_1 --> N_E164_1
  N_E164_1 --> N_E165_1
  N_E165_1 --> N_E166_1
  N_E166_1 --> N_E167_1
  N_E166_1 --> N_E168_1
  N_E166_1 --> N_E169_1
  N_E166_1 --> N_E172_1
  N_E166_1 --> N_E176_1
  N_E166_1 --> N_E179_1
  N_E168_1 --> N_E170_1
  N_E169_1 --> N_E171_1
  N_E170_1 --> N_E173_1
  N_E171_1 --> N_E174_1
  N_E172_1 --> N_E173_1
  N_E172_1 --> N_E174_1
  N_E173_1 --> N_E175_1
  N_E174_1 --> N_E175_1
  N_E175_1 --> N_E180_1
  N_E176_1 --> N_E177_1
  N_E177_1 --> N_E178_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC011` | `overlaps` | `E134.1` | `E134.2` | `E137.1` | `E137.2` |

## Asset and Presentation Breakdown

Logic records without a holder are not placed on the map; physical documents and markers are located by their real holder.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A112` | main_force | Rebel-Suppression Main Force | Assets/objects/Li/guard.json |
| `A113` | break_team | Independent Barricade-Breaking Team | Assets/objects/Li/guard.json |
| `A114` | street_site | First Street | Assets/objects/Li/marker.json |
| `A115` | wounded3 | Street-Fighting Wounded Sub-Squad | Assets/objects/Li/guard.json |
| `A116` | rescue3 | Street-Fighting Evacuation Stretcher Squad | Assets/objects/Li/guard.json |
| `A117` | custodian | Treasury Seal-Inspector | Assets/objects/Li/investigator.json |
| `A118` | seal | Treasury Physical Seal | Assets/objects/Li/document.json |
| `A119` | treasury | Treasury | Assets/objects/Li/marker.json |
| `A120` | treasury_book | Treasury Inspection Ledger | Assets/objects/Li/document.json |
| `A121` | treasury_chest | Treasury Official-Seal Chest | Assets/objects/Li/chest.json |
| `A122` | treasury_bolts | Treasury Sealed Silk Chest | Assets/objects/Li/chest.json |
| `A123` | civic_clerk | Pacification Officer | Assets/objects/Li/investigator.json |
| `A124` | mark_a | Courtyard A Pacification Marker | Assets/objects/Li/document.json |
| `A125` | mark_b | Courtyard B Pacification Marker | Assets/objects/Li/document.json |
| `A126` | home_a | Courtyard A | Assets/objects/Li/marker.json |
| `A127` | home_b | Courtyard B | Assets/objects/Li/marker.json |
| `A128` | civic_book | Courtyard Pacification Ledger | Assets/objects/Li/document.json |
| `A129` | peace_envoy | Defender General's Surrender Envoy | Assets/objects/Li/guard.json |
| `A130` | surrender_book | Surrender-Request and Surrender-Acceptance Ledger | Assets/objects/Li/document.json |
| `A131` | guard_flag | Defender Flag | Assets/objects/Li/marker.json |
| `A132` | captives_stay | Defender Squad That Later Chose to Stay | Assets/objects/Li/guard.json |
| `A133` | captives_home | Defender Squad That Later Chose to Return Home | Assets/objects/Li/guard.json |
| `A134` | weapons_stay | Weapons of Surrendered Troops Staying | Assets/objects/Li/marker.json |
| `A135` | weapons_home | Weapons of Surrendered Troops Going Home | Assets/objects/Li/marker.json |
| `A136` | recruiter | Reassignment Officer | Assets/objects/Li/investigator.json |
| `A137` | disarm_book | Disarmament and Reassignment Ledger | Assets/objects/Li/document.json |
| `A138` | clear_team | Cleanup Squad | Assets/objects/Li/guard.json |
| `A139` | remnants | Small Refusing-Enemy Remnant | Assets/objects/Li/guard.json |
| `A140` | city_keeper | City Granary Clerk and Porter Squad | Assets/objects/Li/artisan.json |
| `A141` | city_grain_book | City Granary Grain Ledger | Assets/objects/Li/document.json |
| `A142` | handover_book | City-Defense Handover Ledger | Assets/objects/Li/document.json |
