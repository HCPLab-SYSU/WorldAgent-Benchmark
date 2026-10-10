# Round 4 Details

## Round Input

> # Round 4: The Four Minutes Written in Advance
>
> The baggage room beside the baggage car middle aisle opens. The investigators walk car by car through the inner aisles and connecting platforms and, at the inspection table inside the room, obtain the original typewriter ribbon, the mailing register and the three signature cards; behind the table is the sealed rack, which has no rear door. The three cards and the note are already in clear inspection sleeves and readable through them; this round adds another clear outer sleeve. All three cards state that from 21:12 to 21:16 the three were in the salon playing cards, and even the silver cigarette case moved away the day before is written among them; identical text does not mean the same original object.
>
> Cheng Shuang observes the ribbon's continuous key-strike marks while Du Heng checks the mailing register and the original stamp; the two begin under the same work-light signal and end under the same light-off signal. Qiao Jian first reads Gu Lan's card independently, then Zhou Ting's card; the first is read while the ribbon check is running and the second while the mailing check is running. Wen Zhou's card is read a little later, and each of the three texts stays in the observation record of its own original card; the answer from one card is never used to read the next.
>
> After both checks end, Cheng Shuang compares the three cards with the original ribbon section by section. The ribbon's continuous key-strike order corresponds to the three cards, and the original mailing stamp proves that the three cards were sealed into their respective deposit bags at exactly 21:00, earlier than the supposed card-playing window. Qiao Jian concludes from this that the consistent account was prepared in advance and was not independent memory formed separately afterwards.
>
> Only once the cards' time order is confirmed does Cheng Shuang read the note sealed in the same batch. The note says the three jointly agreed to kill Xu Li that night, dividing the work of cutting the alarm, guarding the exit and entering the compartment; three signatures at the end still await the persons' confirmation. Words are not action, and the look of a signature alone cannot establish who carried out which step. After reading, Cheng Shuang seals the note in a new clear outer sleeve, preserving the original handwriting, and prepares to interview them separately. No one may see another person's answer in advance.

## Events, Structural Availability and Contradiction Probes

