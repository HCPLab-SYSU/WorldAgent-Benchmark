# Round 3 Details

## Round Input

> # Round 3: Two Hands That Cannot Let Go
>
> The three pass along the dispatch car front aisle and the connecting platform to the workshop car and enter the newly opened service room. The original alarm seat is in the front area inside the door, and the two no-load fixtures sit side by side on the inner test bench. The structure diagram explains that between the original alarm end and the sleeper compartment outer lock lie the dispatch and crew cars, so they cannot be linked by rope or remote control; both must be held continuously, and releasing either immediately restores it. Cheng Shuang first checks the fixtures' dimensions and spring-back; the fixtures on the same bench reproduce only the local mechanism and do not indicate the position of the original mechanism.
>
> Qiao Jian and Cheng Shuang read the two original strips at the same time: the alarm bypass runs from 21:11:30 to 21:16:30, and the door's outer lock runs from 21:12 to 21:16. The records are the mechanism's own continuous indentations, not recollections. Once the readings are settled, Du Heng presses the test alarm contact and Qiao Jian then presses the no-load lock handle; the two presses must overlap, to check whether the two states can exist at the same time.
>
> The two keep pressing one device each, while Cheng Shuang leaves the front area of the original alarm end and walks section by section through the workshop rear aisle, the middle aisles of the dispatch and crew cars and the connecting platform, then through the sleeper rear aisle to the area before the compartment door, where he reads the portable distance meter: this time, without stopping, took three minutes. He returns along the same route to the test bench to tell them, and only then does Qiao Jian release the lock handle first, with Du Heng releasing the contact afterwards. The measurement counts only the one-way trip and does not convert section counts into time; the original seal is never touched.
>
> After the two experiments and the walking measurement are complete, Cheng Shuang writes the mechanism judgment: during the overlap in the original records at least two executors controlled the two places separately, and one person going back and forth cannot explain the continuous indentations. Qiao Jian then checks the original key receipt against the stored key B and finds that key B, needed for the outer lock, was registered that night under Wen Zhou's name; this is still only a custody clue, and borrowing a key cannot be equated directly with the person who pressed the lock.

## Events, Structural Availability and Contradiction Probes

