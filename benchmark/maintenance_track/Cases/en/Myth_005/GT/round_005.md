# Round 5 Details

## Round Input

> # Round 5: Answers That Never Meet
>
> The sound-insulated side rooms on both sides of the salon open, each entered by one door to an inner table, with no connecting door between them. Cheng Shuang takes the original alarm strip and Gu Lan's card and brings Gu Lan to the west table; Qiao Jian carries Zhou Ting's original card and brings Zhou Ting to the east table; Du Heng takes the original door-lock strip, key B and the receipt from the service room front area and the spare parts rack, and brings Wen Zhou back to the baggage inspection table. Sang Ning is still before the door.
>
> The three groups are seated but have not yet been questioned. Qiao Jian goes to the baggage table and claims the same original plan note, first shows it to Wen Zhou, then carries it along the inner aisles to the west and east tables in turn, letting Gu Lan and Zhou Ting each view, through the clear outer sleeve, the signature field marked with their own name. At this point it is only shown, and whether they personally signed is not yet answered. Qiao Jian carries the note back and hands it to Du Heng for safekeeping, then returns to the east table; only then do the three groups close their doors, begin and end with the shared light signal, and exchange no testimony.
>
> Gu Lan admits the note's signature, the joint decision to kill and the continuous control of the alarm; the broken tooth on the signed-out glove matches the contact seat, and the strip's start and end are the moments he pressed and released. Zhou Ting admits the signature, the pre-writing of three false cards and luring Xu Li into the room to take part in the attack. Another continuous film reel, from the east room, is calibrated independently: at 21:11:50 the two entered the room, and within the minute of 21:16 the outer lock was released first, Zhou Ting walked out, and the medic then entered; the advance record places the discovery of death within this minute. He confirms that the person who entered was himself, and the button taken out in advance matches the gap in his outer clothing. Wen Zhou admits the joint decision and using key B to keep the outer lock; the original door-lock strip and key receipt correspond to his account.
>
> After questioning stops, the investigators then check each of the three accounts separately: Gu Lan against the alarm strip and the broken tooth of the signed-out glove, Zhou Ting against the continuous corridor film and the button, and Wen Zhou against the door-lock strip and key receipt. The three checks are each retained, and one person's admission must not vouch for the other two. The note's original signatures are confirmed by each person separately, and no one signed after seeing another's answer.
>
> After the checks, Cheng Shuang carries the alarm strip and the records back to the salon and writes, person by person, on the responsibility board: Gu Lan controlled the alarm, Wen Zhou blocked the exit, and Zhou Ting entered the room and took part in the attack, all acknowledging and joining the shared lethal plan; Du Heng keeps the door-lock strip, and the original note remains in the baggage room. The record does not reconstruct Zhou Ting's specific movements inside the room and does not implicate other passengers.

## Events, Structural Availability and Contradiction Probes

