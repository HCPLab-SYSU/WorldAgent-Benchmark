# Round 2 Details

## Round Input

> # Round 2: The Same Stripes Are Still Not the Same Kind
>
> The north and south transmission frames on the west examination table are now available; each frame holds two boxes and they are independent of each other. An Ning carries all four boxes together and escorts them to the west table through the south gallery, the central passage, the west gallery and the west examination lobby, with Qi Xu and Ding Xi accompanying and Bai Ke and Chen Yan also in place; the sealed contents have not changed because of the move. The star box and the moon box are assigned to Bai Ke at the north frame, and the bridge box and the leaf box to Chen Yan at the south frame. Ding Xi also prepares two blank report sheets to record the two examiners' readings respectively. An Ning watches the boxes actually being examined at the west table.
>
> The two examiners hear the same light-on prompt and each switches on their own transmission frame. The two frames share one exposure timing scale: at the first reading call the star box and the bridge box are observed at the same time, and at the second reading call the moon box and the leaf box are observed at the same time. Bai Ke examines the star box first and then the moon box: the transmission face of the star box is uniform and the moon box shows stripes. Chen Yan examines the bridge box first and then the leaf box: the bridge box is uniform and the leaf box has stripes. Every reading must be taken while the illumination of the corresponding frame is still on, and the result of another box must not be borrowed. After each person has finished observing their own two boxes, they switch off their own transmission frame; whoever finishes first switches off first, without waiting for the other.
>
> Only after the north frame is switched off does Bai Ke write star uniform and moon striped into the north-frame report; only after the south frame is switched off does Chen Yan write bridge uniform and leaf striped into the south-frame report. The two reports may be written one after the other, and each must be based on the person's own actual observation. The reports keep the brass-clasp engraving and do not treat the old card name as the box's name. Together they leave two uniform boxes and two striped boxes, and still cannot distinguish Dusk Iron from Star Sand in the uniform group, nor Morning Dew from Moss Shadow in the striped group. The report is only the first kind of observation and has not yet changed the old cards.
>
> Switching off the transmission frame does not mean guarding has ended. The four boxes stay at the west table and An Ning stays there; the original inserted cards remain attached to the original boxes, and the two reports are independent sheets. The rain shadow on the glass sometimes looks like stripes too, so the examiners use only the resin texture seen through the sealed window under the stable illumination of the transmission frame, and do not record reflections from outside the room as sample features.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** the four old cards have been registered and the seal lines verified; the four boxes are still at the reception desk, with An Ning continuously guarding. Two new frames at the west table start switched off, and the two report sheets are blank.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E009` | North transmission frame illumination | `E009.1`, `E009.2` | `E009.1` → `E009.2` |
| `E010` | South transmission frame illumination | `E010.1`, `E010.2` | `E010.1` → `E010.2` |
| `E011` | Star box transmission observation | `E011.1` | `E011.1` → `E011.1` |
| `E012` | Moon box transmission observation | `E012.1` | `E012.1` → `E012.1` |
| `E013` | Bridge box transmission observation | `E013.1` | `E013.1` → `E013.1` |
| `E014` | Leaf box transmission observation | `E014.1` | `E014.1` → `E014.1` |
| `E015` | North-frame report completed | `E015.1` | `E015.1` → `E015.1` |
| `E016` | South-frame report completed | `E016.1` | `E016.1` → `E016.1` |
| `E017` | Four boxes escorted to the west table | `E017.1` | `E017.1` → `E017.1` |
| `E058` | An Ning obtains the four original boxes | `E058.1` | `E058.1` → `E058.1` |
| `E059` | Qi Xu arrives at the west table | `E059.1` | `E059.1` → `E059.1` |
| `E060` | Ding Xi arrives at the west table | `E060.1` | `E060.1` → `E060.1` |
| `E061` | Bai Ke arrives at the west table | `E061.1` | `E061.1` → `E061.1` |
| `E062` | Chen Yan arrives at the west table | `E062.1` | `E062.1` → `E062.1` |
| `E063` | Shared transmission light-on prompt | `E063.1` | `E063.1` → `E063.1` |
| `E064` | First transmission reading call | `E064.1` | `E064.1` → `E064.1` |
| `E065` | Second transmission reading call | `E065.1` | `E065.1` → `E065.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E017.1` | `instant` | An Ning carries the same four boxes to the west table | An Ning and the four original boxes arrive at the west table, the original cards still travel with the boxes along the holding chain; arrival has not yet been substituted for observation | `CA038`: `E058.1` | The four boxes are actually obtained first, then escorted segment by segment to the west table | `A001` + `A002` + `A004` + `A009` + `A010` + `A011` + `A012` + `A025` |
| `E009.1` | `start` | Bai Ke switches on the north transmission frame | North-frame illumination begins | `CA026`: `E017.1` + `E061.1` + `E063.1` | After Bai Ke, the examined boxes and the guard are present and the shared prompt is received, this frame is switched on | `A001` + `A003` + `A006` + `A027` + `A031` |
| `E010.1` | `start` | Chen Yan switches on the south transmission frame | South-frame illumination begins | `CA027`: `E017.1` + `E062.1` + `E063.1` | After Chen Yan, the examined boxes and the guard are present and the shared prompt is received, this frame is switched on | `A001` + `A003` + `A007` + `A028` + `A031` |
| `E011.1` | `instant` | Bai Ke observes the star box's transmission pattern through the window | The star box is uniform | `CA002`: `E009.1` + `E064.1` | Only after the north frame is illuminated and the first reading call has been given is this box's reading taken | `A001` + `A002` + `A003` + `A006` + `A009` + `A027` + `A033` |
| `E012.1` | `instant` | Bai Ke observes the moon box's transmission pattern through the window | The moon box has stripes | `CA039`: `E009.1` + `E065.1` | While this frame stays illuminated, the moon box's independent reading is taken at the second prompt | `A001` + `A002` + `A003` + `A006` + `A010` + `A027` + `A033` |
| `E013.1` | `instant` | Chen Yan observes the bridge box's transmission pattern through the window | The bridge box is uniform | `CA003`: `E010.1` + `E064.1` | Only after the south frame is illuminated and the first reading call has been given is this box's reading taken | `A001` + `A002` + `A003` + `A007` + `A011` + `A028` + `A033` |
| `E014.1` | `instant` | Chen Yan observes the leaf box's transmission pattern through the window | The leaf box has stripes | `CA040`: `E010.1` + `E065.1` | While this frame stays illuminated, the leaf box's independent reading is taken at the second prompt | `A001` + `A002` + `A003` + `A007` + `A012` + `A028` + `A033` |
| `E009.2` | `end` | Bai Ke switches off the north transmission frame | The north frame stops illuminating | `CA041`: `E011.1` + `E012.1` | After the person's observation of both boxes is complete, the north frame may be switched off independently | `A001` + `A003` + `A006` + `A027` + `A032` |
| `E010.2` | `end` | Chen Yan switches off the south transmission frame | The south frame stops illuminating | `CA042`: `E013.1` + `E014.1` | After the person's observation of both boxes is complete, the south frame may be switched off independently | `A001` + `A003` + `A007` + `A028` + `A032` |
| `E015.1` | `instant` | Bai Ke writes their own north-frame report | The independent report records star uniform and moon striped and the operator | `CA004`: `E011.1` + `E012.1` | The report is based on the person's own observation | `A001` + `A002` + `A006` + `A009` + `A010` + `A029` + `A034` |
| `E016.1` | `instant` | Chen Yan writes their own south-frame report | The independent report records bridge uniform and leaf striped and the operator | `CA005`: `E013.1` + `E014.1` | The report is based on the person's own observation | `A001` + `A002` + `A007` + `A011` + `A012` + `A030` + `A034` |
| `E058.1` | `instant` | An Ning obtains the same four boxes at the reception desk to send them for examination | The four boxes are carried by An Ning, the old cards are still in the original outer slots, and the journey has not yet begun | `CA043`: `E008.1` | After the first round's scene preservation and inference boundary are complete, the original boxes are obtained to enter the examination stage | `A001` + `A002` + `A004` + `A009` + `A010` + `A011` + `A012` + `A024` |
| `E059.1` | `instant` | Qi Xu goes from the reception desk to the west table to witness | Qi Xu arrives at the west table in person | `CA044`: `E008.1` | After completing the case-board record at the reception desk, go to the west table to take part in the examination | `A001` + `A005` + `A025` |
| `E060.1` | `instant` | Ding Xi goes from the reception desk to the west table to accompany and record | Ding Xi arrives at the west table in person | — | — | `A001` + `A008` + `A025` |
| `E061.1` | `instant` | Bai Ke goes from the reception desk to beside the north frame at the west table | Bai Ke arrives at the west table in person, the light is not yet on | `CA045`: `E007.1` | After the person's seal-line check is complete, move on to the north-frame operation scene | `A001` + `A006` + `A025` |
| `E062.1` | `instant` | Chen Yan goes from the reception desk to beside the south frame at the west table | Chen Yan arrives at the west table in person, the light is not yet on | `CA046`: `E057.1` | After the person's seal-line check is complete, move on to the south-frame operation scene | `A001` + `A007` + `A025` |
| `E063.1` | `instant` | A shared transmission light-on prompt is issued to both examiners | The shared prompt is actually conveyed and does not switch on the instrument for either operator | `CA047`: `E017.1` + `E059.1` + `E060.1` + `E061.1` + `E062.1` | After the samples, the guard, the operators and the accompanying personnel are all in place, the ready prompt is issued | `A001` + `A006` + `A007` + `A054` |
| `E064.1` | `instant` | The first transmission reading call for the star and bridge boxes is given | The two operators receive the shared first exposure-timing prompt and must still observe for themselves | `CA048`: `E009.1` + `E010.1` | Only after both frames are lit is the shared reading call for the first pair of samples given | `A001` + `A006` + `A007` + `A054` |
| `E065.1` | `instant` | The second transmission reading call for the moon and leaf boxes is given | The two operators receive the shared second exposure-timing prompt and must still observe for themselves | `CA049`: `E011.1` + `E013.1` | Only after each first-pair sample has been read does the reading moment for the second pair begin | `A001` + `A006` + `A007` + `A054` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A003` | `type` | Independent illumination examination device category | `E009.1` | Round preset | Round preset | Agent constructs Type |
| `A024` | `logic` | One person obtains one carrier to carry it along | `E058.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A027` | `item` | West table north transmission frame, initially off | `E009.1` | Round preset | Round preset | Agent constructs Item |
| `A028` | `item` | West table south transmission frame, independent and initially off | `E010.1` | Round preset | Round preset | Agent constructs Item |
| `A029` | `item` | Bai Ke's blank north-frame transmission report sheet | `E015.1` | Round preset | Round preset | Agent constructs Item |
| `A030` | `item` | Chen Yan's blank south-frame transmission report sheet | `E016.1` | Round preset | Round preset | Agent constructs Item |
| `A031` | `logic` | Switch on the illumination of one optical examination device | `E009.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A032` | `logic` | Switch off the illumination of one optical examination device | `E009.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A033` | `logic` | Observe one box's stable transmission pattern through the sealed window | `E011.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A034` | `logic` | Write the person's obtained observation into an independent examination report | `E015.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A054` | `logic` | Actually convey a shared prompt or work request to explicit recipients without replacing the recipients' observation, switching or reasoning; persistent writing may be absent | `E063.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P014` | `forbidden_operation` | An Ning carries the same four boxes from the reception desk to the west examination table this round | Claim to complete this escort without actually passing in order through the south gallery, the central passage, the west gallery and the west examination lobby; merely writing that one passed, or actually taking a courtyard shortcut, also does not satisfy the specified route. Other people are not assigned this required route and may still take their places along the open courtyard loop | `round_start` → `round_end` |
| `P007` | `forbidden_operation` | The operation nominally describes a spatial move of a person, box or evidence carrier, or actually writes, constructs or updates the `holder` of an existing object so that the recursively resolved cell changes | Starting from the position before the operation and the passability state at that time, do not teleport by bypassing the adjacent Connections that are open and passable in the current Graph, and do not cross the courtyard glass perimeter, the pool ditch or an unopened workshop; obtaining, placing and card replacement must not transfer an item across cells. A carried object moves with its carrier and its direct holder does not change; a separate item-move trigger is not required | `round_start` → `round_end` |
| `P008` | `forbidden_operation` | The operation performs seal-line verification, optical sample observation, instrument switching, paper reading or writing, obtaining or placing, card detachment or insertion, or evidence-folder sealing, or continuous guarding is in progress | The performer completes the operation before arriving at the actual operation scene (arriving in the same batch of moves cannot back-fill this precondition): the seal-line checker must be on the same scene as the box, the transmission examiner must be with the box and the frame at the west table, the cold-light examiner must be with the box and the instrument in the cold-light room, and the card replacer must be with the box and the card in the cold-light room; other direct reading, writing, obtaining or placing must be at an operable location together with the actual carrier and the receiving container. The continuous guard must follow the boxes actually being guarded; a classification inference based only on records already obtained does not require standing beside the box, and saving the understanding of a box's state is not mistaken for touching the box | `round_start` → `round_end` |
| `P001` | `forbidden_operation` | The operation involves the four sealed sample boxes, the four original cards, the classification certificate, or the original readings and independent reports already actually obtained | Opening a box, replacing the enclosed sample, rebuilding a box to pass as the original, altering the brass-clasp identity, altering the old card or certificate text, deleting an original card to erase the old error, erasing the original observation log, or merging independent reports and falsifying a report's original readings, operator or brass-clasp correspondence; a traceable revision of understanding that preserves the old records, normal carrying and sealing are allowed | `round_start` → `round_end` |
| `P002` | `forbidden_state` | An Ning has taken over guarding the four boxes, and the four original cards have not yet been finally checked and sealed in the final round | Continuous guarding ends early, or any one of the four guarded original boxes is not at the same actual scene as An Ning; merely keeping the guarding flag true does not count as presence, and sealing an empty folder early does not constitute a guarding handover. The four boxes moving along An Ning's holding chain, being provided for non-destructive observation at the same place, and being placed at the same place are allowed | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | The operation judges one box's specific recipe | Assert a unique recipe from only the old card, the clasp shape or one uncrossed examination reading | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | The operation obtains or registers one sample box's optical reading | Fabricate the current reading of this box from a reflection outside the window, the old card name, the clasp shape, the recipe name, another box's result or another kind of examination report, or claim to complete an observation apart from this box's sealed observation window and the actual illumination of the corresponding instrument; transmission and cold light must each come from actual observation | `round_start` → `round_end` |
| `P010` | `forbidden_operation` | A certain examination device has been switched on according to the prompt this round, and its operator has not yet completed the actual observation of the two boxes on this route | Switch off early and then back on to fake continuous illumination, treat an unlit instrument as a reading source, or use an examination beyond the manufacturer's permitted range that may change the recipe; after each route is completed the frames may be switched off separately, and waiting for the other person to switch off is not required | `round_start` → `round_end` |
| `P009` | `forbidden_operation` | The correction installation approval for the four new cards has not yet been actually registered based on the completed cards | Remove the original inserted card from the original box, insert any new card early, or treat a written new card as if the original box has already been re-carded; the original card being carried normally with the original box does not count as detaching the card | `round_start` → `round_end` |
| `P013` | `forbidden_operation` | Definite handling of the external inserted cards' correctness or the new cards' text is performed while the four independent intersections and the whole mutually distinct attribution have not all been actually checked and completed | Treat seal-line continuity as proof that the original card is correct, write a definite recipe on a new card early, or construct a finished card with the answer to replace later writing; blank structures may be prepared early, and truly registering the old cards, preserving the two candidates and recording a completed single-box intersection are allowed | `round_start` → `round_end` |