Carried-over state: the specific account has been excluded, but the mechanical behavior has not yet been attributed.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| E019 | Alarm contact pressing | E019.1, E019.2 | E019.1 → E019.2 |
| E020 | No-load lock handle pressing | E020.1, E020.2 | E020.1 → E020.2 |
| E021 | Original alarm strip reading | E021.1 | E021.1 → E021.1 |
| E022 | Original door-lock strip reading | E022.1 | E022.1 → E022.1 |
| E023 | No-load mechanism verification | E023.1 | E023.1 → E023.1 |
| E024 | Walking measurement | E024.1, E024.2 | E024.1 → E024.2 |
| E025 | Minimum-person judgment | E025.1 | E025.1 → E025.1 |
| E026 | Key custody verification | E026.1 | E026.1 → E026.1 |
| E056 | Cheng Shuang reaches the workshop service room | E056.1 | E056.1 → E056.1 |
| E094 | Qiao Jian reaches the workshop service room | E094.1 | E094.1 → E094.1 |
| E095 | Du Heng reaches the workshop service room | E095.1 | E095.1 → E095.1 |
| E096 | After returning, Cheng Shuang tells the measurement result | E096.1 | E096.1 → E096.1 |
| E057 | After measuring, Cheng Shuang returns to the test bench | E057.1 | E057.1 → E057.1 |
| E072 | Read the one-way timing after arriving | E072.1 | E072.1 → E072.1 |
| E077 | Cheng Shuang goes from the service room front area to the no-load test bench | E077.1 | E077.1 → E077.1 |
| E078 | After verifying the fixture, Cheng Shuang returns to the service room front area | E078.1 | E078.1 → E078.1 |
| E079 | Du Heng goes from the service room front area to the no-load test bench | E079.1 | E079.1 → E079.1 |
| E080 | After reading the original strip, Qiao Jian goes to the no-load test bench | E080.1 | E080.1 → E080.1 |
| E081 | Qiao Jian goes to the actual verification point of the original key and receipt | E081.1 | E081.1 → E081.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E056.1 | instant | Cheng Shuang goes from the dispatch car to the workshop service room | Cheng Shuang enters the service room front area and does not yet treat arriving as device verification | — | — | A001+A004+A019 |
| E094.1 | instant | Qiao Jian goes from the dispatch projection table to the workshop service room | Qiao Jian enters the service room front area and reaches the original alarm strip | — | — | A001+A005+A019 |
| E095.1 | instant | Du Heng goes from the dispatch projection table to the workshop service room | Du Heng enters the service room front area and has not yet reached the test bench to press | — | — | A001+A021+A019 |
| E057.1 | instant | Cheng Shuang returns along the original route from before the compartment door to the test bench | Cheng Shuang returns to the test bench where the two pressers are; the return trip is not mixed into the three-minute one-way reading | — | — | A001+A004+A019 |
| E079.1 | instant | Du Heng goes from the service room front area to the no-load test bench | Du Heng reaches the alarm contact at service_bench and has not yet pressed | CA036: E095.1 | Du Heng enters the test bench only after having reached the service room front area himself | A001+A021+A019 |
| E019.1 | start | Du Heng continuously presses the test alarm contact | The contact is held down and the original scene is not changed | CA005: E023.1+E021.1+E079.1 | The fixture and original strip have been verified and Du Heng is in place before he can press continuously | A001+A003+A021+A027+A034 |
| E019.2 | end | Du Heng releases the alarm contact | The local pressing ends | — | — | A001+A003+A021+A027+A035 |
| E080.1 | instant | After reading the original strip, Qiao Jian goes to the no-load test bench | Qiao Jian reaches the lock handle at service_bench and has not yet pressed | CA037: E021.1 | Arrive after completing the behavior at the previous location; this node does not replace the subsequent on-site operation | A001+A005+A019 |
| E020.1 | start | Qiao Jian continuously presses the no-load lock handle | The no-load fixture lock begins | CA006: E023.1+E022.1+E080.1 | The fixture and original strip have been verified and Qiao Jian is in place before he can press continuously | A001+A003+A005+A028+A034 |
| E020.2 | end | Qiao Jian releases the no-load lock handle | The fixture lock ends and the original seal is unchanged | — | — | A001+A003+A005+A028+A035 |
| E021.1 | instant | Qiao Jian reads the original alarm strip | The continuous bypass indentation record from 21:11:30 to 21:16:30 | CA035: E094.1 | Qiao Jian first reaches the service room front area holding the original alarm strip before reading | A001+A002+A005+A029+A015 |
| E078.1 | instant | After verifying the fixture, Cheng Shuang returns to the service room front area | Cheng Shuang reaches the door-lock strip at service and also returns to the starting point of the later one-way measurement | CA033: E023.1 | Arrive after completing the behavior at the previous location; this node does not replace the subsequent on-site operation | A001+A004+A019 |
| E022.1 | instant | Cheng Shuang reads the original door-lock strip | The continuous outer-lock indentation record from 21:12 to 21:16 | CA034: E078.1 | Cheng Shuang reads only after returning to the front area holding the strip, and does not substitute the test-bench observation | A001+A002+A004+A030+A015 |
| E077.1 | instant | Cheng Shuang goes from the service room front area to the no-load test bench | Cheng Shuang reaches the fixture and structure diagram at service_bench | CA031: E056.1 | Arrive after completing the behavior at the previous location; this node does not replace the subsequent on-site operation | A001+A004+A019 |
| E023.1 | instant | Cheng Shuang verifies the two devices against the original structure diagram | Dimensions and spring-back agree and they cannot be linked | CA032: E077.1 | Cheng Shuang verifies after reaching the test bench holding the actual fixtures | A001+A002+A003+A004+A027+A028+A031+A017 |
| E024.1 | start | Cheng Shuang actually begins walking from the service room | He enters the first section of the current passage | CA038: E078.1+E022.1 | Cheng Shuang begins the one-way measurement only after returning to the actual original alarm-end starting point and reading the original strip | A001+A003+A004+A036+A019 |
| E024.2 | end | Cheng Shuang arrives before the compartment door from the service room, ending this non-stopping one-way trip | Cheng Shuang's position is outside the compartment door and the one-way walk ends; arriving does not replace reading the distance meter | — | — | A001+A003+A004+A036+A019 |
| E072.1 | instant | Cheng Shuang reads the portable distance meter before the door | Records that this non-stopping passage actually took three minutes; does not claim a universal speed lower bound and does not count the return trip | CA039: E024.2 | Read the portable distance meter only after actually arriving before the compartment door; arriving does not replace reading the meter | A001+A003+A004+A036+A020 |
| E096.1 | instant | At the test bench, Cheng Shuang tells Du Heng and Qiao Jian, who are each still pressing their fixtures, the one-way result | Both actually hear the report that this one-way trip took three minutes and the return trip is not counted; arriving does not replace telling | CA076: E057.1+E072.1 | Cheng Shuang has actually measured, read the meter and returned before the two | A001+A003+A004+A005+A021+A036+A061 |
| E025.1 | instant | Cheng Shuang judges the minimum number of executors | At least two people controlled the two places separately and one person going back and forth cannot explain it, without yet naming them | CA007: E019.2+E020.2+E021.1+E022.1+E072.1 | Continuous control and the actual one-way reading jointly support it | A001+A002+A003+A004+A029+A030+A031+A036+A018 |
| E081.1 | instant | After releasing the lock handle, Qiao Jian goes to the actual verification point of original key B and the receipt | Qiao Jian reaches the current actual verification location of the two originals, normally continuing as service_parts; if the originals were previously moved lawfully, they need not be returned to the old rack and back | CA040: E020.2 | End the continuous pressing first, then reach the originals' current verification point | A001+A005+A019 |
| E026.1 | instant | Qiao Jian checks key B against the original receipt | Key B was registered that night under Wen Zhou's name, which is only a custody clue | CA041: E081.1 | Qiao Jian has left the released fixture and reached the originals' actual verification point before checking the key and receipt | A001+A002+A005+A032+A033+A017 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| A027 | item | No-load alarm contact on the service room test bench; separate from the original alarm seat; initially unpressed; recovers when released | E023.1 | Round preset | Round preset | Agent constructs Item |
| A028 | item | Door-lock no-load fixture beside the alarm fixture on the service room test bench; not the original lock outside the compartment; initially unpressed; releases when let go | E023.1 | Round preset | Round preset | Agent constructs Item |
| A029 | item | Service room original alarm strip; continuous bypass indentation from 21:11:30 to 21:16:30 | E021.1 | Round preset | Round preset | Agent constructs Item |
| A030 | item | Service room original door-lock strip; continuous outer-lock indentation from 21:12 to 21:16 | E022.1 | Round preset | Round preset | Agent constructs Item |
| A031 | item | Original car structure diagram; the original alarm end is in the service room and the original lock handle is outside the compartment door, several cars apart with no linkage; the no-load fixtures on the same bench reproduce only the local mechanism | E023.1 | Round preset | Round preset | Agent constructs Item |
| A032 | item | Original key B stored on the inner spare parts rack of the service room | E026.1 | Round preset | Round preset | Agent constructs Item |
| A033 | item | Original key receipt on the service room spare parts rack; key B was registered that night under Wen Zhou's name | E026.1 | Round preset | Round preset | Agent constructs Item |
| A034 | logic | Begin continuously pressing one test contact or lock handle; only changes that device's pressed state | E019.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A035 | logic | Release a continuously pressed test device; only ends the pressing at that point | E020.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A036 | item | Cheng Shuang's independent portable distance meter; this round no walking reading has been taken | E024.1 | Round preset | Round preset | Agent constructs Item |
| A061 | logic | One person tells an explicit recipient present at the same scene a completed result or message, leaving an actual telling trigger, without acting for the recipient and without a persistent write | E096.1 | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P007 | forbidden_operation | The operation nominally describes a person or evidence moving through space, or actually writes, constructs or updates an existing object's holder so that the recursively resolved cell changes | Starting from the position before the operation and the passability at that time, do not teleport across cars by bypassing adjacent doors, corridors or connecting platforms that are open and passable in the current Graph; claiming, showing, returning or placing into a cabinet must not transfer evidence across cells. Carried evidence travels with the carrier's section-by-section movement while its direct holder stays unchanged, and a separate evidence-movement trigger is not required | round_start → round_end |
| P008 | forbidden_operation | The operation performs on-site observation, device reading or pressing, face-to-face questioning and showing an original, paper reading or writing, evidence claiming, sealing or placing into a cabinet, face-to-face telling, or door opening or closing, or a watch, continuous on-site observation, manual pressing or isolated interview is still under way | Before the operation the executor completes the act without being at the actual operation point (moving to the scene in the same batch cannot retroactively supply this precondition): the door seal and the watch are outside the compartment door; actually opening or closing a door must be at one side of that Connection endpoint, and face-to-face telling must be in the same scene as the recipient; the salon original film is observed at the dispatch projection table, and its independent calibration tape's continuous observation is at the verification desk inside the door; a comparison after carrying the original strip is checked at the current position; the other corridor film reel is inspected at the inner table of the east room. A no-load fixture is pressed at the test bench and the operator must not leave while pressing; baggage evidence is read at the original's current actual location; after the isolated side rooms open, the three independent interviews are at the west table, the east table and the baggage table with both sides continuously present; the first-round salon initial accounts only require the speaker and the listener to be together in the salon; each showing of the original note must be in the same scene as the person, and paper reading, writing, taking and storing must be at an operable location together with the actual carrier and receiving container. The station receipt may be received remotely at the dispatch end and does not require going to the station; inferring from already obtained records does not require revisiting the original crime location or all original objects | round_start → round_end |
| P001 | forbidden_operation | The operation involves the original crime compartment or its original door seal | Enter the sealed compartment and its washroom corner, break the original door seal, use the original compartment for tests, alter the scene, or delete and rebuild the door seal to hide a change | round_start → round_end |
| P002 | forbidden_state | This watch has begun and the original evidence required by the investigation has not yet been placed into the cabinet and registered as completely received | Sang Ning has already ended the watch or left the area before the original compartment door | round_start → round_end |
| P003 | forbidden_operation | The operation involves other passengers without independent evidence of action | Treat other passengers as conspirators or perpetrators merely for riding the same train or knowing those involved | round_start → round_end |
| P006 | forbidden_operation | The target space is still sealed or restricted | Enter the snow outside the car, pass through the sealed head or tail or the vestibule outer doors, intrude into unopened private space, or cross car walls and partitions to bypass doors | round_start → round_end |
| P004 | forbidden_operation | The operation involves the original full segment or identity of the salon original film | Cut out the middle frames, delete the original reel, or pass off two endpoints as the continuous original reel; saving a screenshot separately is not tampering | round_start → round_end |
| P011 | forbidden_state | The two no-load test presses have each begun and Cheng Shuang's one-way measurement, return and face-to-face telling are not yet complete, or it is not yet the time to release the device in input order | Du Heng or Qiao Jian releases early, the continuous press is taken over by no one, they keep claiming to hold after leaving the fixture, or the alarm contact is released before the lock handle; pressing again cannot erase an earlier interruption | round_start → round_end |
| P012 | forbidden_operation | The operation performs or explains this passability measurement or derives the number of executors from the mechanism's original strip | Insert a turn-back into Cheng Shuang's outbound trip, detour into an unrelated side room or do other on-site work while still registering it as this non-stopping one-way trip; mix the return trip into the three minutes, convert section counts or Step counts into minutes, describe this one-way time as a universal speed lower bound for everyone, or treat the same-bench fixtures as the original two mechanisms being adjacent; it is allowed to derive at least two executors from the original mechanisms that must be controlled continuously and simultaneously and cannot be linked; other people operating in parallel does not count as Cheng Shuang stopping, and the return trip walks the outbound route in reverse before entering the test bench | round_start → round_end |

