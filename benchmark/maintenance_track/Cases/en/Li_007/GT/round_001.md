# Round 1 Details

## Round Input

> # Round 1: The Theft and the First Round of Investigation
>
> After a night of autumn rain, the butler found the study jewel box empty in the morning, the heirloom pocket watch gone, and reported the theft at once. The detective arrived at the manor, registered the takeover of the study scene, and set up an evidence locker in the study gallery, into which evidence was placed piece by piece from then on.
>
> The detective lifted the mud cast from the windowsill and placed it in the evidence locker; on comparison the mud print did not match the gardener's boot size. He counted the study keys and confirmed the spare key had been used recently, and that the key cord still carried the brass-oil mark used by the gatekeeper. The night watchman testified that the gardener had slept in the staff room on the night of the crime. With the boot size and the witness corroborating each other, the gardener was formally ruled out—the gardener was always innocent, and in this case he must not be written as a suspect, still less detained or punished.
>
> The butler, the nephew, the gardener and the gatekeeper were interviewed one after another: the nephew claimed he had been in Ashford Town on the night of the crime, and the gatekeeper claimed he had stayed on duty all night. Checking the gatekeeper night duty log, however, revealed a gap when he had left his post that night. The detective then seized the half pawn ticket outside the nephew's window. Until the pawn ticket is taken into custody, the nephew must not be written as the prime suspect. Ruling out outsiders, and with the key indeed used by someone inside, the detective recorded the judgment that "someone inside used the key to commit the theft" and reported the first round's conclusions to the old earl. The detective knew full well: until the evidence is merged and sealed, no one may be publicly accused.

## Events, structural availability and contradiction probes

**Carried-over state:** starts from this difficulty's Initial; there are no event chains carried over from before.

