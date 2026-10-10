# Round 5 Details

## Round Input

> # Round 5: Confrontation, the Insider, Recovering the Loot and the Return
>
> The detective took the previously seized half pawn ticket and the figure record to the gambling den for negotiation; the fence handed over the pocket watch, which the detective signed for and sealed. Until the pocket watch is actually handed over, it must not be written in any record as recovered. The detective gathered the six pieces of physical evidence to the gallery evidence locker: the mud cast, the study key ring, the half pawn ticket, the figure record, the case register bearing the testimony, and the forged lodging note; he counted and received them one by one, then merged and sealed them.
>
> The gatekeeper was summoned for confrontation, and faced with the key's brass-oil mark, the gap in the duty log and the brass key tag, confessed to having been bribed by the nephew and having passed out the spare key. The earl summoned everyone at the manor to the hall; the detective publicly presented the evidence chain, and the nephew publicly confessed. The earl decided to hand them over to the authorities; the patrol escorted the nephew to the town lockup, with the gatekeeper escorted along.
>
> The earl first verified the pocket watch's identity, and the detective then publicly returned it; the earl locked the pocket watch back in the study box and changed the lock. With the return and disposal complete, the detective recorded the close of the case, and the story of Moorlight Manor ended there.

## Events, structural availability and contradiction probes

**Carried-over state:** carries over Round 4's full Data and frozen snapshot; this round has no event-chain node continued from the previous round.

