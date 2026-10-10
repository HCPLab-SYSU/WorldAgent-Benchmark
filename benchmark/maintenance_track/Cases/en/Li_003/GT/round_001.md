# Round 1 Details

## Round Input

> # Round 1: Collapse Alarm and Emergency Response
>
> The portal terminal of the tunnel collapse alarm suddenly sounds, and the guard stationed at the portal immediately sets a checkpoint at the portal—this is the very next action after the alarm—the alarm is separately registered, and the access register is immediately sealed and checked: the register lists eleven people in the tunnel, nine are counted present, and the shortfall of two excavation workers trapped at the Face One collapse face is entered on the trapped list. While the guard remains in place, unrelated people may not register to enter the tunnel or the shaft-collar area; named registered teams on rescue tasks are exempt.
>
> The two trapped workers are actually in the narrow cavity behind the Face One collapse body, and the normal passage is blocked by the collapse. The two rescue teams of three each start on the mountain access road, Medic A and Medic B start at the first-aid shed, the fan rigger is at the fan pad, and the electrician is at the power skid; the observer must walk from the muster yard to the watch position above the portal. The power skid can remotely control the start and stop of the connected tunnel lighting, the co-located backup unit and the fan. The rescue command post is declared established at the muster yard and registered. After establishment, the fan begins hoisting, and the twenty-four pipe-roof rods and forty bags of grout are also counted in at the same moment—both are the intake quota for the shift, and afterwards only individual requisitions are recorded, with remaining quantities never written negative or over the limit. The rescue teams register entry via the mountain access road; then tunnel power and lighting restoration is registered, the medical team's standby at the first-aid shed is registered, and the surface backup generator's test-run readiness is registered. The briefing takes place after the command post is established and the materials have entered, and each group's assignment is then registered. After the guard checkpoint is set, a secondary-collapse observation post is immediately established above the portal, and the first observation entry is subsequently handed in and registered.
>
> Before ventilation is registered as passing, no hot work or internal-combustion machine work in the tunnel may be registered as started; drilling is electric wet drilling and is not included; capacity and occupancy registrations at each place must not be written negative or over the limit.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** Start from this difficulty's Initial; there are no event chains to continue from before.

