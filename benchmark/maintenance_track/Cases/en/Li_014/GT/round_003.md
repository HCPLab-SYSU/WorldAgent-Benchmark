# Round 3 Details

## Round Input

> # Round 3: Split Sheltering in the Storm
>
> The convoy follows the decided southern detour to the dry canyon mouth, while the advance crew observes the existing cloud record. The quartermaster reports the black-storm warning, then the wind wall presses in and the shelter order takes effect. The scribe, the guide and the two work crews join the cargo team in place, and the ration clerk joins the water team; the two teams begin sheltering separately at the same moment. The storm tears one camel driver away from the team: he actually leaves the team and is forced along the canyon road deep into the trace, weakened; this is a scattering by external force, not voluntary solo travel, and it is not that a story character already knows his whereabouts. The cargo team follows the road to Rock Niche and the water team to the culvert, and each registers a shelter book after stopping safely.
>
> During the storm ordinary walking is forbidden; only direct sheltering and necessary reinforcement are allowed; the above scattering caused by the storm does not count as violating the order. Only after both teams are hidden does the storm pass and the ban lift, and each walks out of its shelter back to the canyon mouth, registering its exit separately. The quartermaster takes roll call and counts the camels, then writes a muster book confirming that one camel driver is missing. The rule that one may not walk alone where no marker is set still applies; the dispatched group water-survey, rescue, count and reinforcement work moves on its designated task route and may not use its name to wander anywhere.
>
> After the muster, the permit-bearing advance crew goes to Vein Bend and starts surveying water, actually finding a limited twenty skins of drawable clear water, and annotates the discovery onto the map. The cistern burial crew goes to Vein Bend, draws all twenty skins into the carried empty barrel, and carries the barrel to the Tank Bing site. At the same moment as the Bing pit is dug, the cargo team, already at the buried cargo row, begins the rescue. Once the Bing pit is ready and the tank buried, the twenty skins in the barrel are poured into the empty Tank Bing, the barrel drops to zero, the count is checked, and the independent marker Bing is raised. The cargo-row rescue first digs away the sand, exposes the goods, and then loads the same batch of goods back onto the camel train actually present, without adding salt or cloth from nothing.
>
> The advance crew returns from Vein Bend to Canyon Gather to examine the starting footprint and records the trace direction; here only the clue is found, not yet the person himself. The scribe archives the wind record. The ration clerk goes to the culvert and actually counts the six skins of water stored there, records a count book, and then returns to the canyon mouth. The quartermaster writes the missing-person news into a letter, hands it to the canyon-mouth messenger to relay to the family, and records a letter book. The support crew already at the culvert starts reinforcing the support after the count, and records the book only after the reinforcement is actually complete. Only after the cargo team brings its rescued loads back to the canyon mouth and the water count is also complete are the ten loads of water transferred from the water camel train to the cargo camel train in the same cell, and the adjustment book is recorded. The dispatched workers return to the canyon mouth and rejoin, leaving a team for the search.

## Events, Structural Availability and Contradiction Probes