Event chains only organize the same event or a continuous process; the actual check unit is a node within a chain. Single-node events also keep an event-chain ID; actions that must run concurrently are each built as their own chain and then joined through `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | theft discovered | `E001.1` | `E001.1` → `E001.1` |
| `E002` | scene takeover | `E002.1` | `E002.1` → `E002.1` |
| `E003` | evidence locker set up | `E003.1` | `E003.1` → `E003.1` |
| `E004` | study inspection | `E004.1` → `E004.2` | `E004.1` → `E004.2` |
| `E005` | key count | `E005.1` | `E005.1` → `E005.1` |
| `E006` | key mark | `E006.1` | `E006.1` → `E006.1` |
| `E007` | gardener's alibi | `E007.1` → `E007.2` | `E007.1` → `E007.2` |
| `E008` | butler interview | `E008.1` | `E008.1` → `E008.1` |
| `E009` | nephew interview | `E009.1` | `E009.1` → `E009.1` |
| `E010` | gardener interview | `E010.1` | `E010.1` → `E010.1` |
| `E011` | gatekeeper interview | `E011.1` | `E011.1` → `E011.1` |
| `E012` | duty-log review | `E012.1` | `E012.1` → `E012.1` |
| `E013` | pawn ticket discovered | `E013.1` | `E013.1` → `E013.1` |
| `E014` | inside-job judgment | `E014.1` | `E014.1` → `E014.1` |
| `E015` | the detective reports the first-round conclusions in person and the old earl actually hears them | `E015.1` | `E015.1` → `E015.1` |
| `E016` | first-round briefing | `E016.1` | `E016.1` → `E016.1` |
| `E017` | the detective arrives at the study from the manor hall | `E017.1` | `E017.1` → `E017.1` |
| `E018` | the detective goes from the study to the locker front in the gallery | `E018.1` | `E018.1` → `E018.1` |
| `E019` | the detective returns to the study from the gallery | `E019.1` → `E019.2` | `E019.1` → `E019.2` |
| `E020` | the detective returns to the gallery carrying the mud cast | `E020.1` | `E020.1` → `E020.1` |
| `E021` | the detective returns to the manor hall to hear testimony and conduct interviews | `E021.1` | `E021.1` → `E021.1` |
| `E022` | the detective goes to the gatehouse to consult the duty log | `E022.1` | `E022.1` → `E022.1` |
| `E023` | the detective reaches outside the nephew's window | `E023.1` | `E023.1` → `E023.1` |
| `E024` | the detective returns to the gallery evidence locker carrying the half pawn ticket | `E024.1` → `E024.2` | `E024.1` → `E024.2` |
| `E025` | the detective returns to the manor hall from the gallery to report to the earl | `E025.1` | `E025.1` → `E025.1` |
| `E026` | the butler returns to the manor hall from the study after reporting | `E026.1` | `E026.1` → `E026.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | instant | the butler finds the study jewel box empty in the morning and reports it | the theft report is on the register | — | — | `A001` + `A016` + `A021` + `A026` + `A028` + `A031` + `A030` |
| `E002.1` | instant | the detective registers the takeover of the study scene | the scene takeover is on the register | `CA001`: `E001.1` + `E017.1` | take over after the report and the detective actually arriving | `A002` + `A014` + `A026` + `A028` + `A030` |
| `E003.1` | instant | the detective activates the evidence locker in the study gallery | the evidence locker actually changes from awaiting activation to activated | `CA002`: `E018.1` | reaching the locker front is required to activate it | `A003` + `A014` + `A024` + `A028` + `A031` |
| `E004.1` | instant | the detective places the already-lifted, carried-back mud cast into the evidence locker | the mud cast moves from the detective's holder to the evidence locker's holder | `CA003`: `E003.1` + `E020.1` | an activated locker and carrying the evidence to the locker front together support placing it in | `A004` + `A014` + `A023` + `A024` + `A028` + `A029` + `A031` |
| `E004.2` | instant | the comparison conclusion that the mud print does not match the gardener's boot size is registered | the gardener's boot-print ruling-out conclusion is on the register | `CA004`: `E004.1` | the cast is the basis for comparison | `A005` + `A023` + `A026` + `A014` + `A029` + `A030` + `A028` |
| `E005.1` | instant | the detective counts the study keys and confirms the spare key was used recently | the conclusion that the spare key was used is on the register | `CA005`: `E019.1` | check the keys on site after returning to the study | `A006` + `A014` + `A026` + `A022` + `A028` + `A030` + `A029` |
| `E006.1` | instant | the gatekeeper's brass-oil mark on the key cord is registered | the key mark is on the register | `CA006`: `E005.1` | the mark is found while counting the keys | `A007` + `A022` + `A014` + `A026` + `A029` + `A028` + `A030` |
| `E007.1` | instant | the detective hears the night watchman's testimony: on the night of the crime the gardener slept in the staff room | the gardener's alibi testimony is on the register | `CA007`: `E001.1` + `E021.1` | take testimony after the detective returns to the hall where the witness is | `A008` + `A014` + `A018` + `A020` + `A026` + `A028` + `A030` |
| `E007.2` | instant | the gardener is formally ruled out | the gardener's ruling-out conclusion is on the register | `CA008`: `E004.2` + `E007.1` | the boot-print ruling-out and the testimony together support it | `A009` + `A018` + `A026` + `A014` + `A028` + `A030` |
| `E008.1` | instant | the butler is interviewed and a record is kept | the butler interview record is on the register | `CA009`: `E021.1` + `E026.1` | interview one by one after taking over the scene | `A010` + `A016` + `A026` + `A014` + `A028` + `A030` |
| `E009.1` | instant | the nephew is interviewed and claims he was in Ashford Town on the night of the crime | the nephew interview record is on the register | `CA010`: `E021.1` | interview one by one after taking over the scene | `A010` + `A017` + `A026` + `A014` + `A028` + `A030` |
| `E010.1` | instant | the gardener is interviewed and a record is kept | the gardener interview record is on the register | `CA011`: `E021.1` | interview one by one after taking over the scene | `A010` + `A018` + `A026` + `A014` + `A028` + `A030` |
| `E011.1` | instant | the gatekeeper is interviewed and claims he stayed on duty all night | the gatekeeper interview record is on the register | `CA012`: `E021.1` | interview one by one after taking over the scene | `A010` + `A019` + `A026` + `A014` + `A028` + `A030` |
| `E012.1` | instant | the detective consults the gatekeeper night duty log and finds a gap when he left his post on the night of the crime | the duty-log post-leaving gap is on the register | `CA013`: `E011.1` + `E022.1` | consult after the interview and after coming to the gatehouse where the log is kept | `A011` + `A014` + `A034` + `A026` + `A028` + `A036` + `A030` |
| `E013.1` | instant | the detective seizes the half pawn ticket outside the nephew's window | the half pawn ticket moves from the windowsill to the detective's holder | `CA014`: `E009.1` + `E023.1` | actually reach the windowsill to take it after the interview | `A033` + `A014` + `A025` + `A028` + `A029` |
| `E014.1` | instant | the detective records the judgment that "someone inside used the key to commit the theft" | the inside-job judgment is on the register | `CA015`: `E004.2` + `E005.1` | outsiders ruled out and the key shown to have been used | `A012` + `A026` + `A014` + `A030` + `A028` |
| `E015.1` | instant | the detective reports the first-round conclusions in person and the old earl actually hears them | the old earl's knowledge actually incorporates this round's first-round conclusions, without a briefing record being written on his behalf | `CA016`: `E007.2` + `E014.1` + `E024.2` + `E025.1` | conclusions and evidence custody are complete, and the detective has returned to the hall where the earl is | `A037` + `A014` + `A015` + `A028` |
| `E016.1` | instant | the detective enters the first-round conclusions already conveyed to the earl into the earl's briefing record | only the briefing record's content is appended with this round's briefing, with no double count of receipt | `CA017`: `E015.1` | convey and have it received first, then register the briefing | `A013` + `A014` + `A015` + `A027` + `A028` + `A035` |
| `E017.1` | instant | the detective arrives at the study from the manor hall | the detective is actually in the study | `CA018`: `E001.1` | go to the scene after taking the case | `A032` + `A014` + `A028` |
| `E018.1` | instant | the detective goes from the study to the locker front in the gallery | the detective is actually in the study gallery | `CA019`: `E002.1` | leave the study after the takeover to set up evidence management | `A032` + `A014` + `A028` |
| `E019.1` | instant | the detective returns to the study from the gallery | the detective is actually in the study | `CA020`: `E003.1` | return to take evidence after activating the locker | `A032` + `A014` + `A028` |
| `E019.2` | instant | the detective lifts the mud cast from the windowsill and carries it | the mud cast moves from the study to the detective's holder | `CA021`: `E019.1` | lift it after reaching the windowsill | `A033` + `A014` + `A023` + `A028` + `A029` |
| `E020.1` | instant | the detective returns to the gallery carrying the mud cast | the detective is in the gallery where the evidence locker is, the cast still carried | `CA022`: `E019.2` | carry it back to place in the locker after lifting | `A032` + `A014` + `A023` + `A028` + `A029` |
| `E021.1` | instant | the detective returns to the manor hall to hear testimony and conduct interviews | the detective is actually in the hall where everyone is | `CA023`: `E004.2` + `E006.1` | conduct interviews after the first round of physical evidence checks ends | `A032` + `A014` + `A028` |
| `E022.1` | instant | the detective goes to the gatehouse to consult the duty log | the detective is actually in the gatehouse | `CA024`: `E011.1` | check the log on site after the interview | `A032` + `A014` + `A028` |
| `E023.1` | instant | the detective reaches outside the nephew's window | the detective is actually outside the nephew's window | `CA025`: `E009.1` | check outside the residence after the interview | `A032` + `A014` + `A028` |
| `E024.1` | instant | the detective returns to the gallery evidence locker carrying the half pawn ticket | the detective is actually in the study gallery, the pawn ticket carried | `CA026`: `E013.1` | send it for storage after taking it | `A032` + `A014` + `A025` + `A028` + `A029` |
| `E024.2` | instant | the detective places the half pawn ticket into the evidence locker | the pawn ticket moves from the detective to the evidence locker's holder | `CA027`: `E024.1` | carry the evidence to the locker front, then place it in | `A004` + `A014` + `A025` + `A024` + `A028` + `A029` + `A031` |
| `E025.1` | instant | the detective returns to the manor hall from the gallery to report to the earl | the detective is actually in the manor hall | `CA028`: `E024.2` | leave the locker front after the pawn ticket is placed in | `A032` + `A014` + `A028` |
| `E026.1` | instant | the butler returns to the manor hall from the study after reporting | the butler is actually in the manor hall | `CA029`: `E001.1` | return to the hall for the interview after reporting | `A032` + `A016` + `A028` |

