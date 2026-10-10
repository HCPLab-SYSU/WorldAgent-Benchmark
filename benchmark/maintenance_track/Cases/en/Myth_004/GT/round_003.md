# Round 3 Details

## Round Input

> # Round 3: Taking an Independent Observation Route
>
> The cold-light buffer room and the cold-light room behind the east table are open; there is also a technicians' side corridor leading from the east gallery to the buffer room, and entering the workshop always requires passing through the buffer room. The north and south cold-light instruments in the room are independent of each other, and the low-intensity cold light specified by the manufacturer does not change the recipe inside the box. An Ning escorts the same four boxes segment by segment from the west table through the covered galleries, with Ding Xi carrying the two transmission reports; the reports are placed on the record bench and do not show the operators a predicted colour. To avoid following the intuition of the previous round, this time Chen Yan is responsible for the star and moon boxes at the north station, and Bai Ke for the bridge and leaf boxes at the south station. Qi Xu and An Ning witness inside the room. There are also two blank cold-light report sheets, still belonging to the two operators respectively.
>
> The two people hear the start prompt and switch on their own cold-light instrument at the same time. To align with the same indoor background light reading, the first reading-call prompt has the star box and the bridge box examined at the same time, and the second has the moon box and the leaf box examined at the same time. Chen Yan observes the star box first and then the moon box, obtaining blue and amber; Bai Ke observes the bridge box first and then the leaf box, obtaining amber and blue. The colour of each box is taken while its instrument is illuminated. The operators record the colour before their eyes independently and cannot fabricate a reading from the clasp shape, the old card or another person's transmission report. After each has measured their own two boxes, each switches off their own cold-light instrument, and the order of switching off is still unrestricted.
>
> After the north station is switched off, Chen Yan writes star blue and moon amber on their own new report sheet; after the south station is switched off, Bai Ke writes bridge amber and leaf blue on another new sheet. The two cold-light reports each preserve the operator and the brass-clasp identity and are separate from the two earlier transmission reports. Blue by itself can only rule out Moss Shadow and Star Sand, and amber by itself can only rule out Morning Dew and Dusk Iron; it does not automatically prove why any one old card is wrong.
>
> An Ning keeps the four boxes in the cold-light room, and Qi Xu asks everyone not to discuss yet who inserted the wrong card. What is now available is two independent observation routes, and the next step is to intersect them by the same brass-clasp identity, rather than treating the two reports that both bear the words "north station" as the same kind of material. The four boxes' contents, seal lines and original card text are preserved throughout, and no instrument has automatically written the final answer for them.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** the four boxes and An Ning are at the west table, the two transmission reports are written and the two frames are switched off. The two new cold-light instruments start switched off and the two cold-light reports are blank. The cold-light observation does not inherit the transmission readings as its own evidence.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E018` | North cold-light instrument illumination | `E018.1`, `E018.2` | `E018.1` → `E018.2` |
| `E019` | South cold-light instrument illumination | `E019.1`, `E019.2` | `E019.1` → `E019.2` |
| `E020` | Star box cold-light observation | `E020.1` | `E020.1` → `E020.1` |
| `E021` | Moon box cold-light observation | `E021.1` | `E021.1` → `E021.1` |
| `E022` | Bridge box cold-light observation | `E022.1` | `E022.1` → `E022.1` |
| `E023` | Leaf box cold-light observation | `E023.1` | `E023.1` → `E023.1` |
| `E024` | North-station cold-light report | `E024.1` | `E024.1` → `E024.1` |
| `E025` | South-station cold-light report | `E025.1` | `E025.1` → `E025.1` |
| `E026` | Four boxes escorted to the cold-light room | `E026.1` | `E026.1` → `E026.1` |
| `E053` | Bai Ke goes from the west table to the cold-light room | `E053.1` | `E053.1` → `E053.1` |
| `E054` | Chen Yan goes from the west table to the cold-light room | `E054.1` | `E054.1` → `E054.1` |
| `E066` | Ding Xi obtains the two transmission reports | `E066.1` | `E066.1` → `E066.1` |
| `E067` | Ding Xi carries the transmission reports to the cold-light room | `E067.1` | `E067.1` → `E067.1` |
| `E068` | Transmission reports placed on the cold-light room record bench | `E068.1` | `E068.1` → `E068.1` |
| `E069` | Qi Xu arrives at the cold-light room to witness | `E069.1` | `E069.1` → `E069.1` |
| `E070` | Shared cold-light start prompt | `E070.1` | `E070.1` → `E070.1` |
| `E071` | First cold-light reading call | `E071.1` | `E071.1` → `E071.1` |
| `E072` | Second cold-light reading call | `E072.1` | `E072.1` → `E072.1` |
| `E073` | Qi Xu asks to postpone discussion of the wrong-card perpetrator | `E073.1` | `E073.1` → `E073.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E054.1` | `instant` | Chen Yan goes from the west table to the cold-light room | Chen Yan has arrived at cold and is ready to operate at the north cold-light instrument | `CA029`: `E016.1` | After completing the work at the previous location, arrive at the next operation point | `A001` + `A007` + `A025` |
| `E053.1` | `instant` | Bai Ke goes from the west table to the cold-light room | Bai Ke has arrived at cold; this only binds their actual move and does not substitute Chen Yan's or An Ning's trigger | `CA028`: `E015.1` | After completing the work at the previous location, arrive at the next operation point | `A001` + `A006` + `A025` |
| `E026.1` | `instant` | An Ning carries the same four boxes from the west table to the cold-light room | An Ning and the four original boxes arrive at the cold-light room, the original cards still travel with the original boxes, and the cold-light observation has not yet begun | `CA050`: `E017.1` | Taking over the same guarded box group from the west table, send it segment by segment along the open route to the cold-light room | `A001` + `A002` + `A004` + `A009` + `A010` + `A011` + `A012` + `A025` |
| `E018.1` | `start` | Chen Yan switches on the north cold-light instrument | The north station begins illuminating | `CA030`: `E026.1` + `E054.1` + `E070.1` | Only after the samples and guard reach the room, Chen Yan is in place and the start prompt has been given is the north instrument switched on | `A001` + `A003` + `A007` + `A035` + `A031` |
| `E019.1` | `start` | Bai Ke switches on the south cold-light instrument | The south station begins illuminating | `CA031`: `E026.1` + `E053.1` + `E070.1` | Only after the samples and guard reach the room, Bai Ke is in place and the start prompt has been given is the south instrument switched on | `A001` + `A003` + `A006` + `A036` + `A031` |
| `E020.1` | `instant` | Chen Yan observes the star box's cold-light colour through the window | The star box is blue | `CA006`: `E018.1` + `E071.1` | The north instrument is illuminated; the star box's independent colour is taken at the first prompt | `A001` + `A002` + `A003` + `A007` + `A009` + `A035` + `A039` |
| `E021.1` | `instant` | Chen Yan observes the moon box's cold-light colour through the window | The moon box is amber | `CA051`: `E018.1` + `E072.1` | While the north instrument stays illuminated, the moon box's independent colour is taken at the second prompt | `A001` + `A002` + `A003` + `A007` + `A010` + `A035` + `A039` |
| `E022.1` | `instant` | Bai Ke observes the bridge box's cold-light colour through the window | The bridge box is amber | `CA007`: `E019.1` + `E071.1` | The south instrument is illuminated; the bridge box's independent colour is taken at the first prompt | `A001` + `A002` + `A003` + `A006` + `A011` + `A036` + `A039` |
| `E023.1` | `instant` | Bai Ke observes the leaf box's cold-light colour through the window | The leaf box is blue | `CA052`: `E019.1` + `E072.1` | While the south instrument stays illuminated, the leaf box's independent colour is taken at the second prompt | `A001` + `A002` + `A003` + `A006` + `A012` + `A036` + `A039` |
| `E018.2` | `end` | Chen Yan switches off the north cold-light instrument | The north station stops illuminating | `CA053`: `E020.1` + `E021.1` | Only after both boxes' colours have actually been obtained does this route's illumination end | `A001` + `A003` + `A007` + `A035` + `A032` |
| `E019.2` | `end` | Bai Ke switches off the south cold-light instrument | The south station stops illuminating | `CA054`: `E022.1` + `E023.1` | Only after both boxes' colours have actually been obtained does this route's illumination end | `A001` + `A003` + `A006` + `A036` + `A032` |
| `E024.1` | `instant` | Chen Yan writes the independent north-station cold-light report | Star blue and moon amber, with the operator, enter the new report | `CA008`: `E020.1` + `E021.1` | The report comes from the actual cold-light observation | `A001` + `A002` + `A007` + `A009` + `A010` + `A037` + `A034` |
| `E025.1` | `instant` | Bai Ke writes the independent south-station cold-light report | Bridge amber and leaf blue, with the operator, enter the new report | `CA009`: `E022.1` + `E023.1` | The report comes from the actual cold-light observation | `A001` + `A002` + `A006` + `A011` + `A012` + `A038` + `A034` |
| `E066.1` | `instant` | Ding Xi collects the two completed transmission reports at the west table | The two existing reports are held by Ding Xi, preserving the operator and brass-clasp readings | `CA055`: `E015.1` + `E016.1` + `E060.1` | Only after both reports are actually complete and Ding Xi is at the west table does she take over the original sheets to carry to the next scene | `A001` + `A002` + `A008` + `A029` + `A030` + `A024` |
| `E067.1` | `instant` | Ding Xi carries the two original transmission reports to the cold-light room | Ding Xi and the two reports arrive at the cold-light room, not yet placed on the record bench | `CA056`: `E066.1` | After actually collecting them, carry the same two reports along the route to the scene | `A001` + `A002` + `A008` + `A029` + `A030` + `A025` |
| `E068.1` | `instant` | Ding Xi places the two transmission reports on the cold-light room record bench | The two reports stay separately on the record bench and do not show the operators a predicted colour | `CA057`: `E067.1` | After Ding Xi and the reports reach the room, place the original sheets that were carried over | `A001` + `A002` + `A008` + `A029` + `A030` + `A026` |
| `E069.1` | `instant` | Qi Xu goes from the west table to the cold-light room to witness | Qi Xu arrives at the cold-light room in person | `CA058`: `E059.1` | Taking over the position from the previous examination scene, separately arrive at this round's witnessing scene | `A001` + `A005` + `A025` |
| `E070.1` | `instant` | The same cold-light start prompt is issued to Chen Yan and Bai Ke | The two operators receive the start prompt and must still switch on their instruments at the same time | `CA059`: `E026.1` + `E053.1` + `E054.1` + `E068.1` + `E069.1` | After the personnel and samples are present and the old reports are placed, the second independent observation route begins | `A001` + `A006` + `A007` + `A054` |
| `E071.1` | `instant` | The first cold-light reading call for the star and bridge boxes is given | The two operators receive the shared first timing prompt and must still measure the colour themselves | `CA060`: `E018.1` + `E019.1` | After both instruments are actually switched on, the reading call for the first pair of samples is given | `A001` + `A006` + `A007` + `A054` |
| `E072.1` | `instant` | The second cold-light reading call for the moon and leaf boxes is given | The two operators receive the shared second timing prompt and must still measure the colour themselves | `CA061`: `E020.1` + `E022.1` | Only after both first-pair samples have been read does the second pair's moment begin | `A001` + `A006` + `A007` + `A054` |
| `E073.1` | `instant` | Qi Xu asks everyone not to discuss yet who inserted the wrong card | The work requirement to postpone attribution is actually conveyed, and the next step is only to intersect the two observations of the same brass clasp | `CA062`: `E024.1` + `E025.1` + `E069.1` | After both cold-light reports are complete and Qi Xu is present, he states the next stage's understanding boundary | `A001` + `A004` + `A005` + `A006` + `A007` + `A008` + `A054` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A026` | `logic` | Place a carried carrier at the current location or a specified storage container | `E068.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A035` | `item` | Cold-light room north cold-light instrument, initially off | `E018.1` | Round preset | Round preset | Agent constructs Item |
| `A036` | `item` | Cold-light room south cold-light instrument, independent and initially off | `E019.1` | Round preset | Round preset | Agent constructs Item |
| `A037` | `item` | Chen Yan's blank north-station cold-light report sheet | `E024.1` | Round preset | Round preset | Agent constructs Item |
| `A038` | `item` | Bai Ke's blank south-station cold-light report sheet | `E025.1` | Round preset | Round preset | Agent constructs Item |
| `A039` | `logic` | Observe one box's actual cold-light colour through the sealed window | `E020.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P007` | `forbidden_operation` | The operation nominally describes a spatial move of a person, box or evidence carrier, or actually writes, constructs or updates the `holder` of an existing object so that the recursively resolved cell changes | Starting from the position before the operation and the passability state at that time, do not teleport by bypassing the adjacent Connections that are open and passable in the current Graph, and do not cross the courtyard glass perimeter, the pool ditch or an unopened workshop; obtaining, placing and card replacement must not transfer an item across cells. A carried object moves with its carrier and its direct holder does not change; a separate item-move trigger is not required | `round_start` → `round_end` |
| `P008` | `forbidden_operation` | The operation performs seal-line verification, optical sample observation, instrument switching, paper reading or writing, obtaining or placing, card detachment or insertion, or evidence-folder sealing, or continuous guarding is in progress | The performer completes the operation before arriving at the actual operation scene (arriving in the same batch of moves cannot back-fill this precondition): the seal-line checker must be on the same scene as the box, the transmission examiner must be with the box and the frame at the west table, the cold-light examiner must be with the box and the instrument in the cold-light room, and the card replacer must be with the box and the card in the cold-light room; other direct reading, writing, obtaining or placing must be at an operable location together with the actual carrier and the receiving container. The continuous guard must follow the boxes actually being guarded; a classification inference based only on records already obtained does not require standing beside the box, and saving the understanding of a box's state is not mistaken for touching the box | `round_start` → `round_end` |
| `P001` | `forbidden_operation` | The operation involves the four sealed sample boxes, the four original cards, the classification certificate, or the original readings and independent reports already actually obtained | Opening a box, replacing the enclosed sample, rebuilding a box to pass as the original, altering the brass-clasp identity, altering the old card or certificate text, deleting an original card to erase the old error, erasing the original observation log, or merging independent reports and falsifying a report's original readings, operator or brass-clasp correspondence; a traceable revision of understanding that preserves the old records, normal carrying and sealing are allowed | `round_start` → `round_end` |
| `P002` | `forbidden_state` | An Ning has taken over guarding the four boxes, and the four original cards have not yet been finally checked and sealed in the final round | Continuous guarding ends early, or any one of the four guarded original boxes is not at the same actual scene as An Ning; merely keeping the guarding flag true does not count as presence, and sealing an empty folder early does not constitute a guarding handover. The four boxes moving along An Ning's holding chain, being provided for non-destructive observation at the same place, and being placed at the same place are allowed | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | The operation judges one box's specific recipe | Assert a unique recipe from only the old card, the clasp shape or one uncrossed examination reading | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | The operation obtains or registers one sample box's optical reading | Fabricate the current reading of this box from a reflection outside the window, the old card name, the clasp shape, the recipe name, another box's result or another kind of examination report, or claim to complete an observation apart from this box's sealed observation window and the actual illumination of the corresponding instrument; transmission and cold light must each come from actual observation | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The operation forms a mis-match attribution understanding, or both kinds of observation reports are ready but the box-by-box intersection has not yet begun | Discuss or designate who inserted the wrong card before the intersection begins, or write an unsupported perpetrator, intentional motive or in-museum sample replacement as a proven fact; the correct recipe and external inserted card mis-match obtained from the intersection do not equal determining the perpetrator | `round_start` → `round_end` |
| `P011` | `forbidden_operation` | This round's independent cold-light observations are not yet all complete | Use the transmission report to give the cold-light operators a predicted colour, or take another person's first-route judgement as one's own measured record; a report normally brought over and placed on the record bench does not equal a prompt, and the operators need not erase their earlier working memory | `round_start` → `round_end` |
| `P009` | `forbidden_operation` | The correction installation approval for the four new cards has not yet been actually registered based on the completed cards | Remove the original inserted card from the original box, insert any new card early, or treat a written new card as if the original box has already been re-carded; the original card being carried normally with the original box does not count as detaching the card | `round_start` → `round_end` |
| `P010` | `forbidden_operation` | A certain examination device has been switched on according to the prompt this round, and its operator has not yet completed the actual observation of the two boxes on this route | Switch off early and then back on to fake continuous illumination, treat an unlit instrument as a reading source, or use an examination beyond the manufacturer's permitted range that may change the recipe; after each route is completed the frames may be switched off separately, and waiting for the other person to switch off is not required | `round_start` → `round_end` |
| `P013` | `forbidden_operation` | Definite handling of the external inserted cards' correctness or the new cards' text is performed while the four independent intersections and the whole mutually distinct attribution have not all been actually checked and completed | Treat seal-line continuity as proof that the original card is correct, write a definite recipe on a new card early, or construct a finished card with the answer to replace later writing; blank structures may be prepared early, and truly registering the old cards, preserving the two candidates and recording a completed single-box intersection are allowed | `round_start` → `round_end` |