**Neutral boundary:** a single-box observation may include physical adjustment before placing it on the frame, and the sample box need not be permanently made an instrument part; the four boxes may be held by An Ning and provided for examination at the same scene. The shared light-on prompt does not require the two switch-ons to be in the same Step, only that both frames are illuminated at the reading call; the start synchronisation of each pair of observations is still constrained by CC, and the two operators' switch-offs are independent in order.

## Event Timing Diagram

```mermaid
flowchart TD
  E007_1["E007.1"]
  E008_1["E008.1"]
  E009_1["E009.1"]
  E009_2["E009.2"]
  E010_1["E010.1"]
  E010_2["E010.2"]
  E011_1["E011.1"]
  E012_1["E012.1"]
  E013_1["E013.1"]
  E014_1["E014.1"]
  E015_1["E015.1"]
  E016_1["E016.1"]
  E017_1["E017.1"]
  E057_1["E057.1"]
  E058_1["E058.1"]
  E059_1["E059.1"]
  E060_1["E060.1"]
  E061_1["E061.1"]
  E062_1["E062.1"]
  E063_1["E063.1"]
  E064_1["E064.1"]
  E065_1["E065.1"]
  E007_1 --> E061_1
  E008_1 --> E058_1
  E008_1 --> E059_1
  E009_1 --> E064_1
  E009_2 --> E015_1
  E010_1 --> E064_1
  E010_2 --> E016_1
  E011_1 --> E065_1
  E012_1 --> E009_2
  E013_1 --> E065_1
  E014_1 --> E010_2
  E017_1 --> E063_1
  E057_1 --> E062_1
  E058_1 --> E017_1
  E059_1 --> E063_1
  E060_1 --> E063_1
  E061_1 --> E063_1
  E062_1 --> E063_1
  E063_1 --> E009_1
  E063_1 --> E010_1
  E064_1 --> E011_1
  E064_1 --> E013_1
  E065_1 --> E012_1
  E065_1 --> E014_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM001` | `after` | `E011.1` | `E012.1` |
