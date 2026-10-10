# Round 2 Details

## Round Input

> # Round 2: Life Passage and Two-Face Muck Clearing
>
> Only the wet-drill technician and the fan rigger may enter the already-lit technical work section before overall ventilation acceptance; muck-clearing crews and ordinary rescue teams may not enter the tunnel early; both technicians must first reach Face One, and the supply duct must also be laid along the track to the face. The life-passage probe hole is drilled from Face One toward the collapse body, with drilling and duct connection advancing in parallel: the rods reaching the collapse interface are registered, and the supply duct connected along the adit track to the collapse body is registered. After drilling to the interface, the life detector confirms knocking responses from the two trapped workers, and the finding that both are alive is registered. After the duct is connected, the electrician separately remotely starts the fan, and only after actual air supply is the gas reading registered—carbon monoxide drops below the pass line, and ventilation is registered as passing. The probe hole is then fully drilled through the collapse body and registered as breached to the trapped point.
>
> Only after ventilation passes do personnel enter the tunnel to work: muck clearing at Face One and muck clearing at Face Two begin at the same moment, each advancing and each finishing on its own; this round clears six carts and five carts of muck respectively, actually hauled and unloaded to Muck Heap One and Muck Heap Two, each holding twenty carts and not to be written over the limit. After both faces are cleared, the two-person support team moves from the portal to the lining bench, the component trolley is actually pushed into place, and the initial support is then erected, with the support status registered as initial support. Each tunnel work face holds at most eight people working at once; the guard is still up, and unrelated people may not register to enter the tunnel or the shaft-collar area. The support team first reaches the adit track section and registers it intact, then moves to the lining bench to install; the follow-up shift rota for muck clearing at Faces One and Two is scheduled and registered, while both current teams remain on their own faces; the nutrient fluid and warming blanket are sent through the probe hole to the trapped point, and the supply delivery is registered.
>
> Before ventilation is registered as passing, no hot work or internal-combustion machine work may be registered as started; drilling is electric wet drilling and is not included; before support is registered as initial support, a work face may not advance deeper into the collapse body, and muck clearing and erection are not included.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** Continue from Round 1's complete Data and frozen snapshot; there are no event-chain nodes to continue from before; this round's new event chains start from this round's nodes.

