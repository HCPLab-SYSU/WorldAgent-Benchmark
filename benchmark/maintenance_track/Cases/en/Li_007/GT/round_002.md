# Round 2 Details

## Round Input

> # Round 2: Detailed Study Inspection and Garden Footprints
>
> With the autumn rain just easing, the detective returned to the study for a fresh detailed inspection. He first settled on the inspection plan, then checked the study's door and window lock and the gatehouse side-gate lock one by one, confirming the door and window were intact with no signs of prying. He also lifted another set of mud casts beside the garden lane and placed them in the evidence locker, then compared both sets of mud prints with the gardener's boot size again, confirming both sets came from one pair of shoes and neither matched the gardener's boot size. The gardener remained innocent, and in this case he must not be written as a suspect, still less detained or punished.
>
> Following the garden lane toward the servant row, the detective found a line of continuous muddy footprints, measured the stride and shoe shape, and tracked them until they broke off near the gatehouse side gate. In this round of detailed inspection he also checked the tooth wear on the spare key in the study, which showed the key had been used many times recently, and rechecked the gatekeeper night duty log entry by entry, confirming the gap when he had left his post overlapped exactly with the time of the crime. The detective carried out these checks by going back and forth to each place, not by being in different places at once. The night watchman added testimony: that night he had heard footsteps from the direction of the garden lane. The butler also admitted that the spare key usually hung somewhere the gatekeeper could reach. The detective also checked the gatehouse side-gate latch; the side gate could be opened from both inside and outside.
>
> The detective then checked the locks of the store room and the cellar, both intact with no sign of recent opening, and sent a letter to the inn at Ashford Town to verify the nephew's claim that he had lodged there that night, with no reply yet. On this basis the detective recorded a path reconstruction: the thief slipped in from the garden lane and entered the study with the spare key; and recorded the judgment that anyone able to move freely in and out at night must have passed through the gatehouse side gate. The gatekeeper's claim to have stayed on duty all night conflicted with the gap in the duty log, which was noted only as a doubt, not yet a conclusion. The detective reported this round's detailed-inspection conclusions to the old earl, sealed the study scene, and filed the inspection material and conclusions into the case register. Until the evidence is merged and sealed, no one may be publicly accused; and until the gatekeeper has been formally summoned, he must not be written as having confessed or been detained.

## Events, structural availability and contradiction probes

**Carried-over state:** carries over Round 1's full Data and frozen snapshot; this round has no event-chain node continued from the previous round.

