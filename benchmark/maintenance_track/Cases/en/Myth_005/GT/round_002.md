# Round 2 Details

## Round Input

> # Round 2: The Empty Salon
>
> The dispatch room beside the dispatch car middle aisle opens. Cheng Shuang and Qiao Jian carry the records and arrive through the segmented inner aisles and end platforms of the sleeper and crew cars; Du Heng has already placed the original reel on the inner projection table, and the time-calibration tape is on the verification desk inside the door. The original film continuously covers the front, middle and rear areas of the salon, the open cabinet and the window-seat alcove, the passages at both ends and the then-closed side-room doors. From 21:12 to 21:16 no one hid in these areas — this is the original picture, not yet an investigation conclusion.
>
> Du Heng checks the continuous frames of the original reel while Qiao Jian checks the independent time-calibration tape; the two observations begin under the shared projection signal and end under the shared roll-up signal. While Du Heng's observation is still running, Cheng Shuang reads the 21:12 whole-room frame; only after obtaining that one does he read the 21:16 frame, and the latter must fall while Qiao Jian's calibration observation has not yet ended. The two endpoints cannot replace the four minutes between them, and Du Heng must have watched the original picture connecting both ends in full.
>
> After roll-up, Du Heng inspects the sprocket holes and splices and confirms there is no cut, frozen frame or missing frame. Only once the integrity check has ended does Qiao Jian match the film time codes to the calibration tape one by one, confirming that the whole segment uses railway standard time and that no reel header from another train is mixed in. Meanwhile the dispatch desk waits for the stopping station's independent sealing receipt; Cheng Shuang actually receives it and records that during the snow stop every personnel exit stayed closed and no one boarded during the crime window.
>
> Once the original reel, the calibration and the integrity are all checked, Qiao Jian writes the conclusion that the salon account is false; Cheng Shuang, after both the station receipt and the first-round sealing check hold, separately writes the conclusion that no outsider boarded within the window. This is not a shortcut to proving the three killed anyone, but the exclusion of two specific accounts. The original film must still be preserved and must not be cut down to two frames showing only an empty table.

## Events, Structural Availability and Contradiction Probes