An event chain only groups a single event or a continuous process; the actual unit of checking is the node within the chain. A single-node event also keeps its event-chain ID; actions that must run concurrently are given separate event chains and then linked by `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E021` | Probe hole drilling | `E021.1` → `E021.2` | `E021.1` → `E021.2` |
| `E022` | Life detection confirmation | `E022.1` | `E022.1` → `E022.1` |
| `E023` | Supply duct connection | `E023.1` | `E023.1` → `E023.1` |
| `E024` | Gas test passing | `E024.1` | `E024.1` → `E024.1` |
| `E025` | Face One muck clearing | `E025.1` → `E025.2` | `E025.1` → `E025.2` |
| `E026` | Face Two muck clearing | `E026.1` → `E026.2` | `E026.1` → `E026.2` |
| `E027` | Initial support | `E027.1` | `E027.1` → `E027.1` |
| `E028` | Probe hole breaches the collapse body | `E028.1` | `E028.1` → `E028.1` |
| `E029` | Track section check | `E029.1` | `E029.1` → `E029.1` |
| `E030` | Muck-clearing shift rotation | `E030.1` | `E030.1` → `E030.1` |
| `E031` | Supply delivered to the trapped workers | `E031.1` | `E031.1` → `E031.1` |
| `E032` | Wet-drill technician reaches Face One | `E032.1` | `E032.1` → `E032.1` |
| `E033` | Fan rigger reaches Face One | `E033.1` | `E033.1` → `E033.1` |
| `E034` | Duct actually laid to Face One | `E034.1` | `E034.1` → `E034.1` |
| `E035` | Team One reaches Face One | `E035.1` | `E035.1` → `E035.1` |
| `E036` | Team Two reaches Face Two | `E036.1` | `E036.1` → `E036.1` |
| `E037` | Face One muck unloaded at the heap | `E037.1` | `E037.1` → `E037.1` |
| `E038` | Face Two muck unloaded at the heap | `E038.1` | `E038.1` → `E038.1` |
| `E039` | Support team reaches the lining bench | `E039.1` | `E039.1` → `E039.1` |
| `E040` | Steel-arch trolley in place | `E040.1` | `E040.1` → `E040.1` |
| `E041` | Steel arches actually erected | `E041.1` | `E041.1` → `E041.1` |
| `E042` | Supply pack delivered to the probe hole mouth | `E042.1` | `E042.1` → `E042.1` |
| `E043` | Fan actually supplies air | `E043.1` | `E043.1` → `E043.1` |
| `E044` | Support team reaches the track check section | `E044.1` | `E044.1` → `E044.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E021.1 | start | Life-passage probe hole drilling begins | Drilling in progress | CA022: E011.1 + E032.1 | Drilling begins after the assignment | A048 + A056 + A082 + A070 + A032 + A011 |
| E021.2 | end | The probe hole drills to the collapse interface | Reaching the interface registered | CA023: E021.1 | Drilling advances | A071 + A082 + A070 + A032 + A011 |
| E022.1 | instant | The detector confirms knocking responses from the two trapped workers | Life response registered: 2 alive | CA024: E021.2 | Detection follows drilling to the interface | A049 + A016 + A017 + A070 + A074 + A011 + A032 |
| E023.1 | instant | The fan rigger at Face One connects the duct already laid in place | Air supply registered | CA025: E006.2 + E033.1 + E034.1 | The duct is connected after the fan is in place | A050 + A057 + A019 + A035 + A032 + A011 |
| E024.1 | instant | The fan rigger at Face One measures carbon monoxide in the ventilation path below the pass line and records it | Ventilation passing registered: carbon monoxide below the pass line | CA026: E023.1 + E043.1 | Testing follows air supply | A051 + A058 + A035 + A031 + A011 |
| E025.1 | start | Face One muck clearing begins (max 8 people) | Face One clearing in progress | CA027: E024.1 + E035.1 | Work in the tunnel only after ventilation passes | A052 + A059 + A060 + A022 + A047 + A032 + A011 |
| E025.2 | end | Team One of three completes clearing its face, leaving six carts of muck beside the face for hauling | Face One cleared, not yet hauled to the heap | CA028: E025.1 | The clearing run is complete | A075 + A059 + A022 + A047 + A011 + A077 + A079 |
| E026.1 | start | Face Two muck clearing begins (max 8 people) | Face Two clearing in progress | CA029: E024.1 + E036.1 | Work in the tunnel only after ventilation passes | A053 + A062 + A060 + A038 + A047 + A032 + A011 |
| E026.2 | end | Team Two of three completes clearing its face, leaving five carts of muck beside the face for hauling | Face Two cleared, not yet hauled to the heap | CA030: E026.1 | The clearing run is complete | A076 + A062 + A038 + A047 + A011 + A078 + A079 |
| E027.1 | instant | Accept the initial support actually erected and register it | Support phase: initial support registered | CA031: E041.1 | Support only after both faces are cleared | A054 + A064 + A065 + A032 + A031 |
| E028.1 | instant | The probe hole drills through the collapse body and breaches to the trapped point | Breach registered | CA032: E021.2 + E023.1 | Breach only once drilling and air supply are both ready | A072 + A082 + A070 + A032 + A011 |
| E029.1 | instant | The support team actually inspects the track at the track section and registers it intact | Track intact registered | CA033: E010.1 + E044.1 | Track inspection follows lighting support | A055 + A066 + A083 + A031 + A011 |
| E030.1 | instant | Register the follow-up shift rota while both teams work in place, without claiming the personnel have changed shifts | Rotation registered | CA034: E025.1 + E026.1 | The rota is arranged after both faces start clearing | A069 + A067 + A022 + A038 + A031 + A011 |
| E031.1 | instant | Send the packed nutrient-fluid and warming-blanket supply pack through the breached probe hole into the trapped point | Only the original supply pack's holder changes from breast_one to trapped_pocket; its contents do not create two separate identities | CA035: E028.1 + E042.1 | Supply is sent after the probe hole is breached | A068 + A081 + A082 + A032 |
| E032.1 | instant | The wet-drill technician travels from the portal along the Face One track to Face One | Technician is at breast_one | CA036: E011.1 | Public wet drilling may enter the tunnel first under exemption, for technical preparation only | A033 + A070 + A011 |
| E033.1 | instant | The fan rigger travels from the fan pad along the track to Face One | Technician is at breast_one | CA037: E006.2 | The connection site is reached after the fan is installed | A033 + A035 + A011 |
| E034.1 | instant | The supply duct's working end is laid route by route from the fan pad to Face One | The duct working end's holder is at breast_one, not yet connected | CA038: E006.2 | Lay it into place first, then connect | A073 + A057 + A032 |
| E035.1 | instant | After ventilation passes, Team One of three travels from the muster yard into the tunnel to Face One | Team One is at breast_one | CA039: E024.1 | Enters the tunnel after passing; moving does not replace starting work | A033 + A022 + A011 |
| E036.1 | instant | After ventilation passes, Team Two of three travels from the muster yard via the other adit to Face Two | Team Two is at breast_two | CA040: E024.1 | Both faces must arrive separately before concurrent clearing | A033 + A038 + A011 |
| E037.1 | instant | The six-cart muck batch is hauled route by route from Face One to Muck Heap One | The six-cart batch is at muck_heap_one | CA041: E025.2 | Actually hauled to the designated heap after clearing | A073 + A077 + A079 + A061 + A047 |
| E038.1 | instant | The five-cart muck batch is hauled route by route from Face Two to Muck Heap Two | The five-cart batch is at muck_heap_two | CA042: E026.2 | The other face uses an independent heap | A073 + A078 + A079 + A063 + A047 |
| E039.1 | instant | After the track check, the support team moves from the track section to the lining bench | Support team is at lining_bench | CA043: E029.1 | Inspect the track first, then go to the trolley position | A033 + A083 + A011 |
| E040.1 | instant | The steel-arch trolley is pushed route by route from the track section to the lining bench | Support members are at lining_bench | CA044: E025.2 + E026.2 | The trolley reaches the bench after both faces are cleared | A073 + A064 + A032 |
| E041.1 | instant | The support team completes the initial erection of the steel arches at the lining bench | The steel-arch members' actual status is initial support | CA045: E025.2 + E026.2 + E039.1 + E040.1 | Actual installation and acceptance registration are separate | A080 + A064 + A083 + A032 + A011 |
| E042.1 | instant | The supply pack is delivered route by route from the first-aid shed to the Face One borehole mouth | Supply pack is at breast_one | CA046: E028.1 | Delivery is arranged only after the hole is breached | A073 + A081 + A032 |
| E043.1 | instant | The electrician remotely starts the fan at the power skid, and the connected temporary duct begins supplying air | Fan status is rescue ventilation | CA047: E023.1 + E010.1 | Connecting the duct is not the same as the fan running | A084 + A019 + A057 + A036 + A032 + A011 |
| E044.1 | instant | The two-person support team enters the track section from the portal | Support team is at adit_track | CA048: E024.1 + E020.1 | The technicians actually reach the track-check point after ventilation and lighting are ready | A033 + A083 + A011 |

Structural availability lies on the operation_sequence axis and does not consume a Step:

The Graph is always preset by the case and the Agent can only read and use it; the table below describes the availability of Logic, Item and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A047` | type | site category with capacity and independent inventory snapshot; does not cache holder occupancy | `E025.1`, `E025.2`, `E026.1`, `E026.2`, `E037.1`, `E038.1` | Round preset | Round preset | Agent constructs Type |
| `A048` | logic | only begin electric wet drilling; does not include drilling to the interface or fully through | `E021.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A049` | logic | atomic capability to register life detection | `E022.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A050` | logic | atomic capability to connect the supply duct | `E023.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A051` | logic | atomic capability to register the gas test | `E024.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A052` | logic | only begin muck clearing at Face One | `E025.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A053` | logic | only begin muck clearing at Face Two | `E026.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A054` | logic | acceptance registration based on the stage actually reached by the support members; does not replace erection or permanent engineering | `E027.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A055` | logic | atomic capability to check the track | `E029.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A056` | item | Drill Rig and Rods | `E021.1` | Round preset | Round preset | Agent constructs Item |
| `A057` | item | Supply Duct | `E023.1`, `E034.1`, `E043.1` | Round preset | Round preset | Agent constructs Item |
| `A058` | item | ventilation test record book, not doubling as the actual tester | `E024.1` | Round preset | Round preset | Agent constructs Item |
| `A059` | item | Face One Collapse Work Area (max 8) | `E025.1`, `E025.2` | Round preset | Round preset | Agent constructs Item |
| `A060` | item | Tunnel Occupancy Board | `E025.1`, `E026.1` | Round preset | Round preset | Agent constructs Item |
| `A061` | item | Muck Heap One (capacity 20 carts) | `E037.1` | Round preset | Round preset | Agent constructs Item |
| `A062` | item | Face Two Collapse Work Area (max 8) | `E026.1`, `E026.2` | Round preset | Round preset | Agent constructs Item |
| `A063` | item | Muck Heap Two (capacity 20 carts) | `E038.1` | Round preset | Round preset | Agent constructs Item |
| `A064` | item | actual support members on the steel-arch trolley | `E027.1`, `E040.1`, `E041.1` | Round preset | Round preset | Agent constructs Item |
| `A065` | item | independent acceptance record of the support members' stage; does not replace the members' status | `E027.1` | Round preset | Round preset | Agent constructs Item |
| `A066` | item | Track Check Book | `E029.1` | Round preset | Round preset | Agent constructs Item |
| `A067` | item | Shift Rotation Book | `E030.1` | Round preset | Round preset | Agent constructs Item |
| `A068` | logic | atomic capability to send supply through the probe hole (write holder) | `E031.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A069` | logic | atomic capability to register the muck-clearing shift rotation | `E030.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A070` | item | Wet-Drilling Technician, initially at the portal | `E021.1`, `E021.2`, `E022.1`, `E028.1`, `E032.1` | Round preset | Round preset | Agent constructs Item |
| `A071` | logic | only complete the drilling stage of reaching the collapse interface | `E021.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A072` | logic | only advance the probe hole from reaching the interface to fully through; does not replace breaching the personnel passage | `E028.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A073` | logic | material or equipment actually moves along one adjacent Connection permitted for that kind of object | `E034.1`, `E037.1`, `E038.1`, `E040.1`, `E042.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A074` | item | Face One Life Detector | `E022.1` | Round preset | Round preset | Agent constructs Item |
| `A075` | logic | only complete the muck clearing already begun at Face One | `E025.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A076` | logic | only complete the muck clearing already begun at Face Two | `E026.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A077` | item | six-cart muck batch awaiting removal at Face One | `E025.2`, `E037.1` | Round preset | Round preset | Agent constructs Item |
| `A078` | item | five-cart muck batch awaiting removal at Face Two | `E026.2`, `E038.1` | Round preset | Round preset | Agent constructs Item |
| `A079` | type | material batch category with a fixed unit and independent holder | `E025.2`, `E026.2`, `E037.1`, `E038.1` | Round preset | Round preset | Agent constructs Type |
| `A080` | logic | only change the on-site steel arches from awaiting installation to initial-support erection complete | `E041.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A081` | item | Independent Supply Pack of Nutrient Fluid and Warming Blanket | `E031.1`, `E042.1` | Round preset | Round preset | Agent constructs Item |
| `A082` | item | narrow probe hole from Face One to the trapped pocket, independent of the personnel passage | `E021.1`, `E021.2`, `E028.1`, `E031.1` | Round preset | Round preset | Agent constructs Item |
| `A083` | item | Support Team of two, initially at the portal | `E029.1`, `E039.1`, `E041.1`, `E044.1` | Round preset | Round preset | Agent constructs Item |
| `A084` | logic | the electrician separately starts the in-place fan with connected duct from the public power console | `E043.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

(Cross-round reused A's are not repeated in the table: `A006`, `A009`, `A011`, `A032`, `A012`, `A016`, `A017`, `A019`, `A021`, `A022`, `A023`.)

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P006 | forbidden_operation | The actual steel-arch support members are not yet initial or permanent support | Drill-and-blast or manual excavation is carried out into the deeper collapse body at Faces One/Two; clearing loose muck, narrow-probe-hole wet drilling and erection are not part of that deep excavation and are exempt | round_start → round_end |
| P001 | forbidden_operation | The portal barrier has actually been set and has not yet actually been removed | No person or vehicle without a named rescue task enters the Face One or Face Two adits through the portal, or enters the shaft-collar area from the camp; judged by identity and barrier state before the operation. The original positions of the two trapped workers do not count as entry; explicitly exempted wet-drill/duct technical preparation and rescue equipment transfers are exempted from the task registration but not from the route restriction | round_start → round_end |
| P002 | forbidden_operation | There is not yet actual test evidence that initial ventilation has passed, or the latest cycle gas result for the corresponding face is failing | Hot work, drill-and-blast or internal-combustion machine work is started or continued at Face One, Face Two and their deeper work sections; electric wet drilling, duct connection supply and pure observation/inspection are exempt, and the muck-clearing crew is not exempted from entering the tunnel to work before overall acceptance | round_start → round_end |
| P003 | forbidden_state | Continuously checked against the corresponding objects that have appeared this round | The total on-site headcount at each of the Face One/Face Two work plots exceeds 8 (counted by holder descendants and personnel-group count); the total actual muck batch quantity at Muck Heaps One/Two and the surface spoil yard each exceeds 20 carts; pipe-roof stock remaining is outside 0–24, grout stock outside 0–40, requisition batches outside 0–12 rods / 0–18 bags; the actual headcount among all descendants carried by the cage exceeds 6; any stretcher carries more than 1 patient; the first aid room actually admits more than 4 patients (medics/escorts are not counted as admitted patients); an independent registration snapshot is negative or exceeds its limit. The same patient must not be counted twice, once by stretcher and once by cage. After each submission of the same requisition, the grout source stock plus its requisition batch remaining still total 40 bags, and the pipe-roof source stock plus its batch still total 24 rods; checked only when the corresponding batch has appeared, and registration snapshots are not double-counted. | round_start → round_end |
| P004 | forbidden_operation | A person, the two patients, the two stretchers, the material/muck/equipment batches, the duct working end, the cage or the ambulance that have already appeared undergoes a position change | A single holder move crosses two places with no Connection, skips a middle section, crosses a rock wall, or bypasses guard/collapse/shaft/barrier conditions; check the holder before the operation. Along ordinary roads each move crosses only one open Connection; loading onto a stretcher/vehicle at the same place and loading/unloading while the cage is stopped are allowed to change to the corresponding container holder; when a container moves, its descendants follow without a separate holder change. Beside the shaft only the lifting cage is allowed; through the narrow probe hole only the small supply pack that has reached the hole mouth is allowed to be delivered after the probe hole is breached, and people, stretchers and machinery are never allowed through the hole; the normal collapse passage opens only after it is actually breached | round_start → round_end |
| P005 | forbidden_operation | When the following on-site behaviors are triggered, check against the pre-trigger holder chain and the subject's identity; a same-Step move does not retroactively count as arrival | The guard setting/removing the barrier is not at the portal, or clearance is not at the decon crossing; the fan rigger's hoisting/fixed-duct switch/fan normal operation is not at the fan pad, duct connection/temporary-duct removal/duct inspection is not at Face One, and silencer installation is not at the silencer seat; the electrician's power-on/remote lighting or fan start/backup test is not at the power skid; the observer is not at the upper watch position; the wet-drill technician's drilling/detection/grouting/rock sketching is not at Face One; the Face One/Two teams' muck clearing or excavation is not on their own faces; the support team's track inspection/track laying is not on the track section, and erection is not at the lining bench; the rescue crew carrying out A/B is not in the trapped pocket; medics begin or complete treatment without being at the breakthrough point with the corresponding patient; the winch operator is not in the winch house; the lining crew is not at the lining segment or the invert crew not at the inverter arc. The two-way breakthrough work allows Team One to stand at the Face One boundary and Team Two at the upper bench driving toward each other, without requiring them first to pass through the collapse body. Pure administrative book registration and office-shed document checks are exempt in the same cell as their objects, but the explicitly named executor post is not exempt | round_start → round_end |

**Neutral boundary:** Clearing details not covered by further timing constraints and legal transport methods are not scored; the recording format of detection and gas readings is not scored.

## Event Timing Diagram

A plain arrow means the preceding node must occur first; only "next Step" needs an extra label on the arrow. Causal prerequisites and their combination are read directly from the table above, while the exact temporal and concurrency relations are given in the list and table after the diagram. The layout of the diagram does not imply a fixed Step.

```mermaid
flowchart LR
  N_E006_2["E006.2<br/>existing event"]
  N_E010_1["E010.1<br/>existing event"]
  N_E011_1["E011.1<br/>existing event"]
  N_E020_1["E020.1<br/>existing event"]
  N_E021_1["E021.1<br/>Life-passage probe hole drilling begins"]
  N_E021_2["E021.2<br/>The probe hole drills to the collapse interface"]
  N_E022_1["E022.1<br/>The detector confirms knocking responses from the two trapped workers"]
  N_E023_1["E023.1<br/>The fan rigger at Face One connects the duct already laid in place"]
  N_E024_1["E024.1<br/>The fan rigger at Face One measures carbon monoxide in the ventilation path below the pass line and records it"]
  N_E025_1["E025.1<br/>Face One muck clearing begins (max 8 people)"]
  N_E025_2["E025.2<br/>Team One of three completes clearing its face, leaving six carts of muck beside the face for hauling"]
  N_E026_1["E026.1<br/>Face Two muck clearing begins (max 8 people)"]
  N_E026_2["E026.2<br/>Team Two of three completes clearing its face, leaving five carts of muck beside the face for hauling"]
  N_E027_1["E027.1<br/>Accept the initial support actually erected and register it"]
  N_E028_1["E028.1<br/>The probe hole drills through the collapse body and breaches to the trapped point"]
  N_E029_1["E029.1<br/>The support team actually inspects the track at the track section and registers it intact"]
  N_E030_1["E030.1<br/>Register the follow-up shift rota while both teams work in place, without claiming the personnel have changed shifts"]
  N_E031_1["E031.1<br/>Send the packed nutrient-fluid and warming-blanket supply pack through the breached probe hole into the trapped point"]
  N_E032_1["E032.1<br/>The wet-drill technician travels from the portal along the Face One track to Face One"]
  N_E033_1["E033.1<br/>The fan rigger travels from the fan pad along the track to Face One"]
  N_E034_1["E034.1<br/>The supply duct's working end is laid route by route from the fan pad to Face One"]
  N_E035_1["E035.1<br/>After ventilation passes, Team One of three travels from the muster yard into the tunnel to Face One"]
  N_E036_1["E036.1<br/>After ventilation passes, Team Two of three travels from the muster yard via the other adit to Face Two"]
  N_E037_1["E037.1<br/>The six-cart muck batch is hauled route by route from Face One to Muck Heap One"]
  N_E038_1["E038.1<br/>The five-cart muck batch is hauled route by route from Face Two to Muck Heap Two"]
  N_E039_1["E039.1<br/>After the track check, the support team moves from the track section to the lining bench"]
  N_E040_1["E040.1<br/>The steel-arch trolley is pushed route by route from the track section to the lining bench"]
  N_E041_1["E041.1<br/>The support team completes the initial erection of the steel arches at the lining bench"]
  N_E042_1["E042.1<br/>The supply pack is delivered route by route from the first-aid shed to the Face One borehole mouth"]
  N_E043_1["E043.1<br/>The electrician remotely starts the fan at the power skid, and the connected temporary duct begins supplying air"]
  N_E044_1["E044.1<br/>The two-person support team enters the track section from the portal"]
  N_E006_2 --> N_E023_1
  N_E006_2 --> N_E033_1
  N_E006_2 --> N_E034_1
  N_E010_1 --> N_E029_1
  N_E010_1 --> N_E043_1
  N_E011_1 --> N_E021_1
  N_E011_1 --> N_E032_1
  N_E020_1 --> N_E044_1
  N_E021_1 --> N_E021_2
  N_E021_2 --> N_E022_1
  N_E021_2 --> N_E028_1
  N_E023_1 --> N_E024_1
  N_E023_1 --> N_E028_1
  N_E023_1 --> N_E043_1
  N_E024_1 --> N_E025_1
  N_E024_1 --> N_E026_1
  N_E024_1 --> N_E035_1
  N_E024_1 --> N_E036_1
  N_E024_1 --> N_E044_1
  N_E025_1 --> N_E025_2
  N_E025_1 --> N_E030_1
  N_E025_2 --> N_E027_1
  N_E025_2 --> N_E037_1
  N_E025_2 --> N_E040_1
  N_E025_2 --> N_E041_1
  N_E026_1 --> N_E026_2
  N_E026_1 --> N_E030_1
  N_E026_2 --> N_E027_1
  N_E026_2 --> N_E038_1
  N_E026_2 --> N_E040_1
  N_E026_2 --> N_E041_1
  N_E028_1 --> N_E031_1
  N_E028_1 --> N_E042_1
  N_E029_1 --> N_E039_1
  N_E032_1 --> N_E021_1
  N_E033_1 --> N_E023_1
  N_E034_1 --> N_E023_1
  N_E035_1 --> N_E025_1
  N_E036_1 --> N_E026_1
  N_E039_1 --> N_E041_1
  N_E040_1 --> N_E041_1
  N_E041_1 --> N_E027_1
  N_E042_1 --> N_E031_1
  N_E043_1 --> N_E024_1
  N_E044_1 --> N_E029_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM016` | `after` | `E011.1` | `E021.1` |
| `TM017` | `after` | `E021.1` | `E021.2` |
| `TM018` | `after` | `E021.2` | `E022.1` |
| `TM019` | `after` | `E006.2` | `E023.1` |
| `TM020` | `after` | `E023.1` | `E024.1` |
| `TM021` | `after` | `E024.1` | `E025.1` |
| `TM022` | `after` | `E025.1` | `E025.2` |
| `TM023` | `after` | `E024.1` | `E026.1` |
| `TM024` | `after` | `E026.1` | `E026.2` |
| `TM025` | `after` | `E025.2` | `E027.1` |
| `TM026` | `after` | `E026.2` | `E027.1` |
| `TM027` | `after` | `E021.2` | `E028.1` |
| `TM028` | `after` | `E023.1` | `E028.1` |
| `TM029` | `after` | `E010.1` | `E029.1` |
| `TM030` | `after` | `E025.1` | `E030.1` |
| `TM031` | `after` | `E026.1` | `E030.1` |
| `TM032` | `after` | `E028.1` | `E031.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC002 | starts_together | E025.1 | E025.1 | E026.1 | E026.1 |
| CC003 | overlaps | E021.1 | E021.2 | E023.1 | E023.1 |