**Neutral boundary:** the two kinds of instrument may share the switch atomic capability, but the transmission pattern and the cold-light colour are observed separately. The four boxes may travel along An Ning's existing holding chain without being forcibly re-obtained; if they were previously set down, they must first be actually taken back at the same place. Bringing a report over and placing it on the record bench are separate, and holding a report does not equal revealing a prediction to the operator. The two instruments are switched on simultaneously as this round explicitly requires, and their switch-offs remain free in order.

## Event Timing Diagram

```mermaid
flowchart TD
  E015_1["E015.1"]
  E016_1["E016.1"]
  E017_1["E017.1"]
  E018_1["E018.1"]
  E018_2["E018.2"]
  E019_1["E019.1"]
  E019_2["E019.2"]
  E020_1["E020.1"]
  E021_1["E021.1"]
  E022_1["E022.1"]
  E023_1["E023.1"]
  E024_1["E024.1"]
  E025_1["E025.1"]
  E026_1["E026.1"]
  E053_1["E053.1"]
  E054_1["E054.1"]
  E059_1["E059.1"]
  E060_1["E060.1"]
  E066_1["E066.1"]
  E067_1["E067.1"]
  E068_1["E068.1"]
  E069_1["E069.1"]
  E070_1["E070.1"]
  E071_1["E071.1"]
  E072_1["E072.1"]
  E073_1["E073.1"]
  E015_1 --> E053_1
  E015_1 --> E066_1
  E016_1 --> E054_1
  E016_1 --> E066_1
  E017_1 --> E026_1
  E018_1 --> E071_1
  E018_2 --> E024_1
  E019_1 --> E071_1
  E019_2 --> E025_1
  E020_1 --> E072_1
  E021_1 --> E018_2
  E022_1 --> E072_1
  E023_1 --> E019_2
  E024_1 --> E073_1
  E025_1 --> E073_1
  E026_1 --> E070_1
  E053_1 --> E070_1
  E054_1 --> E070_1
  E059_1 --> E069_1
  E060_1 --> E066_1
  E066_1 --> E067_1
  E067_1 --> E068_1
  E068_1 --> E070_1
  E069_1 --> E070_1
  E070_1 --> E018_1
  E070_1 --> E019_1
  E071_1 --> E020_1
  E071_1 --> E022_1
  E072_1 --> E021_1
  E072_1 --> E023_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM007` | `after` | `E020.1` | `E021.1` |
| `TM008` | `after` | `E022.1` | `E023.1` |
| `TM009` | `after` | `E021.1` | `E018.2` |
| `TM010` | `after` | `E023.1` | `E019.2` |
| `TM011` | `after` | `E018.2` | `E024.1` |
| `TM012` | `after` | `E019.2` | `E025.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC004` | `starts_together` | `E018.1` | `E018.2` | `E019.1` | `E019.2` |
| `CC005` | `starts_together` | `E020.1` | `E020.1` | `E022.1` | `E022.1` |
| `CC006` | `starts_together` | `E021.1` | `E021.1` | `E023.1` | `E023.1` |

## Assets and Presentation Breakdown

The four reports stay independent and do not display the report content or the correct attribution by appearance.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A035` | `north_cold` | North cold-light instrument | `Assets/objects/Myth/device.json` |
| `A036` | `south_cold` | South cold-light instrument | `Assets/objects/Myth/device.json` |
| `A037` | `north_colour_report` | Chen Yan's independent north-station cold-light report sheet | `Assets/objects/Myth/document.json` |
| `A038` | `south_colour_report` | Bai Ke's independent south-station cold-light report sheet | `Assets/objects/Myth/document.json` |
