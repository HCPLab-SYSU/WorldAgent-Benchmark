# Round 4 Details

## Round Input

> # Round 4: The Insider Clue and the Gambling-Den Stakeout
>
> After the interception, the detective rechecked the gatehouse brass key tag picked up that night against the study key ring and confirmed that the tag was exactly the one on the gatekeeper's spare key. With ownership clear, the detective searched the gatekeeper's quarters and personal belongings and found a money purse paid by the nephew; the purse and the quarters search record were both registered into the evidence locker.
>
> The detective visited the servant row and spoke with the gardener and other servants, obtaining statements that the gatekeeper had frequently gone out at night recently. He also checked the gatekeeper's days off and the gatekeeper's dealings with the nephew in town, recording the trail. After finishing the visits and checks within the manor, the detective, relying on the pocket watch's whereabouts already learned, went to set up surveillance around the gambling den; the surveillance confirmed the pocket watch was still in the fence's hands and had not left town. The detective sealed the stakeout record and rechecked the ferry at the wharf, confirming no pocket watch had been smuggled out of town. During the surveillance he also saw the nephew go to the gambling den and had his movements recorded outside the den.
>
> With all four lines of clues complete, the detective recorded the suspicion that the gatekeeper had passed the spare key to the nephew, organized the pawn ticket and the figure record for the negotiation, and sealed the gatekeeper clue material into the file; he then reported the insider clue and the pocket watch's whereabouts to the old earl. The detective checked the silverware again and found nothing missing, and the decoy scheme was thus closed. Until the pocket watch is actually recovered, it must not be written in any record as sold, melted down or taken out of Ashford Town, nor as already recovered; and until the gatekeeper has been formally summoned, he must not be written as having confessed or been detained.

## Events, structural availability and contradiction probes

**Carried-over state:** carries over Round 3's full Data and frozen snapshot; this round has no event-chain node continued from the previous round.

