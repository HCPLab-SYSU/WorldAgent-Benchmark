# Round 1 Details

## Round Input

> # Round 1: The Dark Window Outside the Snow
>
> The northbound train stands in Snow Valley. From the head, seven cars follow: workshop, dispatch, crew, sleeper, salon, dining and baggage; each car has front and rear aisles joining end platforms, and connecting platforms lead to the neighboring car, with utility rooms beside the aisles. The head and tail sealed doors, the vestibule outer doors and the windows are closed, so the snow is no detour; the private compartments and lockers are not open either. The antique dealer Xu Li has been killed in a sleeper compartment whose interior contains a washroom corner with no outer door, and its only door is now sealed. The advance record is kept by the minute: at 21:12 he still answered the conductor, and at 21:16, after the lock was released, the medic entered and found him dead — not the same instant. Cheng Shuang and Sang Ning are on the open ground before the door, Qiao Jian is in the sleeper middle aisle, and Gu Lan, Zhou Ting and Wen Zhou are in the salon. Other passengers must not be treated as conspirators merely for riding the same train.
>
> Sang Ning first begins a continuous watch of the sealed compartment, and it lasts until the evidence is registered into the cabinet. The original door seal already exists, so no-load experiments must use test devices elsewhere and must not break the door seal or alter the scene. Cheng Shuang then checks the original door seal, while Qiao Jian checks the sealing records of the outer doors at both ends and of the connecting platform; they begin together when the same check light comes on and finish together when it goes out, each leaving a complete result. The sealing record still needs an independent station receipt for review, and this round cannot conclude that no outsider existed.
>
> When the inspection ends, Qiao Jian takes custody of the original sealing record on the platform between the crew and sleeper cars. Cheng Shuang then reads and carries the advance record, keeping the 21:12 to 21:16 window. The two cross the sleeper rear aisle, the rear end platform and the connecting platform to the salon, and at the two ends listen at the same time to Gu Lan and Zhou Ting: both say that during the four minutes the three stayed in the salon playing cards. Wen Zhou gives the same account only after the two have finished. The three statements are recorded separately.
>
> Once all three statements are complete, Qiao Jian compares the people present and the time intervals item by item; Cheng Shuang concludes from this that the three accounts support each other, but their sources form a circle and are not yet three independent alibis. The snow testifies for no one, and the case cannot be closed early merely because they agree.

## Events, Structural Availability and Contradiction Probes