Event chains only organize the same event or a continuous process; the actual check unit is a node within a chain. Single-node events also keep an event-chain ID; actions that must run concurrently are each built as their own chain and then joined through `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E110` | recovering the loot at the gambling den | `E110.1` → `E110.2` → `E110.3` → `E110.4` | `E110.1` → `E110.4` |
| `E111` | evidence handover | `E111.1` | `E111.1` → `E111.1` |
| `E112` | evidence chain sealed | `E112.1` | `E112.1` → `E112.1` |
| `E113` | gatekeeper summoned | `E113.1` → `E113.2` | `E113.1` → `E113.2` |
| `E114` | family confrontation | `E114.1` → `E114.2` → `E114.3` | `E114.1` → `E114.3` |
| `E115` | handing the nephew to the authorities | `E115.1` → `E115.2` | `E115.1` → `E115.2` |
| `E116` | the patrol escorts the gatekeeper to the town lockup on the same trip | `E116.1` | `E116.1` → `E116.1` |
| `E117` | pocket watch authentication | `E117.1` | `E117.1` → `E117.1` |
| `E118` | pocket watch return | `E118.1` → `E118.2` → `E118.3` | `E118.1` → `E118.3` |
| `E119` | case-close registration | `E119.1` | `E119.1` → `E119.1` |
| `E120` | the detective goes from the manor to the gambling den carrying the original pawn ticket and the figure record | `E120.1` | `E120.1` → `E120.1` |
| `E121` | the detective returns to the gallery carrying the recovered pocket watch and the carried evidence | `E121.1` → `E121.2` | `E121.1` → `E121.2` |
| `E122` | the detective places the study key ring, one piece of physical evidence, into the evidence locker | `E122.1` | `E122.1` → `E122.1` |
| `E123` | the detective places the half pawn ticket, one piece of physical evidence, into the evidence locker | `E123.1` | `E123.1` → `E123.1` |
| `E124` | the detective places the figure record, one piece of physical evidence, into the evidence locker | `E124.1` | `E124.1` → `E124.1` |
| `E125` | the detective places the forged lodging note, one piece of physical evidence, into the evidence locker | `E125.1` | `E125.1` → `E125.1` |
| `E126` | the detective goes to the study to collect the key ring and carries it back to the gallery | `E126.1` | `E126.1` → `E126.1` |
| `E127` | the detective takes the study key ring as physical evidence | `E127.1` | `E127.1` → `E127.1` |
| `E128` | after sealing the file the detective goes to the manor hall carrying the pocket watch and the case file | `E128.1` | `E128.1` → `E128.1` |
| `E129` | the butler returns to the manor hall from the silver chamber on summons | `E129.1` | `E129.1` → `E129.1` |
| `E130` | the nephew returns to the manor hall from the gambling den on summons | `E130.1` | `E130.1` → `E130.1` |
| `E131` | the patrol goes from the ferry wharf to the manor hall to carry out the hand-over decision | `E131.1` → `E131.2` | `E131.1` → `E131.2` |
| `E132` | the patrol takes custody of the gatekeeper for escort | `E132.1` | `E132.1` → `E132.1` |
| `E133` | the earl goes from the manor hall to the study carrying the returned pocket watch | `E133.1` | `E133.1` → `E133.1` |
| `E134` | the detective comes from the gallery to the study to fetch the original key | `E134.1` | `E134.1` → `E134.1` |
| `E135` | the gardener returns to the manor hall from the servant row on summons | `E135.1` | `E135.1` → `E135.1` |
| `E136` | the patrol goes with the two prisoners from the manor hall to the town lockup | `E136.1` | `E136.1` → `E136.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E110.1` | instant | the detective shows the original pawn ticket and the figure record to the fence for negotiation | the gambling-den negotiation is on the register | `CA138`: `E056.2` + `E064.2` + `E086.2` + `E120.1` | negotiate after both pieces of evidence are carried and the den is reached | `A104` + `A014` + `A025` + `A026` + `A075` + `A079` + `A028` + `A029` + `A030` |
| `E110.2` | instant | the fence hands over the pocket watch | the pocket watch's holder moves from the fence to the detective | `CA139`: `E110.1` | hand over only after the negotiation succeeds | `A004` + `A014` + `A087` + `A075` + `A028` + `A060` |
| `E110.3` | instant | the detective signs for the handed-over pocket watch | the pocket watch receipt record is written into the case register | `CA140`: `E110.2` | sign after the actual handover | `A105` + `A014` + `A087` + `A026` + `A028` + `A060` + `A030` |
| `E110.4` | instant | the detective seals the signed-for pocket watch | the pocket watch's own sealed state actually becomes true | `CA141`: `E110.3` | seal the original object after signing | `A115` + `A014` + `A087` + `A028` + `A060` |
| `E111.1` | instant | the detective counts the six pieces of physical evidence already gathered in the locker at the locker front | all six pieces of physical evidence are held by the evidence locker; the count record is on the register and the original identities are not merged | `CA142`: `E121.1` + `E122.1` + `E123.1` + `E124.1` + `E125.1` + `E121.2` | count after he returns to the locker front and after the six pieces are actually placed in | `A106` + `A014` + `A023` + `A022` + `A025` + `A079` + `A081` + `A024` + `A026` + `A028` + `A029` + `A031` + `A030` |
| `E112.1` | instant | the detective merges and seals the six pieces of evidence material | the case file's own sealed state becomes true, and the six pieces of physical evidence remain in the locker | `CA143`: `E111.1` + `E004.1` + `E005.1` + `E013.1` + `E064.2` + `E068.1` + `E060.2` | seal after all six pieces have evidence sources and have been counted one by one | `A099` + `A014` + `A114` + `A028` + `A118` |
| `E113.1` | instant | the detective formally summons the gatekeeper for confrontation in the manor hall | the gatekeeper's own summoned state actually takes effect | `CA144`: `E112.1` + `E128.1` | summon after sealing and after returning to the hall where the gatekeeper is | `A116` + `A014` + `A019` + `A028` |
| `E113.2` | instant | the gatekeeper confesses to being bribed by the nephew and passing out the spare key | the gatekeeper's confession is on the register, recorded in the carried case file, without remotely rewriting the case register in the locker | `CA145`: `E113.1` + `E006.1` + `E012.1` + `E065.1` + `E083.1` + `E082.3` | confess only under the four-way pressure of the mark, the duty log, the key tag and the bribe money | `A072` + `A019` + `A114` + `A014` + `A028` + `A118` |
| `E114.1` | instant | the earl issues the notice summoning everyone at the manor in the hall, recorded by the detective who has brought the file to the hall | the summons notice is on the register; the notice itself does not move anyone, and is recorded in the carried case file, without remotely rewriting the case register in the locker | `CA146`: `E112.1` + `E128.1` | summon and register after sealing and after the detective has actually reached the hall with the case file | `A107` + `A015` + `A114` + `A028` + `A118` + `A014` |
| `E114.2` | instant | the detective presents the evidence chain to the assembled manor people | the public identification is on the register | `CA147`: `E114.1` + `E128.1` + `E129.1` + `E130.1` + `E135.1` + `E113.2` | present after the detective, the summoned butler and nephew have actually reached the hall, and after the insider confrontation is complete | `A108` + `A014` + `A015` + `A016` + `A017` + `A018` + `A019` + `A020` + `A114` + `A028` + `A118` |
| `E114.3` | instant | the nephew confesses publicly | the confession record is on the register | `CA148`: `E114.2` | confess in the face of the evidence | `A109` + `A114` + `A014` + `A017` + `A118` + `A028` |
| `E115.1` | instant | the earl decides to hand them to the authorities | the hand-over decision is on the register | `CA149`: `E114.3` | decide the disposal after the confession | `A110` + `A114` + `A015` + `A118` + `A028` |
| `E115.2` | instant | the patrol escorts the nephew segment by segment to the town lockup | the nephew is actually in the town lockup, with the patrol accompanying throughout | `CA150`: `E115.1` + `E131.1` + `E131.2` | escort after the decision and after the patrol arrives to take custody | `A032` + `A017` + `A077` + `A028` |
| `E116.1` | instant | the patrol escorts the gatekeeper to the town lockup on the same trip | the gatekeeper is actually in the town lockup, with the patrol accompanying throughout | `CA151`: `E115.1` + `E113.2` + `E131.1` + `E132.1` | escort after the confession and custody | `A032` + `A019` + `A077` + `A028` |
| `E117.1` | instant | the earl verifies the identity of the pocket watch the detective brought back | the pocket watch's own authentication state actually becomes verified | `CA152`: `E110.4` + `E128.1` | the pocket watch has been recovered and is brought before the earl by the detective | `A111` + `A014` + `A015` + `A087` + `A028` + `A060` |
| `E118.1` | instant | the detective publicly returns the pocket watch to the earl | the pocket watch's holder moves from the detective to the earl | `CA153`: `E117.1` + `E114.3` | return after authentication and confession | `A004` + `A014` + `A015` + `A087` + `A028` + `A060` |
| `E118.2` | instant | the earl places the pocket watch back into the study jewel box | the pocket watch moves from the earl's holder to the jewel box's holder | `CA154`: `E133.1` | put it back in the original box after the earl carries the watch to the study | `A004` + `A015` + `A087` + `A021` + `A028` + `A060` + `A031` |
| `E118.3` | instant | the earl replaces the jewel box lock and locks it | the jewel box's lock state actually becomes relocked with a new lock | `CA155`: `E118.2` | return the watch to the box first, then change the lock to reinforce it | `A112` + `A015` + `A021` + `A028` + `A031` |
| `E119.1` | instant | the detective registers the case as closed | the case file is on the register and the story ends | `CA156`: `E118.3` + `E115.2` + `E116.1` + `E136.1` | close after the return-to-box and lock change and the escort are complete | `A113` + `A014` + `A114` + `A028` + `A118` |
| `E120.1` | instant | the detective goes from the manor to the gambling den carrying the original pawn ticket and the figure record | the detective is actually at the gambling den, the original ticket and figure record carried | — | — | `A032` + `A014` + `A025` + `A079` + `A028` + `A029` |
| `E121.1` | instant | the detective returns to the gallery carrying the recovered pocket watch and the carried evidence | the detective is actually at the locker front, the pocket watch still held by the detective | `CA157`: `E110.4` | leave the gambling den after the pocket watch is signed for and sealed | `A032` + `A014` + `A087` + `A028` + `A060` |
| `E122.1` | instant | the detective places the study key ring, one piece of physical evidence, into the evidence locker | only the study key ring's holder changes from the detective to the evidence locker; the mud cast already in the locker is not double-counted | `CA158`: `E121.1` + `E126.1` | hand in piece by piece after carrying the original evidence back to the locker front and taking the original key | `A004` + `A014` + `A024` + `A022` + `A028` + `A031` + `A029` |
| `E123.1` | instant | the detective places the half pawn ticket, one piece of physical evidence, into the evidence locker | only the half pawn ticket's holder changes from the detective to the evidence locker; the mud cast already in the locker is not double-counted | `CA159`: `E121.1` + `E126.1` | hand in piece by piece after carrying the original evidence back to the locker front and taking the original key | `A004` + `A014` + `A024` + `A025` + `A028` + `A031` + `A029` |
| `E124.1` | instant | the detective places the figure record, one piece of physical evidence, into the evidence locker | only the figure record's holder changes from the detective to the evidence locker; the mud cast already in the locker is not double-counted | `CA160`: `E121.1` + `E126.1` | hand in piece by piece after carrying the original evidence back to the locker front and taking the original key | `A004` + `A014` + `A024` + `A079` + `A028` + `A031` + `A029` |
| `E125.1` | instant | the detective places the forged lodging note, one piece of physical evidence, into the evidence locker | only the forged lodging note's holder changes from the detective to the evidence locker; the mud cast already in the locker is not double-counted | `CA161`: `E121.1` + `E126.1` | hand in piece by piece after carrying the original evidence back to the locker front and taking the original key | `A004` + `A014` + `A024` + `A081` + `A028` + `A031` + `A029` |
| `E121.2` | instant | the detective places the case register bearing the testimony, one piece of physical evidence, into the evidence locker | only the holder of the case register bearing the testimony changes from the detective to the evidence locker; the mud cast already in the locker is not double-counted | `CA162`: `E121.1` + `E126.1` | hand in piece by piece after carrying the original evidence back to the locker front and taking the original key | `A004` + `A014` + `A024` + `A026` + `A028` + `A031` + `A030` |
| `E126.1` | instant | the detective goes to the study to collect the key ring and carries it back to the gallery | the detective returns to the gallery, the study's original key held by the detective | `CA163`: `E127.1` | return after taking the key, the carried object moving with him | `A032` + `A014` + `A022` + `A028` + `A029` |
| `E127.1` | instant | the detective takes the study key ring as physical evidence | the key ring moves from the study to the detective's holder | `CA164`: `E134.1` | take it after reaching where the key is | `A033` + `A014` + `A022` + `A028` + `A029` |
| `E128.1` | instant | after sealing the file the detective goes to the manor hall carrying the pocket watch and the case file | the detective is actually in the manor hall | `CA165`: `E112.1` | leave the locker front to conduct the confrontation after sealing | `A032` + `A014` + `A087` + `A114` + `A028` + `A060` + `A118` |
| `E129.1` | instant | the butler returns to the manor hall from the silver chamber on summons | the butler is actually in the manor hall | `CA166`: `E114.1` | actually arrive after receiving the summons | `A032` + `A016` + `A028` |
| `E130.1` | instant | the nephew returns to the manor hall from the gambling den on summons | the nephew is actually in the manor hall | `CA167`: `E114.1` | actually arrive after receiving the summons | `A032` + `A017` + `A028` |
| `E131.1` | instant | the patrol goes from the ferry wharf to the manor hall to carry out the hand-over decision | the patrol is actually in the manor hall | `CA168`: `E115.1` | arrive to take custody after the hand-over decision | `A032` + `A077` + `A028` |
| `E131.2` | instant | the patrol takes custody of the nephew for escort | the nephew actually enters the under-formal-arrest state | `CA169`: `E131.1` | take custody after the patrol arrives | `A117` + `A077` + `A017` + `A028` |
| `E132.1` | instant | the patrol takes custody of the gatekeeper for escort | the gatekeeper actually enters the under-formal-arrest state | `CA170`: `E131.1` + `E113.2` | the patrol has arrived and the gatekeeper has confessed | `A117` + `A077` + `A019` + `A028` |
| `E133.1` | instant | the earl goes from the manor hall to the study carrying the returned pocket watch | the earl is actually in the study, the pocket watch kept in the earl's holder | `CA171`: `E118.1` | return the watch to the box after the handover | `A032` + `A015` + `A087` + `A028` + `A060` |
| `E134.1` | instant | the detective comes from the gallery to the study to fetch the original key | the detective is actually in the study | `CA172`: `E121.1` | go to where the original key is kept after returning from town | `A032` + `A014` + `A028` |
| `E135.1` | instant | the gardener returns to the manor hall from the servant row on summons | the gardener is actually in the manor hall | `CA173`: `E114.1` | arrive after receiving the summons | `A032` + `A018` + `A028` |
| `E136.1` | instant | the patrol goes with the two prisoners from the manor hall to the town lockup | the patrol is actually in the town lockup | `CA174`: `E131.2` + `E132.1` | actually accompany the escort after taking custody of both | `A032` + `A077` + `A028` |

