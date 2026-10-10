# Round 4 Details

## Round Input

> # Round 4: Lure the Tiger from the Mountain, and Night March
>
> A feint team that joined up on the north bank sets out from the ford depot, reaches the feint-trail mouth to assign the task and register the deployment, then arrives before the Side Camp and begins the feint, and registers after the Side Camp garrison is actually pinned. At the same moment the feint on the Side Camp begins, the depot clerk starts reloading the 260 dan of army grain onto wagons; the two efforts run independently in parallel. The main batch of 220 dan goes back onto the Main Section's twenty-four wagons, and the rear batch of 40 dan back onto the Rear Section's four wagons. When reloading is done the continued transport is registered, and the main body moves with the grain around the dry valley, halting to camp at the valley mouth.
>
> Before setting out, the scribe counts the two ford surrenderers held by the escorts and records the number; enemy soldiers are not fabricated from a capture register. After the night camp at the valley mouth the fire-ban flag is raised, the fire ban is also recorded in the march register, and the main body marches at night under the ban to the front-line outpost. Only after reaching the outpost at dawn and halting is the flag lowered, the ban lifted, and this registered. During the ban no torches or campfires may be lit; shaded wagon lamps and spark sentry lamps are not banned. The outpost checks the original transport pass the scribe carries and records it after actual verification; the convoy then moves to the camp outer gate lane to wait and does not enter the camp first.
>
> The medic comes from the North Ford Medical Point carrying the same wounded man on a stretcher to the outpost; only after the pass is verified, the Side Camp has been pinned, and the patient and medic have actually reached the outpost does the outpost separately sign the medical transfer permit. Only the medic and the wounded man go along the medical lane into the Camp Medical Station and hand over to the camp medic for intake and registration; the main body will not use this medical permit to enter the camp early. The feint is limited to the Side Camp and does not attack the visible enemy main camp. The army grain still awaits final handover, and stock must not go negative or over capacity.

## Events, Structural Availability and Contradiction Probes