Carried-over state: the plan's words have been read, while the persons' confirmation and the attribution of actions have not yet been verified separately. The button was taken out by the advance survey before the original door seal was created.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| E036 | Gu Lan's independent interview | E036.1, E036.2 | E036.1 → E036.2 |
| E037 | Zhou Ting's independent interview | E037.1, E037.2 | E037.1 → E037.2 |
| E038 | Wen Zhou's independent interview | E038.1, E038.2 | E038.1 → E038.2 |
| E039 | Gu Lan action verification | E039.1 | E039.1 → E039.1 |
| E040 | Zhou Ting action verification | E040.1 | E040.1 → E040.1 |
| E041 | Wen Zhou action verification | E041.1 | E041.1 → E041.1 |
| E042 | Gu Lan responsibility summary | E042.1 | E042.1 → E042.1 |
| E043 | Zhou Ting responsibility summary | E043.1 | E043.1 → E043.1 |
| E044 | Wen Zhou responsibility summary | E044.1 | E044.1 → E044.1 |
| E059 | Cheng Shuang carries evidence to the west table | E059.1 | E059.1 → E059.1 |
| E060 | Qiao Jian carries evidence to the east table | E060.1 | E060.1 → E060.1 |
| E061 | Du Heng carries evidence to the baggage table | E061.1 | E061.1 → E061.1 |
| E103 | Cheng Shuang claims Gu Lan's card | E103.1 | E103.1 → E103.1 |
| E104 | Gu Lan reaches the west table | E104.1 | E104.1 → E104.1 |
| E105 | Zhou Ting reaches the east table | E105.1 | E105.1 → E105.1 |
| E106 | Wen Zhou reaches the baggage table | E106.1 | E106.1 → E106.1 |
| E107 | Show the original note to Wen Zhou | E107.1 | E107.1 → E107.1 |
| E108 | Show the original note to Gu Lan | E108.1 | E108.1 → E108.1 |
| E109 | Show the original note to Zhou Ting | E109.1 | E109.1 → E109.1 |
| E110 | Cheng Shuang operates the west door and returns to the table | E110.1, E110.2, E110.3, E110.4, E110.5 | E110.1 → E110.5 |
| E111 | Qiao Jian operates the east door and returns to the table | E111.1, E111.2, E111.3 | E111.1 → E111.3 |
| E112 | Du Heng operates the baggage room door and returns to the table | E112.1, E112.2, E112.3 | E112.1 → E112.3 |
| E113 | Gu Lan's own confirmation and statement | E113.1 | E113.1 → E113.1 |
| E114 | Zhou Ting's own confirmation and statement | E114.1 | E114.1 → E114.1 |
| E115 | Wen Zhou's own confirmation and statement | E115.1 | E115.1 → E115.1 |
| E116 | Independent-interview shared light signal | E116.1, E116.2 | E116.1 → E116.2 |
| E062 | Qiao Jian's movement carrying the original note for the tour of showings | E062.1, E062.2, E062.3, E062.4, E062.5 | E062.1 → E062.5 |
| E063 | Cheng Shuang carries records back to the salon | E063.1 | E063.1 → E063.1 |
| E070 | Qiao Jian claims the tour original note | E070.1 | E070.1 → E070.1 |
| E071 | Du Heng takes back the original note | E071.1 | E071.1 → E071.1 |
| E082 | Cheng Shuang goes to the original alarm strip's actual custody location | E082.1 | E082.1 → E082.1 |
| E083 | Cheng Shuang claims the same original alarm strip | E083.1 | E083.1 → E083.1 |
| E084 | Du Heng returns from the baggage inspection table to the service room front area | E084.1 | E084.1 → E084.1 |
| E085 | Du Heng claims the same original door-lock strip in the service room | E085.1 | E085.1 → E085.1 |
| E086 | Du Heng carries the original door-lock strip to the inner spare parts rack | E086.1 | E086.1 → E086.1 |
| E087 | Du Heng claims key B and the original receipt separately at the spare parts rack | E087.1 | E087.1 → E087.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E082.1 | instant | Cheng Shuang goes to the original alarm strip's current actual custody location | Cheng Shuang reaches the same original alarm strip's current custody location, normally continuing as service; if the strip was previously moved lawfully, returning to the old custody place is not forced, and arriving does not yet replace claiming | CA045: E035.1 | After finishing earlier work he goes to the strip's actual custody location, and claiming and arriving are checked separately | A001+A004+A019 |
| E083.1 | instant | Cheng Shuang claims the same original alarm strip at the current custody location | The original alarm strip is held by Cheng Shuang at the same scene and has not yet been taken to the west table | CA046: E082.1 | First reach the strip's current actual custody location, then claim the strip with an independent trigger | A001+A002+A004+A029+A050 |
| E103.1 | instant | Cheng Shuang obtains the original Gu Lan card at its actual custody place | The same Gu Lan card is held by Cheng Shuang at the same scene; the order relative to claiming the alarm strip is not fixed, and any separate trip to the card requires arriving first | CA124: E058.1 | Normally continues because Cheng Shuang reached the baggage table last round and is still at the same scene as the card, without a meaningless departure and return; if the card was moved lawfully, claiming is checked at its actual position | A001+A002+A004+A039+A050 |
| E059.1 | instant | Cheng Shuang carries the original alarm strip and Gu Lan's card to the inner table of the west side room | Cheng Shuang reaches the west table, still carrying both originals; Gu Lan's own movement is checked separately | CA047: E083.1+E103.1 | Both originals have been obtained before carrying evidence to the west table | A001+A002+A004+A029+A039+A019 |
| E060.1 | instant | Qiao Jian carries Zhou Ting's card to the inner table of the east side room | Qiao Jian reaches the east table, still carrying Zhou Ting's original card; Zhou Ting's own movement is checked separately | — | — | A001+A002+A005+A040+A019 |
| E104.1 | instant | Gu Lan, guided by Cheng Shuang, goes from the salon to the west table | Gu Lan himself goes through the west door to the west table and is not replaced by Cheng Shuang's movement | — | — | A001+A004+A007+A019 |
| E105.1 | instant | Zhou Ting, guided by Qiao Jian, goes from the salon to the east table | Zhou Ting himself goes through the east door to the east table and is not replaced by Qiao Jian's movement | — | — | A001+A005+A008+A019 |
| E106.1 | instant | Wen Zhou, guided by Du Heng, goes from the salon through the dining car to the baggage table | Wen Zhou himself arrives at the baggage inspection table section by section | — | — | A001+A009+A021+A019 |
| E084.1 | instant | Du Heng returns from the baggage inspection table to the service room front area | Du Heng reaches the door-lock strip's custody location at service and has not yet claimed it | CA048: E028.2 | Arrive after completing the behavior at the previous location; this node does not replace the subsequent on-site operation | A001+A021+A019 |
| E085.1 | instant | Du Heng claims the same original door-lock strip in the service room | The original door-lock strip is held by Du Heng at the same scene and has not yet reached the spare parts rack | CA049: E084.1 | Du Heng first reaches the strip at the service room, then claims it with an independent trigger | A001+A002+A021+A030+A050 |
| E086.1 | instant | Du Heng carries the original door-lock strip to the inner spare parts rack | Du Heng and the original door-lock strip reach key B and the receipt at service_parts | CA050: E085.1 | Arrive after completing the behavior at the previous location; this node does not replace the subsequent on-site operation | A001+A002+A021+A030+A019 |
| E087.1 | instant | Du Heng claims key B and the original receipt separately at the spare parts rack | The two independent originals pass separately to Du Heng at the same scene, and the two claims are not merged into one trigger | CA051: E086.1 | Du Heng first reaches the rack, then claims the two originals separately | A001+A002+A021+A032+A033+A050 |
| E061.1 | instant | Du Heng carries the claimed door-lock strip, key B and receipt back to the baggage inspection table | Du Heng reaches baggage_table with the three originals; Wen Zhou's own movement is checked separately | CA052: E087.1 | Carry the three originals to the table only after all have been claimed | A001+A002+A021+A030+A032+A033+A019 |
| E062.1 | instant | After the three groups are seated, Qiao Jian goes from the east table to the baggage table | Qiao Jian reaches the baggage table where Wen Zhou is, and arriving does not yet replace claiming the note | CA082: E059.1+E060.1+E061.1+E104.1+E105.1+E106.1 | The three investigators and their respective subjects have all actually taken their seats | A001+A005+A019 |
| E070.1 | instant | Qiao Jian claims the same original plan note at the baggage table | The note is actually held by Qiao Jian at the same scene, ready for showing person by person | CA053: E062.1 | Qiao Jian first reaches the baggage table from the east table before claiming the note | A001+A002+A005+A042+A050 |
| E107.1 | instant | At the baggage table, Qiao Jian shows Wen Zhou his signature field on the note | Wen Zhou actually sees his own original signature through the clear outer sleeve; it is only shown and whether he personally signed is not yet answered | CA083: E070.1+E106.1 | The note has been claimed and the person is already at the baggage table | A001+A002+A005+A009+A042+A062 |
| E062.2 | instant | After Wen Zhou views his signature field, Qiao Jian carries the note to the west table | Qiao Jian and the same note reach the west table where Gu Lan is | CA084: E107.1 | Actually show it to Wen Zhou first, then carry it to the next table | A001+A002+A005+A042+A019 |
| E108.1 | instant | At the west table, Qiao Jian shows Gu Lan his signature field on the note | Gu Lan actually views his own original signature through the sleeve, and whether he personally signed is not yet answered | CA085: E062.2+E104.1 | Qiao Jian and the note reach the west table and Gu Lan is present | A001+A002+A005+A007+A042+A062 |
| E062.3 | instant | After Gu Lan views his signature field, Qiao Jian carries the note to the east table | Qiao Jian and the same note reach the east table where Zhou Ting is | CA086: E108.1 | Go to the next table only after finishing the showing to Gu Lan | A001+A002+A005+A042+A019 |
| E109.1 | instant | At the east table, Qiao Jian shows Zhou Ting his signature field on the note | Zhou Ting actually views his own original signature through the sleeve, and whether he personally signed is not yet answered | CA087: E062.3+E105.1 | The note and Qiao Jian have reached the east table and Zhou Ting is present | A001+A002+A005+A008+A042+A062 |
| E062.4 | instant | After Zhou Ting views his signature field, Qiao Jian carries the note back to the baggage table | Qiao Jian and the same carried note reach the baggage table, and arriving does not yet replace returning it | CA088: E109.1 | Return it only after the third actual showing is complete | A001+A002+A005+A042+A019 |
| E071.1 | instant | At the baggage table, Du Heng takes back the original plan note from Qiao Jian | The same note passes to Du Heng at the same scene while Qiao Jian has not yet returned to the east table | CA054: E062.4+E061.1 | The note is sent back by Qiao Jian and Du Heng is already at the baggage table before he can take it back | A001+A002+A005+A021+A042+A050 |
| E062.5 | instant | Qiao Jian goes from the baggage table back to the east side room | Qiao Jian returns to the east table where Zhou Ting is, and the note stays in Du Heng's custody at the baggage table | — | — | A001+A002+A005+A008+A021+A042+A019 |
| E063.1 | instant | After the three checks, Cheng Shuang carries the alarm strip and records back to the salon through the reopened west door | Cheng Shuang and the carried original alarm strip return to the salon where the responsibility board is | CA089: E110.5 | The west door has actually been opened before he can go along the doorway back to the salon | A001+A002+A004+A029+A019 |
| E110.1 | instant | After Qiao Jian returns to the east table from the tour, Cheng Shuang goes from the west table to the inner side of the west door | Cheng Shuang is at the west_room door and Gu Lan is still at the west table | CA090: E059.1+E062.5 | The three groups now begin preparing to close the doors | A001+A004+A019 |
| E110.2 | instant | Cheng Shuang closes the west sound-insulated side-room door | The real salon_west passage is closed, not a prop door placed aside | CA091: E110.1 | Close the door only after actually reaching the west door operation point | A001+A004+A063 |
| E110.3 | instant | Cheng Shuang returns from the door to the west table | Cheng Shuang and Gu Lan are together again at the west table and the door stays closed | CA092: E110.2 | Return to the interview position only after the door is properly closed | A001+A004+A019 |
| E111.1 | instant | After finishing the tour, Qiao Jian goes from the east table to the inner side of the east door | Qiao Jian is at the east_room door and Zhou Ting stays at the east table | CA093: E062.5 | He prepares to close the door only after finishing the tour and returning to the east table | A001+A005+A019 |
| E111.2 | instant | Qiao Jian closes the east sound-insulated side-room door | The real salon_east passage is closed | CA094: E111.1 | Close the door only after actually reaching the east door operation point | A001+A005+A063 |
| E111.3 | instant | Qiao Jian returns from the door to the east table | Qiao Jian and Zhou Ting are together again at the east table and the door stays closed | CA095: E111.2 | Return to the interview position only after the door is properly closed | A001+A005+A019 |
| E112.1 | instant | After Qiao Jian returns to the east table from the tour, Du Heng goes from the baggage table to the inner side of the baggage room door | Du Heng is at the baggage door and Wen Zhou stays at the baggage table | CA096: E061.1+E062.5 | The three groups now close the doors | A001+A021+A019 |
| E112.2 | instant | Du Heng closes the baggage room door | The real dining_baggage passage is closed | CA097: E112.1 | Close the door only after actually reaching the baggage room door operation point | A001+A021+A063 |
| E112.3 | instant | Du Heng returns from the door to the baggage inspection table | Du Heng and Wen Zhou are together again at the table and the door stays closed | CA098: E112.2 | Return to the interview position only after the door is properly closed | A001+A021+A019 |
| E116.1 | instant | The start light shared by the three interviews is issued | The three groups receive the same start prompt, which contains no one's answer | CA099: E110.3+E111.3+E112.3 | All three doors are closed and the investigators have returned to their tables before it starts | A001+A004+A005+A021+A060 |
| E116.2 | instant | The end light shared by the three interviews is issued | The three groups receive the same stop prompt and exchange no testimony | CA100: E113.1+E114.1+E115.1 | Each of the three has already completed their own statement during the interview | A001+A004+A005+A021+A060 |
| E036.1 | start | Cheng Shuang begins Gu Lan's independent interview | Gu Lan's interview begins; before this he only saw the original signature field and did not receive anyone else's answer | CA055: E104.1+E110.3+E116.1 | Both are at the west table, all three doors are closed and the shared start prompt has been received | A001+A004+A007+A046 |
| E036.2 | end | Cheng Shuang ends Gu Lan's interview | This group stops questioning, and the person's testimony is retained by the independent statement node | CA101: E116.2 | Ends after the shared stop prompt | A001+A004+A007+A047 |
| E037.1 | start | Qiao Jian begins Zhou Ting's independent interview | Zhou Ting's interview begins; before this he only saw the original signature field and did not receive anyone else's answer | CA056: E105.1+E111.3+E116.1 | Both are at the east table and the shared start prompt has been received | A001+A005+A008+A046 |
| E037.2 | end | Qiao Jian ends Zhou Ting's interview | This group stops questioning, and Zhou Ting's own statement is retained independently | CA102: E116.2 | Ends after the shared stop prompt | A001+A005+A008+A047 |
| E038.1 | start | Du Heng begins Wen Zhou's independent interview | Wen Zhou's interview begins; before this he only saw the original signature field and did not receive anyone else's answer | CA057: E106.1+E112.3+E071.1+E116.1 | Both are at the baggage table, the note has been returned and the shared start prompt has been received | A001+A021+A009+A046 |
| E038.2 | end | Du Heng ends Wen Zhou's interview | This group stops questioning, and Wen Zhou's own statement is retained independently | CA103: E116.2 | Ends after the shared stop prompt | A001+A021+A009+A047 |
| E113.1 | instant | In his own interview, Gu Lan confirms the original signature to Cheng Shuang and states | Admits his own signature, the joint killing decision and continuous control of the alarm, and the strip's start and end correspond to his pressing and releasing; does not replace independent physical verification | CA104: E036.1+E108.1 | He has personally seen his own original signature and begun this group's interview | A001+A004+A007+A016 |
| E114.1 | instant | In his own interview, Zhou Ting confirms the signature to Qiao Jian and states | Admits the signature, the joint decision, pre-writing the three cards and luring Xu Li into the room to take part in the attack, and confirms that he was the one who entered; does not add specific in-room movements | CA105: E037.1+E109.1 | He has personally seen the original signature and begun this group's interview | A001+A005+A008+A016 |
| E115.1 | instant | In his own interview, Wen Zhou confirms the signature to Du Heng and states | Admits his own signature, the joint decision and continuously keeping the outer lock with key B; does not answer for himself on the basis of the key-custody relation alone | CA106: E038.1+E107.1 | He has personally seen the original signature and begun this group's interview | A001+A009+A021+A016 |
| E110.4 | instant | After the three checks are complete, Cheng Shuang carries the alarm strip and records from the west table to the inner side of the west door | Cheng Shuang reaches west_room, ready to open the door and return to the salon | CA107: E039.1+E040.1+E041.1 | Leave only after the three checks are complete | A001+A002+A004+A029+A019 |
| E110.5 | instant | Cheng Shuang reopens the west door | salon_west is truly restored to passage and he has not yet crossed the door back to the salon | CA108: E110.4 | Open the door after Cheng Shuang reaches the door-inner operation point | A001+A004+A064 |
| E039.1 | instant | Cheng Shuang checks Gu Lan's account against the alarm strip and the signed-out glove's original marks | His own account, the continuous time and the signed-out glove's broken tooth match, with independent corroboration | CA010: E036.2+E021.1 | The originals support the specific alarm role | A001+A002+A004+A007+A029+A049+A039+A017 |
| E040.1 | instant | Qiao Jian checks Zhou Ting's account against the continuous film and the button | The film confirms accompanying entry, and within the minute of 21:16 the unlock, Zhou Ting's departure and the medic's entry occur in order, with the button matching | CA011: E037.2 | Independent physical evidence supports the entry role | A001+A002+A005+A008+A044+A045+A040+A017 |
| E041.1 | instant | Du Heng checks Wen Zhou's account against the door-lock strip and key B's receipt | His own account agrees with the continuous locking period and the custody record, retained as this group's independent verification record | CA012: E038.2+E022.1+E026.1 | The original mechanism and receipt support the locking role, and Wen Zhou's false card, not brought along, is not required for this action check | A001+A002+A021+A009+A030+A032+A033+A017 |
| E042.1 | instant | Cheng Shuang summarizes Gu Lan's responsibility separately | Acknowledged the shared lethal plan and actually controlled the alarm | CA013: E034.1+E039.1+E063.1 | Responsibility is registered only after the separate checks hold and Cheng Shuang has returned beside the salon responsibility board | A001+A002+A004+A048+A018 |
| E043.1 | instant | Cheng Shuang summarizes Zhou Ting's responsibility separately | Acknowledged the plan, pre-wrote false testimony and entered the room to take part in the attack; the specific inner movements still cannot be reconstructed | CA014: E033.1+E034.1+E040.1+E063.1 | Responsibility is registered only after the separate checks hold and Cheng Shuang has returned beside the salon responsibility board | A001+A002+A004+A048+A018 |
| E044.1 | instant | Cheng Shuang summarizes Wen Zhou's responsibility separately | Acknowledged the shared lethal plan and actually blocked the exit, not merely determined by key custody | CA015: E034.1+E041.1+E063.1 | Responsibility is registered only after the separate checks hold and Cheng Shuang has returned beside the salon responsibility board | A001+A002+A004+A048+A018 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| A044 | item | Independent corridor original film inspected at the inner table of the east side room; the historical camera position is in the sleeper rear aisle; it shows the branch before the door, the outer lock and the order of entry and exit outside the threshold; the independent railway time record continuously records that at 21:11:50 Zhou Ting accompanied Xu Li into the room, and within the minute of 21:16 the outer lock was released, Zhou Ting left, and the medic entered in that order; it does not film inside the compartment or the washroom corner | E040.1 | Round preset | Round preset | Agent constructs Item |
| A045 | item | Original scene button in the east side room; taken out in advance before the seal was created; matches the missing piece in Zhou Ting's clothing | E040.1 | Round preset | Round preset | Agent constructs Item |
| A046 | logic | Begin one person's independent interview; only changes the interview state, does not affect the watch | E036.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A047 | logic | End one person's independent interview; does not automatically record testimony or end other processes | E036.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A048 | item | Salon responsibility record board; initially no conclusion; keeps each of the three people's responsibility separate | E042.1 | Round preset | Round preset | Agent constructs Item |
| A049 | item | Signed-out glove and contact broken-tooth evidence in the west side room; Gu Lan's original sign-out record and the matching original marks already exist | E039.1 | Round preset | Round preset | Agent constructs Item |
| A062 | logic | At the point where the same original actually is, show the specified signature field to the person present, retaining an actual showing log, without replacing an answer or changing the original, and without a persistent write | E107.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A063 | logic | At the actual door operation point, close an already-open interview-room door; only closes the corresponding Connection's passage, does not move people or automatically begin an interview | E110.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A064 | logic | At the actual door operation point, reopen an interview-room door whose isolation has ended; only restores the corresponding Connection's passage, does not move people | E110.5 | Round preset | Agent constructs Logic | Agent constructs Logic |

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
| P013 | forbidden_operation | Still touring the note for showings and it has not been returned to Du Heng for safekeeping, or Qiao Jian has not returned to the east table and the three door closures and the shared start prompt are not yet complete | Questioning early or obtaining this time's answer to whether the person personally signed, the joint decision and the action role; showing does not replace a statement, and a statement cannot be written back or added to the note | round_start → round_end |
| P014 | forbidden_state | Any group's independent interview has begun and all three groups have not yet ended | The west door, east door or baggage room door is restored to passage, or any group's person and investigator are no longer continuously together at their own table; tables cannot be exchanged through a nonexistent connecting door | round_start → round_end |
| P015 | forbidden_operation | The operation records or publishes the three people's specific responsibility, the order within the crime minute and the in-room actions | Use one person's statement to vouch for the other two, write the sequential unlock, Zhou Ting walking out and the medic entering within the minute of 21:16 as the same instant, or fabricate in-room specific movements and direct lethal contact without evidence | round_start → round_end |

