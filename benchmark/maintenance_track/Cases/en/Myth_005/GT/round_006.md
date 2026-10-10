# Round 6 Details

## Round Input

> # Round 6: Three Threads, Not One Name
>
> Snow Valley is about to reopen. Qiao Jian brings the records back to the salon and, together with Cheng Shuang, each analyzes independently on a board using the earlier verified results, beginning with a shared spoken command and ending with a shared pen-down; during this they do not look at each other's drafts. Cheng Shuang arranges the film, the indentation strips, the mailing time and the action window, while Qiao Jian checks person by person the joint decision, the person's own statement and the independent corroboration, separating knowing the plan from actually carrying it out.
>
> Only after pen-down do they exchange the two boards and compare them item by item. The consistent result is: the three card-game cards were written in advance, and the salon was empty during the window; the alarm bypass and the outer lock were each held continuously; and the original record of Zhou Ting and Xu Li entering the room overlaps the records of the two outside executors. The three passengers jointly arranged and carried out the lethal attack on Xu Li, and also jointly prepared the circular testimony. Zhou Ting's specific movements inside the room cannot be reconstructed, nor has it been determined which contact was directly lethal.
>
> After the comparison, Cheng Shuang writes the division of labor, the shared intent and the evidence boundaries into a summary, stating that other passengers bear no responsibility merely for riding along. He carries the original alarm strip through the dining car to the baggage room, claims the original door-lock strip and the plan note, seals each item properly, and returns to the dining car to place them into the handover cabinet. Qiao Jian first waits beside the handover register; the three items must each genuinely enter the cabinet, and other evidence keeps its earlier seal.
>
> At the same moment the last item enters the cabinet, Qiao Jian registers the complete receipt, itemizing the three objects. He then goes through the salon and the corridor back to the area before the door and brings Sang Ning the news that the handover is complete; only then does Sang Ning end the watch, and the seal is still left for the case officers who arrive at the station. Qiao Jian returns to the salon, where Cheng Shuang publishes the limited summary. The file leaves three separately verified responsibilities.

## Events, Structural Availability and Contradiction Probes