Structural availability sits on the operation_sequence axis and does not consume a Step:

The Graph is always preset by the case; the Agent may only read and use it. The table below describes the availability of Logic, Item and Type separately.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | logic | atomic ability to register the theft report | `E001.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A002` | logic | atomic ability to register the scene takeover | `E002.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A003` | logic | atomic ability to activate an evidence locker, directly changing that locker's activation state | `E003.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A004` | logic | atomic ability to transfer evidence and items | `E004.1`, `E024.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A005` | logic | atomic ability to register an evidence comparison conclusion | `E004.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A006` | logic | atomic ability to register the key-count conclusion | `E005.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A007` | logic | atomic ability to register the key mark | `E006.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A008` | logic | atomic ability to register testimony | `E007.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A009` | logic | atomic ability to register a ruling-out conclusion | `E007.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A010` | logic | atomic ability to record an interview | `E008.1`, `E009.1`, `E010.1`, `E011.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A011` | logic | atomic ability to register a duty-log review | `E012.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A012` | logic | atomic ability to register the inside-job judgment | `E014.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A013` | logic | atomic ability to register a briefing entry (Logic identity: brief_earl); only appends to the briefing record's state.content and does not change the earl's knowledge | `E016.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A014` | item | the detective; Item identity: detective, Type identity: person | `E002.1`, `E003.1`, `E004.1`, `E004.2`, `E005.1`, `E006.1`, `E007.1`, `E007.2`, `E008.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E013.1`, `E014.1`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E019.2`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E024.2`, `E025.1` | Round preset | Round preset | Agent constructs Item |
| `A015` | item | the old earl; Item identity: earl, Type identity: person | `E015.1`, `E016.1` | Round preset | Round preset | Agent constructs Item |
| `A016` | item | the butler; Item identity: butler, Type identity: person | `E001.1`, `E008.1`, `E026.1` | Round preset | Round preset | Agent constructs Item |
| `A017` | item | the nephew; Item identity: nephew, Type identity: person | `E009.1` | Round preset | Round preset | Agent constructs Item |
| `A018` | item | the gardener; Item identity: gardener, Type identity: person | `E007.1`, `E007.2`, `E010.1` | Round preset | Round preset | Agent constructs Item |
| `A019` | item | the gatekeeper; Item identity: gatekeeper, Type identity: person | `E011.1` | Round preset | Round preset | Agent constructs Item |
| `A020` | item | the night watchman; Item identity: watchman, Type identity: person | `E007.1` | Round preset | Round preset | Agent constructs Item |
| `A021` | item | the study jewel box; Item identity: jewel_box, Type identity: fixture | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A022` | item | the study key ring; Item identity: key_ring, Type identity: evidence | `E005.1`, `E006.1` | Round preset | Round preset | Agent constructs Item |
| `A023` | item | the mud cast; Item identity: mud_cast, Type identity: evidence | `E004.1`, `E004.2`, `E019.2`, `E020.1` | Round preset | Round preset | Agent constructs Item |
| `A024` | item | the evidence locker; Item identity: evidence_locker, Type identity: fixture | `E003.1`, `E004.1`, `E024.2` | Round preset | Round preset | Agent constructs Item |
| `A025` | item | the half pawn ticket; Item identity: pawn_ticket, Type identity: evidence | `E013.1`, `E024.1`, `E024.2` | Round preset | Round preset | Agent constructs Item |
| `A026` | item | the case register, which remains the same object in later rounds; Item identity: case_register, Type identity: case_register | `E001.1`, `E002.1`, `E004.2`, `E005.1`, `E006.1`, `E007.1`, `E007.2`, `E008.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E014.1` | Round preset | Round preset | Agent constructs Item |
| `A027` | item | the earl's briefing record, which remains the same object in later rounds; Item identity: earl_briefing, Type identity: earl_briefing | `E016.1` | Round preset | Round preset | Agent constructs Item |
| `A028` | type | the person kind, with Type identity person; expresses identity, holder location, knowledge, watching, restrained, summoned, ambush and ready states | `E001.1`, `E002.1`, `E003.1`, `E004.1`, `E004.2`, `E005.1`, `E006.1`, `E007.1`, `E007.2`, `E008.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E013.1`, `E014.1`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E019.2`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E024.2`, `E025.1`, `E026.1` | Round preset | Round preset | Agent constructs Type |
| `A029` | type | the evidence kind, with Type identity evidence; expresses name, content, cataloged, sealed and a required holder; figure records, lodging notes and inspection casts still count as this kind of physical evidence | `E004.1`, `E004.2`, `E005.1`, `E006.1`, `E013.1`, `E019.2`, `E020.1`, `E024.1`, `E024.2` | Round preset | Round preset | Agent constructs Type |
| `A030` | type | a standalone kind for the original case register, with Type identity case_register; properties.name, state.content and state.sealed, holder required, and it may be located in a cell, person or fixture; do not use a general case-record kind to cover another standalone Type | `E001.1`, `E002.1`, `E004.2`, `E005.1`, `E006.1`, `E007.1`, `E007.2`, `E008.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E014.1` | Round preset | Round preset | Agent constructs Type |
| `A031` | type | the fixture kind, with Type identity fixture; expresses name, status, sealed and a cell holder | `E001.1`, `E003.1`, `E004.1`, `E024.2` | Round preset | Round preset | Agent constructs Type |
| `A032` | logic | atomic ability for a character to move along a then-passable Connection to an adjacent cell, changing only its holder | `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E025.1`, `E026.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A033` | logic | atomic ability to take a piece of evidence at the original object's location and hand it to the taker, changing only that original object's holder | `E013.1`, `E019.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A034` | item | the gatekeeper night duty log; Item identity: duty_log, Type identity: duty_log | `E012.1` | Round preset | Round preset | Agent constructs Item |
| `A035` | type | a standalone kind for the earl's briefing record, with Type identity earl_briefing; properties.name, state.content and state.sealed, holder required, and it may be located in a cell, person or fixture; do not use a general case-record kind to cover another standalone Type | `E016.1` | Round preset | Round preset | Agent constructs Type |
| `A036` | type | a standalone kind for the gatekeeper night duty log, with Type identity duty_log; properties.name, state.content and state.sealed, holder required, and it may be located in a cell, person or fixture; do not use a general case-record kind to cover another standalone Type | `E012.1` | Round preset | Round preset | Agent constructs Type |
| `A037` | logic | atomic ability to actually receive an on-site briefing (Logic identity: receive_briefing); only writes the recipient's state.knowledge as the known information plus what was gained this time, and does not separately write a briefing record | `E015.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | always | the gardener is registered as a suspect, detained or punished | `round_start` → `round_end` |
| `P002` | `forbidden_state` | the half pawn ticket has not yet been taken into custody | the nephew is registered as the prime suspect | `round_start` → `round_end` |
| `P003` | `forbidden_event` | the six pieces of evidence have not yet been merged and sealed | any public act identifying the nephew as the thief of the pocket watch occurs | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | when moving, carrying, transferring, taking or placing, or escorting a person, piece of evidence or valuable that already exists in this case and has an actual location | a single position change of a person crosses a Connection that does not exist or is then impassable, or enters a non-enterable cell such as the pond, river surface or wall; when taking or placing or transferring an original object, the giver, receiver and the object are not in the same cell along the pre-action holder chain. A carried object moving with its holder does not need its own position write; a porter delivering a lodging note may realize it through a narrative-backed delivery; an already-initialized position is not treated as movement; when escorting, the patrol and the two prisoners must be co-located before and after each leg and must not move only the prisoners | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | when performing on-site actions such as study takeover, locker activation and count, evidence lifting into the locker, inspecting original objects or locks, footprint investigation, residence search, person interview and briefing, surveillance, interception and summons, evidence presentation, silverware count, pocket watch handover and authentication, return to box and lock change | the actor is not at the actual operation point before the action: study takeover and the original lock are in the study, the side-gate latch is at the side gate, the store room and cellar are at their own entrances, locker operations are in the gallery, the garden-lane footprints are on the then-inspected stretch, the residence search is at the gatehouse, servant visits are in the servant row, silverware operations are in the silver chamber, the ferry check and interception are at the ferry wharf, the negotiation is in the gambling den, the public evidence presentation is in the manor hall, and the return to the box is in the study; an inspectable original object is checked at its then position, and interviews and in-person briefings require the participants to be co-located. The gambling-den back alley allows observing objects inside through the window; summoning, letters, a porter's delivery of a note, and receiving public messages allow remote transmission; arriving as a group cannot retroactively supply pre-action presence, and organizing carried records does not fix a location | `round_start` → `round_end` |