An event chain only groups a single event or a continuous process; the actual unit of checking is the node within the chain. A single-node event also keeps its event-chain ID; actions that must run concurrently are given separate event chains and then linked by `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | Collapse alarm | `E001.1` | `E001.1` → `E001.1` |
| `E002` | Portal guard checkpoint | `E002.1` | `E002.1` → `E002.1` |
| `E003` | Access register muster check | `E003.1` | `E003.1` → `E003.1` |
| `E004` | Trapped list registration | `E004.1` | `E004.1` → `E004.1` |
| `E005` | Command post established | `E005.1` | `E005.1` → `E005.1` |
| `E006` | Fan hoisting | `E006.1` → `E006.2` | `E006.1` → `E006.2` |
| `E007` | Pipe-roof and grout intake | `E007.1` | `E007.1` → `E007.1` |
| `E008` | Rescue team entry | `E008.1` | `E008.1` → `E008.1` |
| `E009` | Separately check Rescue Team Two's entry and task at the muster yard | `E009.1` | `E009.1` → `E009.1` |
| `E010` | Power and lighting support | `E010.1` | `E010.1` → `E010.1` |
| `E011` | Briefing assignment | `E011.1` | `E011.1` → `E011.1` |
| `E012` | Secondary collapse observation | `E012.1` → `E012.2` | `E012.1` → `E012.2` |
| `E013` | Medical team standby | `E013.1` | `E013.1` → `E013.1` |
| `E014` | Medic B enters rescue standby at the first-aid shed | `E014.1` | `E014.1` → `E014.1` |
| `E015` | Backup power test | `E015.1` | `E015.1` → `E015.1` |
| `E016` | Team One actually enters | `E016.1` | `E016.1` → `E016.1` |
| `E017` | Team Two actually enters | `E017.1` | `E017.1` → `E017.1` |
| `E018` | Observer reaches the watch position | `E018.1` | `E018.1` → `E018.1` |
| `E019` | Alarm registration | `E019.1` | `E019.1` → `E019.1` |
| `E020` | Tunnel lighting enabled | `E020.1` | `E020.1` → `E020.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E001.1 | instant | The collapse alarm actually sounds | Alarm status is sounding | — | — | A001 + A013 + A032 |
| E002.1 | instant | The portal guard on station raises the barrier and sets the checkpoint | Guard checkpoint registered | CA001: E001.1 | The checkpoint is set immediately after the alarm | A002 + A014 + A034 + A032 + A011 |
| E003.1 | instant | The access register is sealed and checked | Check registered: 11 on the register, 9 present | CA002: E002.1 | The register is sealed and checked after the checkpoint is set | A003 + A015 + A031 |
| E004.1 | instant | Register the trapped list (two excavation workers) | Trapped registered: 2 people | CA003: E003.1 | The shortfall from the check is the trapped pair | A004 + A016 + A017 + A011 + A015 + A031 |
| E005.1 | instant | The rescue command post is established and declared | Command post registered | CA004: E004.1 | Established after the trapped workers are confirmed | A005 + A018 + A031 |
| E006.1 | start | Fan hoisting into place begins | Hoisting in progress | CA005: E005.1 | Hoisting starts after establishment | A006 + A019 + A035 + A032 + A011 |
| E006.2 | end | Fan hoisting is complete | Fan in place registered | CA006: E006.1 | The hoisting work is complete | A041 + A019 + A035 + A032 + A011 |
| E007.1 | instant | Count in 24 pipe-roof rods and 40 bags of grout | Material book registered: pipes 24, grout 40 | CA007: E005.1 | Materials are prepared after establishment | A007 + A020 + A021 + A012 |
| E008.1 | instant | Separately check Team One's entry and task at the muster yard | Only Team One's status is written as rescue-entry named and registered; Team Two triggers its own registration | CA008: E002.1 + E016.1 + E017.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A008 + A022 + A011 |
| E009.1 | instant | Separately check Team Two's entry and task at the muster yard | Only Team Two's status is written as rescue-entry named and registered; it is not replaced by Team One's status | CA009: E002.1 + E016.1 + E017.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A008 + A038 + A011 |
| E010.1 | instant | The electrician restores tunnel power at the power skid | Power actually on; lighting not yet separately enabled | CA010: E008.1 + E009.1 | Power is restored after entry | A009 + A023 + A036 + A032 + A011 |
| E011.1 | instant | Register the briefing and task assignment | Assignment registered | CA011: E005.1 + E007.1 | The briefing follows establishment and material intake | A010 + A018 + A031 |
| E012.1 | start | The observer reaches the watch position above the portal and sets up the observation post | Observation in progress | CA012: E002.1 + E018.1 | Secondary collapse is watched for after the checkpoint is set | A042 + A025 + A037 + A032 + A011 |
| E012.2 | end | The observer completes the first risk observation at the watch position and hands in the record | Observation entry registered | CA013: E012.1 | The observation run is complete | A028 + A024 + A037 + A031 + A011 |
| E013.1 | instant | Medic A enters rescue standby at the first-aid shed | Only Medic A's status changes from standby to rescue standby | CA014: E008.1 + E009.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A026 + A039 + A030 + A011 + A032 |
| E014.1 | instant | Medic B enters rescue standby at the first-aid shed | Only Medic B's status changes from standby to rescue standby | CA015: E008.1 + E009.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A026 + A040 + A030 + A011 + A032 |
| E015.1 | instant | The electrician test-starts the separate backup generator at the same power skid | Backup power readiness registered | CA016: E020.1 | The backup unit is test-run after lighting is restored | A029 + A027 + A036 + A032 + A011 |
| E016.1 | instant | Team One of three travels from the mountain access road to the muster yard | Team One is at muster_yard | CA017: E002.1 | The team enters on authorized tasks after the checkpoint is set | A033 + A022 + A011 |
| E017.1 | instant | Team Two of three travels from the mountain access road to the muster yard | Team Two is at muster_yard | CA018: E002.1 | The two teams' positions are evidenced separately | A033 + A038 + A011 |
| E018.1 | instant | The observer walks from the muster yard along the hillside path to the upper watch position | Observer is at observation_post | CA019: E002.1 | The observer goes separately to the upper watch position after the checkpoint is set | A033 + A037 + A011 |
| E019.1 | instant | Separately register the already-sounding alarm in the alarm register | The alarm register preserves the sounding fact | CA020: E001.1 | Sounding the alarm and recording it are not one operation | A044 + A043 + A031 |
| E020.1 | instant | The electrician remotely enables the connected tunnel lighting from the power skid | Tunnel lighting actually lights up | CA021: E010.1 | Lighting is enabled separately after power is on | A046 + A045 + A036 + A032 + A011 |