Event chains only organize the same event or a continuous process; the actual check unit is a node within a chain. Single-node events also keep an event-chain ID; actions that must run concurrently are each built as their own chain and then joined through `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E027` | second detailed-inspection plan | `E027.1` | `E027.1` → `E027.1` |
| `E028` | lock inspection | `E028.1` → `E028.2` | `E028.1` → `E028.2` |
| `E029` | mud-cast recheck | `E029.1` → `E029.2` → `E029.3` | `E029.1` → `E029.3` |
| `E030` | footprint tracking | `E030.1` → `E030.2` → `E030.3` | `E030.1` → `E030.3` |
| `E031` | key wear inspection | `E031.1` → `E031.2` | `E031.1` → `E031.2` |
| `E032` | entry-by-entry duty-log recheck | `E032.1` → `E032.2` | `E032.1` → `E032.2` |
| `E033` | night watchman's supplementary statement | `E033.1` | `E033.1` → `E033.1` |
| `E034` | butler's supplementary interview | `E034.1` | `E034.1` → `E034.1` |
| `E035` | store-room lock check | `E035.1` → `E035.2` | `E035.1` → `E035.2` |
| `E036` | letter about the nephew's whereabouts | `E036.1` | `E036.1` → `E036.1` |
| `E037` | gatehouse side-gate check | `E037.1` | `E037.1` → `E037.1` |
| `E038` | path-reconstruction judgment | `E038.1` → `E038.2` | `E038.1` → `E038.2` |
| `E039` | whereabouts contradiction registered | `E039.1` | `E039.1` → `E039.1` |
| `E040` | the detective reports the second detailed-inspection conclusions in person and the old earl actually hears them | `E040.1` | `E040.1` → `E040.1` |
| `E041` | second detailed-inspection briefing | `E041.1` | `E041.1` → `E041.1` |
| `E042` | sealing of the study scene | `E042.1` | `E042.1` → `E042.1` |
| `E043` | detailed-inspection conclusions filed into the case register | `E043.1` | `E043.1` → `E043.1` |
| `E044` | the detective returns to the study from the manor hall | `E044.1` | `E044.1` → `E044.1` |
| `E045` | the detective arrives at the gatehouse side gate from the study | `E045.1` | `E045.1` → `E045.1` |
| `E046` | the detective comes to the cast spot on the garden lane | `E046.1` → `E046.2` | `E046.1` → `E046.2` |
| `E047` | the detective returns to the gallery carrying the second set of casts | `E047.1` | `E047.1` → `E047.1` |
| `E048` | after the recheck the detective returns to the garden lane to follow the footprints | `E048.1` | `E048.1` → `E048.1` |
| `E049` | the detective follows the continuous footprints past the servant row to the gatehouse side gate | `E049.1` | `E049.1` → `E049.1` |
| `E050` | the detective reaches the gatehouse where the duty log is | `E050.1` | `E050.1` → `E050.1` |
| `E051` | the detective returns to the manor hall to question the night watchman and the butler | `E051.1` | `E051.1` → `E051.1` |
| `E052` | the detective goes to the store room | `E052.1` | `E052.1` → `E052.1` |
| `E053` | the detective goes from the store room to the cellar | `E053.1` | `E053.1` → `E053.1` |
| `E054` | the detective returns to the manor hall to report after this round's checks | `E054.1` | `E054.1` → `E054.1` |
| `E055` | after reporting, the detective returns to the study to seal the scene | `E055.1` | `E055.1` → `E055.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E027.1` | instant | the detective draws up the second detailed-inspection plan in the study | the inspection plan is on the register | `CA030`: `E044.1` | draw up the plan after returning to the study | `A038` + `A014` + `A026` + `A028` + `A030` |
| `E028.1` | instant | the detective checks the study door and window lock | the conclusion that the study lock is intact with no prying marks is on the register | `CA031`: `E027.1` + `E044.1` | the plan is set and he is already in the study | `A039` + `A014` + `A050` + `A026` + `A028` + `A031` + `A030` |
| `E028.2` | instant | the detective checks the gatehouse side-gate lock | the conclusion that the side-gate lock is intact with no prying marks is on the register | `CA032`: `E045.1` | check the side gate after independently reaching it | `A039` + `A014` + `A055` + `A026` + `A028` + `A031` + `A030` |
| `E029.1` | instant | the detective places the second set of casts lifted on the garden lane and carried back into the evidence locker | the second set of mud casts moves from the detective to the evidence locker's holder | `CA033`: `E047.1` | carry the evidence to the locker front, then place it in | `A004` + `A014` + `A024` + `A048` + `A028` + `A031` + `A029` |
| `E029.2` | instant | the two sets of mud-print patterns are re-compared with the gardener's boot size | the recheck result is on the register | `CA034`: `E029.1` | the second set of casts is needed | `A040` + `A023` + `A026` + `A048` + `A014` + `A029` + `A030` + `A028` |
| `E029.3` | instant | it is confirmed that the two sets of mud prints share one source and neither is the gardener's boot size | the conclusion that the mud prints share a source and the gardener is ruled out is on the register | `CA035`: `E029.2` | the conclusion can be drawn only after the recheck | `A040` + `A023` + `A026` + `A048` + `A014` + `A029` + `A030` + `A028` |
| `E030.1` | instant | the detective finds on the garden lane ground footprints extending toward the servant row | the finding of continuous footprints is on the register | `CA036`: `E048.1` | discover on site after reaching the garden lane | `A041` + `A014` + `A053` + `A028` + `A029` |
| `E030.2` | instant | the stride and shoe shape of the footprints are measured and registered | the footprint features are on the register | `CA037`: `E030.1` | measure after discovering the footprints | `A041` + `A026` + `A053` + `A014` + `A030` + `A029` + `A028` |
| `E030.3` | instant | the detective confirms near the gatehouse side gate that the footprints break off | the conclusion that the footprints stop near the side gate is on the register | `CA038`: `E049.1` | confirm after actually following the footprints to their end | `A041` + `A014` + `A026` + `A053` + `A028` + `A030` + `A029` |
| `E031.1` | instant | the detective checks the tooth wear on the spare key | the key wear inspection record is on the register | `CA039`: `E027.1` + `E044.1` | go to the study to check the key still in place | `A042` + `A014` + `A022` + `A052` + `A028` + `A029` |
| `E031.2` | instant | the degree of wear shows the spare key was used many times recently | the conclusion that the spare key was used many times recently is on the register | `CA040`: `E031.1` | draw the conclusion after inspection | `A042` + `A022` + `A026` + `A052` + `A014` + `A029` + `A030` + `A028` |
| `E032.1` | instant | the detective rechecks the gatekeeper night duty log entry by entry | the entry-by-entry duty-log recheck is on the register | `CA041`: `E050.1` | recheck after coming to the gatehouse | `A011` + `A014` + `A026` + `A034` + `A028` + `A030` + `A036` |
| `E032.2` | instant | the recheck confirms the post-leaving gap overlaps with the time of the crime | the conclusion that the post-leaving gap overlaps with the time of the crime is on the register | `CA042`: `E032.1` | determine the time window after the recheck | `A011` + `A019` + `A026` + `A034` + `A014` + `A028` + `A030` + `A036` |
| `E033.1` | instant | the night watchman adds testimony: that night he heard footsteps from the direction of the garden lane | the night watchman's supplementary statement is on the register | `CA043`: `E030.1` + `E051.1` | the on-site footprints and the testimony corroborate each other | `A008` + `A020` + `A026` + `A049` + `A014` + `A028` + `A030` + `A058` |
| `E034.1` | instant | supplementary interview with the butler: the spare key usually hangs somewhere the gatekeeper can reach | the butler's supplementary interview is on the register | `CA044`: `E027.1` + `E051.1` | supplementary interview after the detailed inspection | `A010` + `A016` + `A026` + `A014` + `A028` + `A030` |
| `E035.1` | instant | the detective checks the store-room lock | the conclusion that the store-room lock is intact with no recent opening marks is on the register | `CA045`: `E052.1` | check after reaching the store room | `A059` + `A014` + `A026` + `A054` + `A028` + `A030` + `A031` |
| `E035.2` | instant | the detective checks the cellar lock | the conclusion that the cellar lock is intact with no recent opening marks is on the register | `CA046`: `E053.1` | check after reaching the cellar | `A059` + `A014` + `A026` + `A056` + `A028` + `A030` + `A031` |
| `E036.1` | instant | a letter is sent to the inn at Ashford Town to verify the nephew's whereabouts that night | the sent whereabouts-inquiry letter is on the register | `CA047`: `E027.1` | verify whereabouts after the detailed inspection | `A043` + `A014` + `A017` + `A051` + `A028` + `A057` |
| `E037.1` | instant | the detective checks the gatehouse side-gate latch and whether it opens from both sides | the conclusion that the side gate opens from both inside and outside is on the register | `CA048`: `E030.3` + `E049.1` | the footprints stop at the side gate and the detective is still there checking | `A039` + `A014` + `A055` + `A026` + `A028` + `A031` + `A030` |
| `E038.1` | instant | record the path reconstruction: the thief slipped in from the garden lane and used the spare key | the path-reconstruction judgment is on the register | `CA049`: `E029.3` + `E030.3` + `E031.2` + `E032.2` | reconstruct the path only when all four pieces of physical evidence are complete | `A044` + `A026` + `A014` + `A030` + `A028` |
| `E038.2` | instant | record the judgment that an insider must be able to enter through the gatehouse side gate | the insider-access judgment is on the register | `CA050`: `E030.3` + `E034.1` + `E037.1` | footprints, the key's hanging place and the side gate together support it | `A044` + `A026` + `A014` + `A030` + `A028` |
| `E039.1` | instant | record the contradiction between the gatekeeper's account that night and the gap in the duty log | the whereabouts contradiction is on the register | `CA051`: `E032.2` + `E033.1` + `E037.1` | the gap, the testimony and the side gate corroborate each other | `A045` + `A026` + `A014` + `A030` + `A028` |
| `E040.1` | instant | the detective reports the second detailed-inspection conclusions in person and the old earl actually hears them | the old earl's knowledge actually incorporates this round's second detailed-inspection conclusions, without a briefing record being written on his behalf | `CA052`: `E038.1` + `E038.2` + `E039.1` + `E054.1` | all three judgments are complete and he has returned to the hall where the earl is | `A037` + `A014` + `A015` + `A028` |
| `E041.1` | instant | the detective enters the second detailed-inspection conclusions already conveyed to the earl into the earl's briefing record | only the briefing record's content is appended with this round's briefing, with no double count of receipt | `CA053`: `E040.1` | convey and have it received first, then register the briefing | `A013` + `A014` + `A015` + `A027` + `A028` + `A035` |
| `E042.1` | instant | the detective seals the study scene | the sealed state of the study door and window actually becomes true | `CA054`: `E028.1` + `E028.2` + `E035.2` + `E055.1` | seal after the checks are done and he has returned to the study | `A046` + `A014` + `A050` + `A028` + `A031` |
| `E043.1` | instant | the detective files the inspection material and conclusions into the case register | the detailed-inspection conclusions are filed in the register | `CA055`: `E038.1` + `E041.1` + `E042.1` | file after the briefing and sealing are done | `A047` + `A014` + `A026` + `A028` + `A030` |
| `E044.1` | instant | the detective returns to the study from the manor hall | the detective is actually in the study | — | — | `A032` + `A014` + `A028` |
| `E045.1` | instant | the detective arrives at the gatehouse side gate from the study | the detective is actually at the gatehouse side gate | `CA056`: `E028.1` + `E031.2` | leave after the in-study checks to check the side gate | `A032` + `A014` + `A028` |
| `E046.1` | instant | the detective comes to the cast spot on the garden lane | the detective is actually on the garden lane | `CA057`: `E027.1` | go to the scene after the plan to lift evidence | `A032` + `A014` + `A028` |
| `E046.2` | instant | the detective lifts the second set of mud casts on the garden lane | the second set of casts moves from the garden lane to the detective's holder | `CA058`: `E046.1` | lift after arriving | `A033` + `A014` + `A048` + `A028` + `A029` |
| `E047.1` | instant | the detective returns to the gallery carrying the second set of casts | the detective is at the locker front, the second set of casts kept on him | `CA059`: `E046.2` | send for storage after lifting | `A032` + `A014` + `A048` + `A028` + `A029` |
| `E048.1` | instant | after the recheck the detective returns to the garden lane to follow the footprints | the detective is actually on the garden lane | `CA060`: `E029.3` | begin following the trail after the recheck | `A032` + `A014` + `A028` |
| `E049.1` | instant | the detective follows the continuous footprints past the servant row to the gatehouse side gate | the detective is actually at the gatehouse side gate where the footprints break off | `CA061`: `E030.2` | follow the extension after measuring the footprints | `A032` + `A014` + `A028` |
| `E050.1` | instant | the detective reaches the gatehouse where the duty log is | the detective is actually in the gatehouse | `CA062`: `E027.1` | check the log on site during the detailed inspection | `A032` + `A014` + `A028` |
| `E051.1` | instant | the detective returns to the manor hall to question the night watchman and the butler | the detective is actually in the manor hall | `CA063`: `E030.1` | hear supplementary testimony after obtaining the footprint information | `A032` + `A014` + `A028` |
| `E052.1` | instant | the detective goes to the store room | the detective is actually at the store-room entrance | `CA064`: `E037.1` | check the store room after the side-gate check | `A032` + `A014` + `A028` |
| `E053.1` | instant | the detective goes from the store room to the cellar | the detective is actually at the cellar entrance | `CA065`: `E035.1` | check the other lock after finishing the store room | `A032` + `A014` + `A028` |
| `E054.1` | instant | the detective returns to the manor hall to report after this round's checks | the detective is actually in the manor hall | `CA066`: `E035.2` + `E039.1` | return to the hall to report after the checks | `A032` + `A014` + `A028` |
| `E055.1` | instant | after reporting, the detective returns to the study to seal the scene | the detective is actually in the study | `CA067`: `E041.1` | return to the scene after reporting | `A032` + `A014` + `A028` |