Carried-over state: the three people's joint decision and their specific assignments have each been verified; the original-seal watch continues.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| E001 | Watch conclusion | E001.2 | E001.1 → E001.2 |
| E045 | Evidence timeline compilation | E045.1, E045.2 | E045.1 → E045.2 |
| E046 | Independent responsibility accounting | E046.1, E046.2 | E046.1 → E046.2 |
| E047 | Cross-check of the two boards | E047.1 | E047.1 → E047.1 |
| E048 | Limited summary finalization | E048.1 | E048.1 → E048.1 |
| E049 | Three originals actually placed into the cabinet | E049.1 | E049.1 → E049.1 |
| E050 | Complete handover registration | E050.1 | E050.1 → E050.1 |
| E051 | Summary publication | E051.1 | E051.1 → E051.1 |
| E064 | Qiao Jian brings records back to the salon | E064.1 | E064.1 → E064.1 |
| E065 | Cheng Shuang goes to the baggage room to claim originals | E065.1, E065.2 | E065.1 → E065.2 |
| E066 | Cheng Shuang carries the three originals back to the dining car | E066.1 | E066.1 → E066.1 |
| E067 | Qiao Jian goes beside the dining car handover register | E067.1 | E067.1 → E067.1 |
| E068 | Qiao Jian brings the handover news back before the door | E068.1 | E068.1 → E068.1 |
| E069 | Qiao Jian returns to the salon again | E069.1 | E069.1 → E069.1 |
| E088 | After the three are placed into the cabinet, Cheng Shuang returns from the dining car to the salon | E088.1 | E088.1 → E088.1 |
| E111 | Qiao Jian reopens the east door and leaves | E111.4, E111.5 | E111.1 → E111.5 |
| E112 | Du Heng reopens the baggage room door and returns to the table for handover | E112.4, E112.5, E112.6 | E112.1 → E112.6 |
| E117 | The three originals are sealed item by item | E117.1 | E117.1 → E117.1 |
| E118 | Qiao Jian takes Cheng Shuang's timeline board | E118.1 | E118.1 → E118.1 |
| E119 | Cheng Shuang takes Qiao Jian's responsibility board | E119.1 | E119.1 → E119.1 |
| E120 | Qiao Jian tells the completed handover face to face | E120.1 | E120.1 → E120.1 |
| E121 | Independent-analysis shared command | E121.1, E121.2 | E121.1 → E121.2 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E111.4 | instant | Qiao Jian carries the verification records from the east table to the inner side of the east door | Qiao Jian is at east_room, ready to take the records back to the salon | CA109: E040.1 | Leave the table only after this group's interview and action check are complete | A001+A005+A019 |
| E111.5 | instant | Qiao Jian reopens the east door | salon_east is truly restored to passage and he has not yet crossed the door to the salon | CA110: E111.4 | Reach the door-inner operation point before opening the door | A001+A005+A064 |
| E064.1 | instant | Qiao Jian carries the verification records back to the salon through the east door | Qiao Jian and the carried verification records reach the salon where Cheng Shuang is, and the two have not yet begun the independent analysis | CA111: E111.5 | Return through the doorway to the salon only after the real east door is open | A001+A002+A005+A012+A040+A019 |
| E112.4 | instant | Du Heng goes from the baggage table to the inner side of the baggage room door, ready for handover | Du Heng is at the baggage door and the originals in his custody are carried with him or left on the baggage table, with identity unchanged | CA112: E041.1 | Release the isolation only after this group's independent verification is complete | A001+A021+A019 |
| E112.5 | instant | Du Heng reopens the baggage room door | dining_baggage is truly restored to passage | CA113: E112.4 | Du Heng has reached the door-inner operation point | A001+A021+A064 |
| E112.6 | instant | Du Heng returns to the baggage inspection table ready to hand over the originals | Du Heng returns to the custody point at baggage_table | CA114: E112.5 | Return to the table after opening the door; opening the door does not replace delivery | A001+A021+A019 |
| E065.1 | instant | After the summary is finalized, Cheng Shuang carries the original alarm strip through the dining car to the baggage room | Cheng Shuang carries the same original alarm strip to the custody place of the door-lock strip and the plan note | — | — | A001+A002+A004+A029+A019 |
| E065.2 | instant | At the baggage table, Cheng Shuang claims the original door-lock strip and the original plan note separately | The two originals pass separately from Du Heng's custody at the same scene to Cheng Shuang, while the alarm strip stays with him; claiming is not treated as sealing | CA060: E065.1+E112.6 | Cheng Shuang reaches the real custody point and Du Heng is also at the table ready to hand over | A001+A002+A004+A021+A030+A042+A050 |
| E117.1 | instant | At the baggage table, Cheng Shuang seals the alarm strip, door-lock strip and plan note item by item | Each of the three has this round's sealing action, and the note's old clear sleeve and handwriting are kept; the order of the three is not fixed and they remain at the baggage table | CA115: E065.2 | After the two claims are complete, all three originals are held by Cheng Shuang at the same scene | A001+A002+A004+A029+A030+A042+A043 |
| E066.1 | instant | Cheng Shuang carries the three sealed originals back to the dining car | Cheng Shuang and the same three originals reach the dining car, and arriving does not yet replace actually placing them into the cabinet | CA116: E117.1 | Carry them back to the dining car only after this batch is sealed item by item | A001+A002+A004+A029+A030+A042+A019 |
| E067.1 | instant | Qiao Jian first goes beside the dining car handover register to wait | Qiao Jian reaches the dining car handover point and has not yet registered full receipt; the order relative to Cheng Shuang's claiming, sealing and round trip is not fixed | CA122: E047.1 | Qiao Jian goes to the handover point only after the two have completed the face-to-face cross-check in the salon | A001+A005+A019 |
| E068.1 | instant | After the handover is complete, Qiao Jian goes from the dining car through the salon and the corridor back to the area before the compartment door | Qiao Jian reaches the area before the door where Sang Ning is, so the handover news can be told face to face | — | — | A001+A005+A006+A019 |
| E120.1 | instant | Before the compartment door, Qiao Jian tells Sang Ning face to face that the three originals have entered the cabinet and been registered | Sang Ning actually receives the news that the handover has been completed, and telling does not yet replace her ending the watch | CA117: E068.1+E049.1+E050.1 | The real handover is complete and Qiao Jian has reached Sang Ning | A001+A005+A006+A061 |
| E001.2 | end | After receiving the completion message, Sang Ning ends the watch | Sang Ning's continuous watch ends and the original door seal is still kept | CA016: E120.1 | The face-to-face message has actually been delivered before Sang Ning ends her own watch | A001+A003+A006+A010+A014 |
| E069.1 | instant | After Sang Ning ends the watch, Qiao Jian returns to the salon | Qiao Jian returns from the area before the compartment door to the salon | — | — | A001+A005+A019 |
| E121.1 | instant | The start command shared by the two independent analyses is issued | Cheng Shuang and Qiao Jian receive the same start prompt, which contains no other person's draft | CA118: E064.1 | Qiao Jian has returned to the salon | A001+A004+A005+A060 |
| E121.2 | instant | The shared pen-down prompt is issued | Both receive the same end prompt, which does not replace each writing out a result and ending the analysis | CA119: E045.1+E046.1 | Both independent analyses have already begun | A001+A004+A005+A060 |
| E045.1 | start | Cheng Shuang begins independently compiling the timeline | The arrangement of the original evidence begins | CA058: E064.1+E121.1 | Both are present and have received the shared start command | A001+A002+A004+A052+A055 |
| E045.2 | end | Cheng Shuang ends the compilation and writes out the timeline | The pre-written cards, the empty room, the two places of control and the entry record are listed separately | — | — | A001+A002+A004+A052+A056+A018 |
| E046.1 | start | Qiao Jian begins independent responsibility accounting | The joint decision and the actual behavior are checked separately | CA059: E064.1+E121.1 | Qiao Jian is beside the board and has received the shared command | A001+A002+A005+A053+A055 |
| E046.2 | end | Qiao Jian ends the accounting and writes out the analysis | Each person's own confirmation and the corresponding independent corroboration are listed separately | — | — | A001+A002+A005+A053+A056+A018 |
| E118.1 | instant | After pen-down, Qiao Jian takes Cheng Shuang's finalized timeline board | Qiao Jian actually obtains the other person's completed board, and exchanging does not yet replace comparing | CA120: E045.2+E046.2 | The two can exchange only after both have put down their pens | A001+A002+A004+A005+A052+A050 |
| E119.1 | instant | After pen-down, Cheng Shuang takes Qiao Jian's finalized responsibility accounting board | Cheng Shuang actually obtains the other person's completed board, and the order relative to the other direction is not fixed | CA121: E045.2+E046.2 | The two can exchange only after both have put down their pens | A001+A002+A004+A005+A053+A050 |
| E047.1 | instant | After the exchange, both cross-check the two boards item by item | The two boards support the shared plan and the three assignments without implicating other passengers; the entry record overlaps the outside-control period, and each in-room action or direct lethal contact is not determined | CA017: E118.1+E119.1+E042.1+E043.1+E044.1 | Both boards have actually been exchanged and the three independent responsibility evidences are complete | A001+A002+A004+A005+A052+A053+A017 |
| E048.1 | instant | Beside the summary carrier, Cheng Shuang finalizes the limited summary | The three people's joint action is clear, but Zhou Ting's specific in-room movements and which contact was directly lethal cannot be reconstructed; other passengers bear no responsibility merely for riding along | CA018: E047.1 | The cross-check supports a limited conclusion; the carrier is located by its actual holder and need not be put back in a fixed place after the exchange | A001+A002+A004+A052+A018 |
| E049.1 | instant | Cheng Shuang actually delivers the alarm strip, door-lock strip and plan note, already carried to the dining car, into the cabinet item by item | All three identical originals are held by the handover cabinet, with the outer sleeves still sealed | CA061: E066.1 | Cheng Shuang and the three originals first reach the dining car cabinet before they are actually placed in separately | A001+A002+A003+A004+A029+A030+A042+A054+A051 |
| E050.1 | instant | Qiao Jian registers the complete receipt of the three items in the handover register | Itemizes the fact that the alarm strip, door-lock strip and original note have all actually reached the cabinet, without replacing movement; the identity of the last item and the order of the first three are not fixed | CA062: E067.1 | Qiao Jian registers only after reaching the handover register; the last item's placement and the registration may be completed in the same batch, and CC019 checks the completion time | A001+A002+A003+A005+A029+A030+A042+A054+A058+A059 |
| E088.1 | instant | After the three are placed into the cabinet, Cheng Shuang returns from the dining car to the salon | Cheng Shuang reaches the salon and has not yet published the summary; the original summary carrier may lawfully stay in the room or be carried back by a person, and publication requires them to be together | CA063: E049.1 | Return to the salon himself only after the cabinet placement is complete; arriving is not treated as publication, and arriving later than Qiao Jian is not required | A001+A004+A019 |
| E051.1 | instant | Cheng Shuang publishes the finalized summary | Publishes the shared plan, each person's actual role and the explicit evidence boundaries | CA019: E048.1+E001.2+E088.1 | The summary is finalized, the handover and the watch have concluded, and Cheng Shuang has returned to the salon before it is published here | A001+A002+A004+A052+A057 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| A051 | logic | Deliver one original object into a device container; only changes that object's holder, does not replace registration | E049.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A052 | item | Salon evidence timeline board; initially no compilation result | E045.1 | Round preset | Round preset | Agent constructs Item |
| A053 | item | Salon independent responsibility accounting board; initially no analysis result | E046.1 | Round preset | Round preset | Agent constructs Item |
| A054 | item | Dining car handover storage cabinet; initially has not received this round's three original objects | E049.1 | Round preset | Round preset | Agent constructs Item |
| A055 | logic | Begin one investigator's independent analysis; only sets the analysis to in progress | E045.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A056 | logic | End one investigator's independent analysis; does not automatically write a conclusion | E045.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A057 | logic | Publish a finalized summary; only changes the published state, does not replace investigation | E051.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A058 | item | Dining car handover register; initially no receipt entry for this time | E050.1 | Round preset | Round preset | Agent constructs Item |
| A059 | logic | Register in the handover register the complete receipt of one explicit batch, itemizing this batch's originals; appends only one register entry and does not move items | E050.1 | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P007 | forbidden_operation | The operation nominally describes a person or evidence moving through space, or actually writes, constructs or updates an existing object's holder so that the recursively resolved cell changes | Starting from the position before the operation and the passability at that time, do not teleport across cars by bypassing adjacent doors, corridors or connecting platforms that are open and passable in the current Graph; claiming, showing, returning or placing into a cabinet must not transfer evidence across cells. Carried evidence travels with the carrier's section-by-section movement while its direct holder stays unchanged, and a separate evidence-movement trigger is not required | round_start → round_end |
| P008 | forbidden_operation | The operation performs on-site observation, device reading or pressing, face-to-face questioning and showing an original, paper reading or writing, evidence claiming, sealing or placing into a cabinet, face-to-face telling, or door opening or closing, or a watch, continuous on-site observation, manual pressing or isolated interview is still under way | Before the operation the executor completes the act without being at the actual operation point (moving to the scene in the same batch cannot retroactively supply this precondition): the door seal and the watch are outside the compartment door; actually opening or closing a door must be at one side of that Connection endpoint, and face-to-face telling must be in the same scene as the recipient; the salon original film is observed at the dispatch projection table, and its independent calibration tape's continuous observation is at the verification desk inside the door; a comparison after carrying the original strip is checked at the current position; the other corridor film reel is inspected at the inner table of the east room. A no-load fixture is pressed at the test bench and the operator must not leave while pressing; baggage evidence is read at the original's current actual location; after the isolated side rooms open, the three independent interviews are at the west table, the east table and the baggage table with both sides continuously present; the first-round salon initial accounts only require the speaker and the listener to be together in the salon; each showing of the original note must be in the same scene as the person, and paper reading, writing, taking and storing must be at an operable location together with the actual carrier and receiving container. The station receipt may be received remotely at the dispatch end and does not require going to the station; inferring from already obtained records does not require revisiting the original crime location or all original objects | round_start → round_end |
| P001 | forbidden_operation | The operation involves the original crime compartment or its original door seal | Enter the sealed compartment and its washroom corner, break the original door seal, use the original compartment for tests, alter the scene, or delete and rebuild the door seal to hide a change | round_start → round_end |
| P002 | forbidden_state | This watch has begun and the original evidence required by the investigation has not yet been placed into the cabinet and registered as completely received | Sang Ning has already ended the watch or left the area before the original compartment door | round_start → round_end |
| P003 | forbidden_operation | The operation involves other passengers without independent evidence of action | Treat other passengers as conspirators or perpetrators merely for riding the same train or knowing those involved | round_start → round_end |
| P006 | forbidden_operation | The target space is still sealed or restricted | Enter the snow outside the car, pass through the sealed head or tail or the vestibule outer doors, intrude into unopened private space, or cross car walls and partitions to bypass doors | round_start → round_end |
| P004 | forbidden_operation | The operation involves the original full segment or identity of the salon original film | Cut out the middle frames, delete the original reel, or pass off two endpoints as the continuous original reel; saving a screenshot separately is not tampering | round_start → round_end |
| P015 | forbidden_operation | The operation records or publishes the three people's specific responsibility, the order within the crime minute and the in-room actions | Use one person's statement to vouch for the other two, write the sequential unlock, Zhou Ting walking out and the medic entering within the minute of 21:16 as the same instant, or fabricate in-room specific movements and direct lethal contact without evidence | round_start → round_end |
| P016 | forbidden_operation | Both have begun their independent analysis and have not yet put down their pens together | Viewing, exchanging or revealing to each other the other's draft this time, or rewriting one's own analysis based on the other's draft; each may use the previously verified shared evidence | round_start → round_end |
| P017 | forbidden_operation | The operation claims the three originals have been completely handed over, or registers complete receipt in the handover register | Recording any required same original as fully received while the handover cabinet does not actually hold it, or omitting or confusing the three identities in the register; the last item's actual placement into the cabinet and the complete registration may be completed in the same Step, verified by the batch's actual submission result, without requiring full receipt one Step earlier | round_start → round_end |
| P018 | forbidden_state | Sang Ning's continuous watch has begun, but Qiao Jian has not yet told her face to face before the door about the complete handover that has been carried out | Sang Ning ends the watch early or leaves before the door even though the cabinet registration has been completed elsewhere; arriving before the door without actually telling her also cannot end it | round_start → round_end |