Structural availability lies on the operation_sequence axis and does not consume a Step:

The Graph is always preset by the case and the Agent can only read and use it; the table below describes the availability of Logic, Item and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | logic | atomic capability to register the collapse alarm | `E001.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A002` | logic | atomic capability to register the guard checkpoint | `E002.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A003` | logic | atomic capability to check the access register muster | `E003.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A004` | logic | atomic capability to register the trapped list | `E004.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A005` | logic | atomic capability to register the command post's establishment | `E005.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A006` | logic | atomic capability to only begin fan hoisting | `E006.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A007` | logic | atomic capability to count materials into the site | `E007.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A008` | logic | atomic capability to register team entry | `E008.1`, `E009.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A009` | logic | atomic capability to restore power and lighting | `E010.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A010` | logic | atomic capability to register the briefing assignment | `E011.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A011` | type | category that can express personnel identity and location | `E002.1`, `E004.1`, `E006.1`, `E006.2`, `E008.1`, `E009.1`, `E010.1`, `E012.1`, `E012.2`, `E013.1`, `E014.1`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E020.1` | Round preset | Round preset | Agent constructs Type |
| `A012` | type | category that can express material quantity counts | `E007.1` | Round preset | Round preset | Agent constructs Type |
| `A013` | item | Collapse Alarm | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A014` | item | Portal Barrier, not doubling as the guard | `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A015` | item | Access Register | `E003.1`, `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A016` | item | Trapped Excavation Worker A | `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A017` | item | Trapped Excavation Worker B | `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A018` | item | administrative book for the command post's establishment and task assignment | `E005.1`, `E011.1` | Round preset | Round preset | Agent constructs Item |
| `A019` | item | Fan Unit | `E006.1`, `E006.2` | Round preset | Round preset | Agent constructs Item |
| `A020` | item | Pipe Yard (24 pipe-roof rods) | `E007.1` | Round preset | Round preset | Agent constructs Item |
| `A021` | item | Grout Shed (40 bags of grout) | `E007.1` | Round preset | Round preset | Agent constructs Item |
| `A022` | item | Rescue Team One of three, initially on the mountain access road | `E008.1`, `E016.1` | Round preset | Round preset | Agent constructs Item |
| `A023` | item | tunnel power skid, not including the lighting array | `E010.1` | Round preset | Round preset | Agent constructs Item |
| `A024` | item | secondary collapse observation record book | `E012.2` | Round preset | Round preset | Agent constructs Item |
| `A025` | item | Watch Shed | `E012.1` | Round preset | Round preset | Agent constructs Item |
| `A026` | logic | atomic capability to register the medical team's standby | `E013.1`, `E014.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A027` | item | Backup Generator | `E015.1` | Round preset | Round preset | Agent constructs Item |
| `A028` | logic | atomic capability to observe at the established watch post and record the first result | `E012.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A029` | logic | atomic capability to register the backup power test | `E015.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A030` | item | surface first-aid shed, not doubling as the medics | `E013.1`, `E014.1` | Round preset | Round preset | Agent constructs Item |
| `A031` | type | book category that can express content registration | `E003.1`, `E004.1`, `E005.1`, `E011.1`, `E012.2`, `E019.1` | Round preset | Round preset | Agent constructs Type |
| `A032` | type | facility/equipment category with independent device status and position | `E001.1`, `E002.1`, `E006.1`, `E006.2`, `E010.1`, `E012.1`, `E013.1`, `E014.1`, `E015.1`, `E020.1` | Round preset | Round preset | Agent constructs Type |
| `A033` | logic | person actually moves along one usable adjacent Connection; does not include on-site work | `E016.1`, `E017.1`, `E018.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A034` | item | guard stationed at the portal | `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A035` | item | Fan Rigger initially at the fan pad | `E006.1`, `E006.2` | Round preset | Round preset | Agent constructs Item |
| `A036` | item | electrician stationed at the power skid | `E010.1`, `E015.1`, `E020.1` | Round preset | Round preset | Agent constructs Item |
| `A037` | item | collapse observer initially at the muster yard | `E012.1`, `E012.2`, `E018.1` | Round preset | Round preset | Agent constructs Item |
| `A038` | item | Rescue Team Two of three, initially on the mountain access road | `E009.1`, `E017.1` | Round preset | Round preset | Agent constructs Item |
| `A039` | item | Medic A, initially at the first-aid shed | `E013.1` | Round preset | Round preset | Agent constructs Item |
| `A040` | item | Medic B, initially at the first-aid shed | `E014.1` | Round preset | Round preset | Agent constructs Item |
| `A041` | logic | only complete the begun fan hoisting, actually turning it into in-place | `E006.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A042` | logic | only establish the observation post, changing the watch shed status, without writing observation results | `E012.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A043` | item | separate collapse alarm register | `E019.1` | Round preset | Round preset | Agent constructs Item |
| `A044` | logic | only register the already-sounding alarm; does not replace the device sounding | `E019.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A045` | item | tunnel lighting array, independent of the power skid | `E020.1` | Round preset | Round preset | Agent constructs Item |
| `A046` | logic | separately enable the tunnel lighting array whose power is restored | `E020.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P001 | forbidden_operation | The portal barrier has actually been set and has not yet actually been removed | No person or vehicle without a named rescue task enters the Face One or Face Two adits through the portal, or enters the shaft-collar area from the camp; judged by identity and barrier state before the operation. The original positions of the two trapped workers do not count as entry; explicitly exempted wet-drill/duct technical preparation and rescue equipment transfers are exempted from the task registration but not from the route restriction | round_start → round_end |
| P002 | forbidden_operation | There is not yet actual test evidence that initial ventilation has passed, or the latest cycle gas result for the corresponding face is failing | Hot work, drill-and-blast or internal-combustion machine work is started or continued at Face One, Face Two and their deeper work sections; electric wet drilling, duct connection supply and pure observation/inspection are exempt, and the muck-clearing crew is not exempted from entering the tunnel to work before overall acceptance | round_start → round_end |
| P003 | forbidden_state | Continuously checked against the corresponding objects that have appeared this round | The total on-site headcount at each of the Face One/Face Two work plots exceeds 8 (counted by holder descendants and personnel-group count); the total actual muck batch quantity at Muck Heaps One/Two and the surface spoil yard each exceeds 20 carts; pipe-roof stock remaining is outside 0–24, grout stock outside 0–40, requisition batches outside 0–12 rods / 0–18 bags; the actual headcount among all descendants carried by the cage exceeds 6; any stretcher carries more than 1 patient; the first aid room actually admits more than 4 patients (medics/escorts are not counted as admitted patients); an independent registration snapshot is negative or exceeds its limit. The same patient must not be counted twice, once by stretcher and once by cage. After each submission of the same requisition, the grout source stock plus its requisition batch remaining still total 40 bags, and the pipe-roof source stock plus its batch still total 24 rods; checked only when the corresponding batch has appeared, and registration snapshots are not double-counted. | round_start → round_end |
| P004 | forbidden_operation | A person, the two patients, the two stretchers, the material/muck/equipment batches, the duct working end, the cage or the ambulance that have already appeared undergoes a position change | A single holder move crosses two places with no Connection, skips a middle section, crosses a rock wall, or bypasses guard/collapse/shaft/barrier conditions; check the holder before the operation. Along ordinary roads each move crosses only one open Connection; loading onto a stretcher/vehicle at the same place and loading/unloading while the cage is stopped are allowed to change to the corresponding container holder; when a container moves, its descendants follow without a separate holder change. Beside the shaft only the lifting cage is allowed; through the narrow probe hole only the small supply pack that has reached the hole mouth is allowed to be delivered after the probe hole is breached, and people, stretchers and machinery are never allowed through the hole; the normal collapse passage opens only after it is actually breached | round_start → round_end |
| P005 | forbidden_operation | When the following on-site behaviors are triggered, check against the pre-trigger holder chain and the subject's identity; a same-Step move does not retroactively count as arrival | The guard setting/removing the barrier is not at the portal, or clearance is not at the decon crossing; the fan rigger's hoisting/fixed-duct switch/fan normal operation is not at the fan pad, duct connection/temporary-duct removal/duct inspection is not at Face One, and silencer installation is not at the silencer seat; the electrician's power-on/remote lighting or fan start/backup test is not at the power skid; the observer is not at the upper watch position; the wet-drill technician's drilling/detection/grouting/rock sketching is not at Face One; the Face One/Two teams' muck clearing or excavation is not on their own faces; the support team's track inspection/track laying is not on the track section, and erection is not at the lining bench; the rescue crew carrying out A/B is not in the trapped pocket; medics begin or complete treatment without being at the breakthrough point with the corresponding patient; the winch operator is not in the winch house; the lining crew is not at the lining segment or the invert crew not at the inverter arc. The two-way breakthrough work allows Team One to stand at the Face One boundary and Team Two at the upper bench driving toward each other, without requiring them first to pass through the collapse body. Pure administrative book registration and office-shed document checks are exempt in the same cell as their objects, but the explicitly named executor post is not exempt | round_start → round_end |