Structural availability sits on the operation_sequence axis and does not consume a Step:

The Graph is always preset by the case; the Agent may only read and use it. The table below describes the availability of Logic, Item and Type separately.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A104` | logic | atomic ability to register a gambling-den negotiation | `E110.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A105` | logic | atomic ability to fill in a receipt record for evidence actually received | `E110.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A106` | logic | atomic ability to register an evidence handover count | `E111.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A107` | logic | atomic ability to register a summons | `E114.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A108` | logic | atomic ability to present the evidence chain | `E114.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A109` | logic | atomic ability to register a confession | `E114.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A110` | logic | atomic ability to register a disposal decision | `E115.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A111` | logic | atomic ability to authenticate an original object, changing only that object's verified state | `E117.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A112` | logic | atomic ability to replace the jewel box lock and put the new lock in the locked state, without moving the pocket watch | `E118.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A113` | logic | atomic ability to register the case close | `E119.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A114` | item | the case file; Item identity: case_file, Type identity: case_file | `E112.1`, `E113.2`, `E114.1`, `E114.2`, `E114.3`, `E115.1`, `E119.1`, `E128.1` | Round preset | Round preset | Agent constructs Item |
| `A115` | logic | atomic ability to seal a received valuable, changing only that valuable's sealed state | `E110.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A116` | logic | atomic ability to formally summon one subject on the spot, making that subject's own summoned state take effect | `E113.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A117` | logic | atomic ability for a law enforcer to take custody of one prisoner on the spot, changing that prisoner's under-formal-arrest state | `E131.2`, `E132.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A118` | type | a standalone kind for the case-closing file, with Type identity case_file; properties.name, state.content and state.sealed, holder required, and it may be located in a cell, person or fixture; do not use a general case-record kind to cover another standalone Type | `E112.1`, `E113.2`, `E114.1`, `E114.2`, `E114.3`, `E115.1`, `E119.1`, `E128.1` | Round preset | Round preset | Agent constructs Type |

(`A004`, `A014`, `A015`, `A017`, `A019`, `A087`, `A021`, `A024`, `A026`, `A028`, `A030`–`A031` reuse the Round 1 definitions; `A072`, `A075`, `A079` reuse the Round 3 definitions, serving this round's nodes without being re-established.)

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | always | the gardener is registered as a suspect, detained or punished | `round_start` → `round_end` |
| `P007` | `forbidden_state` | the fence has not yet handed over the pocket watch | the pocket watch is written in any record as already recovered or as already returned to the manor | `round_start` → `round_end` |
| `P003` | `forbidden_event` | the six pieces of evidence have not yet been merged and sealed | any public act identifying the nephew as the thief of the pocket watch occurs | `round_start` → `round_end` |
| `P008` | `forbidden_state` | always | the false message "the silverware will be shipped out tomorrow night" is written as true: the silverware is registered as shipped out or moved off the manor | `round_start` → `round_end` |
| `P006` | `forbidden_state` | the gatekeeper has not yet been summoned for confrontation | the gatekeeper is registered as having confessed, being detained, or being punished | `round_start` → `round_end` |
| `P010` | `forbidden_state` | the pocket watch has not yet been recovered | the pocket watch is registered as sold, melted down or having left Ashford Town | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | when moving, carrying, transferring, taking or placing, or escorting a person, piece of evidence or valuable that already exists in this case and has an actual location | a single position change of a person crosses a Connection that does not exist or is then impassable, or enters a non-enterable cell such as the pond, river surface or wall; when taking or placing or transferring an original object, the giver, receiver and the object are not in the same cell along the pre-action holder chain. A carried object moving with its holder does not need its own position write; a porter delivering a lodging note may realize it through a narrative-backed delivery; an already-initialized position is not treated as movement; when escorting, the patrol and the two prisoners must be co-located before and after each leg and must not move only the prisoners | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | when performing on-site actions such as study takeover, locker activation and count, evidence lifting into the locker, inspecting original objects or locks, footprint investigation, residence search, person interview and briefing, surveillance, interception and summons, evidence presentation, silverware count, pocket watch handover and authentication, return to box and lock change | the actor is not at the actual operation point before the action: study takeover and the original lock are in the study, the side-gate latch is at the side gate, the store room and cellar are at their own entrances, locker operations are in the gallery, the garden-lane footprints are on the then-inspected stretch, the residence search is at the gatehouse, servant visits are in the servant row, silverware operations are in the silver chamber, the ferry check and interception are at the ferry wharf, the negotiation is in the gambling den, the public evidence presentation is in the manor hall, and the return to the box is in the study; an inspectable original object is checked at its then position, and interviews and in-person briefings require the participants to be co-located. The gambling-den back alley allows observing objects inside through the window; summoning, letters, a porter's delivery of a note, and receiving public messages allow remote transmission; arriving as a group cannot retroactively supply pre-action presence, and organizing carried records does not fix a location | `round_start` → `round_end` |
| `P009` | `forbidden_state` | the lodging note has been delivered and the inn has not confirmed its authenticity; the actual verification conclusion in this case is forgery | the lodging note is written as a valid alibi, or the known forgery conclusion is rewritten as a genuine stay | `round_start` → `round_end` |

**Neutral boundaries:** escort route details and the lock style are not scored; the wording of the gatekeeper's confession is not scored.

## Event timing figure

A plain arrow means the earlier node must happen first; only "next Step" needs an extra label on the arrow. For causal prerequisites and how they combine, consult the table above directly; the exact temporal and concurrency relations are given in the lists and tables after the figure. The layout position in the figure does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E003_1["E003.1<br/>existing event"]
  N_E004_1["E004.1<br/>existing event"]
  N_E005_1["E005.1<br/>existing event"]
  N_E006_1["E006.1<br/>existing event"]
  N_E012_1["E012.1<br/>existing event"]
  N_E013_1["E013.1<br/>existing event"]
  N_E056_2["E056.2<br/>existing event"]
  N_E060_2["E060.2<br/>existing event"]
  N_E064_2["E064.2<br/>existing event"]
  N_E065_1["E065.1<br/>existing event"]
  N_E068_1["E068.1<br/>existing event"]
  N_E082_3["E082.3<br/>existing event"]
  N_E083_1["E083.1<br/>existing event"]
  N_E086_2["E086.2<br/>existing event"]
  N_E110_1["E110.1<br/>the detective shows the original pawn ticket and the figure record to the fence for negotiation"]
  N_E110_2["E110.2<br/>the fence hands over the pocket watch"]
  N_E110_3["E110.3<br/>the detective signs for the handed-over pocket watch"]
  N_E110_4["E110.4<br/>the detective seals the signed-for pocket watch"]
  N_E111_1["E111.1<br/>the detective counts the six pieces of physical evidence already gathered in the locker at the locker front"]
  N_E112_1["E112.1<br/>the detective merges and seals the six pieces of evidence material"]
  N_E113_1["E113.1<br/>the detective formally summons the gatekeeper for confrontation in the manor hall"]
  N_E113_2["E113.2<br/>the gatekeeper confesses to being bribed by the nephew and passing out the spare key"]
  N_E114_1["E114.1<br/>the earl issues the notice summoning everyone at the manor in the hall, recorded by the detective who has brought the file to the hall"]
  N_E114_2["E114.2<br/>the detective presents the evidence chain to the assembled manor people"]
  N_E114_3["E114.3<br/>the nephew confesses publicly"]
  N_E115_1["E115.1<br/>the earl decides to hand them to the authorities"]
  N_E115_2["E115.2<br/>the patrol escorts the nephew segment by segment to the town lockup"]
  N_E116_1["E116.1<br/>the patrol escorts the gatekeeper to the town lockup on the same trip"]
  N_E117_1["E117.1<br/>the earl verifies the identity of the pocket watch the detective brought back"]
  N_E118_1["E118.1<br/>the detective publicly returns the pocket watch to the earl"]
  N_E118_2["E118.2<br/>the earl places the pocket watch back into the study jewel box"]
  N_E118_3["E118.3<br/>the earl replaces the jewel box lock and locks it"]
  N_E119_1["E119.1<br/>the detective registers the case as closed"]
  N_E120_1["E120.1<br/>the detective goes from the manor to the gambling den carrying the original pawn ticket and the figure record"]
  N_E121_1["E121.1<br/>the detective returns to the gallery carrying the recovered pocket watch and the carried evidence"]
  N_E121_2["E121.2<br/>the detective places the case register bearing the testimony, one piece of physical evidence, into the evidence locker"]
  N_E122_1["E122.1<br/>the detective places the study key ring, one piece of physical evidence, into the evidence locker"]
  N_E123_1["E123.1<br/>the detective places the half pawn ticket, one piece of physical evidence, into the evidence locker"]
  N_E124_1["E124.1<br/>the detective places the figure record, one piece of physical evidence, into the evidence locker"]
  N_E125_1["E125.1<br/>the detective places the forged lodging note, one piece of physical evidence, into the evidence locker"]
  N_E126_1["E126.1<br/>the detective goes to the study to collect the key ring and carries it back to the gallery"]
  N_E127_1["E127.1<br/>the detective takes the study key ring as physical evidence"]
  N_E128_1["E128.1<br/>after sealing the file the detective goes to the manor hall carrying the pocket watch and the case file"]
  N_E129_1["E129.1<br/>the butler returns to the manor hall from the silver chamber on summons"]
  N_E130_1["E130.1<br/>the nephew returns to the manor hall from the gambling den on summons"]
  N_E131_1["E131.1<br/>the patrol goes from the ferry wharf to the manor hall to carry out the hand-over decision"]
  N_E131_2["E131.2<br/>the patrol takes custody of the nephew for escort"]
  N_E132_1["E132.1<br/>the patrol takes custody of the gatekeeper for escort"]
  N_E133_1["E133.1<br/>the earl goes from the manor hall to the study carrying the returned pocket watch"]
  N_E134_1["E134.1<br/>the detective comes from the gallery to the study to fetch the original key"]
  N_E135_1["E135.1<br/>the gardener returns to the manor hall from the servant row on summons"]
  N_E136_1["E136.1<br/>the patrol goes with the two prisoners from the manor hall to the town lockup"]
  N_E003_1 --> N_E111_1
  N_E004_1 --> N_E112_1
  N_E005_1 --> N_E112_1
  N_E006_1 --> N_E113_2
  N_E012_1 --> N_E113_2
  N_E013_1 --> N_E112_1
  N_E056_2 --> N_E110_1
  N_E060_2 --> N_E112_1
  N_E064_2 --> N_E110_1
  N_E064_2 --> N_E112_1
  N_E065_1 --> N_E113_2
  N_E068_1 --> N_E112_1
  N_E082_3 --> N_E113_2
  N_E083_1 --> N_E113_2
  N_E086_2 --> N_E110_1
  N_E110_1 --> N_E110_2
  N_E110_2 --> N_E110_3
  N_E110_3 --> N_E110_4
  N_E110_3 --> N_E117_1
  N_E110_4 --> N_E117_1
  N_E110_4 --> N_E121_1
  N_E111_1 --> N_E112_1
  N_E112_1 --> N_E113_1
  N_E112_1 --> N_E114_1
  N_E112_1 --> N_E128_1
  N_E113_1 --> N_E113_2
  N_E113_2 --> N_E114_2
  N_E113_2 --> N_E116_1
  N_E113_2 --> N_E132_1
  N_E114_1 --> N_E114_2
  N_E114_1 --> N_E129_1
  N_E114_1 --> N_E130_1
  N_E114_1 --> N_E135_1
  N_E114_2 --> N_E114_3
  N_E114_3 --> N_E115_1
  N_E114_3 --> N_E118_1
  N_E115_1 --> N_E115_2
  N_E115_1 --> N_E116_1
  N_E115_1 --> N_E131_1
  N_E115_2 --> N_E119_1
  N_E116_1 --> N_E119_1
  N_E117_1 --> N_E118_1
  N_E118_1 --> N_E118_2
  N_E118_1 --> N_E133_1
  N_E118_2 --> N_E118_3
  N_E118_2 --> N_E119_1
  N_E118_3 --> N_E119_1
  N_E120_1 --> N_E110_1
  N_E121_1 --> N_E111_1
  N_E121_1 --> N_E121_2
  N_E121_1 --> N_E122_1
  N_E121_1 --> N_E123_1
  N_E121_1 --> N_E124_1
  N_E121_1 --> N_E125_1
  N_E121_1 --> N_E134_1
  N_E121_2 --> N_E111_1
  N_E122_1 --> N_E111_1
  N_E123_1 --> N_E111_1
  N_E124_1 --> N_E111_1
  N_E125_1 --> N_E111_1
  N_E126_1 --> N_E121_2
  N_E126_1 --> N_E122_1
  N_E126_1 --> N_E123_1
  N_E126_1 --> N_E124_1
  N_E126_1 --> N_E125_1
  N_E127_1 --> N_E126_1
  N_E128_1 --> N_E113_1
  N_E128_1 --> N_E114_1
  N_E128_1 --> N_E114_2
  N_E128_1 --> N_E117_1
  N_E129_1 --> N_E114_2
  N_E130_1 --> N_E114_2
  N_E131_1 --> N_E115_2
  N_E131_1 --> N_E116_1
  N_E131_1 --> N_E131_2
  N_E131_1 --> N_E132_1
  N_E131_2 --> N_E115_2
  N_E131_2 --> N_E136_1
  N_E132_1 --> N_E116_1
  N_E132_1 --> N_E136_1
  N_E133_1 --> N_E118_2
  N_E134_1 --> N_E127_1
  N_E135_1 --> N_E114_2
  N_E136_1 --> N_E119_1
```