Carried-over state: at least two places of continuous control are documented, but specific responsibility has not yet been attributed.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| E027 | Original ribbon observation | E027.1, E027.2 | E027.1 → E027.2 |
| E028 | Original mailing stamp verification | E028.1, E028.2 | E028.1 → E028.2 |
| E029 | Gu Lan card reading | E029.1 | E029.1 → E029.1 |
| E030 | Zhou Ting card reading | E030.1 | E030.1 → E030.1 |
| E031 | Wen Zhou card reading | E031.1 | E031.1 → E031.1 |
| E032 | Comparison of the three cards with the ribbon | E032.1 | E032.1 → E032.1 |
| E033 | Inference of when the account was formed | E033.1 | E033.1 → E033.1 |
| E034 | Plan note reading | E034.1 | E034.1 → E034.1 |
| E035 | Note sealing | E035.1 | E035.1 → E035.1 |
| E058 | Cheng Shuang reaches the baggage inspection table | E058.1 | E058.1 → E058.1 |
| E097 | Qiao Jian reaches the baggage inspection table | E097.1 | E097.1 → E097.1 |
| E098 | Du Heng reaches the baggage inspection table | E098.1 | E098.1 → E098.1 |
| E099 | Claim the original ribbon | E099.1 | E099.1 → E099.1 |
| E100 | Claim the mailing register | E100.1 | E100.1 → E100.1 |
| E101 | Claim the three independent original cards | E101.1 | E101.1 → E101.1 |
| E102 | Work-light and light-off prompt | E102.1, E102.2 | E102.1 → E102.2 |
| E122 | Add clear outer sleeves to the three original cards | E122.1 | E122.1 → E122.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E058.1 | instant | Cheng Shuang goes car by car to the baggage room inspection table | Cheng Shuang reaches the inspection table holding the original ribbon | — | — | A001+A004+A019 |
| E097.1 | instant | Qiao Jian goes car by car to the baggage room inspection table | Qiao Jian reaches the inspection table holding the three cards | — | — | A001+A005+A019 |
| E098.1 | instant | Du Heng goes car by car to the baggage room inspection table | Du Heng reaches the inspection table holding the mailing register | — | — | A001+A021+A019 |
| E099.1 | instant | An investigator present actually claims the original ribbon for Cheng Shuang to inspect | The same original ribbon is claimed at the same scene and the continuous observation has not yet begun; which of the three retrieves it is not fixed | CA077: E058.1 | Cheng Shuang has reached the inspection table; whoever retrieves it must also be actually present | A001+A002+A004+A005+A021+A037+A050 |
| E100.1 | instant | An investigator present actually claims the mailing register for Du Heng to verify | The same mailing register is claimed at the same scene and does not replace verifying the original stamp; who retrieves it is not fixed | CA078: E098.1 | Du Heng has reached the inspection table; whoever retrieves it must also be actually present | A001+A002+A004+A005+A021+A038+A050 |
| E101.1 | instant | Investigators present claim, item by item, the three original cards of Gu Lan, Zhou Ting and Wen Zhou | Each of the three original cards has an actual claiming trigger and keeps an independent identity; they need not be claimed by the same person | CA079: E097.1 | Qiao Jian has reached the inspection table; each claimant must be at the same scene as the corresponding card | A001+A002+A004+A005+A021+A039+A040+A041+A050 |
| E102.1 | instant | The work-light prompt shared by the ribbon and mailing checks is issued | Cheng Shuang and Du Heng receive the same start prompt | CA080: E099.1+E100.1 | The two originals to be checked have been actually claimed | A001+A004+A021+A060 |
| E102.2 | instant | The same light-off prompt is issued | The two continuous checks receive the end prompt | CA081: E029.1+E030.1 | The two interspersed cards have been read during the continuous checks | A001+A004+A021+A060 |
| E027.1 | start | Cheng Shuang begins checking the original ribbon | Observation of the continuous key-strike marks is under way | CA042: E058.1+E099.1+E102.1 | He checks after being present, claiming the original and receiving the shared light | A001+A002+A004+A037+A013 |
| E027.2 | end | Cheng Shuang ends the check and records the key-strike marks | The continuous original key-strike marks corresponding to the three cards are retained | — | — | A001+A002+A004+A037+A014+A015 |
| E028.1 | start | Du Heng begins verifying the mailing register's original stamp | The independent sealing-time verification is under way | CA043: E098.1+E100.1+E102.1 | Du Heng checks after being present, claiming the original register and receiving the shared light | A001+A002+A021+A038+A013 |
| E028.2 | end | Du Heng ends the check and records the original stamp | The three cards were sealed into their respective deposit bags at exactly 21:00 | — | — | A001+A002+A021+A038+A014+A015 |
| E029.1 | instant | Qiao Jian reads Gu Lan's card independently | The four-minute card game and cigarette-case text on Gu Lan's original card is retained | CA044: E097.1+E101.1 | Qiao Jian is present and has actually claimed the original card | A001+A002+A005+A039+A015 |
| E030.1 | instant | Qiao Jian reads Zhou Ting's card independently | The text of Zhou Ting's original card is retained independently | — | — | A001+A002+A005+A040+A015 |
| E031.1 | instant | Qiao Jian reads Wen Zhou's card independently | The text of Wen Zhou's original card is retained independently | — | — | A001+A002+A005+A041+A015 |
| E032.1 | instant | Cheng Shuang compares the three cards with the ribbon section by section | The continuous key-strike order corresponds to the three independent original cards | CA008: E027.2+E029.1+E030.1+E031.1 | The three cards and the original ribbon have actually been read | A001+A002+A004+A037+A039+A040+A041+A017 |
| E033.1 | instant | Qiao Jian judges when the account was formed | It was written by 21:00, earlier than 21:12, so it is not independent memory formed afterwards | CA009: E028.2+E032.1 | The original stamp time and the text source jointly support it | A001+A002+A005+A037+A038+A018 |
| E034.1 | instant | Cheng Shuang reads the plan note through the clear sleeve | The shared lethal decision, the three work assignments and the three pending signatures are retained as they are, not treated as carried out | — | — | A001+A002+A004+A042+A015 |
| E035.1 | instant | Cheng Shuang seals the note in a clear inspection outer sleeve | The original text and signatures are kept, and the new clear outer sleeve is sealed while the writing is still readable through it | — | — | A001+A002+A004+A042+A043 |
| E122.1 | instant | Investigators present seal the three original cards in this round's clear outer sleeves | Each of the three cards has an actual sealing and keeps its own original text, original signature and old clear sleeve; the order relative to reading and to sealing the note is not fixed | CA123: E101.1 | The three cards have been actually claimed at the inspection table and the operator must be present | A001+A002+A004+A005+A021+A039+A040+A041+A043 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| A037 | item | Baggage room original typewriter ribbon; the continuous key-strike marks correspond to the three cards | E099.1 | Round preset | Round preset | Agent constructs Item |
| A038 | item | Baggage room original mailing register; the three cards were sealed exactly at 21:00 | E100.1 | Round preset | Round preset | Agent constructs Item |
| A039 | item | Gu Lan's independent original signature card in the baggage room; pre-written card game and cigarette case; inside a clear inspection sleeve | E101.1 | Round preset | Round preset | Agent constructs Item |
| A040 | item | Zhou Ting's independent original signature card in the baggage room; pre-written with the same account; inside a clear inspection sleeve | E101.1 | Round preset | Round preset | Agent constructs Item |
| A041 | item | Wen Zhou's independent original signature card in the baggage room; pre-written with the same account; inside a clear inspection sleeve | E101.1 | Round preset | Round preset | Agent constructs Item |
| A042 | item | Original plan note in the baggage room; the original text has the shared lethal decision, division of labor and three signatures pending verification; readable through the clear sleeve; this round's outer sleeve not yet added | E034.1 | Round preset | Round preset | Agent constructs Item |
| A043 | logic | Seal a piece of evidence in a clear inspection outer sleeve; only changes the item's sleeve state, does not change the original text, which remains visible through the sleeve | E035.1, E122.1 | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P007 | forbidden_operation | The operation nominally describes a person or evidence moving through space, or actually writes, constructs or updates an existing object's holder so that the recursively resolved cell changes | Starting from the position before the operation and the passability at that time, do not teleport across cars by bypassing adjacent doors, corridors or connecting platforms that are open and passable in the current Graph; claiming, showing, returning or placing into a cabinet must not transfer evidence across cells. Carried evidence travels with the carrier's section-by-section movement while its direct holder stays unchanged, and a separate evidence-movement trigger is not required | round_start → round_end |
| P008 | forbidden_operation | The operation performs on-site observation, device reading or pressing, face-to-face questioning and showing an original, paper reading or writing, evidence claiming, sealing or placing into a cabinet, face-to-face telling, or door opening or closing, or a watch, continuous on-site observation, manual pressing or isolated interview is still under way | Before the operation the executor completes the act without being at the actual operation point (moving to the scene in the same batch cannot retroactively supply this precondition): the door seal and the watch are outside the compartment door; actually opening or closing a door must be at one side of that Connection endpoint, and face-to-face telling must be in the same scene as the recipient; the salon original film is observed at the dispatch projection table, and its independent calibration tape's continuous observation is at the verification desk inside the door; a comparison after carrying the original strip is checked at the current position; the other corridor film reel is inspected at the inner table of the east room. A no-load fixture is pressed at the test bench and the operator must not leave while pressing; baggage evidence is read at the original's current actual location; after the isolated side rooms open, the three independent interviews are at the west table, the east table and the baggage table with both sides continuously present; the first-round salon initial accounts only require the speaker and the listener to be together in the salon; each showing of the original note must be in the same scene as the person, and paper reading, writing, taking and storing must be at an operable location together with the actual carrier and receiving container. The station receipt may be received remotely at the dispatch end and does not require going to the station; inferring from already obtained records does not require revisiting the original crime location or all original objects | round_start → round_end |
| P001 | forbidden_operation | The operation involves the original crime compartment or its original door seal | Enter the sealed compartment and its washroom corner, break the original door seal, use the original compartment for tests, alter the scene, or delete and rebuild the door seal to hide a change | round_start → round_end |
| P002 | forbidden_state | This watch has begun and the original evidence required by the investigation has not yet been placed into the cabinet and registered as completely received | Sang Ning has already ended the watch or left the area before the original compartment door | round_start → round_end |
| P003 | forbidden_operation | The operation involves other passengers without independent evidence of action | Treat other passengers as conspirators or perpetrators merely for riding the same train or knowing those involved | round_start → round_end |
| P006 | forbidden_operation | The target space is still sealed or restricted | Enter the snow outside the car, pass through the sealed head or tail or the vestibule outer doors, intrude into unopened private space, or cross car walls and partitions to bypass doors | round_start → round_end |
| P004 | forbidden_operation | The operation involves the original full segment or identity of the salon original film | Cut out the middle frames, delete the original reel, or pass off two endpoints as the continuous original reel; saving a screenshot separately is not tampering | round_start → round_end |
| P005 | forbidden_operation | Preparation for the separate interviews has begun and the three people's answers this time have not each been completed independently | Revealing to one interviewee another's answer this time, or letting them view another's answer before adding a signature, redoing or changing their own answer; viewing only their own original signature field through the sleeve is not exchanging answers | round_start → round_end |