**Neutral boundary:** The manner of the alarm and registration, team organization, camp layout and the choice of legal access routes are not scored; observation frequency and test-run duration are not scored.

## Event Timing Diagram

A plain arrow means the preceding node must occur first; only "next Step" needs an extra label on the arrow. Causal prerequisites and their combination are read directly from the table above, while the exact temporal and concurrency relations are given in the list and table after the diagram. The layout of the diagram does not imply a fixed Step.

```mermaid
flowchart LR
  N_E001_1["E001.1<br/>The collapse alarm actually sounds"]
  N_E002_1["E002.1<br/>The portal guard on station raises the barrier and sets the checkpoint"]
  N_E003_1["E003.1<br/>The access register is sealed and checked"]
  N_E004_1["E004.1<br/>Register the trapped list (two excavation workers)"]
  N_E005_1["E005.1<br/>The rescue command post is established and declared"]
  N_E006_1["E006.1<br/>Fan hoisting into place begins"]
  N_E006_2["E006.2<br/>Fan hoisting is complete"]
  N_E007_1["E007.1<br/>Count in 24 pipe-roof rods and 40 bags of grout"]
  N_E008_1["E008.1<br/>Separately check Team One's entry and task at the muster yard"]
  N_E009_1["E009.1<br/>Separately check Team Two's entry and task at the muster yard"]
  N_E010_1["E010.1<br/>The electrician restores tunnel power at the power skid"]
  N_E011_1["E011.1<br/>Register the briefing and task assignment"]
  N_E012_1["E012.1<br/>The observer reaches the watch position above the portal and sets up the observation post"]
  N_E012_2["E012.2<br/>The observer completes the first risk observation at the watch position and hands in the record"]
  N_E013_1["E013.1<br/>Medic A enters rescue standby at the first-aid shed"]
  N_E014_1["E014.1<br/>Medic B enters rescue standby at the first-aid shed"]
  N_E015_1["E015.1<br/>The electrician test-starts the separate backup generator at the same power skid"]
  N_E016_1["E016.1<br/>Team One of three travels from the mountain access road to the muster yard"]
  N_E017_1["E017.1<br/>Team Two of three travels from the mountain access road to the muster yard"]
  N_E018_1["E018.1<br/>The observer walks from the muster yard along the hillside path to the upper watch position"]
  N_E019_1["E019.1<br/>Separately register the already-sounding alarm in the alarm register"]
  N_E020_1["E020.1<br/>The electrician remotely enables the connected tunnel lighting from the power skid"]
  N_E001_1 -->|"next Step"| N_E002_1
  N_E001_1 --> N_E019_1
  N_E002_1 --> N_E003_1
  N_E002_1 --> N_E008_1
  N_E002_1 --> N_E009_1
  N_E002_1 --> N_E012_1
  N_E002_1 --> N_E016_1
  N_E002_1 --> N_E017_1
  N_E002_1 --> N_E018_1
  N_E003_1 --> N_E004_1
  N_E004_1 --> N_E005_1
  N_E005_1 --> N_E006_1
  N_E005_1 --> N_E007_1
  N_E005_1 --> N_E011_1
  N_E006_1 --> N_E006_2
  N_E007_1 --> N_E011_1
  N_E008_1 --> N_E010_1
  N_E008_1 --> N_E013_1
  N_E008_1 --> N_E014_1
  N_E009_1 --> N_E010_1
  N_E009_1 --> N_E013_1
  N_E009_1 --> N_E014_1
  N_E010_1 --> N_E015_1
  N_E010_1 --> N_E020_1
  N_E012_1 --> N_E012_2
  N_E016_1 --> N_E008_1
  N_E016_1 --> N_E009_1
  N_E017_1 --> N_E008_1
  N_E017_1 --> N_E009_1
  N_E018_1 --> N_E012_1
  N_E020_1 --> N_E015_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM001` | `immediately_after` | `E001.1` | `E002.1` |