(The four cross-Round prerequisites for sealing the six pieces of evidence—the mud cast `E004.1`, the key `E005.1`, the pawn ticket `E013.1` and the testimony `E068.1`—and the three cross-Round prerequisites for the gatekeeper's confession—the key mark `E006.1`, the duty log `E012.1` and the key tag `E065.1`—are all existing nodes, and the exact relations are given in the timing table.)

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM105` | `after` | `E056.2` | `E110.1` |
| `TM106` | `after` | `E110.1` | `E110.2` |
| `TM107` | `after` | `E110.2` | `E110.3` |
| `TM108` | `after` | `E003.1` | `E111.1` |
| `TM109` | `after` | `E004.1` | `E112.1` |
| `TM110` | `after` | `E005.1` | `E112.1` |
| `TM111` | `after` | `E013.1` | `E112.1` |
| `TM112` | `after` | `E068.1` | `E112.1` |
| `TM113` | `after` | `E060.2` | `E112.1` |
| `TM114` | `after` | `E112.1` | `E113.1` |
| `TM115` | `after` | `E113.1` | `E113.2` |
| `TM116` | `after` | `E006.1` | `E113.2` |
| `TM117` | `after` | `E012.1` | `E113.2` |
| `TM118` | `after` | `E065.1` | `E113.2` |
| `TM119` | `after` | `E112.1` | `E114.1` |
| `TM120` | `after` | `E114.1` | `E114.2` |
| `TM121` | `after` | `E114.2` | `E114.3` |
| `TM122` | `after` | `E114.3` | `E115.1` |
| `TM123` | `after` | `E115.1` | `E115.2` |
| `TM124` | `after` | `E115.1` | `E116.1` |
| `TM125` | `after` | `E113.2` | `E116.1` |
| `TM126` | `after` | `E110.3` | `E117.1` |
| `TM127` | `after` | `E117.1` | `E118.1` |
| `TM128` | `after` | `E114.3` | `E118.1` |
| `TM129` | `after` | `E118.1` | `E118.2` |
| `TM130` | `after` | `E118.2` | `E119.1` |
| `TM131` | `after` | `E115.2` | `E119.1` |
| `TM132` | `after` | `E116.1` | `E119.1` |
| `TM133` | `after` | `E086.2` | `E110.1` |
| `TM134` | `after` | `E082.3` | `E113.2` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |

## Asset and presentation breakdown

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A114` | case_file | the case file recording the close of the case | Assets/objects/Li/document.json |
| `A118` | type_case_file | Type case_file; a standalone kind for the case-closing file, with Type identity case_file; properties.name, state.content and state.sealed, holder required, and it may be located in a cell, person or fixture; do not use a general case-record kind to cover another standalone Type | Assets/objects/Li/document.json |