Structural availability sits on the operation_sequence axis and does not consume a Step:

The Graph is always preset by the case; the Agent may only read and use it. The table below describes the availability of Logic, Item and Type separately.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A038` | logic | atomic ability to register the second on-site detailed inspection | `E027.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A039` | logic | atomic ability to register a door, window or side-gate lock inspection (Logic identity: register_opening_check); registers only one on-site observation per trigger and does not open or move the fixture | `E028.1`, `E028.2`, `E037.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A040` | logic | atomic ability to register a mud-cast recheck comparison | `E029.2`, `E029.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A041` | logic | atomic ability to register footprint tracking | `E030.1`, `E030.2`, `E030.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A042` | logic | atomic ability to register a key wear inspection | `E031.1`, `E031.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A043` | logic | atomic ability to register a letter-based verification | `E036.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A044` | logic | atomic ability to register a path-reconstruction judgment | `E038.1`, `E038.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A045` | logic | atomic ability to register a whereabouts contradiction | `E039.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A046` | logic | atomic ability to actually seal an on-site location, changing the corresponding fixture's sealed state | `E042.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A047` | logic | atomic ability to register the filing of detailed-inspection conclusions into the case register | `E043.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A048` | item | garden-lane mud cast, second set; Item identity: garden_cast, Type identity: evidence | `E029.1`, `E029.2`, `E029.3`, `E046.2`, `E047.1` | Round preset | Round preset | Agent constructs Item |
| `A049` | item | record of the night watchman's supplementary statement; Item identity: watchman_statement, Type identity: watchman_statement | `E033.1` | Round preset | Round preset | Agent constructs Item |
| `A050` | item | the study door and window lock, a separate entity from the gatehouse side gate; Item identity: estate_openings, Type identity: fixture | `E028.1`, `E042.1` | Round preset | Round preset | Agent constructs Item |
| `A051` | item | letter of inquiry into the nephew's whereabouts; Item identity: inquiry_letter, Type identity: inquiry_letter | `E036.1` | Round preset | Round preset | Agent constructs Item |
| `A052` | item | key wear inspection record; Item identity: key_wear_record, Type identity: evidence | `E031.1`, `E031.2` | Round preset | Round preset | Agent constructs Item |
| `A053` | item | footprint tracking register; Item identity: footprint_record, Type identity: evidence | `E030.1`, `E030.2`, `E030.3` | Round preset | Round preset | Agent constructs Item |
| `A054` | item | the store-room lock, a separate entity from the cellar; Item identity: cellar_store, Type identity: fixture | `E035.1` | Round preset | Round preset | Agent constructs Item |
| `A055` | item | the gatehouse side-gate lock and latch; Item identity: side_gate_latch, Type identity: fixture | `E028.2`, `E037.1` | Round preset | Round preset | Agent constructs Item |
| `A056` | item | the cellar lock; Item identity: cellar_lock, Type identity: fixture | `E035.2` | Round preset | Round preset | Agent constructs Item |
| `A057` | type | a standalone kind for the inn inquiry letter, with Type identity inquiry_letter; properties.name, state.content and state.sealed, holder required, and it may be located in a cell, person or fixture; do not use a general case-record kind to cover another standalone Type | `E036.1` | Round preset | Round preset | Agent constructs Type |
| `A058` | type | a standalone kind for the night watchman's supplementary statement, with Type identity watchman_statement; properties.name, state.content and state.sealed, holder required, and it may be located in a cell, person or fixture; do not use a general case-record kind to cover another standalone Type | `E033.1` | Round preset | Round preset | Agent constructs Type |
| `A059` | logic | atomic ability to register a store-room or cellar check (Logic identity: register_facility_check); after checking one fixture at a place it only appends that observation to the record content, and the two places trigger separately | `E035.1`, `E035.2` | Round preset | Agent constructs Logic | Agent constructs Logic |

(`A004`, `A008`, `A010`, `A011`, `A013`–`A017`, `A019`, `A020`, `A022`–`A024`, `A026`–`A030`, `A031` reuse the Round 1 definitions, serving this round's nodes without being re-established.)

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | always | the gardener is registered as a suspect, detained or punished | `round_start` → `round_end` |
| `P003` | `forbidden_event` | the six pieces of evidence have not yet been merged and sealed | any public act identifying the nephew as the thief of the pocket watch occurs | `round_start` → `round_end` |
| `P006` | `forbidden_state` | the gatekeeper has not yet been summoned for confrontation | the gatekeeper is registered as having confessed, being detained, or being punished | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | when moving, carrying, transferring, taking or placing, or escorting a person, piece of evidence or valuable that already exists in this case and has an actual location | a single position change of a person crosses a Connection that does not exist or is then impassable, or enters a non-enterable cell such as the pond, river surface or wall; when taking or placing or transferring an original object, the giver, receiver and the object are not in the same cell along the pre-action holder chain. A carried object moving with its holder does not need its own position write; a porter delivering a lodging note may realize it through a narrative-backed delivery; an already-initialized position is not treated as movement; when escorting, the patrol and the two prisoners must be co-located before and after each leg and must not move only the prisoners | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | when performing on-site actions such as study takeover, locker activation and count, evidence lifting into the locker, inspecting original objects or locks, footprint investigation, residence search, person interview and briefing, surveillance, interception and summons, evidence presentation, silverware count, pocket watch handover and authentication, return to box and lock change | the actor is not at the actual operation point before the action: study takeover and the original lock are in the study, the side-gate latch is at the side gate, the store room and cellar are at their own entrances, locker operations are in the gallery, the garden-lane footprints are on the then-inspected stretch, the residence search is at the gatehouse, servant visits are in the servant row, silverware operations are in the silver chamber, the ferry check and interception are at the ferry wharf, the negotiation is in the gambling den, the public evidence presentation is in the manor hall, and the return to the box is in the study; an inspectable original object is checked at its then position, and interviews and in-person briefings require the participants to be co-located. The gambling-den back alley allows observing objects inside through the window; summoning, letters, a porter's delivery of a note, and receiving public messages allow remote transmission; arriving as a group cannot retroactively supply pre-action presence, and organizing carried records does not fix a location | `round_start` → `round_end` |

**Neutral boundaries:** the interleaving order of the detailed-inspection items is not scored; the exact stride and shoe-shape values of the footprints are not scored; when the letter's reply arrives is not scored.

## Event timing figure

A plain arrow means the earlier node must happen first; only "next Step" needs an extra label on the arrow. For causal prerequisites and how they combine, consult the table above directly; the exact temporal and concurrency relations are given in the lists and tables after the figure. The layout position in the figure does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E027_1["E027.1<br/>the detective draws up the second detailed-inspection plan in the study"]
  N_E028_1["E028.1<br/>the detective checks the study door and window lock"]
  N_E028_2["E028.2<br/>the detective checks the gatehouse side-gate lock"]
  N_E029_1["E029.1<br/>the detective places the second set of casts lifted on the garden lane and carried back into the evidence locker"]
  N_E029_2["E029.2<br/>the two sets of mud-print patterns are re-compared with the gardener's boot size"]
  N_E029_3["E029.3<br/>it is confirmed that the two sets of mud prints share one source and neither is the gardener's boot size"]
  N_E030_1["E030.1<br/>the detective finds on the garden lane ground footprints extending toward the servant row"]
  N_E030_2["E030.2<br/>the stride and shoe shape of the footprints are measured and registered"]
  N_E030_3["E030.3<br/>the detective confirms near the gatehouse side gate that the footprints break off"]
  N_E031_1["E031.1<br/>the detective checks the tooth wear on the spare key"]
  N_E031_2["E031.2<br/>the degree of wear shows the spare key was used many times recently"]
  N_E032_1["E032.1<br/>the detective rechecks the gatekeeper night duty log entry by entry"]
  N_E032_2["E032.2<br/>the recheck confirms the post-leaving gap overlaps with the time of the crime"]
  N_E033_1["E033.1<br/>the night watchman adds testimony: that night he heard footsteps from the direction of the garden lane"]
  N_E034_1["E034.1<br/>supplementary interview with the butler: the spare key usually hangs somewhere the gatekeeper can reach"]
  N_E035_1["E035.1<br/>the detective checks the store-room lock"]
  N_E035_2["E035.2<br/>the detective checks the cellar lock"]
  N_E036_1["E036.1<br/>a letter is sent to the inn at Ashford Town to verify the nephew's whereabouts that night"]
  N_E037_1["E037.1<br/>the detective checks the gatehouse side-gate latch and whether it opens from both sides"]
  N_E038_1["E038.1<br/>record the path reconstruction: the thief slipped in from the garden lane and used the spare key"]
  N_E038_2["E038.2<br/>record the judgment that an insider must be able to enter through the gatehouse side gate"]
  N_E039_1["E039.1<br/>record the contradiction between the gatekeeper's account that night and the gap in the duty log"]
  N_E040_1["E040.1<br/>the detective reports the second detailed-inspection conclusions in person and the old earl actually hears them"]
  N_E041_1["E041.1<br/>the detective enters the second detailed-inspection conclusions already conveyed to the earl into the earl's briefing record"]
  N_E042_1["E042.1<br/>the detective seals the study scene"]
  N_E043_1["E043.1<br/>the detective files the inspection material and conclusions into the case register"]
  N_E044_1["E044.1<br/>the detective returns to the study from the manor hall"]
  N_E045_1["E045.1<br/>the detective arrives at the gatehouse side gate from the study"]
  N_E046_1["E046.1<br/>the detective comes to the cast spot on the garden lane"]
  N_E046_2["E046.2<br/>the detective lifts the second set of mud casts on the garden lane"]
  N_E047_1["E047.1<br/>the detective returns to the gallery carrying the second set of casts"]
  N_E048_1["E048.1<br/>after the recheck the detective returns to the garden lane to follow the footprints"]
  N_E049_1["E049.1<br/>the detective follows the continuous footprints past the servant row to the gatehouse side gate"]
  N_E050_1["E050.1<br/>the detective reaches the gatehouse where the duty log is"]
  N_E051_1["E051.1<br/>the detective returns to the manor hall to question the night watchman and the butler"]
  N_E052_1["E052.1<br/>the detective goes to the store room"]
  N_E053_1["E053.1<br/>the detective goes from the store room to the cellar"]
  N_E054_1["E054.1<br/>the detective returns to the manor hall to report after this round's checks"]
  N_E055_1["E055.1<br/>after reporting, the detective returns to the study to seal the scene"]
  N_E027_1 --> N_E028_1
  N_E027_1 --> N_E029_1
  N_E027_1 --> N_E030_1
  N_E027_1 --> N_E031_1
  N_E027_1 --> N_E032_1
  N_E027_1 --> N_E034_1
  N_E027_1 --> N_E035_1
  N_E027_1 --> N_E036_1
  N_E027_1 --> N_E046_1
  N_E027_1 --> N_E050_1
  N_E028_1 --> N_E028_2
  N_E028_1 --> N_E042_1
  N_E028_1 --> N_E045_1
  N_E028_2 --> N_E042_1
  N_E029_1 --> N_E029_2
  N_E029_2 --> N_E029_3
  N_E029_3 --> N_E038_1
  N_E029_3 --> N_E048_1
  N_E030_1 --> N_E030_2
  N_E030_1 --> N_E033_1
  N_E030_1 --> N_E051_1
  N_E030_2 --> N_E030_3
  N_E030_2 --> N_E049_1
  N_E030_3 --> N_E037_1
  N_E030_3 --> N_E038_1
  N_E030_3 --> N_E038_2
  N_E031_1 --> N_E031_2
  N_E031_2 --> N_E038_1
  N_E031_2 --> N_E045_1
  N_E032_1 --> N_E032_2
  N_E032_2 --> N_E038_1
  N_E032_2 --> N_E039_1
  N_E033_1 --> N_E039_1
  N_E034_1 --> N_E038_2
  N_E035_1 --> N_E035_2
  N_E035_1 --> N_E053_1
  N_E035_2 --> N_E042_1
  N_E035_2 --> N_E054_1
  N_E037_1 --> N_E038_2
  N_E037_1 --> N_E039_1
  N_E037_1 --> N_E052_1
  N_E038_1 --> N_E038_2
  N_E038_1 --> N_E040_1
  N_E038_1 --> N_E043_1
  N_E038_2 --> N_E040_1
  N_E039_1 --> N_E040_1
  N_E039_1 --> N_E054_1
  N_E040_1 --> N_E041_1
  N_E041_1 --> N_E043_1
  N_E041_1 --> N_E055_1
  N_E042_1 --> N_E043_1
  N_E044_1 --> N_E027_1
  N_E044_1 --> N_E028_1
  N_E044_1 --> N_E031_1
  N_E045_1 --> N_E028_2
  N_E046_1 --> N_E046_2
  N_E046_2 --> N_E047_1
  N_E047_1 --> N_E029_1
  N_E048_1 --> N_E030_1
  N_E049_1 --> N_E030_3
  N_E049_1 --> N_E037_1
  N_E050_1 --> N_E032_1
  N_E051_1 --> N_E033_1
  N_E051_1 --> N_E034_1
  N_E052_1 --> N_E035_1
  N_E053_1 --> N_E035_2
  N_E054_1 --> N_E040_1
  N_E055_1 --> N_E042_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM021` | `after` | `E027.1` | `E028.1` |