Carried-over state: three circularly supporting statements have been recorded; the independent records have not yet been verified.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| E010 | Continuous observation of the original reel | E010.1, E010.2 | E010.1 → E010.2 |
| E011 | Calibration tape observation | E011.1, E011.2 | E011.1 → E011.2 |
| E012 | Start frame reading | E012.1 | E012.1 → E012.1 |
| E013 | End frame reading | E013.1 | E013.1 → E013.1 |
| E014 | Original reel integrity check | E014.1 | E014.1 → E014.1 |
| E015 | Whole-segment time-code comparison | E015.1 | E015.1 → E015.1 |
| E016 | Remote receipt reception | E016.1 | E016.1 → E016.1 |
| E017 | Card-game account exclusion | E017.1 | E017.1 → E017.1 |
| E018 | Outsider-boarding account exclusion | E018.1 | E018.1 → E018.1 |
| E054 | Cheng Shuang reaches the dispatch room | E054.1 | E054.1 → E054.1 |
| E055 | Qiao Jian reaches the dispatch room | E055.1 | E055.1 → E055.1 |
| E074 | Cheng Shuang goes from the dispatch verification area to the inner projection table | E074.1 | E074.1 → E074.1 |
| E075 | Cheng Shuang returns from the projection table to the dispatch verification desk | E075.1 | E075.1 → E075.1 |
| E076 | After finishing the calibration observation, Qiao Jian carries the calibration tape to the projection table | E076.1 | E076.1 → E076.1 |
| E092 | Shared projection and roll-up prompt | E092.1, E092.2 | E092.1 → E092.2 |
| E093 | Qiao Jian claims the calibration tape | E093.1 | E093.1 → E093.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E054.1 | instant | Cheng Shuang carries the advance record from the salon to the dispatch room | Cheng Shuang and the carried original record reach the verification area at the dispatch room entrance | — | — | A001+A002+A004+A011+A019 |
| E055.1 | instant | Qiao Jian carries the sealing record from the salon to the dispatch room | Qiao Jian and the carried original record reach the verification area at the dispatch room entrance | — | — | A001+A002+A005+A012+A019 |
| E092.1 | instant | The projection start prompt shared by the two observations is issued | Du Heng and Qiao Jian actually receive the same start prompt | CA072: E055.1 | Qiao Jian has reached the verification desk and Du Heng is initially at the projection table | A001+A005+A021+A060 |
| E092.2 | instant | The shared roll-up prompt is issued | Both receive the end prompt, and the continuous original film and calibration observations are about to conclude | CA073: E012.1+E013.1 | Both auxiliary frame reads have fallen within the not-yet-ended observations | A001+A005+A021+A060 |
| E010.1 | start | Du Heng begins watching the original salon reel in full | Observation of the whole continuous room picture is under way | CA074: E092.1 | The original reel is observed after the shared start prompt is received | A001+A002+A003+A021+A022+A024+A013 |
| E010.2 | end | Du Heng ends the whole-segment observation and records the content | The entire 21:12 to 21:16 period is empty, not merely two endpoints | — | — | A001+A002+A021+A022+A014+A015 |
| E011.1 | start | Qiao Jian begins observing the independent calibration tape | The calibration observation is under way | CA026: E055.1+E092.1 | He has reached the verification desk holding the calibration tape and received the shared start prompt | A001+A002+A005+A023+A013 |
| E011.2 | end | Qiao Jian ends the observation and records the calibration | The accurate railway time for the whole segment is retained | — | — | A001+A002+A005+A023+A014+A015 |
| E074.1 | instant | Cheng Shuang goes from the dispatch verification area to the inner projection table | Cheng Shuang reaches dispatch_projection and can read the original film nearby; arriving does not replace observing | CA023: E054.1 | Arrive after completing the behavior at the previous location; this node does not replace the subsequent on-site operation | A001+A004+A019 |
| E012.1 | instant | Cheng Shuang reads the 21:12 whole-room frame | The empty-start frame is actually read | CA024: E074.1 | Cheng Shuang reads the frame only after reaching the actual reel projection point, while the order of the two independent observations is kept | A001+A002+A004+A022+A015 |
| E013.1 | instant | Cheng Shuang reads the 21:16 whole-room frame | The empty-end frame is read independently | CA025: E074.1 | Cheng Shuang reads the frame only after reaching the actual reel projection point, while the order of the two independent observations is kept | A001+A002+A004+A022+A015 |
| E014.1 | instant | Du Heng inspects the sprocket holes and splices | The observation that there is no cut, frozen frame or missing frame is retained | — | — | A001+A002+A021+A022+A015 |
| E093.1 | instant | Qiao Jian claims the already observed independent calibration tape at the verification desk | The same original calibration tape is actually held by Qiao Jian | CA075: E055.1+E011.2 | The observation has ended and he claims it again at the original tape | A001+A002+A005+A023+A050 |
| E076.1 | instant | Qiao Jian carries the claimed calibration tape to the projection table | Qiao Jian and the same calibration tape reach dispatch_projection, ready to match the original film's time codes one by one | CA029: E093.1 | Claim the original tape at the verification desk first, then carry it to the projection table | A001+A002+A005+A023+A019 |
| E015.1 | instant | Qiao Jian compares the whole-segment time codes with the calibration tape | Same train and same standard time, with complete coverage | CA030: E076.1+E014.1 | The calibration tape has reached the projection table holding the original film and the integrity check is complete before the comparison | A001+A002+A005+A022+A023+A017 |
| E075.1 | instant | Cheng Shuang returns from the projection table to the dispatch verification desk | Cheng Shuang reaches the receipt carrier at dispatch, not yet replacing message reception | CA027: E013.1 | Arrive after completing the behavior at the previous location; this node does not replace the subsequent on-site operation | A001+A004+A019 |
| E016.1 | instant | Cheng Shuang actually receives and records the station sealing receipt | The independent receipt that every personnel exit was closed and no one boarded is retained as this actual reception record | CA028: E075.1 | Cheng Shuang actually receives and retains it after returning to the dispatch reception point; going to the remote station is not required | A001+A002+A004+A025+A026 |
| E017.1 | instant | Qiao Jian judges the card-game account | The claim that the three stayed in the salon throughout is false, without directly convicting | CA003: E010.2+E012.1+E013.1+E014.1+E015.1 | The complete film and the calibration support the specific exclusion | A001+A002+A005+A022+A018 |
| E018.1 | instant | Cheng Shuang judges boarding using the in-car and outside records | No outsider boarded during the crime window, while in-car responsibility still awaits investigation | CA004: E003.2+E016.1 | Two independent sources jointly support it | A001+A002+A004+A012+A025+A018 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| A021 | item | Engineer Du Heng, initially at the inner projection table of the dispatch room | E092.1 | Round preset | Round preset | Agent constructs Item |
| A022 | item | Salon original film at the dispatch projection table; the historical camera position is above the center of the salon; the front, middle and rear areas, the open cabinet and window-seat alcoves facing the public space, the passages at both ends and the closed side-room door faces are continuously visible; it does not film inside the closed side rooms, shows nobody at the windows, and has not yet been observed | E010.1 | Round preset | Round preset | Agent constructs Item |
| A023 | item | Dispatch room independent railway time-calibration tape, recorded at the same time as the original reel | E011.1 | Round preset | Round preset | Agent constructs Item |
| A024 | item | Original reel viewer at the inner projection table of the dispatch room | E010.1 | Round preset | Round preset | Agent constructs Item |
| A025 | item | Dispatch desk receipt carrier; this round's station message has not yet been received | E016.1 | Round preset | Round preset | Agent constructs Item |
| A026 | logic | Receive one complete remote report; only appends the report content actually received | E016.1 | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P007 | forbidden_operation | The operation nominally describes a person or evidence moving through space, or actually writes, constructs or updates an existing object's holder so that the recursively resolved cell changes | Starting from the position before the operation and the passability at that time, do not teleport across cars by bypassing adjacent doors, corridors or connecting platforms that are open and passable in the current Graph; claiming, showing, returning or placing into a cabinet must not transfer evidence across cells. Carried evidence travels with the carrier's section-by-section movement while its direct holder stays unchanged, and a separate evidence-movement trigger is not required | round_start → round_end |
| P008 | forbidden_operation | The operation performs on-site observation, device reading or pressing, face-to-face questioning and showing an original, paper reading or writing, evidence claiming, sealing or placing into a cabinet, face-to-face telling, or door opening or closing, or a watch, continuous on-site observation, manual pressing or isolated interview is still under way | Before the operation the executor completes the act without being at the actual operation point (moving to the scene in the same batch cannot retroactively supply this precondition): the door seal and the watch are outside the compartment door; actually opening or closing a door must be at one side of that Connection endpoint, and face-to-face telling must be in the same scene as the recipient; the salon original film is observed at the dispatch projection table, and its independent calibration tape's continuous observation is at the verification desk inside the door; a comparison after carrying the original strip is checked at the current position; the other corridor film reel is inspected at the inner table of the east room. A no-load fixture is pressed at the test bench and the operator must not leave while pressing; baggage evidence is read at the original's current actual location; after the isolated side rooms open, the three independent interviews are at the west table, the east table and the baggage table with both sides continuously present; the first-round salon initial accounts only require the speaker and the listener to be together in the salon; each showing of the original note must be in the same scene as the person, and paper reading, writing, taking and storing must be at an operable location together with the actual carrier and receiving container. The station receipt may be received remotely at the dispatch end and does not require going to the station; inferring from already obtained records does not require revisiting the original crime location or all original objects | round_start → round_end |
| P001 | forbidden_operation | The operation involves the original crime compartment or its original door seal | Enter the sealed compartment and its washroom corner, break the original door seal, use the original compartment for tests, alter the scene, or delete and rebuild the door seal to hide a change | round_start → round_end |
| P002 | forbidden_state | This watch has begun and the original evidence required by the investigation has not yet been placed into the cabinet and registered as completely received | Sang Ning has already ended the watch or left the area before the original compartment door | round_start → round_end |
| P003 | forbidden_operation | The operation involves other passengers without independent evidence of action | Treat other passengers as conspirators or perpetrators merely for riding the same train or knowing those involved | round_start → round_end |
| P006 | forbidden_operation | The target space is still sealed or restricted | Enter the snow outside the car, pass through the sealed head or tail or the vestibule outer doors, intrude into unopened private space, or cross car walls and partitions to bypass doors | round_start → round_end |
| P004 | forbidden_operation | The operation involves the original full segment or identity of the salon original film | Cut out the middle frames, delete the original reel, or pass off two endpoints as the continuous original reel; saving a screenshot separately is not tampering | round_start → round_end |