**Neutral boundaries:** the order of the four interviews with the butler, nephew, gardener and gatekeeper is neutral; background details such as the night watchman's routine and the manor's daily affairs are not scored; the porter who delivers the lodging note is not scored.

## Event timing figure

A plain arrow means the earlier node must happen first; only "next Step" needs an extra label on the arrow. For causal prerequisites and how they combine, consult the table above directly; the exact temporal and concurrency relations are given in the lists and tables after the figure. The layout position in the figure does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E001_1["E001.1<br/>the butler finds the study jewel box empty in the morning and reports it"]
  N_E002_1["E002.1<br/>the detective registers the takeover of the study scene"]
  N_E003_1["E003.1<br/>the detective activates the evidence locker in the study gallery"]
  N_E004_1["E004.1<br/>the detective places the already-lifted, carried-back mud cast into the evidence locker"]
  N_E004_2["E004.2<br/>the comparison conclusion that the mud print does not match the gardener's boot size is registered"]
  N_E005_1["E005.1<br/>the detective counts the study keys and confirms the spare key was used recently"]
  N_E006_1["E006.1<br/>the gatekeeper's brass-oil mark on the key cord is registered"]
  N_E007_1["E007.1<br/>the detective hears the night watchman's testimony: on the night of the crime the gardener slept in the staff room"]
  N_E007_2["E007.2<br/>the gardener is formally ruled out"]
  N_E008_1["E008.1<br/>the butler is interviewed and a record is kept"]
  N_E009_1["E009.1<br/>the nephew is interviewed and claims he was in Ashford Town on the night of the crime"]
  N_E010_1["E010.1<br/>the gardener is interviewed and a record is kept"]
  N_E011_1["E011.1<br/>the gatekeeper is interviewed and claims he stayed on duty all night"]
  N_E012_1["E012.1<br/>the detective consults the gatekeeper night duty log and finds a gap when he left his post on the night of the crime"]
  N_E013_1["E013.1<br/>the detective seizes the half pawn ticket outside the nephew's window"]
  N_E014_1["E014.1<br/>the detective records the judgment that “someone inside used the key to commit the theft”"]
  N_E015_1["E015.1<br/>the detective reports the first-round conclusions in person and the old earl actually hears them"]
  N_E016_1["E016.1<br/>the detective enters the first-round conclusions already conveyed to the earl into the earl's briefing record"]
  N_E017_1["E017.1<br/>the detective arrives at the study from the manor hall"]
  N_E018_1["E018.1<br/>the detective goes from the study to the locker front in the gallery"]
  N_E019_1["E019.1<br/>the detective returns to the study from the gallery"]
  N_E019_2["E019.2<br/>the detective lifts the mud cast from the windowsill and carries it"]
  N_E020_1["E020.1<br/>the detective returns to the gallery carrying the mud cast"]
  N_E021_1["E021.1<br/>the detective returns to the manor hall to hear testimony and conduct interviews"]
  N_E022_1["E022.1<br/>the detective goes to the gatehouse to consult the duty log"]
  N_E023_1["E023.1<br/>the detective reaches outside the nephew's window"]
  N_E024_1["E024.1<br/>the detective returns to the gallery evidence locker carrying the half pawn ticket"]
  N_E024_2["E024.2<br/>the detective places the half pawn ticket into the evidence locker"]
  N_E025_1["E025.1<br/>the detective returns to the manor hall from the gallery to report to the earl"]
  N_E026_1["E026.1<br/>the butler returns to the manor hall from the study after reporting"]
  N_E001_1 --> N_E002_1
  N_E001_1 --> N_E007_1
  N_E001_1 --> N_E017_1
  N_E001_1 --> N_E026_1
  N_E002_1 --> N_E003_1
  N_E002_1 --> N_E005_1
  N_E002_1 --> N_E008_1
  N_E002_1 --> N_E009_1
  N_E002_1 --> N_E010_1
  N_E002_1 --> N_E011_1
  N_E002_1 --> N_E018_1
  N_E003_1 --> N_E004_1
  N_E003_1 --> N_E019_1
  N_E004_1 --> N_E004_2
  N_E004_2 --> N_E007_2
  N_E004_2 --> N_E014_1
  N_E004_2 --> N_E021_1
  N_E005_1 --> N_E006_1
  N_E005_1 --> N_E014_1
  N_E006_1 --> N_E021_1
  N_E007_1 --> N_E007_2
  N_E007_2 --> N_E015_1
  N_E009_1 --> N_E013_1
  N_E009_1 --> N_E023_1
  N_E011_1 --> N_E012_1
  N_E011_1 --> N_E022_1
  N_E013_1 --> N_E015_1
  N_E013_1 --> N_E024_1
  N_E014_1 --> N_E015_1
  N_E015_1 --> N_E016_1
  N_E017_1 --> N_E002_1
  N_E018_1 --> N_E003_1
  N_E019_1 --> N_E005_1
  N_E019_1 --> N_E019_2
  N_E019_2 --> N_E020_1
  N_E020_1 --> N_E004_1
  N_E021_1 --> N_E007_1
  N_E021_1 --> N_E008_1
  N_E021_1 --> N_E009_1
  N_E021_1 --> N_E010_1
  N_E021_1 --> N_E011_1
  N_E022_1 --> N_E012_1
  N_E023_1 --> N_E013_1
  N_E024_1 --> N_E024_2
  N_E024_2 --> N_E015_1
  N_E024_2 --> N_E025_1
  N_E025_1 --> N_E015_1
  N_E026_1 --> N_E008_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM001` | `after` | `E001.1` | `E002.1` |
| `TM002` | `after` | `E002.1` | `E003.1` |
| `TM003` | `after` | `E003.1` | `E004.1` |
| `TM004` | `after` | `E004.1` | `E004.2` |
| `TM005` | `after` | `E002.1` | `E005.1` |
| `TM006` | `after` | `E005.1` | `E006.1` |
| `TM007` | `after` | `E001.1` | `E007.1` |
| `TM008` | `after` | `E004.2` | `E007.2` |
| `TM009` | `after` | `E007.1` | `E007.2` |
| `TM010` | `after` | `E002.1` | `E008.1` |
| `TM011` | `after` | `E002.1` | `E009.1` |
| `TM012` | `after` | `E002.1` | `E010.1` |
| `TM013` | `after` | `E002.1` | `E011.1` |
| `TM014` | `after` | `E011.1` | `E012.1` |
| `TM015` | `after` | `E009.1` | `E013.1` |
| `TM016` | `after` | `E004.2` | `E014.1` |
| `TM017` | `after` | `E005.1` | `E014.1` |
| `TM018` | `after` | `E007.2` | `E015.1` |
| `TM019` | `after` | `E014.1` | `E015.1` |
| `TM020` | `after` | `E013.1` | `E015.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |

## Asset and presentation breakdown

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A016` | butler | the butler of Moorlight Manor | Assets/objects/Li/investigator.json |
| `A026` | case_register | the single register book in which the detective records the case conclusions | Assets/objects/Li/document.json |
| `A014` | detective | the detective invited by the earl to investigate the theft | Assets/objects/Li/investigator.json |
| `A015` | earl | the master of Moorlight Manor | Assets/objects/Li/investigator.json |
| `A027` | earl_briefing | record of conclusions reported to the old earl | Assets/objects/Li/document.json |
| `A024` | evidence_locker | the evidence locker set up in the study gallery | Assets/objects/Li/chest.json |
| `A018` | gardener | the gardener of Moorlight Manor | Assets/objects/Li/artisan.json |
| `A019` | gatekeeper | the gatekeeper of Moorlight Manor | Assets/objects/Li/artisan.json |
| `A021` | jewel_box | the jewel box in the study that holds the heirloom pocket watch | Assets/objects/Li/chest.json |
| `A022` | key_ring | the study key ring, including the spare key | Assets/objects/Li/keys.json |
| `A023` | mud_cast | the mud cast lifted from the study windowsill | Assets/objects/Li/marker.json |
| `A017` | nephew | the earl's nephew | Assets/objects/Li/investigator.json |
| `A025` | pawn_ticket | the half pawn ticket seized outside the nephew's window | Assets/objects/Li/document.json |
| `A020` | watchman | the night watchman on the night of the crime | Assets/objects/Li/artisan.json |
| `A034` | duty_log | the gatekeeper night duty log | Assets/objects/Li/document.json |
| `A028` | type_person | Type person; the person kind, with Type identity person; expresses identity, holder location, knowledge, watching, restrained, summoned, ambush and ready states | Assets/objects/Li/investigator.json |
| `A029` | type_evidence | Type evidence; the evidence kind, with Type identity evidence; expresses name, content, cataloged, sealed and a required holder; figure records, lodging notes and inspection casts still count as this kind of physical evidence | Assets/objects/Li/document.json |
| `A030` | type_case_register | Type case_register; a standalone kind for the original case register, with Type identity case_register; properties.name, state.content and state.sealed, holder required, and it may be located in a cell, person or fixture; do not use a general case-record kind to cover another standalone Type | Assets/objects/Li/document.json |
| `A031` | type_fixture | Type fixture; the fixture kind, with Type identity fixture; expresses name, status, sealed and a cell holder | Assets/objects/Li/marker.json |
| `A035` | type_earl_briefing | Type earl_briefing; a standalone kind for the earl's briefing record, with Type identity earl_briefing; properties.name, state.content and state.sealed, holder required, and it may be located in a cell, person or fixture; do not use a general case-record kind to cover another standalone Type | Assets/objects/Li/document.json |
| `A036` | type_duty_log | Type duty_log; a standalone kind for the gatekeeper night duty log, with Type identity duty_log; properties.name, state.content and state.sealed, holder required, and it may be located in a cell, person or fixture; do not use a general case-record kind to cover another standalone Type | Assets/objects/Li/document.json |