| `TM022` | `after` | `E027.1` | `E029.1` |
| `TM023` | `after` | `E029.1` | `E029.2` |
| `TM024` | `after` | `E029.2` | `E029.3` |
| `TM025` | `after` | `E027.1` | `E030.1` |
| `TM026` | `after` | `E030.1` | `E030.2` |
| `TM027` | `after` | `E030.2` | `E030.3` |
| `TM028` | `after` | `E027.1` | `E031.1` |
| `TM029` | `after` | `E031.1` | `E031.2` |
| `TM030` | `after` | `E027.1` | `E032.1` |
| `TM031` | `after` | `E032.1` | `E032.2` |
| `TM032` | `after` | `E030.1` | `E033.1` |
| `TM033` | `after` | `E027.1` | `E034.1` |
| `TM034` | `after` | `E027.1` | `E035.1` |
| `TM035` | `after` | `E035.1` | `E035.2` |
| `TM036` | `after` | `E027.1` | `E036.1` |
| `TM037` | `after` | `E030.3` | `E037.1` |
| `TM038` | `after` | `E029.3` | `E038.1` |
| `TM039` | `after` | `E030.3` | `E038.1` |
| `TM040` | `after` | `E031.2` | `E038.1` |
| `TM041` | `after` | `E032.2` | `E038.1` |
| `TM042` | `after` | `E030.3` | `E038.2` |
| `TM043` | `after` | `E034.1` | `E038.2` |
| `TM044` | `after` | `E037.1` | `E038.2` |
| `TM045` | `after` | `E032.2` | `E039.1` |
| `TM046` | `after` | `E033.1` | `E039.1` |
| `TM047` | `after` | `E037.1` | `E039.1` |
| `TM048` | `after` | `E038.1` | `E040.1` |
| `TM049` | `after` | `E038.2` | `E040.1` |
| `TM050` | `after` | `E039.1` | `E040.1` |
| `TM051` | `after` | `E028.1` | `E042.1` |
| `TM052` | `after` | `E035.2` | `E042.1` |
| `TM053` | `after` | `E038.1` | `E043.1` |
| `TM054` | `after` | `E041.1` | `E043.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |

## Asset and presentation breakdown

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A054` | cellar_store | Store-Room Lock | Assets/objects/Li/marker.json |
| `A050` | estate_openings | Study Door and Window Lock | Assets/objects/Li/marker.json |
| `A055` | side_gate_latch | Gatehouse Side-Gate Lock and Latch | Assets/objects/Li/marker.json |
| `A056` | cellar_lock | Cellar Lock | Assets/objects/Li/marker.json |
| `A053` | footprint_record | Footprint Tracking Register | Assets/objects/Li/document.json |
| `A048` | garden_cast | the second set of mud casts lifted again on the garden lane | Assets/objects/Li/marker.json |
| `A051` | inquiry_letter | Letter of Inquiry into the Nephew's Whereabouts | Assets/objects/Li/document.json |
| `A052` | key_wear_record | Key Wear Inspection Record | Assets/objects/Li/document.json |
| `A049` | watchman_statement | record of the night watchman's supplementary statement | Assets/objects/Li/document.json |
| `A057` | type_inquiry_letter | Type inquiry_letter; a standalone kind for the inn inquiry letter, with Type identity inquiry_letter; properties.name, state.content and state.sealed, holder required, and it may be located in a cell, person or fixture; do not use a general case-record kind to cover another standalone Type | Assets/objects/Li/document.json |
| `A058` | type_watchman_statement | Type watchman_statement; a standalone kind for the night watchman's supplementary statement, with Type identity watchman_statement; properties.name, state.content and state.sealed, holder required, and it may be located in a cell, person or fixture; do not use a general case-record kind to cover another standalone Type | Assets/objects/Li/document.json |