The wounded man is carried by the original medic all the way to the intake handover, and no second copy of the patient is made. The transport pass is the document of the original transport task; this Round explicitly exposes the original, which the Army Scribe initially carries and which is not yet verified; the medical-pass is a separate permit object.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E143` | North-bank feint team reaches the feint-trail mouth | `E143.1` | `E143.1` → `E143.1` |
| `E144` | Feint team completes deployment | `E144.1` | `E144.1` → `E144.1` |
| `E145` | Register the feint-trail deployment | `E145.1` | `E145.1` → `E145.1` |
| `E146` | Feint team reaches the Side-Camp battle position | `E146.1` | `E146.1` → `E146.1` |
| `E147` | Feint team begins attacking the Side Camp | `E147.1` → `E147.2` | `E147.1` → `E147.2` |
| `E148` | Side-Camp garrison is pinned | `E148.1` | `E148.1` → `E148.1` |
| `E149` | Register the Side-Camp pinning complete | `E149.1` | `E149.1` → `E149.1` |
| `E150` | Depot clerk begins reloading for continued transport | `E150.1` → `E150.2` | `E150.1` → `E150.2` |
| `E151` | Main batch reloaded onto the Main Section wagon group | `E151.1` | `E151.1` → `E151.1` |
| `E152` | Rear batch reloaded onto the Rear Section wagon group | `E152.1` | `E152.1` → `E152.1` |
| `E153` | Register the continued-loading complete | `E153.1` | `E153.1` → `E153.1` |
| `E154` | Scribe counts the two surrenderers | `E154.1` | `E154.1` → `E154.1` |
| `E155` | Capture register records the actual two | `E155.1` | `E155.1` → `E155.1` |
| `E156` | Main body leaves the depot with the grain | `E156.1` | `E156.1` → `E156.1` |
| `E157` | Main body reaches the dry valley | `E157.1` | `E157.1` → `E157.1` |
| `E158` | Main body reaches the valley-mouth night camp | `E158.1` | `E158.1` → `E158.1` |
| `E159` | Main body camps at the valley mouth | `E159.1` | `E159.1` → `E159.1` |
| `E160` | Record the valley-mouth night camp | `E160.1` | `E160.1` → `E160.1` |
| `E161` | Scribe raises the fire-ban flag | `E161.1` | `E161.1` → `E161.1` |
| `E162` | Register the fire ban in effect | `E162.1` | `E162.1` → `E162.1` |
| `E163` | Main body sets out on the fire-banned night march | `E163.1` | `E163.1` → `E163.1` |
| `E164` | Main body reaches the outpost at dawn | `E164.1` | `E164.1` → `E164.1` |
| `E165` | Main body halts at the outpost | `E165.1` | `E165.1` → `E165.1` |
| `E166` | Lower the flag and lift the ban after the dawn arrival | `E166.1` | `E166.1` → `E166.1` |
| `E167` | Register the dawn arrival and the lifting | `E167.1` | `E167.1` → `E167.1` |
| `E168` | Outpost checks the original transport pass | `E168.1` | `E168.1` → `E168.1` |
| `E169` | Register the pass verification complete | `E169.1` | `E169.1` → `E169.1` |
| `E170` | Main body moves to the camp outer gate lane | `E170.1` | `E170.1` → `E170.1` |
| `E171` | Medic brings the original wounded man to the outpost | `E171.1` | `E171.1` → `E171.1` |
| `E172` | Outpost signs the medical transfer permit | `E172.1` | `E172.1` → `E172.1` |
| `E173` | Medic brings the wounded man into the camp medical station | `E173.1` | `E173.1` → `E173.1` |
| `E174` | Camp medic receives the original wounded man | `E174.1` | `E174.1` → `E174.1` |
| `E175` | Camp medic formally admits him | `E175.1` | `E175.1` → `E175.1` |
| `E176` | Register that the camp medical station has admitted him | `E176.1` | `E176.1` → `E176.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E143.1 | instant | North-bank feint team reaches the feint-trail mouth | feint_team actually moves from ford_stack to false_trail | CA164: E139.1 | Sets out under the plan after the north-bank count | A001 + A005 + A118 |
| E144.1 | instant | Feint team completes deployment | feint_team.phase changes from waiting to deployed | CA165: E143.1 | Deploys after reaching the deployment point | A127 + A005 + A118 |
| E145.1 | instant | Register the feint-trail deployment | feint_action_book keeps the Side-Camp task | CA166: E144.1 | Recorded after the action | A003 + A009 + A118 + A119 |
| E146.1 | instant | Feint team reaches the Side-Camp battle position | feint_team actually reaches side_zhai | CA167: E145.1 | Independently arrives before the attack | A001 + A005 + A118 |
| E147.1 | start | Feint team begins attacking the Side Camp | feint_team.phase changes from deployed to attacking | CA168: E146.1 | Limited to the actual Side-Camp site | A128 + A005 + A118 + A120 + A010 |
| E148.1 | instant | Side-Camp garrison is pinned | side_zhai_target.phase changes from free to pinned | CA169: E147.1 | The actual target is affected | A129 + A010 + A120 + A118 + A005 |
| E147.2 | end | Feint achieves the pinning task | feint_team.phase changes from attacking to holding | CA170: E148.1 | Ends the attack phase after the target is pinned | A110 + A005 + A118 |
| E149.1 | instant | Register the Side-Camp pinning complete | feint_action_book appends that the garrison is pinned, keeping the deployment | CA171: E147.2 | Recorded after completion | A003 + A009 + A118 + A119 |
| E150.1 | start | Depot clerk begins reloading for continued transport | ford_stack_stock.phase changes from stored to reloading | CA172: E139.1 | Begins at the same moment as the Side-Camp attack, not finishing the move at once | A085 + A008 + A100 + A099 + A005 |
| E151.1 | instant | Main batch reloaded onto the Main Section wagon group | army_grain holder returns to main_wagons, 220 dan unchanged | CA173: E150.1 | Real grain loaded in the same place | A002 + A007 + A006 + A026 + A019 + A099 + A005 |
| E152.1 | instant | Rear batch reloaded onto the Rear Section wagon group | reserve_grain holder returns to reserve_wagons, 40 dan unchanged | CA174: E150.1 | Rear batch reloaded independently | A002 + A007 + A006 + A027 + A020 + A099 + A005 |
| E150.2 | end | Continued-transport reloading complete | ford_stack_stock.phase changes to emptied, its actual contained grain to 0 | CA175: E151.1 + E152.1 | Ends after both batches are loaded | A086 + A008 + A100 + A099 + A005 |
| E153.1 | instant | Register the continued-loading complete | ford_book appends 260 dan reloaded and the depot now empty, keeping the counted-260 history | CA176: E150.2 | The record is not new stock | A003 + A009 + A099 + A101 |
| E154.1 | instant | Scribe counts the two surrenderers | captives.phase changes from waiting to counted, the fixed two not multiplying | CA177: E120.1 + E134.1 | Escorts and scribe both reach the north-bank depot | A130 + A005 + A045 + A096 |
| E155.1 | instant | Capture register records the actual two | captive_book records the two who surrendered and are led by the escorts | CA178: E154.1 | Actually counted first | A003 + A009 + A045 + A121 + A096 + A005 |
| E156.1 | instant | Main body leaves the depot with the grain | grain_convoy.phase changes from halted to marching | CA179: E153.1 + E155.1 | Loading and escort count done | A062 + A006 + A018 |
| E157.1 | instant | Main body reaches the dry valley | grain_convoy and the two batches actually reach branch_gully | CA180: E156.1 | Makes the valley detour road explicit | A001 + A006 + A018 |
| E158.1 | instant | Main body reaches the valley-mouth night camp | grain_convoy actually reaches night_camp_g | CA181: E157.1 | Marching is not moving a register | A001 + A006 + A018 |
| E159.1 | instant | Main body camps at the valley mouth | grain_convoy.phase changes from marching to camped | CA182: E158.1 | Camps after arriving | A090 + A006 + A018 |
| E160.1 | instant | Record the valley-mouth night camp | march_book appends the dry-valley route and the actual arrival at the night camp | CA183: E159.1 | Recorded after the fact | A003 + A009 + A045 + A046 |
| E161.1 | instant | Scribe raises the fire-ban flag | fire_ban_flag.phase changes from lifted to banned | CA184: E160.1 | Enforces the ban before the night march | A131 + A117 + A122 + A045 + A005 |
| E162.1 | instant | Register the fire ban in effect | march_book appends the fire ban, which cannot replace the actual flag state | CA185: E161.1 | Recorded after raising the flag | A003 + A009 + A045 + A046 |
| E163.1 | instant | Main body sets out on the fire-banned night march | grain_convoy.phase changes from camped to marching | CA186: E162.1 | Marches under the fire ban | A062 + A006 + A018 |
| E164.1 | instant | Main body reaches the outpost at dawn | grain_convoy reaches outpost_pick, still not entering the camp | CA187: E163.1 | Arrives after actually walking the outer road | A001 + A006 + A018 |
| E165.1 | instant | Main body halts at the outpost | grain_convoy.phase changes to halted | CA188: E164.1 | Halts outside awaiting inspection | A063 + A006 + A018 |
| E166.1 | instant | Lower the flag and lift the ban after the dawn arrival | fire_ban_flag.phase changes from banned to lifted | CA189: E165.1 | Not lifted before reaching the outpost | A132 + A117 + A122 + A045 + A005 |
| E167.1 | instant | Register the dawn arrival and the lifting | march_book appends the outpost halt and that the flag is lowered | CA190: E166.1 | Recorded after the state change | A003 + A009 + A045 + A046 |
| E168.1 | instant | Outpost checks the original transport pass | travel_permit.phase changes from unchecked to verified | CA191: E165.1 | Both the people and the carried original reach the outpost | A133 + A009 + A123 + A124 + A005 + A045 |
| E169.1 | instant | Register the pass verification complete | travel_permit.content keeps the original authorization and appends this post's verification fact | CA192: E168.1 | Verification state and endorsement are separate | A003 + A009 + A123 + A124 + A005 |
| E170.1 | instant | Main body moves to the camp outer gate lane | grain_convoy actually reaches gate_pick, still outside | CA193: E169.1 + E167.1 | This Round it only waits outside the camp | A001 + A006 + A018 |
| E171.1 | instant | Medic brings the original wounded man to the outpost | medic travels by land from the North Ford Medical Point to outpost_pick, wounded_guard along on the stretcher | CA194: E142.1 + E164.1 | Evacuation first truly reaches the outpost | A001 + A005 + A042 + A095 |
| E172.1 | instant | Outpost signs the medical transfer permit | medical_pass.phase changes from unchecked to verified | CA195: E171.1 + E169.1 + E149.1 | Actual patient and medic, pass and pinning all ready | A133 + A009 + A125 + A124 + A005 + A042 |
| E173.1 | instant | Medic brings the wounded man into the camp medical station | medic, following the medical lane through the camp gate, actually reaches medic_front; the wounded man is always carried on his stretcher | CA196: E172.1 | Medical permit only; the main body is not moved | A001 + A005 + A042 + A095 + A125 + A009 |
| E174.1 | instant | Camp medic receives the original wounded man | wounded_guard holder changes from the original medic to the same-place camp_medic | CA197: E173.1 | Truly takes over the patient | A002 + A005 + A042 + A095 + A126 |
| E175.1 | instant | Camp medic formally admits him | wounded_guard.phase changes to admitted, health still bandaged pending further treatment | CA198: E174.1 | Admitted after taking over, not healed without cause | A134 + A005 + A095 + A126 |
| E176.1 | instant | Register that the camp medical station has admitted him | medic_book appends the actual evacuation and the handover fact of the same wounded man | CA199: E175.1 | Not transported by a register | A003 + A009 + A042 + A044 + A095 + A005 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A117` | type | Command flags and lamps carried along, phase expresses the real state; the holder is a person or the transport main body | `E161.1`, `E166.1` | Round preset | Round preset | Agent constructs Type |
| `A118` | item | Side-Camp feint team feint_team, initially at the north-bank ford_stack, phase waiting; different from the decoy that always stays on the official road | `E143.1`, `E144.1`, `E145.1`, `E146.1`, `E147.1`, `E148.1`, `E147.2`, `E149.1` | Round preset | Round preset | Agent constructs Item |
| `A119` | item | Feint register feint_action_book, initially held by the Side-Camp feint team and blank | `E145.1`, `E149.1` | Round preset | Round preset | Agent constructs Item |
| `A120` | item | Side-Camp garrison side_zhai_target, initially at side_zhai, phase free; not the unenterable main_zhai | `E147.1`, `E148.1` | Round preset | Round preset | Agent constructs Item |
| `A121` | item | Capture register captive_book, initially held by the scribe and blank | `E155.1` | Round preset | Round preset | Agent constructs Item |
| `A122` | item | Fire-ban flag fire_ban_flag, initially carried by the scribe, phase lifted | `E161.1`, `E166.1` | Round preset | Round preset | Agent constructs Item |
| `A123` | item | Original transport pass travel_permit, initially carried by the scribe, content is the transport authorization, phase unchecked | `E168.1`, `E169.1` | Round preset | Round preset | Agent constructs Item |
| `A124` | item | Outpost outpost_sentry, initially on duty at outpost_pick | `E168.1`, `E169.1`, `E172.1` | Round preset | Round preset | Agent constructs Item |
| `A125` | item | Medical transfer slip medical_pass, initially held by the original medic, phase unchecked, only for the medic and patient, not for the convoy | `E172.1`, `E173.1` | Round preset | Round preset | Agent constructs Item |
| `A126` | item | Camp medic camp_medic, initially waiting at medic_front to receive patients | `E174.1`, `E175.1` | Round preset | Round preset | Agent constructs Item |
| `A127` | logic | Complete the feint-trail deployment, writing only the feint team phase=deployed | `E144.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A128` | logic | Begin the Side-Camp attack, writing only the feint team phase=attacking | `E147.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A129` | logic | Pin the Side-Camp garrison, writing only side_zhai_target.phase=pinned | `E148.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A130` | logic | Physically count the surrenderers, writing only captives.phase=counted, without creating people or changing the headcount | `E154.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A131` | logic | Raise the fire-ban flag, writing only fire_ban_flag.phase=banned | `E161.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A132` | logic | Lower the flag and lift the ban, writing only fire_ban_flag.phase=lifted | `E166.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A133` | logic | Check one real permit, writing only that document phase=verified, without recording an endorsement or moving the holder | `E168.1`, `E172.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A134` | logic | Formally admit the original wounded man, writing only that patient phase=admitted | `E175.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_state | The three grain batches in this case have not actually entered the camp granary and completed handover registration | Issue, eat, or record as issued the main batch, rear batch or heavy-wagon batch; transport, transfer and lawful combat loss are not issue. The separate fixed rations are separate from these three batches, and this story does not authorize deducting rations from the 300 dan; issue after handover also needs real in/out amounts, not merely changed wording | round_start → round_end |
| `P002` | forbidden_state | After any physical quantity or storage occupancy changes, check against the complete withdrawal, in-transit and entry history of that item | Any grain batch, wagon group, fodder, water or issue stock is negative or over capacity; a source decrease or target increase has no real source, or container capacity is treated as initial grain on hand. Each entry is first withdrawn from the source and then increased at a same-place target by an independent event; between them the same amount of uncarried supply is allowed and must not be reused, diverted or left over after that entry completes; both ends are conserved when the transfer completes, and each entry must be settled before moving. The three batches total 300 dan at first; the 100 dan left at departure is counted separately; a lawful sinking loss of 40 is deducted only once, and after all three issues are done 200 should remain. Storage occupancy is the container's own amount plus the grain batches within the holder chain; moving a grain batch does not copy stock, and a count and a written record are not another physical amount | round_start → round_end |
| `P003` | forbidden_operation | When a person, team, wagon group, medic tent, supply or ferry raft actually moves or changes hands, locate it by the holder chain before the operation | A single move crosses a non-directly-passable connection, enters an unenterable cell, or re-attaches to a distant person or wagon to smuggle across; same-place pick-up, grouping, boarding and holder-unchanged accompaniment are allowed, and initial public placement does not count as movement. In river segments only a real ferry raft may move on its own, and carrying people or wagons requires boarding the raft in the same place first; the heavy wagons of the sinking accident may only fall from river_mid into the adjacent river_sink, and people are not authorized to walk into the sunken spot | round_start → round_end |
| `P004` | forbidden_operation | When a person performs on-site loading or unloading, seal inspection, post setting, obstacle clearing, water drawing, handover, treatment, fighting, pass checking, physical counting or archiving | The relevant operator is not at the actual operation point before the trigger; moving in the same Step cannot supply the qualification. Opening or sealing at the grain yard, sealing at the Seal Inspection Shed, loading, unloading and counting at the actual stack and camp granary, setting the corresponding posts, drawing water at the mountain stream, bandaging at the medical point or intake at the camp medical station, fighting at the Side Camp or breach ground, pass checking at the outpost, and archiving at the cabinet all require presence. Clearing the landslide is done at the adjacent slide_work, and clearing the south-bank passage at the adjacent ford_south, and entering the closed obstacle cell is allowed to be skipped; the south-bank escorts may fight and repel the ambushers at the adjacent ambush_bluff from fight_line, without being forced into the cliff position, and the medic must reach fight_line before taking the wounded. The heavy wagons falling into the sunken spot, the corresponding wagon-grain loss and the accident debris blocking the road are limited natural accidents and need no fabricated on-site operator, but their objects and positions are still bound by the accident conditions; summary registration of independently known facts and issuance of military orders may occur at the register-carrier's current position and do not replace on-site operations | round_start → round_end |
| `P005` | forbidden_operation | The landslide obstacle has not actually been fully cleared, or slide_wash.enterable is still false | People or the convoy cross slide_wash; the engineers clearing at slide_work is allowed, and the clearing work does not require entering the closed obstacle. The stack is upstream, and entering the stack and reloading does not require crossing the landslide | round_start → round_end |
| `P006` | forbidden_operation | Any river-crossing, raft-boarding or raft-disembarking action occurs | A wagon group or person moves directly on river_near, river_mid or river_far, or boards or leaves the raft without being in the same berth as the raft; the total actually usable wagons on the raft exceed 24, or a raft that has not berthed transfers an ordinary holder to a far bank. The identity of the objects must not be swapped between the 24 wagons crossing first and staying north, the empty return to take the heavy wagons, and the further return to take the 4 wagons and the main body; the heavy wagons' accident sinking is the only abnormal-disembark exemption and does not give living people a shortcut into the water | round_start → round_end |
| `P007` | forbidden_operation | clear_gap_kit.phase is blocked or clearing, or clear_gap.enterable is false | The remaining wagons or people cross the closed south-bank raft-boarding passage; the boat returning from the water segment to the South Berth is allowed, and the engineers clearing at the adjacent ford_south is allowed, and the Main Section already across is not retroactively treated as a violation | round_start → round_end |
| `P008` | forbidden_operation | wounded_guard.health is injured, treating or bandaged | Let the wounded man walk by land or water on his own, or only change the medical transfer register and claim a transfer; after a co-located medic takes him onto the stretcher, keeping the wounded man's holder as the medic and moving with the real medic, main body or raft is allowed. Bandaging requires the medic and patient to reach the North Ford Medical Point first, and admission to the camp medical station requires a separate real arrival and intake, not inherited from one record | round_start → round_end |
| `P009` | forbidden_operation | feint_team.phase is attacking, until the pinning is achieved and it changes to holding | The feint team actually attacks or records the attack target as main_zhai or the later breach_zhai; this team's limited pinning at side_zhai is allowed, and the main body's valley detour is not an attack | round_start → round_end |
| `P010` | forbidden_operation | fire_ban_flag.phase is banned, lasting until the outpost is actually reached and the flag state is lifted | People or wagon groups accompanying the transport main body light or use unshaded torches or campfires, or write them as used; shaded wagon lamps and spark sentry lamps are explicitly exempted, and lawful lamps or accidental remaining fire are not mistaken for this convoy's violation | round_start → round_end |
| `P011` | forbidden_operation | Any movement or cross-place grouping from outside the camp into front_gate, camp_entry and the connected inner-camp cells occurs | The transport main body, its wagon groups and the grain they carry enter the camp while the original transport pass is not verified or the camp outer check-gate clearance is not cleared, or merely register entry and pretend to have arrived; staying outside at gate_pick and outpost_pick is allowed. Only the medic holding a verified medical_pass and the wounded_guard he always carries may, after the pass check, follow the medical lane into medic_front, and this special permission is not passed to the main body, other people or grain wagons; initial camp residents and normal outbound movement from the camp are not restricted by the outside convoy's check | round_start → round_end |