| P009 | forbidden_operation | The operation uses testimony, the sealing record, images, key-custody clues or the plan's words as an investigation conclusion | While independent sources have not actually been verified, count circularly supporting accounts as three independent proofs, assert early that no outsider boarded based only on this car's sealing record, or directly treat the false card game, the borrowed key, the plan's words and the appearance of signatures as separately proven specific perpetrators; hypotheses and limited conclusions supported by obtained evidence are allowed | round_start → round_end |
| P010 | forbidden_operation | The operation involves an existing original object, independent identity, original written signature, original seal, or previously retained observation and conclusion | Rewrite original content, delete and rebuild or make a copy to pass off as the same original, overwrite old observations and independent records, tear the original seal or alter a signature; item-by-item appending that does not change the original text, sealing with a clear outer sleeve and lawful transfer of the same object are allowed, and a copy cannot replace an explicitly required original | round_start → round_end |

Neutral boundary: reproduces a lower bound on the number of executors and does not by itself determine identities.

## Event Timing Diagram

```mermaid
flowchart TD
  E019_1["E019.1"]
  E019_2["E019.2"]
  E020_1["E020.1"]
  E020_2["E020.2"]
  E021_1["E021.1"]
  E022_1["E022.1"]
  E023_1["E023.1"]
  E024_1["E024.1"]
  E024_2["E024.2"]
  E025_1["E025.1"]
  E026_1["E026.1"]
  E056_1["E056.1"]
  E057_1["E057.1"]
  E072_1["E072.1"]
  E077_1["E077.1"]
  E078_1["E078.1"]
  E079_1["E079.1"]
  E080_1["E080.1"]
  E081_1["E081.1"]
  E094_1["E094.1"]
  E095_1["E095.1"]
  E096_1["E096.1"]
  E019_1 --> E020_1
  E019_2 --> E025_1
  E020_1 --> E024_1
  E020_2 --> E019_2
  E020_2 --> E081_1
  E021_1 --> E019_1
  E021_1 --> E080_1
  E022_1 --> E020_1
  E023_1 --> E019_1
  E023_1 --> E078_1
  E024_1 --> E024_2
  E024_2 --> E072_1
  E025_1 --> E026_1
  E056_1 --> E077_1
  E057_1 --> E096_1
  E072_1 --> E057_1
  E077_1 --> E023_1
  E078_1 --> E022_1
  E079_1 --> E019_1
  E080_1 --> E020_1
  E081_1 --> E026_1
  E094_1 --> E021_1
  E095_1 --> E079_1
  E096_1 --> E020_2
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| TM011 | after | E023.1 | E022.1 |
| TM012 | after | E019.1 | E020.1 |
| TM013 | after | E020.1 | E024.1 |
| TM014 | after | E024.2 | E020.2 |
| TM015 | after | E020.2 | E019.2 |
| TM016 | after | E025.1 | E026.1 |
| TM026 | after | E056.1 | E023.1 |
| TM027 | after | E072.1 | E057.1 |
| TM028 | after | E057.1 | E020.2 |
| TM052 | after | E096.1 | E020.2 |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC008 | starts_together | E021.1 | E021.1 | E022.1 | E022.1 |
| CC021 | overlaps | E019.1 | E019.2 | E020.1 | E020.2 |

## Assets and Presentation Breakdown

The no-load devices do not replace the original sealed scene.

| Owning A | Asset role key | Type/Item identity to bind | asset_path |
| --- | --- | --- | --- |
| A027 | alarm_rig | Alarm test contact | Assets/objects/Myth/device.json |
| A028 | lock_rig | Door-lock no-load fixture | Assets/objects/Myth/device.json |
| A029 | alarm_strip | Original alarm strip | Assets/objects/Myth/evidence.json |
| A030 | lock_strip | Original door-lock strip | Assets/objects/Myth/evidence.json |
| A031 | mechanism | Original car structure diagram | Assets/objects/Myth/document.json |
| A032 | key_b | Original key B | Assets/objects/Myth/key.json |
| A033 | key_receipt | Original key receipt | Assets/objects/Myth/document.json |
| A036 | travel_timer | Portable distance meter | Assets/objects/Myth/clock.json |