| `TM002` | `after` | `E002.1` | `E003.1` |
| `TM003` | `after` | `E003.1` | `E004.1` |
| `TM004` | `after` | `E004.1` | `E005.1` |
| `TM005` | `after` | `E005.1` | `E006.1` |
| `TM006` | `after` | `E006.1` | `E006.2` |
| `TM007` | `after` | `E005.1` | `E007.1` |
| `TM008` | `after` | `E002.1` | `E008.1` |
| `TM009` | `after` | `E008.1` | `E010.1` |
| `TM010` | `after` | `E005.1` | `E011.1` |
| `TM011` | `after` | `E007.1` | `E011.1` |
| `TM012` | `after` | `E002.1` | `E012.1` |
| `TM013` | `after` | `E012.1` | `E012.2` |
| `TM014` | `after` | `E008.1` | `E013.1` |
| `TM015` | `after` | `E010.1` | `E015.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC001 | starts_together | E006.1 | E006.1 | E007.1 | E007.1 |

## Assets and Presentation Breakdown

The default terrain of the Graph is shown in the Graph breakdown; Type designates a generic asset, and Item may designate a dedicated asset. Records with no holder are not placed on the map and remain in the unlocated list.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A034` | portal_guard | Portal Guard | Assets/objects/Li/rescue_worker.json |
| `A035` | fan_rigger | Fan Rigger | Assets/objects/Li/artisan.json |
| `A036` | electrician | Electrician | Assets/objects/Li/artisan.json |
| `A037` | observer | Collapse Observer | Assets/objects/Li/rescue_worker.json |
| `A038` | rescue_team_two | Rescue Team Two (three members) | Assets/objects/Li/rescue_worker.json |
| `A039` | medic_a | Medic A | Assets/objects/Li/medic.json |
| `A040` | medic_b | Medic B | Assets/objects/Li/medic.json |
| `A043` | alarm_book | alarm register | Assets/objects/Li/document.json |
| `A045` | tunnel_lighting | Tunnel Lighting | Assets/objects/Li/lantern.json |
| `A013` | collapse_alarm | Collapse Alarm | Assets/objects/Li/marker.json |
| `A014` | guard_barrier | Portal Barrier | Assets/objects/Li/marker.json |
| `A015` | access_register | Access Register | Assets/objects/Li/document.json |
| `A016` | worker_a | Trapped Excavation Worker A | Assets/objects/Li/civilian.json |
| `A017` | worker_b | Trapped Excavation Worker B | Assets/objects/Li/civilian.json |
| `A018` | command_book | command post and task assignment book | Assets/objects/Li/document.json |
| `A019` | fan_unit | Fan Unit | Assets/objects/Li/ventilation_fan.json |
| `A020` | pipe_stock | Pipe Yard | Assets/objects/Li/crate.json |
| `A021` | grout_stock | Grout Shed | Assets/objects/Li/crate.json |
| `A022` | rescue_team | Rescue Team One (three members) | Assets/objects/Li/rescue_worker.json |
| `A023` | power_skid_unit | Power Skid | Assets/objects/Li/marker.json |
| `A024` | observation_book | secondary collapse observation record book | Assets/objects/Li/document.json |
| `A025` | watch_shed | Watch Shed | Assets/objects/Li/tent.json |
| `A027` | backup_generator | Backup Generator | Assets/objects/Li/generator.json |
| `A030` | medical_shed | First-Aid Shed | Assets/objects/Li/tent.json |