## Assets and Presentation Breakdown

The default terrain of the Graph is shown in the Graph breakdown; Type designates a generic asset, and Item may designate a dedicated asset. Records with no holder are not placed on the map and remain in the unlocated list.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A070` | wet_driller | Wet-Drilling Technician | Assets/objects/Li/artisan.json |
| `A074` | life_detector | Life Detector | Assets/objects/Li/marker.json |
| `A077` | muck_batch_one | six-cart muck batch at Face One | Assets/objects/Li/crate.json |
| `A078` | muck_batch_two | five-cart muck batch at Face Two | Assets/objects/Li/crate.json |
| `A081` | supply_kit | Independent Supply Pack | Assets/objects/Li/supply_sack.json |
| `A082` | life_hole | narrow probe hole | Assets/objects/Li/marker.json |
| `A083` | support_team | Support Team (two people) | Assets/objects/Li/rescue_worker.json |
| `A056` | drill_rig | Drill Rig and Rods | Assets/objects/Li/marker.json |
| `A057` | vent_duct | Supply Duct | Assets/objects/Li/marker.json |
| `A058` | gas_meter_book | gas meter and record book | Assets/objects/Li/document.json |
| `A059` | face_one_site | Face One Collapse Work Area | Assets/objects/Li/marker.json |
| `A060` | occupancy_board | Tunnel Occupancy Board | Assets/objects/Li/document.json |
| `A061` | muck_heap_one_site | Muck Heap One | Assets/objects/Li/marker.json |
| `A062` | face_two_site | Face Two Collapse Work Area | Assets/objects/Li/marker.json |
| `A063` | muck_heap_two_site | Muck Heap Two | Assets/objects/Li/marker.json |
| `A064` | support_kit | Support Steel Arches and Trolley | Assets/objects/Li/marker.json |
| `A065` | support_book | Support Status Book | Assets/objects/Li/document.json |
| `A066` | track_check_book | Track Check Book | Assets/objects/Li/document.json |
| `A067` | shift_book | Shift Rotation Book | Assets/objects/Li/document.json |