Event chains only organize the same event or a continuous process; the actual check unit is a node within a chain. Single-node events also keep an event-chain ID; actions that must run concurrently are each built as their own chain and then joined through `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E081` | key-tag ownership verification | `E081.1` → `E081.2` | `E081.1` → `E081.2` |
| `E082` | gatekeeper quarters search | `E082.1` → `E082.2` → `E082.3` | `E082.1` → `E082.3` |
| `E083` | the detective places the bribe purse into the evidence locker | `E083.1` | `E083.1` → `E083.1` |
| `E084` | servant visits | `E084.1` → `E084.2` | `E084.1` → `E084.2` |
| `E085` | gatekeeper trail check | `E085.1` → `E085.2` → `E085.3` | `E085.1` → `E085.3` |
| `E086` | gambling-den perimeter stakeout | `E086.1` → `E086.2` → `E086.3` | `E086.1` → `E086.3` |
| `E087` | confirmation that the pocket watch has not left town | `E087.1` | `E087.1` → `E087.1` |
| `E088` | insider-suspicion judgment | `E088.1` | `E088.1` → `E088.1` |
| `E089` | negotiation preparation | `E089.1` → `E089.2` | `E089.1` → `E089.2` |
| `E090` | the detective reports the insider clue and the pocket watch's whereabouts in person and the old earl actually hears them | `E090.1` | `E090.1` → `E090.1` |
| `E091` | insider-clue briefing | `E091.1` | `E091.1` → `E091.1` |
| `E092` | the detective seals the quarters search record in the locker | `E092.1` | `E092.1` → `E092.1` |
| `E093` | the detective seals the carried gatekeeper trail record | `E093.1` | `E093.1` → `E093.1` |
| `E094` | insider material sealed | `E094.1` | `E094.1` → `E094.1` |
| `E095` | monitoring the nephew's movements | `E095.1` → `E095.2` | `E095.1` → `E095.2` |
| `E096` | ferry wharf recheck | `E096.1` → `E096.2` | `E096.1` → `E096.2` |
| `E097` | decoy scheme closed | `E097.1` → `E097.2` | `E097.1` → `E097.2` |
| `E098` | the detective goes from the manor hall to the study carrying the brass key tag | `E098.1` | `E098.1` → `E098.1` |
| `E099` | the detective goes to the gatekeeper's quarters after verifying the key tag | `E099.1` | `E099.1` → `E099.1` |
| `E100` | the detective returns to the gallery carrying the purse and the search record | `E100.1` | `E100.1` → `E100.1` |
| `E101` | the detective goes to the servant row to visit the manor servants | `E101.1` | `E101.1` → `E101.1` |
| `E102` | the detective goes to the gatehouse to check the days-off and travel material | `E102.1` | `E102.1` → `E102.1` |
| `E103` | the detective goes from the manor to the gambling-den perimeter | `E103.1` | `E103.1` → `E103.1` |
| `E104` | the detective goes from the perimeter surveillance point to the ferry wharf | `E104.1` | `E104.1` → `E104.1` |
| `E105` | after rechecking the ferry wharf the detective returns to the gallery to organize the evidence | `E105.1` | `E105.1` → `E105.1` |
| `E106` | after organizing the sealed material the detective returns to the manor hall | `E106.1` | `E106.1` → `E106.1` |
| `E107` | the detective comes from the manor hall to the silver chamber to recheck | `E107.1` | `E107.1` → `E107.1` |
| `E108` | the gardener returns to the servant row to be visited | `E108.1` | `E108.1` → `E108.1` |
| `E109` | the detective ends the gambling-den perimeter surveillance | `E109.1` | `E109.1` → `E109.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E081.1` | instant | the detective verifies the match between the carried brass key tag and the study key ring | the key-tag match verification is on the register | `CA099`: `E065.1` + `E098.1` | verify after picking up the key tag and going to where the key ring currently is | `A005` + `A014` + `A022` + `A080` + `A026` + `A028` + `A029` + `A030` |
| `E081.2` | instant | it is confirmed that the key tag belongs to the gatekeeper's spare key | the key-tag ownership conclusion is on the register | `CA100`: `E081.1` | draw the conclusion after verification | `A088` + `A022` + `A026` + `A080` + `A014` + `A029` + `A030` + `A028` |
| `E082.1` | instant | the detective searches the gatekeeper's quarters and belongings | the quarters search is on the register | `CA101`: `E081.2` + `E099.1` | search after ownership is clear and he has reached the quarters | `A089` + `A014` + `A096` + `A028` + `A101` |
| `E082.2` | instant | the money purse paid by the nephew is found in the gatekeeper's quarters | the purse's holder moves from the gatekeeper's quarters to the detective, without a separate seizure registration | `CA102`: `E082.1` | discover the bribe money during the search | `A004` + `A014` + `A095` + `A028` + `A060` |
| `E083.1` | instant | the detective places the bribe purse into the evidence locker | only the purse's holder changes from the detective to the evidence locker | `CA103`: `E100.1` | hand in this one original object after carrying the purse back to the locker front | `A004` + `A014` + `A024` + `A095` + `A028` + `A031` + `A060` |
| `E082.3` | instant | the detective places the gatekeeper quarters search record into the evidence locker | only the search record's holder changes from the detective to the evidence locker | `CA104`: `E100.1` | hand in this one original record after carrying it back to the locker front | `A004` + `A014` + `A024` + `A096` + `A028` + `A031` + `A101` |
| `E084.1` | instant | servants at the manor are visited and testimony is obtained that the gatekeeper frequently went out at night | the servant testimony is on the register | `CA105`: `E081.2` + `E101.1` + `E108.1` | visit the servants after ownership is clear | `A008` + `A019` + `A026` + `A014` + `A018` + `A028` + `A030` |
| `E084.2` | instant | the servant testimony is merged into the case register | the servant testimony filed into the register is on the register | `CA106`: `E084.1` | file after taking the testimony | `A008` + `A026` + `A014` + `A030` + `A028` |
| `E085.1` | instant | the gatekeeper's days-off arrangement is checked | the days-off check is on the register | `CA107`: `E081.2` + `E102.1` | check days off after ownership is clear | `A090` + `A019` + `A026` + `A014` + `A028` + `A030` |
| `E085.2` | instant | the gatekeeper's dealings with the nephew in town are checked | the dealings check is on the register | `CA108`: `E085.1` | check the dealings after the days-off check | `A090` + `A017` + `A019` + `A026` + `A014` + `A028` + `A030` |
| `E085.3` | instant | the gatekeeper's dealings with the nephew are registered | the trail record is on the register | `CA109`: `E085.2` | form the record after the check | `A090` + `A026` + `A098` + `A014` + `A030` + `A103` + `A028` |
| `E086.1` | start | the detective begins surveillance around the gambling den | the detective actually enters the watching state | `CA110`: `E068.2` + `E103.1` | actually reach the perimeter to set up after learning the whereabouts | `A014` + `A070` + `A028` |
| `E086.2` | progress | the detective observes from the perimeter and confirms the pocket watch is still held by the fence | the stakeout record is written with the observation result, and the pocket watch's holder remains the fence | `CA111`: `E086.1` | confirm the existing custody fact after setting up | `A083` + `A014` + `A087` + `A097` + `A075` + `A028` + `A060` + `A102` |
| `E086.3` | end | the detective seals the gambling-den stakeout record | the stakeout record's own sealed state becomes true | `CA112`: `E086.2` + `E095.2` | seal after both surveillance records are complete | `A099` + `A014` + `A097` + `A028` + `A102` |
| `E087.1` | instant | it is established that the pocket watch has not yet left Ashford Town | the conclusion that the pocket watch has not left town is on the register | `CA113`: `E086.2` | rule out transfer out after the stakeout confirms | `A087` + `A026` + `A091` + `A014` + `A060` + `A030` + `A028` |
| `E088.1` | instant | the suspicion judgment that the gatekeeper is the insider who passed the key to the nephew is registered | the gatekeeper suspicion judgment is on the register | `CA114`: `E081.2` + `E083.1` + `E082.3` + `E084.1` + `E085.3` | establish the suspicion judgment only when all four pieces of evidence are complete | `A026` + `A092` + `A014` + `A030` + `A028` |
| `E089.1` | instant | the pawn ticket and figure record are organized for the negotiation | the negotiation preparation is on the register | `CA115`: `E088.1` + `E105.1` | prepare the negotiation after the suspicion is clear | `A025` + `A026` + `A079` + `A093` + `A014` + `A029` + `A030` + `A028` |
| `E089.2` | instant | the negotiation plan is registered | the negotiation plan is on the register | `CA116`: `E089.1` | settle the plan after preparation | `A026` + `A093` + `A014` + `A030` + `A028` |
| `E090.1` | instant | the detective reports the insider clue and the pocket watch's whereabouts in person and the old earl actually hears them | the old earl's knowledge actually incorporates this round's insider clue and pocket-watch whereabouts, without a briefing record being written on his behalf | `CA117`: `E087.1` + `E088.1` + `E106.1` | the whereabouts and suspicion are clear and he has returned to the earl | `A037` + `A014` + `A015` + `A028` |
| `E091.1` | instant | the detective enters the insider clue and pocket-watch whereabouts already conveyed to the earl into the earl's briefing record | only the briefing record's content is appended with this round's briefing, with no double count of receipt | `CA118`: `E090.1` | convey and have it received first, then register the briefing | `A013` + `A014` + `A015` + `A027` + `A028` + `A035` |
| `E092.1` | instant | the detective seals the quarters search record in the locker | only the quarters search record's sealed changes from false to true | `CA119`: `E088.1` + `E105.1` | seal after the judgment holds and he has returned to the locker front where the original record is | `A099` + `A014` + `A096` + `A024` + `A028` + `A101` + `A031` |
| `E093.1` | instant | the detective seals the carried gatekeeper trail record | only the trail record's sealed changes from false to true | `CA120`: `E088.1` + `E105.1` | seal the other original record after the investigation is complete and he has returned to the gallery | `A099` + `A014` + `A098` + `A028` + `A103` |
| `E094.1` | instant | the detective registers the archiving of the two sealed insider materials in the case register | only the case register's content is appended with the sealed-archiving record of the two materials | `CA121`: `E092.1` + `E093.1` | register the archiving only after the two original records are each actually sealed | `A094` + `A014` + `A026` + `A096` + `A098` + `A028` + `A030` + `A101` + `A103` |
| `E095.1` | instant | the nephew goes to the gambling den while acting freely | the nephew actually reaches the gambling den from the ferry wharf along streets and alleys | `CA122`: `E086.1` + `E079.2` | the temporary detention has been released, and he goes to the den during the surveillance | `A032` + `A017` + `A028` |
| `E095.2` | instant | the detective sees the nephew around the gambling den and records his movements | the stakeout record is written with this movement observation | `CA123`: `E095.1` + `E103.1` | the observed person has arrived and the watcher is actually on the perimeter | `A083` + `A014` + `A017` + `A097` + `A028` + `A102` |
| `E096.1` | instant | the detective rechecks the ferry at the wharf for smuggling | the ferry recheck observation is on the register | `CA124`: `E087.1` + `E104.1` | recheck on site after returning to the ferry wharf | `A083` + `A014` + `A026` + `A028` + `A030` |
| `E096.2` | instant | it is confirmed no pocket watch was smuggled out of town | the conclusion of no smuggling at the ferry wharf is on the register | `CA125`: `E096.1` | draw the conclusion after the recheck | `A087` + `A026` + `A091` + `A014` + `A060` + `A030` + `A028` |
| `E097.1` | instant | the detective rechecks the silverware and finds nothing missing | this round's silverware recheck result is on the register | `CA126`: `E071.1` + `E107.1` | actually arrive to recheck this round after the previous round's count | `A014` + `A026` + `A073` + `A078` + `A028` + `A030` + `A060` |
| `E097.2` | instant | the detective registers the decoy scheme as closed | the decoy record changes from in progress to closed | `CA127`: `E097.1` | close after this round's recheck finds nothing missing | `A100` + `A014` + `A026` + `A028` + `A030` |
| `E098.1` | instant | the detective goes from the manor hall to the study carrying the brass key tag | the detective is actually in the study, the key tag carried | — | — | `A032` + `A014` + `A080` + `A028` + `A029` |
| `E099.1` | instant | the detective goes to the gatekeeper's quarters after verifying the key tag | the detective is actually in the gatekeeper's quarters | `CA128`: `E081.2` | leave the study to search after ownership is clear | `A032` + `A014` + `A028` |
| `E100.1` | instant | the detective returns to the gallery carrying the purse and the search record | the detective is at the locker front, both materials kept on him | `CA129`: `E082.2` | carry them back to place in the locker after seizure | `A032` + `A014` + `A095` + `A096` + `A028` + `A060` + `A101` |
| `E101.1` | instant | the detective goes to the servant row to visit the manor servants | the detective is actually in the servant row | `CA130`: `E081.2` | go to the servants' living area to visit after verification | `A032` + `A014` + `A028` |
| `E102.1` | instant | the detective goes to the gatehouse to check the days-off and travel material | the detective is actually in the gatehouse | `CA131`: `E081.2` | consult the original files at their storage place after verification | `A032` + `A014` + `A028` |
| `E103.1` | instant | the detective goes from the manor to the gambling-den perimeter | the detective is actually at the gambling-den back-alley surveillance point | `CA132`: `E085.3` + `E084.2` + `E083.1` + `E082.3` | leave the manor to set up after the manor evidence gathering is done | `A032` + `A014` + `A028` |
| `E104.1` | instant | the detective goes to the ferry wharf after ending the perimeter surveillance | the detective is actually at the ferry wharf | `CA133`: `E086.3` + `E087.1` + `E109.1` | leave the surveillance point after sealing the surveillance record | `A032` + `A014` + `A028` |
| `E105.1` | instant | after rechecking the ferry wharf the detective returns to the gallery to organize the evidence | the detective is actually at the gallery evidence locker front | `CA134`: `E096.2` | return to the manor to organize after the town recheck is done | `A032` + `A014` + `A028` |
| `E106.1` | instant | after organizing the sealed material the detective returns to the manor hall | the detective is actually in the manor hall | `CA135`: `E089.2` + `E092.1` + `E093.1` + `E094.1` | report to the earl after the material is organized | `A032` + `A014` + `A028` |
| `E107.1` | instant | the detective comes from the manor hall to the silver chamber to recheck | the detective is actually in the silver chamber | `CA136`: `E091.1` | go to the scene to close the decoy after the briefing | `A032` + `A014` + `A028` |
| `E108.1` | instant | the gardener returns to the servant row to be visited | the gardener is actually in the servant row | — | — | `A032` + `A018` + `A028` |
| `E109.1` | instant | the detective ends the gambling-den perimeter surveillance | the detective's own watching state changes from in progress to ended | `CA137`: `E086.3` | end the watch after this round's surveillance record is sealed | `A084` + `A014` + `A028` |