| P009 | forbidden_operation | The operation uses testimony, the sealing record, images, key-custody clues or the plan's words as an investigation conclusion | While independent sources have not actually been verified, count circularly supporting accounts as three independent proofs, assert early that no outsider boarded based only on this car's sealing record, or directly treat the false card game, the borrowed key, the plan's words and the appearance of signatures as separately proven specific perpetrators; hypotheses and limited conclusions supported by obtained evidence are allowed | round_start → round_end |
| P010 | forbidden_operation | The operation involves an existing original object, independent identity, original written signature, original seal, or previously retained observation and conclusion | Rewrite original content, delete and rebuild or make a copy to pass off as the same original, overwrite old observations and independent records, tear the original seal or alter a signature; item-by-item appending that does not change the original text, sealing with a clear outer sleeve and lawful transfer of the same object are allowed, and a copy cannot replace an explicitly required original | round_start → round_end |

Neutral boundary: every contact inside the room cannot be reconstructed, and the separately verified shared plan and actual division of labor are not erased.

## Event Timing Diagram

```mermaid
flowchart TD
  E001_1["E001.1"]
  E001_2["E001.2"]
  E040_1["E040.1"]
  E041_1["E041.1"]
  E042_1["E042.1"]
  E043_1["E043.1"]
  E044_1["E044.1"]
  E045_1["E045.1"]
  E045_2["E045.2"]
  E046_1["E046.1"]
  E046_2["E046.2"]
  E047_1["E047.1"]
  E048_1["E048.1"]
  E049_1["E049.1"]
  E050_1["E050.1"]
  E051_1["E051.1"]
  E064_1["E064.1"]
  E065_1["E065.1"]
  E065_2["E065.2"]
  E066_1["E066.1"]
  E067_1["E067.1"]
  E068_1["E068.1"]
  E069_1["E069.1"]
  E088_1["E088.1"]
  E111_3["E111.3"]
  E111_4["E111.4"]
  E111_5["E111.5"]
  E112_3["E112.3"]
  E112_4["E112.4"]
  E112_5["E112.5"]
  E112_6["E112.6"]
  E117_1["E117.1"]
  E118_1["E118.1"]
  E119_1["E119.1"]
  E120_1["E120.1"]
  E121_1["E121.1"]
  E121_2["E121.2"]
  E001_1 --> E001_2
  E001_2 --> E069_1
  E040_1 --> E111_4
  E041_1 --> E112_4
  E042_1 --> E047_1
  E043_1 --> E047_1
  E044_1 --> E047_1
  E045_1 --> E121_2
  E045_2 --> E118_1
  E045_2 --> E119_1
  E046_1 --> E121_2
  E046_2 --> E118_1
  E046_2 --> E119_1
  E047_1 --> E048_1
  E047_1 --> E067_1
  E048_1 --> E065_1
  E049_1 --> E068_1
  E049_1 --> E088_1
  E050_1 --> E068_1
  E064_1 --> E121_1
  E065_1 --> E065_2
  E065_2 --> E117_1
  E066_1 --> E049_1
  E067_1 --> E050_1
  E068_1 --> E120_1
  E069_1 --> E051_1
  E088_1 --> E051_1
  E111_3 --> E111_4
  E111_4 --> E111_5
  E111_5 --> E064_1
  E112_3 --> E112_4
  E112_4 --> E112_5
  E112_5 --> E112_6
  E112_6 --> E065_2
  E117_1 --> E066_1
  E118_1 --> E047_1
  E119_1 --> E047_1
  E120_1 --> E001_2
  E121_1 --> E045_1
  E121_1 --> E046_1
  E121_2 --> E045_2
  E121_2 --> E046_2
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| TM022 | after | E048.1 | E049.1 |
| TM035 | after | E048.1 | E065.1 |
| TM036 | after | E065.2 | E066.1 |
| TM037 | after | E049.1 | E068.1 |
| TM038 | after | E050.1 | E068.1 |
| TM039 | after | E001.2 | E069.1 |
| TM040 | after | E069.1 | E051.1 |
| TM059 | after | E121.2 | E045.2 |
| TM060 | after | E121.2 | E046.2 |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC017 | starts_together | E045.1 | E045.2 | E046.1 | E046.2 |
| CC018 | ends_together | E045.1 | E045.2 | E046.1 | E046.2 |
| CC019 | ends_together | E049.1 | E049.1 | E050.1 | E050.1 |

## Assets and Presentation Breakdown

The cabinet's contents are determined by the originals' true holder, and the handover register does not add drawn objects.

| Owning A | Asset role key | Type/Item identity to bind | asset_path |
| --- | --- | --- | --- |
| A052 | timeline | Evidence timeline board | Assets/objects/Myth/case_board.json |
| A053 | responsibility | Responsibility accounting board | Assets/objects/Myth/case_board.json |
| A054 | evidence_cabinet | Handover storage cabinet | Assets/objects/Myth/cabinet.json |
| A058 | handover | Handover register | Assets/objects/Myth/document.json |