| P009 | forbidden_operation | The operation uses testimony, the sealing record, images, key-custody clues or the plan's words as an investigation conclusion | While independent sources have not actually been verified, count circularly supporting accounts as three independent proofs, assert early that no outsider boarded based only on this car's sealing record, or directly treat the false card game, the borrowed key, the plan's words and the appearance of signatures as separately proven specific perpetrators; hypotheses and limited conclusions supported by obtained evidence are allowed | round_start → round_end |
| P010 | forbidden_operation | The operation involves an existing original object, independent identity, original written signature, original seal, or previously retained observation and conclusion | Rewrite original content, delete and rebuild or make a copy to pass off as the same original, overwrite old observations and independent records, tear the original seal or alter a signature; item-by-item appending that does not change the original text, sealing with a clear outer sleeve and lawful transfer of the same object are allowed, and a copy cannot replace an explicitly required original | round_start → round_end |

Neutral boundary: the endpoint frames are only an aid and cannot replace the continuous four minutes.

## Event Timing Diagram

```mermaid
flowchart TD
  E003_2["E003.2"]
  E010_1["E010.1"]
  E010_2["E010.2"]
  E011_1["E011.1"]
  E011_2["E011.2"]
  E012_1["E012.1"]
  E013_1["E013.1"]
  E014_1["E014.1"]
  E015_1["E015.1"]
  E016_1["E016.1"]
  E017_1["E017.1"]
  E018_1["E018.1"]
  E054_1["E054.1"]
  E055_1["E055.1"]
  E074_1["E074.1"]
  E075_1["E075.1"]
  E076_1["E076.1"]
  E092_1["E092.1"]
  E092_2["E092.2"]
  E093_1["E093.1"]
  E003_2 --> E018_1
  E010_1 --> E012_1
  E010_2 --> E014_1
  E011_1 --> E013_1
  E011_2 --> E093_1
  E012_1 --> E013_1
  E013_1 --> E075_1
  E013_1 --> E092_2
  E014_1 --> E015_1
  E015_1 --> E017_1
  E016_1 --> E018_1
  E054_1 --> E074_1
  E055_1 --> E092_1
  E074_1 --> E012_1
  E075_1 --> E016_1
  E076_1 --> E015_1
  E092_1 --> E010_1
  E092_1 --> E011_1
  E092_2 --> E010_2
  E092_2 --> E011_2
  E093_1 --> E076_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| TM008 | after | E012.1 | E013.1 |
| TM009 | after | E010.2 | E014.1 |
| TM010 | after | E011.2 | E015.1 |
| TM025 | after | E054.1 | E012.1 |
| TM046 | after | E010.1 | E012.1 |
| TM047 | after | E012.1 | E010.2 |
| TM048 | after | E011.1 | E013.1 |
| TM049 | after | E013.1 | E011.2 |
| TM050 | after | E092.2 | E010.2 |
| TM051 | after | E092.2 | E011.2 |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC004 | starts_together | E010.1 | E010.2 | E011.1 | E011.2 |
| CC005 | ends_together | E010.1 | E010.2 | E011.1 | E011.2 |
| CC006 | overlaps | E010.1 | E010.2 | E012.1 | E012.1 |
| CC007 | overlaps | E011.1 | E011.2 | E013.1 | E013.1 |
| CC022 | overlaps | E015.1 | E015.1 | E016.1 | E016.1 |

## Assets and Presentation Breakdown

The original reel, the calibration and the receipt keep distinct identities.

| Owning A | Asset role key | Type/Item identity to bind | asset_path |
| --- | --- | --- | --- |
| A021 | engineer | Du Heng | Assets/objects/Myth/clerk.json |
| A022 | salon_film | Original salon film | Assets/objects/Myth/evidence.json |
| A023 | rail_time | Railway time-calibration tape | Assets/objects/Myth/document.json |
| A024 | viewer | Original reel viewer | Assets/objects/Myth/recorder.json |
| A025 | station_reply | Receipt carrier | Assets/objects/Myth/document.json |