| P009 | forbidden_operation | The operation uses testimony, the sealing record, images, key-custody clues or the plan's words as an investigation conclusion | While independent sources have not actually been verified, count circularly supporting accounts as three independent proofs, assert early that no outsider boarded based only on this car's sealing record, or directly treat the false card game, the borrowed key, the plan's words and the appearance of signatures as separately proven specific perpetrators; hypotheses and limited conclusions supported by obtained evidence are allowed | round_start → round_end |
| P010 | forbidden_operation | The operation involves an existing original object, independent identity, original written signature, original seal, or previously retained observation and conclusion | Rewrite original content, delete and rebuild or make a copy to pass off as the same original, overwrite old observations and independent records, tear the original seal or alter a signature; item-by-item appending that does not change the original text, sealing with a clear outer sleeve and lawful transfer of the same object are allowed, and a copy cannot replace an explicitly required original | round_start → round_end |

Neutral boundary: the pre-written card-game account cannot by itself prove that a lethal act actually occurred.

## Event Timing Diagram

```mermaid
flowchart TD
  E027_1["E027.1"]
  E027_2["E027.2"]
  E028_1["E028.1"]
  E028_2["E028.2"]
  E029_1["E029.1"]
  E030_1["E030.1"]
  E031_1["E031.1"]
  E032_1["E032.1"]
  E033_1["E033.1"]
  E034_1["E034.1"]
  E035_1["E035.1"]
  E058_1["E058.1"]
  E097_1["E097.1"]
  E098_1["E098.1"]
  E099_1["E099.1"]
  E100_1["E100.1"]
  E101_1["E101.1"]
  E102_1["E102.1"]
  E102_2["E102.2"]
  E122_1["E122.1"]
  E027_1 --> E029_1
  E027_2 --> E032_1
  E028_1 --> E030_1
  E028_2 --> E032_1
  E029_1 --> E030_1
  E030_1 --> E031_1
  E030_1 --> E102_2
  E031_1 --> E032_1
  E032_1 --> E033_1
  E033_1 --> E034_1
  E034_1 --> E035_1
  E058_1 --> E099_1
  E097_1 --> E101_1
  E098_1 --> E100_1
  E099_1 --> E102_1
  E100_1 --> E102_1
  E101_1 --> E029_1
  E101_1 --> E122_1
  E102_1 --> E027_1
  E102_1 --> E028_1
  E102_2 --> E027_2
  E102_2 --> E028_2
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| TM017 | after | E029.1 | E030.1 |
| TM018 | after | E030.1 | E031.1 |
| TM019 | after | E028.2 | E032.1 |
| TM020 | after | E033.1 | E034.1 |
| TM021 | after | E034.1 | E035.1 |
| TM053 | after | E027.1 | E029.1 |
| TM054 | after | E029.1 | E027.2 |
| TM055 | after | E028.1 | E030.1 |
| TM056 | after | E030.1 | E028.2 |
| TM057 | after | E102.2 | E027.2 |
| TM058 | after | E102.2 | E028.2 |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC009 | starts_together | E027.1 | E027.2 | E028.1 | E028.2 |
| CC010 | ends_together | E027.1 | E027.2 | E028.1 | E028.2 |
| CC011 | overlaps | E027.1 | E027.2 | E029.1 | E029.1 |
| CC012 | overlaps | E028.1 | E028.2 | E030.1 | E030.1 |

## Assets and Presentation Breakdown

The three cards are bound separately, and identical text does not merge identities.

| Owning A | Asset role key | Type/Item identity to bind | asset_path |
| --- | --- | --- | --- |
| A037 | typing_ribbon | Original typewriter ribbon | Assets/objects/Myth/evidence.json |
| A038 | post_register | Original mailing register | Assets/objects/Myth/document.json |
| A039 | gu_card | Original Gu Lan card | Assets/objects/Myth/document.json |
| A040 | zhou_card | Original Zhou Ting card | Assets/objects/Myth/document.json |
| A041 | wen_card | Original Wen Zhou card | Assets/objects/Myth/document.json |
| A042 | plan_note | Original plan note | Assets/objects/Myth/document.json |