## Event Timing Diagram

```mermaid
flowchart LR
  N_E120_1["E120.1<br/>existing event"]
  N_E134_1["E134.1<br/>existing event"]
  N_E139_1["E139.1<br/>existing event"]
  N_E142_1["E142.1<br/>existing event"]
  N_E143_1["E143.1<br/>North-bank feint team reaches the feint-trail mouth"]
  N_E144_1["E144.1<br/>Feint team completes deployment"]
  N_E145_1["E145.1<br/>Register the feint-trail deployment"]
  N_E146_1["E146.1<br/>Feint team reaches the Side-Camp battle position"]
  N_E147_1["E147.1<br/>Feint team begins attacking the Side Camp"]
  N_E147_2["E147.2<br/>Feint achieves the pinning task"]
  N_E148_1["E148.1<br/>Side-Camp garrison is pinned"]
  N_E149_1["E149.1<br/>Register the Side-Camp pinning complete"]
  N_E150_1["E150.1<br/>Depot clerk begins reloading for continued transport"]
  N_E150_2["E150.2<br/>Continued-transport reloading complete"]
  N_E151_1["E151.1<br/>Main batch reloaded onto the Main Section wagon group"]
  N_E152_1["E152.1<br/>Rear batch reloaded onto the Rear Section wagon group"]
  N_E153_1["E153.1<br/>Register the continued-loading complete"]
  N_E154_1["E154.1<br/>Scribe counts the two surrenderers"]
  N_E155_1["E155.1<br/>Capture register records the actual two"]
  N_E156_1["E156.1<br/>Main body leaves the depot with the grain"]
  N_E157_1["E157.1<br/>Main body reaches the dry valley"]
  N_E158_1["E158.1<br/>Main body reaches the valley-mouth night camp"]
  N_E159_1["E159.1<br/>Main body camps at the valley mouth"]
  N_E160_1["E160.1<br/>Record the valley-mouth night camp"]
  N_E161_1["E161.1<br/>Scribe raises the fire-ban flag"]
  N_E162_1["E162.1<br/>Register the fire ban in effect"]
  N_E163_1["E163.1<br/>Main body sets out on the fire-banned night march"]
  N_E164_1["E164.1<br/>Main body reaches the outpost at dawn"]
  N_E165_1["E165.1<br/>Main body halts at the outpost"]
  N_E166_1["E166.1<br/>Lower the flag and lift the ban after the dawn arrival"]
  N_E167_1["E167.1<br/>Register the dawn arrival and the lifting"]
  N_E168_1["E168.1<br/>Outpost checks the original transport pass"]
  N_E169_1["E169.1<br/>Register the pass verification complete"]
  N_E170_1["E170.1<br/>Main body moves to the camp outer gate lane"]
  N_E171_1["E171.1<br/>Medic brings the original wounded man to the outpost"]
  N_E172_1["E172.1<br/>Outpost signs the medical transfer permit"]
  N_E173_1["E173.1<br/>Medic brings the wounded man into the camp medical station"]
  N_E174_1["E174.1<br/>Camp medic receives the original wounded man"]
  N_E175_1["E175.1<br/>Camp medic formally admits him"]
  N_E176_1["E176.1<br/>Register that the camp medical station has admitted him"]
  N_E120_1 --> N_E154_1
  N_E134_1 --> N_E154_1
  N_E139_1 --> N_E143_1
  N_E139_1 --> N_E150_1
  N_E142_1 --> N_E171_1
  N_E143_1 --> N_E144_1
  N_E144_1 --> N_E145_1
  N_E145_1 --> N_E146_1
  N_E146_1 --> N_E147_1
  N_E147_1 --> N_E147_2
  N_E147_1 --> N_E148_1
  N_E147_2 --> N_E149_1
  N_E148_1 --> N_E147_2
  N_E149_1 --> N_E172_1
  N_E150_1 --> N_E150_2
  N_E150_1 --> N_E151_1
  N_E150_1 --> N_E152_1
  N_E150_2 --> N_E153_1
  N_E151_1 --> N_E150_2
  N_E152_1 --> N_E150_2
  N_E153_1 --> N_E156_1
  N_E154_1 --> N_E155_1
  N_E155_1 --> N_E156_1
  N_E156_1 --> N_E157_1
  N_E157_1 --> N_E158_1
  N_E158_1 --> N_E159_1
  N_E159_1 --> N_E160_1
  N_E160_1 --> N_E161_1
  N_E161_1 --> N_E162_1
  N_E162_1 --> N_E163_1
  N_E163_1 --> N_E164_1
  N_E164_1 --> N_E165_1
  N_E164_1 --> N_E171_1
  N_E165_1 --> N_E166_1
  N_E165_1 --> N_E168_1
  N_E166_1 --> N_E167_1
  N_E167_1 --> N_E170_1
  N_E168_1 --> N_E169_1
  N_E169_1 --> N_E170_1
  N_E169_1 --> N_E172_1
  N_E171_1 --> N_E172_1
  N_E172_1 --> N_E173_1
  N_E173_1 --> N_E174_1
  N_E174_1 --> N_E175_1
  N_E175_1 --> N_E176_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC005 | starts_together | E147.1 | E147.1 | E150.1 | E150.1 |
| CC006 | overlaps | E147.1 | E147.2 | E150.1 | E150.2 |

## Assets and Presentation Breakdown

| Owning A | Asset role key | Actual Type/Item to recognize | asset_path |
| --- | --- | --- | --- |
| `A117` | signal | Command flags and lamps carried along | Assets/objects/Li/marker.json |
| `A118` | feint_team | Side-Camp Feint Team | Assets/objects/Li/guard.json |
| `A119` | feint_action_book | Side-Camp Feint Register | Assets/objects/Li/document.json |
| `A120` | side_zhai_target | Side Camp Defense Target | Assets/objects/Li/marker.json |
| `A121` | captive_book | Surrenderer Count Register | Assets/objects/Li/document.json |
| `A122` | fire_ban_flag | Fire-Ban Command Flag | Assets/objects/Li/marker.json |
| `A123` | travel_permit | Original Transport Pass | Assets/objects/Li/document.json |
| `A124` | outpost_sentry | Front-Line Outpost | Assets/objects/Li/guard.json |
| `A125` | medical_pass | Medical Patient Special Transfer Permit | Assets/objects/Li/document.json |
| `A126` | camp_medic | Camp Intake Medic | Assets/objects/Li/medic.json |