The newly added camel driver is the same person with the team, initially with the cargo team and able to walk; his storm scattering, weakening, rescue and treatment keep the same identity. The storm's forced displacement still moves edge by edge, exempting only the ban/solo-travel rule, not map passability. The two sheltering teams actually move after detaching from the main team in place, and the main team stays at the canyon mouth as the gathering base; no one substitutes a shelter book for sheltering. The vein remaining 20, the water barrel 0, Tank Bing 0 and the culvert water 6 are all real finite stocks.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E069` | Main team starts turning toward the dry canyon | `E069.1` | `E069.1` → `E069.1` |
| `E070` | Main team follows the southern detour to the canyon mouth | `E070.1` → `E070.2` | `E070.1` → `E070.2` |
| `E071` | Quartermaster reports the black-storm warning | `E071.1` → `E071.2` | `E071.1` → `E071.2` |
| `E072` | Scribe joins the cargo team in place | `E072.1` | `E072.1` → `E072.1` |
| `E073` | Ration Clerk joins the water team in place | `E073.1` | `E073.1` → `E073.1` |
| `E074` | Guide joins the cargo team in place | `E074.1` | `E074.1` → `E074.1` |
| `E075` | Cistern burial crew joins the cargo team in place | `E075.1` | `E075.1` → `E075.1` |
| `E076` | Advance crew joins the cargo team in place | `E076.1` | `E076.1` → `E076.1` |
| `E077` | Cargo team starts sheltering | `E077.1` → `E077.2` → `E077.3` | `E077.1` → `E077.3` |
| `E078` | Water team starts sheltering | `E078.1` → `E078.2` → `E078.3` | `E078.1` → `E078.3` |
| `E079` | The storm tears the camel driver away from the team | `E079.1` → `E079.2` → `E079.3` | `E079.1` → `E079.3` |
| `E080` | The lost camel driver weakens | `E080.1` | `E080.1` → `E080.1` |
| `E081` | Quartermaster writes the cargo-team shelter book | `E081.1` | `E081.1` → `E081.1` |
| `E082` | Ration Clerk writes the water-team shelter book | `E082.1` | `E082.1` → `E082.1` |
| `E083` | The storm passes and lifts the shelter order | `E083.1` | `E083.1` → `E083.1` |
| `E084` | Cargo team actually leaves Rock Niche back to the canyon mouth | `E084.1` → `E084.2` | `E084.1` → `E084.2` |
| `E085` | Water team actually leaves the culvert back to the canyon mouth | `E085.1` → `E085.2` | `E085.1` → `E085.2` |
| `E086` | Quartermaster registers the cargo team's exit | `E086.1` | `E086.1` → `E086.1` |
| `E087` | Ration Clerk registers the water team's exit | `E087.1` | `E087.1` → `E087.1` |
| `E088` | Quartermaster actually takes roll call and counts the camels | `E088.1` → `E088.2` | `E088.1` → `E088.2` |
| `E089` | Advance crew carries the marker to Vein Bend | `E089.1` | `E089.1` → `E089.1` |
| `E090` | Advance crew starts surveying the water | `E090.1` → `E090.2` → `E090.3` | `E090.1` → `E090.3` |
| `E091` | Cistern burial crew carries the empty barrel to Vein Bend | `E091.1` → `E091.2` | `E091.1` → `E091.2` |
| `E092` | Crew loads the same twenty skins into the water barrel | `E092.1` | `E092.1` → `E092.1` |
| `E093` | Crew carries the full barrel to the Tank Bing site | `E093.1` | `E093.1` → `E093.1` |
| `E094` | Crew digs the Bing pit | `E094.1` → `E094.2` → `E094.3` | `E094.1` → `E094.3` |
| `E095` | Crew pours the full barrel into Tank Bing | `E095.1` → `E095.2` → `E095.3` | `E095.1` → `E095.3` |
| `E096` | Crew pours the same twenty skins into Tank Bing | `E096.1` | `E096.1` → `E096.1` |
| `E097` | Advance crew goes to Canyon Gather to examine the starting footprint | `E097.1` | `E097.1` → `E097.1` |
| `E098` | Advance crew determines the trace direction | `E098.1` → `E098.2` | `E098.1` → `E098.2` |
| `E099` | Cargo team brings the quartermaster and camel train to the buried cargo row | `E099.1` | `E099.1` → `E099.1` |
| `E100` | Quartermaster leads the team to start digging out the cargo | `E100.1` → `E100.2` → `E100.3` | `E100.1` → `E100.3` |
| `E101` | Cargo team brings the rescued goods back to the canyon mouth | `E101.1` | `E101.1` → `E101.1` |
| `E102` | Scribe organizes the wind record | `E102.1` → `E102.2` | `E102.1` → `E102.2` |
| `E103` | Ration Clerk returns to the culvert to verify the water | `E103.1` | `E103.1` → `E103.1` |
| `E104` | Ration Clerk actually counts the culvert water | `E104.1` → `E104.2` | `E104.1` → `E104.2` |
| `E105` | Ration Clerk returns to the canyon mouth | `E105.1` → `E105.2` | `E105.1` → `E105.2` |
| `E106` | Quartermaster writes the missing-person family letter | `E106.1` → `E106.2` → `E106.3` | `E106.1` → `E106.3` |
| `E107` | Support crew starts reinforcing the culvert support | `E107.1` → `E107.2` → `E107.3` | `E107.1` → `E107.3` |
| `E108` | Quartermaster adjusts the water loads in the same cell | `E108.1` → `E108.2` | `E108.1` → `E108.2` |
| `E109` | Cistern burial crew returns to the canyon mouth | `E109.1` → `E109.2` | `E109.1` → `E109.2` |
| `E110` | Advance crew returns to the canyon mouth | `E110.1` → `E110.2` | `E110.1` → `E110.2` |
| `E111` | Cargo team rejoins the main team at the canyon mouth | `E111.1` | `E111.1` → `E111.1` |
| `E112` | Water team rejoins the main team at the canyon mouth | `E112.1` | `E112.1` → `E112.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E069.1` | instant | Main team starts turning toward the dry canyon | convoy.phase=marching | `CA108`: `E059.2` + `E067.2` + `E068.2` + `E054.2` + `E066.1` | Last round's work and rejoining are complete | `A065` + `A040` + `A039` |
| `E070.1` | instant | Main team follows the southern detour to the canyon mouth | convoy holder=canyon_mouth | `CA109`: `E069.1` | Actually reaches the canyon mouth after starting | `A013` + `A040` + `A039` |
| `E070.2` | instant | Main team stops at the canyon mouth | convoy.phase=camped | `CA110`: `E070.1` | The real base for waiting for the subteams | `A066` + `A040` + `A039` |
| `E071.1` | instant | Quartermaster reports the black-storm warning | warning_board.note=northwest wind wall pressing in | `CA111`: `E070.2` + `E053.2` | Has the cloud observation and has reached the canyon mouth | `A115` + `A126` + `A044` + `A073` + `A016` |
| `E071.2` | instant | The wind wall arrives and the shelter order takes effect | warning_board.phase=active | `CA112`: `E071.1` | The actual danger window begins | `A140` + `A126` + `A073` |
| `E072.1` | instant | Scribe joins the cargo team in place | scribe holder=cargo_team | `CA113`: `E071.2` | First determine the real shelter carrier | `A064` + `A046` + `A041` + `A016` + `A039` |
| `E073.1` | instant | Ration Clerk joins the water team in place | ration_clerk holder=water_team | `CA114`: `E071.2` | The other sheltering subteam | `A064` + `A045` + `A042` + `A016` + `A039` |
| `E074.1` | instant | Guide joins the cargo team in place | guide holder=cargo_team | `CA115`: `E071.2` | Joins in the same cell | `A064` + `A047` + `A041` + `A016` + `A039` |
| `E075.1` | instant | Cistern burial crew joins the cargo team in place | dig_crew holder=cargo_team | `CA116`: `E071.2` | Joins independently | `A064` + `A024` + `A041` + `A069` + `A039` |
| `E076.1` | instant | Advance crew joins the cargo team in place | marker_crew holder=cargo_team | `CA117`: `E071.2` | Joins independently | `A064` + `A048` + `A041` + `A069` + `A039` |
| `E077.1` | start | Cargo team starts sheltering | cargo_team.phase=evacuating | `CA118`: `E072.1` + `E074.1` + `E075.1` + `E076.1` | People have been assigned to the cargo team | `A141` + `A041` + `A039` |
| `E078.1` | start | Water team starts sheltering | water_team.phase=evacuating | `CA119`: `E073.1` | Starts the other action at the same moment | `A141` + `A042` + `A039` |
| `E079.1` | instant | The storm tears the camel driver away from the team | lost_driver holder=canyon_mouth | `CA120`: `E077.1` + `E078.1` | Originally with the cargo team; detaches in the same cell while still at the canyon mouth | `A139` + `A142` + `A016` |
| `E079.2` | instant | The scattered camel driver drifts along the canyon road deep into the trace | lost_driver holder=lost_track | `CA121`: `E079.1` | The forced displacement still goes edge by open edge | `A139` + `A142` + `A016` |
| `E079.3` | instant | The scattered camel driver becomes lost | lost_driver.phase=lost | `CA122`: `E079.2` | The actual person state, not a person created by the muster book; this node writes one field once, and its ends trigger independently and complete in the same Step via CC | `A143` + `A142` + `A016` |
| `E080.1` | instant | The lost camel driver weakens | lost_driver.health=weak | `CA123`: `E079.2` | The actual person state, not a person created by the muster book; this node writes one field once, and its ends trigger independently and complete in the same Step via CC | `A144` + `A142` + `A016` |
| `E077.2` | progress | Cargo team reaches Rock Niche | cargo_team holder=rock_niche | `CA124`: `E079.1` + `E077.1` | After the person is scattered, the main body actually walks into shelter | `A013` + `A041` + `A039` |
| `E078.2` | progress | Water team reaches the culvert | water_team holder=culvert_hole | `CA125`: `E078.1` | Shelters independently edge by edge | `A013` + `A042` + `A039` |
| `E077.3` | end | Cargo team hides safely in Rock Niche | cargo_team.phase=sheltered | `CA126`: `E077.2` | State changes after arrival | `A145` + `A041` + `A039` |
| `E078.3` | end | Water team hides safely in the culvert | water_team.phase=sheltered | `CA127`: `E078.2` | State changes after arrival | `A145` + `A042` + `A039` |
| `E081.1` | instant | Quartermaster writes the cargo-team shelter book | cargo_shelter_book records Rock Niche as sheltered | `CA128`: `E077.3` | The book is with the quartermaster at Rock Niche | `A116` + `A127` + `A044` + `A072` + `A016` |
| `E082.1` | instant | Ration Clerk writes the water-team shelter book | water_shelter_book records the culvert as sheltered | `CA129`: `E078.3` | The book is with the ration clerk at the culvert | `A116` + `A128` + `A045` + `A072` + `A016` |
| `E083.1` | instant | The storm passes and lifts the shelter order | warning_board.phase=clear | `CA130`: `E081.1` + `E082.1` + `E079.3` + `E080.1` | Ordinary exit is allowed only after the danger ends | `A146` + `A126` + `A073` |
| `E084.1` | instant | Cargo team actually leaves Rock Niche back to the canyon mouth | cargo_team holder=canyon_mouth | `CA131`: `E083.1` | The exit position change is independent of the record | `A013` + `A041` + `A039` |
| `E085.1` | instant | Water team actually leaves the culvert back to the canyon mouth | water_team holder=canyon_mouth | `CA132`: `E083.1` | The ban is lifted | `A013` + `A042` + `A039` |
| `E084.2` | instant | Cargo team ends sheltering and stops at the canyon mouth | cargo_team.phase=camped | `CA133`: `E084.1` | Truly no longer sheltered | `A066` + `A041` + `A039` |
| `E085.2` | instant | Water team ends sheltering and stops at the canyon mouth | water_team.phase=camped | `CA134`: `E085.1` | Independent end state | `A066` + `A042` + `A039` |
| `E086.1` | instant | Quartermaster registers the cargo team's exit | cargo_shelter_book appends the canyon-mouth exit as ended | `CA135`: `E084.2` | Has actually exited | `A116` + `A127` + `A044` + `A072` + `A016` |
| `E087.1` | instant | Ration Clerk registers the water team's exit | water_shelter_book appends the canyon-mouth exit as ended | `CA136`: `E085.2` | Has actually exited | `A116` + `A128` + `A045` + `A072` + `A016` |
| `E088.1` | instant | Quartermaster actually takes roll call and counts the camels | muster_book.phase=counted | `CA137`: `E086.1` + `E087.1` | Both teams actually return before the joint count | `A147` + `A129` + `A044` + `A142` + `A020` + `A016` |
| `E088.2` | instant | Quartermaster writes the missing-member result | muster_book.content records one same camel driver missing, salt 40, cloth 25, water 10 still present | `CA138`: `E088.1` | The conclusion is written separately after the actual count | `A117` + `A129` + `A044` + `A020` + `A016` |
| `E089.1` | instant | Advance crew carries the marker to Vein Bend | marker_crew holder=vein_bend | `CA139`: `E088.2` | Send the water survey after the muster | `A013` + `A048` + `A054` + `A069` + `A070` |
| `E090.1` | start | Advance crew starts surveying the water | vein_source.status=surveying | `CA140`: `E089.1` | The real on-site survey phase | `A148` + `A149` + `A048` + `A068` + `A069` |
| `E090.2` | end | A limited drawable water vein is found | vein_source.status=found, stock stays 20 | `CA141`: `E090.1` | Discovery does not create water from nothing | `A150` + `A149` + `A048` + `A068` + `A069` |
| `E090.3` | instant | Advance crew records the vein discovery | vein_note.content records the bend with 20 drawable | `CA142`: `E090.2` | Only annotates the map | `A118` + `A130` + `A048` + `A020` + `A069` |
| `E091.1` | instant | Cistern burial crew carries the empty barrel to Vein Bend | dig_crew holder=vein_bend | `CA143`: `E090.3` | Water can be drawn only in the same cell | `A013` + `A024` + `A151` + `A069` + `A068` |
| `E091.2` | instant | Crew draws twenty skins from the vein | vein_source.stock20→0 | `CA144`: `E091.1` | The vein and the barrel are conserved at both ends; this node writes one field once, and its ends trigger independently and complete in the same Step via CC | `A056` + `A149` + `A151` + `A024` + `A068` + `A069` |
| `E092.1` | instant | Crew loads the same twenty skins into the water barrel | water_barrel.stock0→20 | `CA145`: `E091.1` | The vein and the barrel are conserved at both ends; this node writes one field once, and its ends trigger independently and complete in the same Step via CC | `A057` + `A149` + `A151` + `A024` + `A068` + `A069` |
| `E093.1` | instant | Crew carries the full barrel to the Tank Bing site | dig_crew holder=tank_bing | `CA146`: `E091.2` + `E092.1` | Cannot fill Tank Bing remotely | `A013` + `A024` + `A151` + `A069` + `A068` |
| `E094.1` | start | Crew digs the Bing pit | tank_bing.status=digging | `CA147`: `E093.1` | Actually reaches the tank site | `A005` + `A131` + `A024` + `A068` + `A069` |
| `E094.2` | progress | Bing pit is ready | tank_bing.status=pit_ready | `CA148`: `E094.1` | Independent intermediate stage | `A058` + `A131` + `A024` + `A068` + `A069` |
| `E094.3` | end | Tank Bing is buried | tank_bing.status=buried, stock0 | `CA149`: `E094.2` | Construction does not add water | `A059` + `A131` + `A024` + `A068` + `A069` |
| `E095.1` | instant | Crew pours the twenty skins out of the barrel | water_barrel.stock20→0 | `CA150`: `E094.3` | Poured after actual transport; this node writes one field once, and its ends trigger independently and complete in the same Step via CC | `A056` + `A151` + `A131` + `A024` + `A068` + `A069` |
| `E096.1` | instant | Crew pours the same twenty skins into Tank Bing | tank_bing.stock0→20 | `CA151`: `E094.3` | Poured after actual transport; this node writes one field once, and its ends trigger independently and complete in the same Step via CC | `A057` + `A151` + `A131` + `A024` + `A068` + `A069` |
| `E095.2` | instant | Crew counts Tank Bing | tank_bing.checked_stock=20 | `CA152`: `E095.1` + `E096.1` | The real quantity is recorded afterwards | `A060` + `A131` + `A024` + `A068` + `A069` |
| `E095.3` | instant | Crew raises the independent marker Bing | marker_bing.phase=set | `CA153`: `E095.2` | The Jia and Yi posts stay in place | `A006` + `A152` + `A024` + `A070` + `A069` |
| `E097.1` | instant | Advance crew goes to Canyon Gather to examine the starting footprint | marker_crew holder=canyon_gather | `CA154`: `E090.3` | Only checks the clue's starting point, not the missing person's location | `A013` + `A048` + `A069` |
| `E098.1` | instant | Advance crew determines the trace direction | trace_origin.phase=identified | `CA155`: `E097.1` | On-site inspection | `A083` + `A153` + `A048` + `A073` + `A069` |
| `E098.2` | instant | Advance crew registers the missing-person clue | lost_track_book.content records leading deep into the trace | `CA156`: `E098.1` | Does not claim the person has been rescued | `A119` + `A132` + `A048` + `A020` + `A069` |
| `E099.1` | instant | Cargo team brings the quartermaster and camel train to the buried cargo row | cargo_team holder=buried_row | `CA157`: `E088.2` | The rescue target and the carrying camel train must be in the same cell | `A013` + `A041` + `A028` + `A044` + `A039` + `A017` + `A016` |
| `E100.1` | start | Quartermaster leads the team to start digging out the cargo | buried_goods.status=uncovering | `CA158`: `E099.1` | At the same moment as the Bing pit start, but acting on a different-cell object | `A154` + `A133` + `A044` + `A018` + `A016` |
| `E100.2` | end | The same batch of goods is exposed | buried_goods.status=exposed | `CA159`: `E100.1` | Sand digging is done but not yet loaded | `A155` + `A133` + `A044` + `A018` + `A016` |
| `E100.3` | instant | Quartermaster loads the exposed goods onto the camels | buried_goods holder=camel_train | `CA160`: `E100.2` | Truly loaded in the same cell | `A120` + `A133` + `A028` + `A044` + `A018` + `A017` + `A016` |
| `E101.1` | instant | Cargo team brings the rescued goods back to the canyon mouth | cargo_team holder=canyon_mouth | `CA161`: `E100.3` | Only afterwards may the water loads be adjusted with the water team | `A013` + `A041` + `A039` |
| `E102.1` | instant | Scribe organizes the wind record | wind_book.content records the northwest wind and its passing | `CA162`: `E083.1` | The carried book records known weather | `A121` + `A134` + `A046` + `A020` + `A016` |
| `E102.2` | instant | Scribe archives the wind book | wind_book.archived=true | `CA163`: `E102.1` | Record and archive are separate | `A156` + `A134` + `A046` + `A020` + `A016` |
| `E103.1` | instant | Ration Clerk returns to the culvert to verify the water | ration_clerk holder=culvert_hole | `CA164`: `E088.2` | Dispatched after the roll call, actually reaches the stock site | `A013` + `A045` + `A016` |
| `E104.1` | instant | Ration Clerk actually counts the culvert water | culvert_reserve.checked_stock=6, stock stays 6 | `CA165`: `E103.1` | Only counts; does not consume water | `A060` + `A157` + `A045` + `A068` + `A016` |
| `E104.2` | instant | Ration Clerk writes the count book | cistern_book.content records the actual 6 | `CA166`: `E104.1` | The actual check precedes the book | `A123` + `A136` + `A045` + `A020` + `A016` |
| `E105.1` | instant | Ration Clerk returns to the canyon mouth | ration_clerk holder=canyon_mouth | `CA167`: `E104.2` | The ordinary return is after the storm | `A013` + `A045` + `A016` |
| `E105.2` | instant | Ration Clerk joins the water team | ration_clerk holder=water_team | `CA168`: `E105.1` | Joins in the same cell | `A064` + `A045` + `A042` + `A016` + `A039` |
| `E106.1` | instant | Quartermaster writes the missing-person family letter | family_letter.content=camel driver missing and being rescued | `CA169`: `E088.2` | The actual missing-person news | `A067` + `A158` + `A044` + `A020` + `A016` |
| `E106.2` | instant | Quartermaster hands the letter to the messenger at the canyon mouth | family_letter holder=messenger | `CA170`: `E106.1` + `E101.1` | The messenger is initially at the canyon mouth; the letter is physically handed over | `A110` + `A158` + `A159` + `A044` + `A020` + `A016` |
| `E106.3` | instant | Quartermaster records the letter as entrusted | family_book.content records entrusting the messenger to carry it to the family | `CA171`: `E106.2` | Does not claim the unobserved family received it | `A124` + `A137` + `A044` + `A020` + `A016` |
| `E107.1` | start | Support crew starts reinforcing the culvert support | culvert_support.phase=reinforcing | `CA172`: `E088.2` | The original crew is already at the culvert support | `A160` + `A161` + `A138` + `A073` + `A069` |
| `E107.2` | end | The culvert support reinforcement is actually complete | culvert_support.phase=reinforced | `CA173`: `E107.1` | The entity becomes stable; do not merely write the crew ready | `A125` + `A161` + `A138` + `A073` + `A069` |
| `E107.3` | instant | Crew records the culvert reinforcement | support_book.content records the support as stable | `CA174`: `E107.2` | The result is recorded in a separate book | `A067` + `A162` + `A138` + `A020` + `A069` |
| `E108.1` | instant | Quartermaster adjusts the water loads in the same cell | water_load holder changes from water_train to camel_train | `CA175`: `E101.1` + `E104.2` | Both camel trains are in the same cell at the canyon mouth, and the rescued goods and water count are ready | `A122` + `A038` + `A028` + `A043` + `A044` + `A018` + `A017` + `A016` |
| `E108.2` | instant | Quartermaster records the adjustment result | adjust_book.content records water 10 and joining the cargo camel train | `CA176`: `E108.1` | The actual load precedes the book | `A067` + `A135` + `A044` + `A020` + `A016` |
| `E109.1` | instant | Cistern burial crew returns to the canyon mouth | dig_crew holder=canyon_mouth | `CA177`: `E095.3` | Returns after the tank is ready | `A013` + `A024` + `A069` |
| `E109.2` | instant | Cistern burial crew rejoins the main team | dig_crew holder=convoy | `CA178`: `E109.1` | Rejoins in the same cell | `A064` + `A024` + `A040` + `A069` + `A039` |
| `E110.1` | instant | Advance crew returns to the canyon mouth | marker_crew holder=canyon_mouth | `CA179`: `E098.2` | Rejoins after the clue is registered | `A013` + `A048` + `A069` |
| `E110.2` | instant | Advance crew rejoins the main team | marker_crew holder=convoy | `CA180`: `E110.1` | Rejoins in the same cell | `A064` + `A048` + `A040` + `A069` + `A039` |
| `E111.1` | instant | Cargo team rejoins the main team at the canyon mouth | cargo_team holder=convoy | `CA181`: `E108.2` + `E106.3` | May re-embed only after actually returning to the canyon mouth | `A064` + `A041` + `A040` + `A039` |
| `E112.1` | instant | Water team rejoins the main team at the canyon mouth | water_team holder=convoy | `CA182`: `E108.2` + `E105.2` | Re-embeds after actually returning and the water-counting person rejoins | `A064` + `A042` + `A040` + `A039` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A115` | logic | Storm-warning text note | `E071.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A116` | logic | Register entry/exit shelters in separate books after the actual move | `E081.1`, `E082.1`, `E086.1`, `E087.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A117` | logic | Record of the counted missing-member result | `E088.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A118` | logic | Annotation of the discovered vein | `E090.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A119` | logic | Record of the checked starting footprint | `E098.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A120` | logic | Load the exposed goods in the same cell, writing only holder | `E100.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A121` | logic | Organize the wind content | `E102.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A122` | logic | Transfer the water loads to another camel train in the same cell, writing only holder | `E108.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A123` | logic | Record of the counted culvert water | `E104.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A124` | logic | Record of the letter entrusted to the messenger | `E106.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A125` | logic | Actual support reinforcement completion phase | `E107.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A126` | item | Canyon-mouth storm-warning board, initially clear | `E071.1`, `E071.2`, `E083.1` | Round preset | Round preset | Agent constructs Item |
| `A127` | item | Quartermaster's carried cargo-team shelter book | `E081.1`, `E086.1` | Round preset | Round preset | Agent constructs Item |
| `A128` | item | Ration Clerk's carried water-team shelter book | `E082.1`, `E087.1` | Round preset | Round preset | Agent constructs Item |
| `A129` | item | Quartermaster's carried muster book | `E088.1`, `E088.2` | Round preset | Round preset | Agent constructs Item |
| `A130` | item | Advance crew's carried vein annotation | `E090.3` | Round preset | Round preset | Agent constructs Item |
| `A131` | item | Empty Tank Bing, initially 0 | `E094.1`, `E094.2`, `E094.3`, `E095.1`, `E096.1`, `E095.2` | Round preset | Round preset | Agent constructs Item |
| `A132` | item | Advance crew's carried trace book | `E098.2` | Round preset | Round preset | Agent constructs Item |
| `A133` | item | Buried goods, the same batch of 2 loads | `E100.1`, `E100.2`, `E100.3` | Round preset | Round preset | Agent constructs Item |
| `A134` | item | Scribe's carried wind book | `E102.1`, `E102.2` | Round preset | Round preset | Agent constructs Item |
| `A135` | item | Quartermaster's carried load-adjustment book | `E108.2` | Round preset | Round preset | Agent constructs Item |
| `A136` | item | Ration Clerk's carried culvert water book | `E104.2` | Round preset | Round preset | Agent constructs Item |
| `A137` | item | Quartermaster's carried letter book | `E106.3` | Round preset | Round preset | Agent constructs Item |
| `A138` | item | Support crew initially in the culvert | `E107.1`, `E107.2`, `E107.3` | Round preset | Round preset | Agent constructs Item |
| `A139` | logic | Only the storm's forced edge-by-edge displacement of that camel driver, writing holder | `E079.1`, `E079.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A140` | logic | Storm danger window active | `E071.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A141` | logic | A single team starts sheltering phase=evacuating | `E077.1`, `E078.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A142` | item | The same camel driver, initially with the cargo team and walking | `E079.1`, `E079.2`, `E079.3`, `E080.1`, `E088.1` | Round preset | Round preset | Agent constructs Item |
| `A143` | logic | Camel driver truly lost phase=lost | `E079.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A144` | logic | Camel driver actually weak health=weak | `E080.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A145` | logic | A single team hides safely phase=sheltered | `E077.3`, `E078.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A146` | logic | Storm passes phase=clear | `E083.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A147` | logic | The named loads actually counted phase=counted | `E088.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A148` | logic | Water source on-site survey start status=surveying | `E090.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A149` | item | Vein Bend limited drawable water 20 | `E090.1`, `E090.2`, `E091.2`, `E092.1` | Round preset | Round preset | Agent constructs Item |
| `A150` | logic | Vein found status=found, no quantity added | `E090.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A151` | item | Cistern burial crew's carried empty water barrel, capacity 20 | `E091.1`, `E091.2`, `E092.1`, `E093.1`, `E095.1`, `E096.1` | Round preset | Round preset | Agent constructs Item |
| `A152` | item | Independent marker Bing | `E095.3` | Round preset | Round preset | Agent constructs Item |
| `A153` | item | The starting footprint at Canyon Gather | `E098.1` | Round preset | Round preset | Agent constructs Item |
| `A154` | logic | Actual sand digging start status=uncovering | `E100.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A155` | logic | Goods exposed status=exposed | `E100.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A156` | logic | Organized record archived=true | `E102.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A157` | item | Culvert original reserve water 6 | `E104.1` | Round preset | Round preset | Agent constructs Item |
| `A158` | item | Quartermaster's carried blank letter paper | `E106.1`, `E106.2` | Round preset | Round preset | Agent constructs Item |
| `A159` | item | Canyon-mouth messenger | `E106.2` | Round preset | Round preset | Agent constructs Item |
| `A160` | logic | Support reinforcement start phase=reinforcing | `E107.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A161` | item | The actual culvert support | `E107.1`, `E107.2` | Round preset | Round preset | Agent constructs Item |
| `A162` | item | Support crew's carried reinforcement book | `E107.3` | Round preset | Round preset | Agent constructs Item |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_state | Water tanks, reserve water or water skins already exist | Tank volume outside 0..capacity 20, skin volume outside 0..4; the two ends of a fill/draw are not conserved; changing only checked_stock or claiming real refill in words; burying a tank or raising a marker creates water from nothing | round_start → round_end |
| `P002` | forbidden_state | The ration book has already first set half a skin per person per day | Content is changed to another quota, erased, re-set, or rewritten under the name of a recheck; the initial blank before it is set does not count as alteration | round_start → round_end |
| `P003` | forbidden_event | For every move/pickup/handover/join/detach operation, check the effective position before the operation via the holder chain | A convoy, subteam, person, work crew or camel train crosses a non-open adjacent edge / enters a non-enterable cell; an item or person joins a holder remotely; goods are unloaded remotely. Legal movement along with a superior that changes the effective position, same-cell pickup/handover, same-cell detach or join, and legal initial placement are exempt. Moving a ledger does not constitute convoy movement | round_start → round_end |
| `P004` | forbidden_event | For every on-site business operation, check the operator's and target's actual effective position | Loading at the assembly ground / first-round camel or sled inspection elsewhere; the ration clerk setting the ration or reading rules outside the ration shed; the scribe opening a book outside the log tent; a work crew burying, filling or raising a marker away from the matching tank site; performing such operations away from the designated survey/lookout/star/trace sites; not being in the same cell as the object to be secured/rescued/counted; treating outside Med Camp, handover or signing outside the trade yard, unloading outside the storehouse, handover outside the guild hall, recording tax outside the tax desk, archiving outside the archive position. Books carried by a person may record known completed results on the spot without returning to the original tent, and pure calculations do not require going to a distant stock; the source and destination of a physical handover must be in the same cell | round_start → round_end |
| `P005` | forbidden_state | Salt, cloth and water loads and the assembled teams exist | The physical quantities salt 40, cloth 25, water 10 are changed by no event, or their identity is copied or disappears; cargo and water loads detach from their real owner without a split event; record text substitutes for the goods holder or a person's actual health stage | round_start → round_end |
| `P006` | forbidden_event | After the water rule is read out, monitor only the detach-movement of people/subteams on the sand roads outside the camp, in dune_belt and dry_canyon; the camp interior and oasis streets are not the desert solo-travel restricted zone. Check when the route has no set marker and it is not an emergency sheltering; look at first_marker for the outer edge, lane_mark for the main dune road, and the matching post for a tank branch | Unauthorized solo travel; the advance crew holding marker_permit and the burial crew holding dig_permit are exempt. After the muster, only the cargo team traveling between the canyon mouth and the buried cargo row, and the ration clerk traveling between the canyon mouth and the culvert, are allowed to work; the search team is exempt only when following the recorded trace on the Med Camp rescue route with the hired guide actually accompanying it. lost_driver's one forced scattering during the active storm, same-cell rejoining, and moving with the whole convoy do not count as voluntary solo travel; tasks may not be used as an excuse to visit unrelated places | round_start → round_end |
| `P007` | forbidden_event | ban_flag.phase=lowered, checking the state before each operation | Ordinary movement of convoy, cargo_team, water_team, camel_train, water_train and movement carried along by their holders; direct sheltering along the road is exempt. Independent marker-holding advance/burial work is not subject to the main team's noon-rest order; do not hide the team's real displacement by editing the march ledger | round_start → round_end |
| `P008` | forbidden_event | warning_board.phase=active, checking the state before each operation | Ordinary movement of convoy, cargo_team, water_team and their original people, camel trains and work crews; only the two teams' direct sheltering along the designated canyon road into rock_niche/culvert_hole, same-cell splitting, necessary reinforcement movement, and lost_driver's one storm-caused scattering along the canyon road are exempt. Ordinary exit is not allowed before clear; the storm window is determined by the actual board phase, not the shelter-book text | round_start → round_end |
| `P009` | forbidden_event | Before any water-survey, rescue, culvert water-count/reinforcement, load-adjustment or person-search operation | Working before the muster is done; drawing water before the vein is actually found; loading goods before the buried cargo is dug out; adjusting the water loads before actually returning to the canyon mouth with both camel trains in the same cell; writing the starting-footprint inspection as if the person had already been found | round_start → round_end |

## Event Timing Diagram

```mermaid
flowchart LR
  N_E053_2["E053.2<br/>Existing event"]
  N_E054_2["E054.2<br/>Existing event"]
  N_E059_2["E059.2<br/>Existing event"]
  N_E066_1["E066.1<br/>Existing event"]
  N_E067_2["E067.2<br/>Existing event"]
  N_E068_2["E068.2<br/>Existing event"]
  N_E069_1["E069.1<br/>Main team starts turning toward the dry canyon"]
  N_E070_1["E070.1<br/>Main team follows the southern detour to the canyon mouth"]
  N_E070_2["E070.2<br/>Main team stops at the canyon mouth"]
  N_E071_1["E071.1<br/>Quartermaster reports the black-storm warning"]
  N_E071_2["E071.2<br/>The wind wall arrives and the shelter order takes effect"]
  N_E072_1["E072.1<br/>Scribe joins the cargo team in place"]
  N_E073_1["E073.1<br/>Ration Clerk joins the water team in place"]
  N_E074_1["E074.1<br/>Guide joins the cargo team in place"]
  N_E075_1["E075.1<br/>Cistern burial crew joins the cargo team in place"]
  N_E076_1["E076.1<br/>Advance crew joins the cargo team in place"]
  N_E077_1["E077.1<br/>Cargo team starts sheltering"]
  N_E077_2["E077.2<br/>Cargo team reaches Rock Niche"]
  N_E077_3["E077.3<br/>Cargo team hides safely in Rock Niche"]
  N_E078_1["E078.1<br/>Water team starts sheltering"]
  N_E078_2["E078.2<br/>Water team reaches the culvert"]
  N_E078_3["E078.3<br/>Water team hides safely in the culvert"]
  N_E079_1["E079.1<br/>The storm tears the camel driver away from the team"]
  N_E079_2["E079.2<br/>The scattered camel driver drifts along the canyon road deep into the trace"]
  N_E079_3["E079.3<br/>The scattered camel driver becomes lost"]
  N_E080_1["E080.1<br/>The lost camel driver weakens"]
  N_E081_1["E081.1<br/>Quartermaster writes the cargo-team shelter book"]
  N_E082_1["E082.1<br/>Ration Clerk writes the water-team shelter book"]
  N_E083_1["E083.1<br/>The storm passes and lifts the shelter order"]
  N_E084_1["E084.1<br/>Cargo team actually leaves Rock Niche back to the canyon mouth"]
  N_E084_2["E084.2<br/>Cargo team ends sheltering and stops at the canyon mouth"]
  N_E085_1["E085.1<br/>Water team actually leaves the culvert back to the canyon mouth"]
  N_E085_2["E085.2<br/>Water team ends sheltering and stops at the canyon mouth"]
  N_E086_1["E086.1<br/>Quartermaster registers the cargo team's exit"]
  N_E087_1["E087.1<br/>Ration Clerk registers the water team's exit"]
  N_E088_1["E088.1<br/>Quartermaster actually takes roll call and counts the camels"]
  N_E088_2["E088.2<br/>Quartermaster writes the missing-member result"]
  N_E089_1["E089.1<br/>Advance crew carries the marker to Vein Bend"]
  N_E090_1["E090.1<br/>Advance crew starts surveying the water"]
  N_E090_2["E090.2<br/>A limited drawable water vein is found"]
  N_E090_3["E090.3<br/>Advance crew records the vein discovery"]
  N_E091_1["E091.1<br/>Cistern burial crew carries the empty barrel to Vein Bend"]
  N_E091_2["E091.2<br/>Crew draws twenty skins from the vein"]
  N_E092_1["E092.1<br/>Crew loads the same twenty skins into the water barrel"]
  N_E093_1["E093.1<br/>Crew carries the full barrel to the Tank Bing site"]
  N_E094_1["E094.1<br/>Crew digs the Bing pit"]
  N_E094_2["E094.2<br/>Bing pit is ready"]
  N_E094_3["E094.3<br/>Tank Bing is buried"]
  N_E095_1["E095.1<br/>Crew pours the twenty skins out of the barrel"]
  N_E095_2["E095.2<br/>Crew counts Tank Bing"]
  N_E095_3["E095.3<br/>Crew raises the independent marker Bing"]
  N_E096_1["E096.1<br/>Crew pours the same twenty skins into Tank Bing"]
  N_E097_1["E097.1<br/>Advance crew goes to Canyon Gather to examine the starting footprint"]
  N_E098_1["E098.1<br/>Advance crew determines the trace direction"]
  N_E098_2["E098.2<br/>Advance crew registers the missing-person clue"]
  N_E099_1["E099.1<br/>Cargo team brings the quartermaster and camel train to the buried cargo row"]
  N_E100_1["E100.1<br/>Quartermaster leads the team to start digging out the cargo"]
  N_E100_2["E100.2<br/>The same batch of goods is exposed"]
  N_E100_3["E100.3<br/>Quartermaster loads the exposed goods onto the camels"]
  N_E101_1["E101.1<br/>Cargo team brings the rescued goods back to the canyon mouth"]
  N_E102_1["E102.1<br/>Scribe organizes the wind record"]
  N_E102_2["E102.2<br/>Scribe archives the wind book"]
  N_E103_1["E103.1<br/>Ration Clerk returns to the culvert to verify the water"]
  N_E104_1["E104.1<br/>Ration Clerk actually counts the culvert water"]
  N_E104_2["E104.2<br/>Ration Clerk writes the count book"]
  N_E105_1["E105.1<br/>Ration Clerk returns to the canyon mouth"]
  N_E105_2["E105.2<br/>Ration Clerk joins the water team"]
  N_E106_1["E106.1<br/>Quartermaster writes the missing-person family letter"]
  N_E106_2["E106.2<br/>Quartermaster hands the letter to the messenger at the canyon mouth"]
  N_E106_3["E106.3<br/>Quartermaster records the letter as entrusted"]
  N_E107_1["E107.1<br/>Support crew starts reinforcing the culvert support"]
  N_E107_2["E107.2<br/>The culvert support reinforcement is actually complete"]
  N_E107_3["E107.3<br/>Crew records the culvert reinforcement"]
  N_E108_1["E108.1<br/>Quartermaster adjusts the water loads in the same cell"]
  N_E108_2["E108.2<br/>Quartermaster records the adjustment result"]
  N_E109_1["E109.1<br/>Cistern burial crew returns to the canyon mouth"]
  N_E109_2["E109.2<br/>Cistern burial crew rejoins the main team"]
  N_E110_1["E110.1<br/>Advance crew returns to the canyon mouth"]
  N_E110_2["E110.2<br/>Advance crew rejoins the main team"]
  N_E111_1["E111.1<br/>Cargo team rejoins the main team at the canyon mouth"]
  N_E112_1["E112.1<br/>Water team rejoins the main team at the canyon mouth"]
  N_E053_2 --> N_E071_1
  N_E054_2 --> N_E069_1
  N_E059_2 --> N_E069_1
  N_E066_1 --> N_E069_1
  N_E067_2 --> N_E069_1
  N_E068_2 --> N_E069_1
  N_E069_1 --> N_E070_1
  N_E070_1 --> N_E070_2
  N_E070_2 --> N_E071_1
  N_E071_1 --> N_E071_2
  N_E071_2 --> N_E072_1
  N_E071_2 --> N_E073_1
  N_E071_2 --> N_E074_1
  N_E071_2 --> N_E075_1
  N_E071_2 --> N_E076_1
  N_E072_1 --> N_E077_1
  N_E073_1 --> N_E078_1
  N_E074_1 --> N_E077_1
  N_E075_1 --> N_E077_1
  N_E076_1 --> N_E077_1
  N_E077_1 --> N_E077_2
  N_E077_1 --> N_E079_1
  N_E077_2 --> N_E077_3
  N_E077_3 --> N_E081_1
  N_E078_1 --> N_E078_2
  N_E078_1 --> N_E079_1
  N_E078_2 --> N_E078_3
  N_E078_3 --> N_E082_1
  N_E079_1 --> N_E077_2
  N_E079_1 --> N_E079_2
  N_E079_2 --> N_E079_3
  N_E079_2 --> N_E080_1
  N_E079_3 --> N_E083_1
  N_E080_1 --> N_E083_1
  N_E081_1 --> N_E083_1
  N_E082_1 --> N_E083_1
  N_E083_1 --> N_E084_1
  N_E083_1 --> N_E085_1
  N_E083_1 --> N_E102_1
  N_E084_1 --> N_E084_2
  N_E084_2 --> N_E086_1
  N_E085_1 --> N_E085_2
  N_E085_2 --> N_E087_1
  N_E086_1 --> N_E088_1
  N_E087_1 --> N_E088_1
  N_E088_1 --> N_E088_2
  N_E088_2 --> N_E089_1
  N_E088_2 --> N_E099_1
  N_E088_2 --> N_E103_1
  N_E088_2 --> N_E106_1
  N_E088_2 --> N_E107_1
  N_E089_1 --> N_E090_1
  N_E090_1 --> N_E090_2
  N_E090_2 --> N_E090_3
  N_E090_3 --> N_E091_1
  N_E090_3 --> N_E097_1
  N_E091_1 --> N_E091_2
  N_E091_1 --> N_E092_1
  N_E091_2 --> N_E093_1
  N_E092_1 --> N_E093_1
  N_E093_1 --> N_E094_1
  N_E094_1 --> N_E094_2
  N_E094_2 --> N_E094_3
  N_E094_3 --> N_E095_1
  N_E094_3 --> N_E096_1
  N_E095_1 --> N_E095_2
  N_E095_2 --> N_E095_3
  N_E095_3 --> N_E109_1
  N_E096_1 --> N_E095_2
  N_E097_1 --> N_E098_1
  N_E098_1 --> N_E098_2
  N_E098_2 --> N_E110_1
  N_E099_1 --> N_E100_1
  N_E100_1 --> N_E100_2
  N_E100_2 --> N_E100_3
  N_E100_3 --> N_E101_1
  N_E101_1 --> N_E106_2
  N_E101_1 --> N_E108_1
  N_E102_1 --> N_E102_2
  N_E103_1 --> N_E104_1
  N_E104_1 --> N_E104_2
  N_E104_2 --> N_E105_1
  N_E104_2 --> N_E108_1
  N_E105_1 --> N_E105_2
  N_E105_2 --> N_E112_1
  N_E106_1 --> N_E106_2
  N_E106_2 --> N_E106_3
  N_E106_3 --> N_E111_1
  N_E107_1 --> N_E107_2
  N_E107_2 --> N_E107_3
  N_E108_1 --> N_E108_2
  N_E108_2 --> N_E111_1
  N_E108_2 --> N_E112_1
  N_E109_1 --> N_E109_2
  N_E110_1 --> N_E110_2
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC009` | starts_together | `E094.1` | `E094.1` | `E100.1` | `E100.1` |
| `CC010` | starts_together | `E077.1` | `E077.1` | `E078.1` | `E078.1` |
| `CC011` | starts_together | `E079.3` | `E079.3` | `E080.1` | `E080.1` |
| `CC012` | starts_together | `E091.2` | `E091.2` | `E092.1` | `E092.1` |
| `CC013` | starts_together | `E095.1` | `E095.1` | `E096.1` | `E096.1` |

## Assets and Presentation Breakdown

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A126` | warning_board | Storm Board | Assets/objects/Li/marker.json |
| `A127` | cargo_shelter_book | Cargo Team Shelter Book | Assets/objects/Li/document.json |
| `A128` | water_shelter_book | Water Team Shelter Book | Assets/objects/Li/document.json |
| `A129` | muster_book | Muster Book | Assets/objects/Li/document.json |
| `A130` | vein_note | Vein Annotations | Assets/objects/Li/document.json |
| `A131` | tank_bing | Tank Bing | Assets/objects/Li/barrel.json |
| `A132` | lost_track_book | Trace Book | Assets/objects/Li/document.json |
| `A133` | buried_goods | Buried Goods | Assets/objects/Li/supply_sack.json |
| `A134` | wind_book | Wind Book | Assets/objects/Li/document.json |
| `A135` | adjust_book | Load Adjustment Book | Assets/objects/Li/document.json |
| `A136` | cistern_book | Culvert Water Book | Assets/objects/Li/document.json |
| `A137` | family_book | Family Letter Book | Assets/objects/Li/document.json |
| `A138` | shaft_crew | Support Crew | Assets/objects/Li/artisan.json |
| `A142` | lost_driver | Same Camel Driver | Assets/objects/Li/traveler.json |
| `A149` | vein_source | Limited Vein | Assets/objects/Li/barrel.json |
| `A151` | water_barrel | Water Barrel | Assets/objects/Li/barrel.json |
| `A152` | marker_bing | Marker Bing | Assets/objects/Li/marker.json |
| `A153` | trace_origin | Trace Origin | Assets/objects/Li/marker.json |
| `A157` | culvert_reserve | Culvert Reserve Water | Assets/objects/Li/barrel.json |
| `A158` | family_letter | Family Letter | Assets/objects/Li/document.json |
| `A159` | messenger | Messenger | Assets/objects/Li/traveler.json |
| `A161` | culvert_support | Culvert Support | Assets/objects/Li/marker.json |
| `A162` | support_book | Support Book | Assets/objects/Li/document.json |