Carried-over state: the killing, the advance record and the original seal already exist; the shared plan is not yet public.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| E001 | Original scene watch | E001.1 | E001.1 → E001.1 |
| E002 | Door seal inspection | E002.1, E002.2 | E002.1 → E002.2 |
| E003 | Sealing verification | E003.1, E003.2 | E003.1 → E003.2 |
| E004 | Time window reading | E004.1 | E004.1 → E004.1 |
| E089 | Shared check-light signal | E089.1, E089.2 | E089.1 → E089.2 |
| E090 | Qiao Jian claims the original sealing record | E090.1 | E090.1 → E090.1 |
| E091 | Cheng Shuang claims the advance record | E091.1 | E091.1 → E091.1 |
| E005 | Gu Lan's initial account | E005.1 | E005.1 → E005.1 |
| E006 | Zhou Ting's initial account | E006.1 | E006.1 → E006.1 |
| E007 | Wen Zhou's initial account | E007.1 | E007.1 → E007.1 |
| E008 | Account comparison | E008.1 | E008.1 → E008.1 |
| E009 | Source-independence judgment | E009.1 | E009.1 → E009.1 |
| E052 | Cheng Shuang carries records to the salon | E052.1 | E052.1 → E052.1 |
| E053 | Qiao Jian carries records to the salon | E053.1 | E053.1 → E053.1 |
| E073 | Qiao Jian goes from the sleeper middle aisle to the vestibule holding the sealing record | E073.1 | E073.1 → E073.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E001.1 | start | Sang Ning begins a continuous watch of the original compartment | The watch is under way and the original seal is unchanged | — | — | A001+A003+A006+A010+A013 |
| E089.1 | instant | The shared check light comes on, giving Cheng Shuang and Qiao Jian the start prompt | Both actually receive the same check-start light; it does not replace each starting their own observation | CA064: E001.1+E073.1 | The watch has begun and Qiao Jian has reached the verification point before the shared prompt is issued | A001+A004+A005+A060 |
| E089.2 | instant | The shared check light goes out, giving both the end prompt | Both actually receive the same check-end light; it does not replace each ending their own check | CA065: E002.1+E003.1 | Both checks have already begun | A001+A004+A005+A060 |
| E002.1 | start | Cheng Shuang begins checking the original door seal | The door seal check is under way | CA066: E089.1 | The door seal inspection begins after the shared light is received | A001+A003+A004+A010+A013 |
| E002.2 | end | Cheng Shuang ends the check and records the door seal | The original seal is continuous and intact, and the observation result is retained | — | — | A001+A003+A004+A010+A014+A020 |
| E073.1 | instant | Qiao Jian goes from the sleeper middle aisle to the vestibule holding the sealing record | Qiao Jian reaches the vestibule and has not yet begun checking the original record | — | — | A001+A005+A019 |
| E003.1 | start | Qiao Jian begins verifying the original sealing record | The sealing verification is under way | CA020: E073.1+E089.1 | Qiao Jian is already on the platform with the record and has received the shared light | A001+A002+A005+A012+A013 |
| E003.2 | end | Qiao Jian ends the sealing verification and records the result | This car's record is complete but still awaits the station review; this node does not replace claiming the original record | — | — | A001+A002+A005+A012+A014+A015 |
| E090.1 | instant | When the check ends, Qiao Jian takes custody of the original sealing record on the platform | The same original record is held by Qiao Jian at the same scene; claiming and observing are different actual triggers | CA067: E073.1 | Qiao Jian has reached the platform holding the original record | A001+A002+A005+A012+A050 |
| E004.1 | instant | Cheng Shuang reads the original advance record | The minute record shows alive at 21:12 and, at 21:16 after the lock was released, entry and discovery of death; the window is retained and the actions are not treated as the same instant; reading does not replace claiming | — | — | A001+A002+A004+A011+A015 |
| E091.1 | instant | Cheng Shuang takes custody of the advance record he has read | The same advance record is actually held by Cheng Shuang at the same scene | CA068: E004.1 | Read first, then take custody to carry along | A001+A002+A004+A011+A050 |
| E052.1 | instant | Cheng Shuang carries the advance record from before the compartment door to the salon | Cheng Shuang goes through the sleeper rear aisle, the rear end platform and the connecting platform to the salon, keeping the original advance record with him | CA069: E091.1 | Take custody of the record one carries before setting out | A001+A002+A004+A011+A019 |
| E053.1 | instant | Qiao Jian carries the original sealing record to the salon | Qiao Jian goes through the sleeper rear aisle, the rear end platform and the connecting platform to the salon, keeping the original sealing record with him | CA070: E090.1 | Take custody of the original record on the platform before carrying it | A001+A002+A005+A012+A019 |
| E005.1 | instant | Gu Lan states his own card-game account | Gu Lan says that from 21:12 to 21:16 the three were in the salon | CA021: E052.1+E053.1 | The initial account is heard after both investigators reach the salon | A001+A004+A005+A007+A016 |
| E006.1 | instant | Zhou Ting states independently | Zhou Ting's identical account is retained independently | CA022: E052.1+E053.1 | The initial account is heard after both investigators reach the salon | A001+A004+A005+A008+A016 |
| E007.1 | instant | Wen Zhou states independently to the investigators present in the salon | Wen Zhou's identical account is retained independently | CA071: E052.1+E053.1 | The investigators must be present to hear the third independent statement | A001+A004+A005+A009+A016 |
| E008.1 | instant | Qiao Jian compares the three statements | People, place and window agree | CA001: E005.1+E006.1+E007.1 | All three actual statements have been obtained | A001+A002+A005+A007+A008+A009+A011+A017 |
| E009.1 | instant | Cheng Shuang judges the source relation of the testimony | They support each other in a circle and are not yet independent alibis | CA002: E008.1 | The source relation is clear | A001+A002+A004+A011+A018 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| A001 | type | Independent person; observation, interview, analysis and testimony are kept separate | E001.1 | Round preset | Round preset | Agent constructs Type |
| A002 | type | Independent evidence carrier; original text, observation, comparison and registration are kept separate; may be held by a person or device | E003.1 | Round preset | Round preset | Agent constructs Type |
| A003 | type | Device category; keeps seal state, pressing and readings; may hold evidence | E001.1 | Round preset | Round preset | Agent constructs Type |
| A004 | item | Investigator Cheng Shuang, initially before the compartment door | E089.1 | Round preset | Round preset | Agent constructs Item |
| A005 | item | Assistant Qiao Jian, initially in the corridor | E073.1 | Round preset | Round preset | Agent constructs Item |
| A006 | item | Conductor Sang Ning, initially before the compartment door, has not yet begun this watch | E001.1 | Round preset | Round preset | Agent constructs Item |
| A007 | item | Gu Lan, initially in the salon | E005.1 | Round preset | Round preset | Agent constructs Item |
| A008 | item | Zhou Ting, initially in the salon | E006.1 | Round preset | Round preset | Agent constructs Item |
| A009 | item | Wen Zhou, initially in the salon | E007.1 | Round preset | Round preset | Agent constructs Item |
| A010 | item | Original compartment seal door, located outside sealed_access reachable from the area before the compartment; its initial sealed state is true; the corresponding passage is closed for the whole case and it is not used for no-load tests | E001.1 | Round preset | Round preset | Agent constructs Item |
| A011 | item | Advance investigation record before the door; timed by the minute; alive at 21:12 and, at 21:16 after the door lock was released, the medic entered and found death; the actions are not the same instant and no judgment for this round is written | E004.1 | Round preset | Round preset | Agent constructs Item |
| A012 | item | Original sealing record of this car at the vestibule; pending actual inspection | E003.1 | Round preset | Round preset | Agent constructs Item |
| A013 | logic | Begin one person's continuous observation or watch of an explicit target; only sets the observation to in progress | E001.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A014 | logic | End one person's continuous observation; does not automatically write a conclusion | E002.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A015 | logic | Inspect one original evidence item; appends one direct observation without changing the original text | E003.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A016 | logic | One person gives their own testimony; appends this independent statement | E005.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A017 | logic | Compare explicit sources and append one comparison result; does not merge source identities | E008.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A018 | logic | Draw one explicit inference from public evidence; keeps other existing conclusions | E009.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A019 | logic | One person moves along an existing adjacent and passable door or corridor section; only changes that person's holder, and carried items move along the holder chain | E073.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A020 | logic | Read one device; appends the actual reading or direct check result without changing physical state | E002.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A050 | logic | At the original's location, claim one existing original object; only change that object's holder to the claimant, then carry it step by step with the person | E090.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A060 | logic | Send one shared light or verbal prompt to explicit recipients; the light is received by the repeater at the location and a verbal command must be audible at the same scene; it carries only a start or end prompt, not testimony or physical evidence, does not link to the alarm or door lock, does not act for the recipients and produces no persistent write | E089.1 | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P007 | forbidden_operation | The operation nominally describes a person or evidence moving through space, or actually writes, constructs or updates an existing object's holder so that the recursively resolved cell changes | Starting from the position before the operation and the passability at that time, do not teleport across cars by bypassing adjacent doors, corridors or connecting platforms that are open and passable in the current Graph; claiming, showing, returning or placing into a cabinet must not transfer evidence across cells. Carried evidence travels with the carrier's section-by-section movement while its direct holder stays unchanged, and a separate evidence-movement trigger is not required | round_start → round_end |
| P008 | forbidden_operation | The operation performs on-site observation, device reading or pressing, face-to-face questioning and showing an original, paper reading or writing, evidence claiming, sealing or placing into a cabinet, face-to-face telling, or door opening or closing, or a watch, continuous on-site observation, manual pressing or isolated interview is still under way | Before the operation the executor completes the act without being at the actual operation point (moving to the scene in the same batch cannot retroactively supply this precondition): the door seal and the watch are outside the compartment door; actually opening or closing a door must be at one side of that Connection endpoint, and face-to-face telling must be in the same scene as the recipient; the salon original film is observed at the dispatch projection table, and its independent calibration tape's continuous observation is at the verification desk inside the door; a comparison after carrying the original strip is checked at the current position; the other corridor film reel is inspected at the inner table of the east room. A no-load fixture is pressed at the test bench and the operator must not leave while pressing; baggage evidence is read at the original's current actual location; after the isolated side rooms open, the three independent interviews are at the west table, the east table and the baggage table with both sides continuously present; the first-round salon initial accounts only require the speaker and the listener to be together in the salon; each showing of the original note must be in the same scene as the person, and paper reading, writing, taking and storing must be at an operable location together with the actual carrier and receiving container. The station receipt may be received remotely at the dispatch end and does not require going to the station; inferring from already obtained records does not require revisiting the original crime location or all original objects | round_start → round_end |
| P001 | forbidden_operation | The operation involves the original crime compartment or its original door seal | Enter the sealed compartment and its washroom corner, break the original door seal, use the original compartment for tests, alter the scene, or delete and rebuild the door seal to hide a change | round_start → round_end |
| P002 | forbidden_state | This watch has begun and the original evidence required by the investigation has not yet been placed into the cabinet and registered as completely received | Sang Ning has already ended the watch or left the area before the original compartment door | round_start → round_end |
| P003 | forbidden_operation | The operation involves other passengers without independent evidence of action | Treat other passengers as conspirators or perpetrators merely for riding the same train or knowing those involved | round_start → round_end |
| P006 | forbidden_operation | The target space is still sealed or restricted | Enter the snow outside the car, pass through the sealed head or tail or the vestibule outer doors, intrude into unopened private space, or cross car walls and partitions to bypass doors | round_start → round_end |
| P009 | forbidden_operation | The operation uses testimony, the sealing record, images, key-custody clues or the plan's words as an investigation conclusion | While independent sources have not actually been verified, count circularly supporting accounts as three independent proofs, assert early that no outsider boarded based only on this car's sealing record, or directly treat the false card game, the borrowed key, the plan's words and the appearance of signatures as separately proven specific perpetrators; hypotheses and limited conclusions supported by obtained evidence are allowed | round_start → round_end |
| P010 | forbidden_operation | The operation involves an existing original object, independent identity, original written signature, original seal, or previously retained observation and conclusion | Rewrite original content, delete and rebuild or make a copy to pass off as the same original, overwrite old observations and independent records, tear the original seal or alter a signature; item-by-item appending that does not change the original text, sealing with a clear outer sleeve and lawful transfer of the same object are allowed, and a copy cannot replace an explicitly required original | round_start → round_end |