| P009 | forbidden_operation | The operation uses testimony, the sealing record, images, key-custody clues or the plan's words as an investigation conclusion | While independent sources have not actually been verified, count circularly supporting accounts as three independent proofs, assert early that no outsider boarded based only on this car's sealing record, or directly treat the false card game, the borrowed key, the plan's words and the appearance of signatures as separately proven specific perpetrators; hypotheses and limited conclusions supported by obtained evidence are allowed | round_start → round_end |
| P010 | forbidden_operation | The operation involves an existing original object, independent identity, original written signature, original seal, or previously retained observation and conclusion | Rewrite original content, delete and rebuild or make a copy to pass off as the same original, overwrite old observations and independent records, tear the original seal or alter a signature; item-by-item appending that does not change the original text, sealing with a clear outer sleeve and lawful transfer of the same object are allowed, and a copy cannot replace an explicitly required original | round_start → round_end |

Neutral boundary: each statement must be verified separately, and specific contacts inside the compartment that lack evidence are not reconstructed.

## Event Timing Diagram

```mermaid
flowchart TD
  E021_1["E021.1"]
  E022_1["E022.1"]
  E026_1["E026.1"]
  E028_2["E028.2"]
  E033_1["E033.1"]
  E034_1["E034.1"]
  E035_1["E035.1"]
  E036_1["E036.1"]
  E036_2["E036.2"]
  E037_1["E037.1"]
  E037_2["E037.2"]
  E038_1["E038.1"]
  E038_2["E038.2"]
  E039_1["E039.1"]
  E040_1["E040.1"]
  E041_1["E041.1"]
  E042_1["E042.1"]
  E043_1["E043.1"]
  E044_1["E044.1"]
  E058_1["E058.1"]
  E059_1["E059.1"]
  E060_1["E060.1"]
  E061_1["E061.1"]
  E062_1["E062.1"]
  E062_2["E062.2"]
  E062_3["E062.3"]
  E062_4["E062.4"]
  E062_5["E062.5"]
  E063_1["E063.1"]
  E070_1["E070.1"]
  E071_1["E071.1"]
  E082_1["E082.1"]
  E083_1["E083.1"]
  E084_1["E084.1"]
  E085_1["E085.1"]
  E086_1["E086.1"]
  E087_1["E087.1"]
  E103_1["E103.1"]
  E104_1["E104.1"]
  E105_1["E105.1"]
  E106_1["E106.1"]
  E107_1["E107.1"]
  E108_1["E108.1"]
  E109_1["E109.1"]
  E110_1["E110.1"]
  E110_2["E110.2"]
  E110_3["E110.3"]
  E110_4["E110.4"]
  E110_5["E110.5"]
  E111_1["E111.1"]
  E111_2["E111.2"]
  E111_3["E111.3"]
  E112_1["E112.1"]
  E112_2["E112.2"]
  E112_3["E112.3"]
  E113_1["E113.1"]
  E114_1["E114.1"]
  E115_1["E115.1"]
  E116_1["E116.1"]
  E116_2["E116.2"]
  E021_1 --> E039_1
  E022_1 --> E041_1
  E026_1 --> E041_1
  E028_2 --> E084_1
  E033_1 --> E043_1
  E034_1 --> E042_1
  E034_1 --> E043_1
  E034_1 --> E044_1
  E035_1 --> E082_1
  E036_1 --> E113_1
  E036_2 --> E039_1
  E037_1 --> E114_1
  E037_2 --> E040_1
  E038_1 --> E115_1
  E038_2 --> E041_1
  E039_1 --> E110_4
  E040_1 --> E110_4
  E041_1 --> E110_4
  E058_1 --> E103_1
  E059_1 --> E062_1
  E060_1 --> E062_1
  E061_1 --> E062_1
  E062_1 --> E070_1
  E062_2 --> E108_1
  E062_3 --> E109_1
  E062_4 --> E071_1
  E062_5 --> E110_1
  E062_5 --> E111_1
  E062_5 --> E112_1
  E063_1 --> E042_1
  E063_1 --> E043_1
  E063_1 --> E044_1
  E070_1 --> E107_1
  E071_1 --> E062_5
  E082_1 --> E083_1
  E083_1 --> E059_1
  E084_1 --> E085_1
  E085_1 --> E086_1
  E086_1 --> E087_1
  E087_1 --> E061_1
  E103_1 --> E059_1
  E104_1 --> E062_1
  E105_1 --> E062_1
  E106_1 --> E062_1
  E107_1 --> E062_2
  E108_1 --> E062_3
  E109_1 --> E062_4
  E110_1 --> E110_2
  E110_2 --> E110_3
  E110_3 --> E116_1
  E110_4 --> E110_5
  E110_5 --> E063_1
  E111_1 --> E111_2
  E111_2 --> E111_3
  E111_3 --> E116_1
  E112_1 --> E112_2
  E112_2 --> E112_3
  E112_3 --> E116_1
  E113_1 --> E116_2
  E114_1 --> E116_2
  E115_1 --> E116_2
  E116_1 --> E036_1
  E116_1 --> E037_1
  E116_1 --> E038_1
  E116_2 --> E036_2
  E116_2 --> E037_2
  E116_2 --> E038_2
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| TM029 | after | E059.1 | E062.1 |
| TM030 | after | E060.1 | E062.1 |
| TM031 | after | E061.1 | E062.1 |
| TM032 | after | E039.1 | E063.1 |
| TM033 | after | E040.1 | E063.1 |
| TM034 | after | E041.1 | E063.1 |
| TM041 | after | E070.1 | E062.2 |
| TM042 | after | E071.1 | E062.5 |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC013 | starts_together | E036.1 | E036.2 | E037.1 | E037.2 |
| CC014 | starts_together | E036.1 | E036.2 | E038.1 | E038.2 |
| CC015 | ends_together | E036.1 | E036.2 | E037.1 | E037.2 |
| CC016 | ends_together | E036.1 | E036.2 | E038.1 | E038.2 |

## Assets and Presentation Breakdown

Each of the three people has a separate record, with no guilt icon shown.

| Owning A | Asset role key | Type/Item identity to bind | asset_path |
| --- | --- | --- | --- |
| A044 | corridor_film | Original corridor film | Assets/objects/Myth/evidence.json |
| A045 | clasp | Original scene button | Assets/objects/Myth/evidence.json |
| A048 | role_board | Three-person responsibility record board | Assets/objects/Myth/case_board.json |
| A049 | glove_mark | Signed-out glove and broken-tooth evidence | Assets/objects/Myth/evidence.json |