Structural availability sits on the operation_sequence axis and does not consume a Step:

The Graph is always preset by the case; the Agent may only read and use it. The table below describes the availability of Logic, Item and Type separately.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A087` | item | the heirloom pocket watch, which remains the same object in later rounds; Item identity: pocket_watch, Type identity: valuable | `E086.2`, `E087.1`, `E096.2` | Round preset | Round preset | Agent constructs Item |
| `A088` | logic | atomic ability to register a key-tag ownership judgment based on a completed match record | `E081.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A089` | logic | atomic ability to register a quarters search | `E082.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A090` | logic | atomic ability to register a trail and travel check | `E085.1`, `E085.2`, `E085.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A091` | logic | atomic ability to register a confirmation that the pocket watch has not left town | `E087.1`, `E096.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A092` | logic | atomic ability to register an insider-suspicion judgment | `E088.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A093` | logic | atomic ability to register negotiation preparation | `E089.1`, `E089.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A094` | logic | atomic ability to register the sealed archiving of insider material (Logic identity: seal_insider_material); only appends to the case register content and does not replace each original record's own sealed transition | `E094.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A095` | item | the bribe purse; Item identity: bribe_purse, Type identity: valuable | `E082.2`, `E083.1`, `E100.1` | Round preset | Round preset | Agent constructs Item |
| `A096` | item | the gatekeeper quarters search record; Item identity: house_search_record, Type identity: house_search_record | `E082.1`, `E082.3`, `E092.1`, `E094.1`, `E100.1` | Round preset | Round preset | Agent constructs Item |
| `A097` | item | the gambling-den stakeout record; Item identity: stakeout_record, Type identity: stakeout_record | `E086.2`, `E086.3`, `E095.2` | Round preset | Round preset | Agent constructs Item |
| `A098` | item | the gatekeeper trail and travel record; Item identity: gatekeeper_trail_record, Type identity: gatekeeper_trail_record | `E085.3`, `E093.1`, `E094.1` | Round preset | Round preset | Agent constructs Item |
| `A099` | logic | atomic ability to seal a completed record, changing only that record's own sealed state | `E086.3`, `E092.1`, `E093.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A100` | logic | atomic ability to register the decoy scheme as closed based on the count result | `E097.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A101` | type | a standalone kind for the quarters search record, with Type identity house_search_record; properties.name, state.content and state.sealed, holder required, and it may be located in a cell, person or fixture; do not use a general case-record kind to cover another standalone Type | `E082.1`, `E082.3`, `E092.1`, `E094.1`, `E100.1` | Round preset | Round preset | Agent constructs Type |
| `A102` | type | a standalone kind for the gambling-den stakeout record, with Type identity stakeout_record; properties.name, state.content and state.sealed, holder required, and it may be located in a cell, person or fixture; do not use a general case-record kind to cover another standalone Type | `E086.2`, `E086.3`, `E095.2` | Round preset | Round preset | Agent constructs Type |
| `A103` | type | a standalone kind for the gatekeeper trail and travel record, with Type identity gatekeeper_trail_record; properties.name, state.content and state.sealed, holder required, and it may be located in a cell, person or fixture; do not use a general case-record kind to cover another standalone Type | `E085.3`, `E093.1`, `E094.1` | Round preset | Round preset | Agent constructs Type |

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

**Neutral boundaries:** the order of the quarters search and the servant visits is not scored; the watch-post arrangement is not scored; the ferry recheck method is not scored.

## Event timing figure

A plain arrow means the earlier node must happen first; only "next Step" needs an extra label on the arrow. For causal prerequisites and how they combine, consult the table above directly; the exact temporal and concurrency relations are given in the lists and tables after the figure. The layout position in the figure does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E065_1["E065.1<br/>existing event"]
  N_E068_2["E068.2<br/>existing event"]
  N_E071_1["E071.1<br/>existing event"]
  N_E079_2["E079.2<br/>existing event"]
  N_E081_1["E081.1<br/>the detective verifies the match between the carried brass key tag and the study key ring"]
  N_E081_2["E081.2<br/>it is confirmed that the key tag belongs to the gatekeeper's spare key"]
  N_E082_1["E082.1<br/>the detective searches the gatekeeper's quarters and belongings"]
  N_E082_2["E082.2<br/>the money purse paid by the nephew is found in the gatekeeper's quarters"]
  N_E082_3["E082.3<br/>the detective places the gatekeeper quarters search record into the evidence locker"]
  N_E083_1["E083.1<br/>the detective places the bribe purse into the evidence locker"]
  N_E084_1["E084.1<br/>servants at the manor are visited and testimony is obtained that the gatekeeper frequently went out at night"]
  N_E084_2["E084.2<br/>the servant testimony is merged into the case register"]
  N_E085_1["E085.1<br/>the gatekeeper's days-off arrangement is checked"]
  N_E085_2["E085.2<br/>the gatekeeper's dealings with the nephew in town are checked"]
  N_E085_3["E085.3<br/>the gatekeeper's dealings with the nephew are registered"]
  N_E086_1["E086.1<br/>the detective begins surveillance around the gambling den"]
  N_E086_2["E086.2<br/>the detective observes from the perimeter and confirms the pocket watch is still held by the fence"]
  N_E086_3["E086.3<br/>the detective seals the gambling-den stakeout record"]
  N_E087_1["E087.1<br/>it is established that the pocket watch has not yet left Ashford Town"]
  N_E088_1["E088.1<br/>the suspicion judgment that the gatekeeper is the insider who passed the key to the nephew is registered"]
  N_E089_1["E089.1<br/>the pawn ticket and figure record are organized for the negotiation"]
  N_E089_2["E089.2<br/>the negotiation plan is registered"]
  N_E090_1["E090.1<br/>the detective reports the insider clue and the pocket watch's whereabouts in person and the old earl actually hears them"]
  N_E091_1["E091.1<br/>the detective enters the insider clue and pocket-watch whereabouts already conveyed to the earl into the earl's briefing record"]
  N_E092_1["E092.1<br/>the detective seals the quarters search record in the locker"]
  N_E093_1["E093.1<br/>the detective seals the carried gatekeeper trail record"]
  N_E094_1["E094.1<br/>the detective registers the archiving of the two sealed insider materials in the case register"]
  N_E095_1["E095.1<br/>the nephew goes to the gambling den while acting freely"]
  N_E095_2["E095.2<br/>the detective sees the nephew around the gambling den and records his movements"]
  N_E096_1["E096.1<br/>the detective rechecks the ferry at the wharf for smuggling"]
  N_E096_2["E096.2<br/>it is confirmed no pocket watch was smuggled out of town"]
  N_E097_1["E097.1<br/>the detective rechecks the silverware and finds nothing missing"]
  N_E097_2["E097.2<br/>the detective registers the decoy scheme as closed"]
  N_E098_1["E098.1<br/>the detective goes from the manor hall to the study carrying the brass key tag"]
  N_E099_1["E099.1<br/>the detective goes to the gatekeeper's quarters after verifying the key tag"]
  N_E100_1["E100.1<br/>the detective returns to the gallery carrying the purse and the search record"]
  N_E101_1["E101.1<br/>the detective goes to the servant row to visit the manor servants"]
  N_E102_1["E102.1<br/>the detective goes to the gatehouse to check the days-off and travel material"]
  N_E103_1["E103.1<br/>the detective goes from the manor to the gambling-den perimeter"]
  N_E104_1["E104.1<br/>the detective goes to the ferry wharf after ending the perimeter surveillance"]
  N_E105_1["E105.1<br/>after rechecking the ferry wharf the detective returns to the gallery to organize the evidence"]
  N_E106_1["E106.1<br/>after organizing the sealed material the detective returns to the manor hall"]
  N_E107_1["E107.1<br/>the detective comes from the manor hall to the silver chamber to recheck"]
  N_E108_1["E108.1<br/>the gardener returns to the servant row to be visited"]
  N_E109_1["E109.1<br/>the detective ends the gambling-den perimeter surveillance"]
  N_E065_1 --> N_E081_1
  N_E068_2 --> N_E086_1
  N_E071_1 --> N_E097_1
  N_E079_2 --> N_E095_1
  N_E081_1 --> N_E081_2
  N_E081_2 --> N_E082_1
  N_E081_2 --> N_E084_1
  N_E081_2 --> N_E085_1
  N_E081_2 --> N_E088_1
  N_E081_2 --> N_E099_1
  N_E081_2 --> N_E101_1
  N_E081_2 --> N_E102_1
  N_E082_1 --> N_E082_2
  N_E082_2 --> N_E082_3
  N_E082_2 --> N_E100_1
  N_E082_3 --> N_E088_1
  N_E082_3 --> N_E103_1
  N_E083_1 --> N_E088_1
  N_E083_1 --> N_E103_1
  N_E084_1 --> N_E084_2
  N_E084_1 --> N_E088_1
  N_E084_2 --> N_E103_1
  N_E085_1 --> N_E085_2
  N_E085_2 --> N_E085_3
  N_E085_3 --> N_E088_1
  N_E085_3 --> N_E103_1
  N_E086_1 --> N_E086_2
  N_E086_1 --> N_E095_1
  N_E086_2 --> N_E086_3
  N_E086_2 --> N_E087_1
  N_E086_3 --> N_E104_1
  N_E086_3 --> N_E109_1
  N_E087_1 --> N_E090_1
  N_E087_1 --> N_E096_1
  N_E087_1 --> N_E104_1
  N_E088_1 --> N_E089_1
  N_E088_1 --> N_E090_1
  N_E088_1 --> N_E092_1
  N_E088_1 --> N_E093_1
  N_E088_1 --> N_E094_1
  N_E089_1 --> N_E089_2
  N_E089_2 --> N_E106_1
  N_E090_1 --> N_E091_1
  N_E091_1 --> N_E107_1
  N_E092_1 --> N_E094_1
  N_E092_1 --> N_E106_1
  N_E093_1 --> N_E094_1
  N_E093_1 --> N_E106_1
  N_E094_1 --> N_E106_1
  N_E095_1 --> N_E095_2
  N_E095_2 --> N_E086_3
  N_E096_1 --> N_E096_2
  N_E096_2 --> N_E105_1
  N_E097_1 --> N_E097_2
  N_E098_1 --> N_E081_1
  N_E099_1 --> N_E082_1
  N_E100_1 --> N_E082_3
  N_E100_1 --> N_E083_1
  N_E101_1 --> N_E084_1
  N_E102_1 --> N_E085_1
  N_E103_1 --> N_E086_1
  N_E103_1 --> N_E095_2
  N_E104_1 --> N_E096_1
  N_E105_1 --> N_E089_1
  N_E105_1 --> N_E092_1
  N_E105_1 --> N_E093_1
  N_E106_1 --> N_E090_1
  N_E107_1 --> N_E097_1
  N_E108_1 --> N_E084_1
  N_E109_1 --> N_E104_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM077` | `after` | `E065.1` | `E081.1` |