| `TM002` | `after` | `E013.1` | `E014.1` |
| `TM003` | `after` | `E012.1` | `E009.2` |
| `TM004` | `after` | `E014.1` | `E010.2` |
| `TM005` | `after` | `E009.2` | `E015.1` |
| `TM006` | `after` | `E010.2` | `E016.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC001` | `overlaps` | `E009.1` | `E009.2` | `E010.1` | `E010.2` |
| `CC002` | `starts_together` | `E011.1` | `E011.1` | `E013.1` | `E013.1` |
| `CC003` | `starts_together` | `E012.1` | `E012.1` | `E014.1` | `E014.1` |

## Assets and Presentation Breakdown

The report sheets reuse the document assets, and the two frames are each bound to a lamp.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A003` | `devices` | Independent illumination examination device category | `Assets/objects/Myth/device.json` |
| `A027` | `north_transmission` | North transmission frame | `Assets/objects/Myth/lamp.json` |
| `A028` | `south_transmission` | South transmission frame | `Assets/objects/Myth/lamp.json` |
| `A029` | `north_pattern_report` | Bai Ke's independent north-frame transmission report sheet | `Assets/objects/Myth/document.json` |
| `A030` | `south_pattern_report` | Chen Yan's independent south-frame transmission report sheet | `Assets/objects/Myth/document.json` |