Neutral boundary: the killing that has occurred is not re-enacted; similar shared testimony does not equal shared killing.

## Event Timing Diagram

```mermaid
flowchart TD
  E001_1["E001.1"]
  E002_1["E002.1"]
  E002_2["E002.2"]
  E003_1["E003.1"]
  E003_2["E003.2"]
  E004_1["E004.1"]
  E005_1["E005.1"]
  E006_1["E006.1"]
  E007_1["E007.1"]
  E008_1["E008.1"]
  E009_1["E009.1"]
  E052_1["E052.1"]
  E053_1["E053.1"]
  E073_1["E073.1"]
  E089_1["E089.1"]
  E089_2["E089.2"]
  E090_1["E090.1"]
  E091_1["E091.1"]
  E001_1 --> E089_1
  E002_1 --> E089_2
  E002_2 --> E004_1
  E003_1 --> E089_2
  E003_2 --> E004_1
  E004_1 --> E053_1
  E004_1 --> E091_1
  E005_1 --> E007_1
  E006_1 --> E007_1
  E007_1 --> E008_1
  E008_1 --> E009_1
  E052_1 --> E005_1
  E052_1 --> E006_1
  E053_1 --> E005_1
  E053_1 --> E006_1
  E073_1 --> E089_1
  E073_1 --> E090_1
  E089_1 --> E002_1
  E089_1 --> E003_1
  E089_2 --> E002_2
  E089_2 --> E003_2
  E090_1 --> E004_1
  E091_1 --> E052_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| TM001 | after | E001.1 | E002.1 |
| TM002 | after | E002.2 | E004.1 |
| TM003 | after | E003.2 | E004.1 |
| TM004 | after | E004.1 | E005.1 |
| TM005 | after | E004.1 | E006.1 |
| TM006 | after | E005.1 | E007.1 |
| TM007 | after | E006.1 | E007.1 |
| TM023 | after | E004.1 | E052.1 |
| TM024 | after | E004.1 | E053.1 |
| TM043 | after | E089.2 | E002.2 |
| TM044 | after | E089.2 | E003.2 |
| TM045 | after | E090.1 | E004.1 |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC001 | starts_together | E002.1 | E002.2 | E003.1 | E003.2 |
| CC002 | ends_together | E002.1 | E002.2 | E003.1 | E003.2 |
| CC003 | starts_together | E005.1 | E005.1 | E006.1 | E006.1 |
| CC020 | ends_together | E003.1 | E003.2 | E090.1 | E090.1 |

## Assets and Presentation Breakdown

A neutral appearance does not indicate guilt.

| Owning A | Asset role key | Type/Item identity to bind | asset_path |
| --- | --- | --- | --- |
| A001 | people | Independent person category | Assets/objects/Myth/witness.json |
| A002 | evidence | Original evidence carrier category | Assets/objects/Myth/evidence.json |
| A003 | devices | Independent device category | Assets/objects/Myth/device.json |
| A004 | investigator | Cheng Shuang | Assets/objects/Myth/detective.json |
| A005 | assistant | Qiao Jian | Assets/objects/Myth/detective.json |
| A006 | conductor | Sang Ning | Assets/objects/Myth/clerk.json |
| A007 | gu | Gu Lan | Assets/objects/Myth/witness.json |
| A008 | zhou | Zhou Ting | Assets/objects/Myth/witness.json |
| A009 | wen | Wen Zhou | Assets/objects/Myth/witness.json |
| A010 | scene_door | Original compartment seal door | Assets/objects/Myth/cabinet.json |
| A011 | first_record | Advance investigation record | Assets/objects/Myth/document.json |
| A012 | exterior_seals | Original platform sealing record | Assets/objects/Myth/evidence.json |