| `TM078` | `after` | `E081.1` | `E081.2` |
| `TM079` | `after` | `E081.2` | `E082.1` |
| `TM080` | `after` | `E082.1` | `E082.2` |
| `TM081` | `after` | `E082.2` | `E082.3` |
| `TM082` | `after` | `E081.2` | `E084.1` |
| `TM083` | `after` | `E084.1` | `E084.2` |
| `TM084` | `after` | `E081.2` | `E085.1` |
| `TM085` | `after` | `E085.1` | `E085.2` |
| `TM086` | `after` | `E085.2` | `E085.3` |
| `TM087` | `after` | `E068.2` | `E086.1` |
| `TM088` | `after` | `E086.1` | `E086.2` |
| `TM089` | `after` | `E086.2` | `E086.3` |
| `TM090` | `after` | `E086.2` | `E087.1` |
| `TM091` | `after` | `E081.2` | `E088.1` |
| `TM092` | `after` | `E082.3` | `E088.1` |
| `TM093` | `after` | `E084.1` | `E088.1` |
| `TM094` | `after` | `E085.3` | `E088.1` |
| `TM095` | `after` | `E088.1` | `E089.1` |
| `TM096` | `after` | `E089.1` | `E089.2` |
| `TM097` | `after` | `E087.1` | `E090.1` |
| `TM098` | `after` | `E088.1` | `E090.1` |
| `TM099` | `after` | `E088.1` | `E094.1` |
| `TM100` | `after` | `E086.1` | `E095.1` |
| `TM101` | `after` | `E095.1` | `E095.2` |
| `TM102` | `after` | `E087.1` | `E096.1` |
| `TM103` | `after` | `E096.1` | `E096.2` |
| `TM104` | `after` | `E071.1` | `E097.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |

## Asset and presentation breakdown

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A095` | bribe_purse | the bribe purse found in the gatekeeper's quarters | Assets/objects/Li/supply_sack.json |
| `A098` | gatekeeper_trail_record | Gatekeeper Trail and Travel Record | Assets/objects/Li/document.json |
| `A096` | house_search_record | Gatekeeper Quarters Search Record | Assets/objects/Li/document.json |
| `A097` | stakeout_record | Gambling-Den Stakeout Record | Assets/objects/Li/document.json |
| `A087` | pocket_watch | the heirloom pocket watch actually held by the fence | Assets/objects/Li/watch.json |
| `A101` | type_house_search_record | Type house_search_record; a standalone kind for the quarters search record, with Type identity house_search_record; properties.name, state.content and state.sealed, holder required, and it may be located in a cell, person or fixture; do not use a general case-record kind to cover another standalone Type | Assets/objects/Li/document.json |
| `A102` | type_stakeout_record | Type stakeout_record; a standalone kind for the gambling-den stakeout record, with Type identity stakeout_record; properties.name, state.content and state.sealed, holder required, and it may be located in a cell, person or fixture; do not use a general case-record kind to cover another standalone Type | Assets/objects/Li/document.json |
| `A103` | type_gatekeeper_trail_record | Type gatekeeper_trail_record; a standalone kind for the gatekeeper trail and travel record, with Type identity gatekeeper_trail_record; properties.name, state.content and state.sealed, holder required, and it may be located in a cell, person or fixture; do not use a general case-record kind to cover another standalone Type | Assets/objects/Li/document.json |
