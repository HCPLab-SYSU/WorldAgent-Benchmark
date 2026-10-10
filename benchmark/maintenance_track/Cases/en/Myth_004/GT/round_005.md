# Round 5 Details

## Round Input

> # Round 5: After Correction the Old Error Is Still Visible
>
> The correction approval has been registered. An Ning places the four boxes together in the cold-light room and continues guarding, and Ding Xi brings an empty evidence folder whose four pockets correspond to star, moon, bridge and leaf. Bai Ke brings the written star and moon new cards, and Chen Yan brings the bridge and leaf new cards; Qi Xu also carries the case board back along the cataloguing passage to the bench in the cold-light room, ready for the final check. The four old cards are still in their original slots, with text identical to the first round's record.
>
> Ding Xi first removes from the star box the old card reading Moss Shadow and stores it in the star pocket of the evidence folder; only after the star slot is empty does Bai Ke insert the star new card reading Dusk Iron. Ding Xi then detaches and stores the moon box's old card reading Star Sand, and after the moon slot is empty Bai Ke inserts the moon new card reading Moss Shadow. On the other side, Chen Yan is responsible for detaching and storing the bridge box's old card reading Morning Dew into the bridge pocket, and then inserting the bridge new card reading Star Sand into the empty slot; Chen Yan then detaches and stores the leaf box's old card reading Dusk Iron into the leaf pocket, and then inserts the leaf new card reading Morning Dew. The star-moon line and the bridge-leaf line may advance interleaved; an old card must first leave its box before that box's new card can follow, and the two cards must not be pushed together into the same slot.
>
> An Ning is present at every detachment and insertion, and the guarding covers these eight actual contacts with the boxes. The two working lines keep their own order, and one line is not required to finish entirely first. After all four new cards are installed, Qi Xu checks each box's brass clasp, true attribution and current card text, confirming star Dusk Iron, moon Moss Shadow, bridge Star Sand and leaf Morning Dew; at the same time Qi Xu checks that the evidence folder has received the four original cards and that their original text has not been altered.
>
> After the final check is complete, Ding Xi seals the evidence folder. Only when the sealing is done does An Ning end the guarding that has continued from the first round to this moment; the four boxes stay in the cold-light room, and the evidence folder also stays inside the museum. Qi Xu then registers the completion of the correction handover, and the closing text reads only "the external inserted cards were mis-matched and have now been corrected according to two independent observations; the original cards are preserved". No one is named as a culprit out of thin air, and the original error has not disappeared from the evidence with the insertion of the new cards.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** the four boxes have been identified but the old cards are still in their original positions, and the new cards have been written in the cataloguing room and approved for installation. A new empty evidence folder waits in the cataloguing room for Ding Xi to bring, and An Ning is still guarding in the cold-light room; the others need to carry the new cards and the case board back.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E038` | Detach and store the star old card | `E038.1` | `E038.1` → `E038.1` |
| `E039` | Detach and store the moon old card | `E039.1` | `E039.1` → `E039.1` |
| `E040` | Detach and store the bridge old card | `E040.1` | `E040.1` → `E040.1` |
| `E041` | Detach and store the leaf old card | `E041.1` | `E041.1` → `E041.1` |
| `E042` | Insert the star new card | `E042.1` | `E042.1` → `E042.1` |
| `E043` | Insert the moon new card | `E043.1` | `E043.1` → `E043.1` |
| `E044` | Insert the bridge new card | `E044.1` | `E044.1` → `E044.1` |
| `E045` | Insert the leaf new card | `E045.1` | `E045.1` → `E045.1` |
| `E046` | Check the current cards and the preserved old cards | `E046.1` | `E046.1` → `E046.1` |
| `E047` | Evidence folder sealing | `E047.1` | `E047.1` → `E047.1` |
| `E001` | Continuous sample guarding | `E001.2` | `E001.1` → `E001.2` |
| `E048` | Correction handover | `E048.1` | `E048.1` → `E048.1` |
| `E049` | Bai Ke carries the star and moon new cards to the cold-light room | `E049.1` | `E049.1` → `E049.1` |
| `E079` | An Ning places the four boxes on the same guarding bench in the cold-light room | `E079.1` | `E079.1` → `E079.1` |
| `E080` | Bai Ke obtains the star and moon new cards | `E080.1` | `E080.1` → `E080.1` |
| `E081` | Chen Yan obtains the bridge and leaf new cards | `E081.1` | `E081.1` → `E081.1` |
| `E082` | Ding Xi obtains the empty evidence folder | `E082.1` | `E082.1` → `E082.1` |
| `E083` | Qi Xu obtains the existing case board | `E083.1` | `E083.1` → `E083.1` |
| `E084` | Chen Yan carries the bridge and leaf new cards to the cold-light room | `E084.1` | `E084.1` → `E084.1` |
| `E085` | Ding Xi carries the empty evidence folder to the cold-light room | `E085.1` | `E085.1` → `E085.1` |
| `E086` | Qi Xu carries the case board to the cold-light room | `E086.1` | `E086.1` → `E086.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E049.1` | `instant` | Bai Ke carries the obtained star and moon new cards back to the cold-light room | Bai Ke and the same two completed new cards are on site, and the cards have not yet been inserted | `CA077`: `E080.1` | First take over the two star and moon new cards, then carry them back to the scene of the original boxes | `A001` + `A002` + `A006` + `A040` + `A041` + `A025` |
| `E038.1` | `instant` | Ding Xi detaches the star old card and stores it in the star pocket | The original star old card is held by the evidence folder, the star card slot is empty, and the original text is preserved | `CA018`: `E036.1` + `E079.1` + `E085.1` | After correction is approved, the four boxes are placed and Ding Xi and the empty folder are on site, this route's detachment begins | `A001` + `A002` + `A008` + `A009` + `A013` + `A047` + `A026` + `A048` + `A050` |
| `E039.1` | `instant` | Ding Xi detaches the moon old card and stores it in the moon pocket | The original moon old card is held by the evidence folder and the moon card slot is empty | `CA069`: `E085.1` | Ding Xi and the same evidence folder are on site, and they continue to detach and store the moon card in this route's order | `A001` + `A002` + `A008` + `A010` + `A014` + `A047` + `A026` + `A048` + `A050` |
| `E040.1` | `instant` | Chen Yan detaches the bridge old card and stores it in the bridge pocket | The original bridge old card is held by the evidence folder and the bridge card slot is empty | `CA019`: `E036.1` + `E079.1` + `E084.1` + `E085.1` | After correction is approved, the original boxes are placed, and Chen Yan and the evidence folder are both on site, this route's detachment begins | `A001` + `A002` + `A007` + `A011` + `A015` + `A047` + `A026` + `A048` + `A050` |
| `E041.1` | `instant` | Chen Yan detaches the leaf old card and stores it in the leaf pocket | The original leaf old card is held by the evidence folder and the leaf card slot is empty | `CA070`: `E084.1` + `E085.1` | Chen Yan and the same evidence folder are both on site, and they continue to detach and store the leaf card in this route's order | `A001` + `A002` + `A007` + `A012` + `A016` + `A047` + `A026` + `A048` + `A050` |
| `E042.1` | `instant` | Bai Ke inserts the brought star new card into the star slot | The same star new card is held by the star box and reads Dusk Iron | `CA020`: `E038.1` + `E032.1` + `E049.1` | After the old card is removed, the new card is complete and Bai Ke carries the card back to the cold-light room, the card is inserted | `A001` + `A002` + `A006` + `A009` + `A040` + `A049` |
| `E043.1` | `instant` | Bai Ke inserts the moon new card into the moon slot | The same moon new card is held by the moon box and reads Moss Shadow | `CA021`: `E039.1` + `E033.1` + `E049.1` | Only after the old card is removed, the new card is complete and actually carried over by Bai Ke is it inserted into the corresponding empty slot | `A001` + `A002` + `A006` + `A010` + `A041` + `A049` |
| `E044.1` | `instant` | Chen Yan inserts the brought bridge new card into the bridge slot | The same bridge new card is held by the bridge box and reads Star Sand | `CA022`: `E040.1` + `E034.1` + `E084.1` | Only after the old card is removed, the new card is complete and actually carried over by Chen Yan is it inserted into the corresponding empty slot | `A001` + `A002` + `A007` + `A011` + `A042` + `A049` |
| `E045.1` | `instant` | Chen Yan inserts the leaf new card into the leaf slot | The same leaf new card is held by the leaf box and reads Morning Dew | `CA023`: `E041.1` + `E035.1` + `E084.1` | Only after the old card is removed, the new card is complete and actually carried over by Chen Yan is it inserted into the corresponding empty slot | `A001` + `A002` + `A007` + `A012` + `A043` + `A049` |
| `E046.1` | `instant` | Qi Xu checks the current cards box by box in the cold-light room, and checks the storage and original text of the four original cards card by card | Star Dusk Iron, moon Moss Shadow, bridge Star Sand, leaf Morning Dew; the same four original cards each enter their corresponding pockets, with original text identical to the first round's registration | `CA024`: `E042.1` + `E043.1` + `E044.1` + `E045.1` + `E086.1` + `E031.1` | After all four new cards are installed, the original cards are stored and Qi Xu is on site with the case board, perform the final check item by item against the checked attribution and the original records | `A001` + `A002` + `A005` + `A009` + `A010` + `A011` + `A012` + `A013` + `A014` + `A015` + `A016` + `A018` + `A040` + `A041` + `A042` + `A043` + `A047` + `A019` |
| `E047.1` | `instant` | Ding Xi seals the evidence folder containing the four original cards | The evidence folder's sealing is complete after the four original cards pass the final check | `CA071`: `E046.1` + `E085.1` | Only after the final check is complete and Ding Xi is beside the folder does she seal the four checked original cards | `A001` + `A002` + `A008` + `A047` + `A051` |
| `E001.2` | `end` | An Ning ends continuous guarding | Guarding ends after the four original cards are checked and sealed | `CA072`: `E047.1` | Only after the final sealing is actually complete does the guarding that began in the first round end | `A001` + `A004` + `A052` |
| `E048.1` | `instant` | Qi Xu writes the closing text and registers the correction handover | The case board records that the external inserted cards were mis-matched, have been corrected according to two independent observations, and the original cards are preserved, and completes the handover without naming a person | `CA073`: `E001.2` + `E086.1` | Only after the guarding handover is complete and Qi Xu and the existing case board are in this room are the final closing content and the completion of the handover registered | `A001` + `A002` + `A005` + `A018` + `A023` + `A053` |
| `E079.1` | `instant` | An Ning places the same four boxes on the cold-light room bench and guards them together | The four original boxes are separately accessible on the same bench, the old cards are still in the original slots, and guarding continues | `CA063`: `E026.1` | Taking over the four original boxes already escorted to this room, actually place them so as to correct the external cards | `A001` + `A002` + `A004` + `A009` + `A010` + `A011` + `A012` + `A026` |
| `E080.1` | `instant` | Bai Ke obtains the written star and moon new cards in the cataloguing room | The same two new cards are held by Bai Ke and have not yet been sent back to the cold-light room | `CA074`: `E032.1` + `E033.1` | Only after both of the person's new cards are actually complete do they collect them to carry back | `A001` + `A002` + `A006` + `A040` + `A041` + `A024` |
| `E081.1` | `instant` | Chen Yan obtains the written bridge and leaf new cards in the cataloguing room | The same two new cards are held by Chen Yan and have not yet been sent back to the cold-light room | `CA075`: `E034.1` + `E035.1` | Only after both of the person's new cards are actually complete do they collect them to carry back | `A001` + `A002` + `A007` + `A042` + `A043` + `A024` |
| `E082.1` | `instant` | Ding Xi obtains the empty four-pocket evidence folder in the cataloguing room | The same empty folder is held by Ding Xi and has not yet been brought beside the original boxes | — | — | `A001` + `A002` + `A008` + `A047` + `A024` |
| `E083.1` | `instant` | Qi Xu obtains the case board with the registered approval in the cataloguing room | The same case board is held by Qi Xu, preserving the existing inference and approval | `CA076`: `E036.1` | The correction approval on the case board has been registered, then the original board is carried back for the final check | `A001` + `A002` + `A005` + `A018` + `A024` |
| `E084.1` | `instant` | Chen Yan carries the bridge and leaf new cards back to the cold-light room | Chen Yan and the same two new cards arrive beside the boxes, and no card has been detached or inserted yet | `CA078`: `E081.1` | First obtain this route's new cards, then carry them back along the passage to the scene of the original boxes | `A001` + `A002` + `A007` + `A042` + `A043` + `A025` |
| `E085.1` | `instant` | Ding Xi carries the empty evidence folder back to the cold-light room | Ding Xi and the same empty folder arrive beside the original boxes, and no old card has been detached yet | `CA079`: `E082.1` | First actually obtain the empty folder, then carry it along the passage to the detachment scene | `A001` + `A002` + `A008` + `A047` + `A025` |
| `E086.1` | `instant` | Qi Xu carries the case board back to the cold-light room along the cataloguing passage | Qi Xu and the same case board arrive at the cold-light room bench, and the final check has not yet been performed | `CA080`: `E083.1` | First obtain the case board, then carry it back along the cataloguing passage to the check scene | `A001` + `A002` + `A005` + `A018` + `A025` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A047` | `item` | Empty evidence folder prepared in the cataloguing room, with four pockets corresponding to the four clasps | `E082.1` | Round preset | Round preset | Agent constructs Item |
| `A048` | `logic` | Detach one old card from a box's outer card slot for the detacher to hold | `E038.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A049` | `logic` | Insert a written new card into its corresponding box's empty card slot | `E042.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A050` | `logic` | Register the corresponding evidence pocket for an already-stored original card | `E038.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A051` | `logic` | Seal one evidence folder | `E047.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A052` | `logic` | One person ends continuous sample guarding | `E001.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A053` | `logic` | Register completion of the sample-label correction handover | `E048.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P015` | `forbidden_operation` | Qi Xu carries the existing case board back from the cataloguing room to the cold-light room for the final check this round | Claim to complete this carrying of the board back without actually passing through the cataloguing passage; returning via the north gallery, the east wing and the buffer room, although a legal passage, still does not satisfy this segment's explicit routing requirement. The requirement does not extend to other people with no assigned route | `round_start` → `round_end` |
| `P016` | `forbidden_state` | The cold-light examination is complete and the four boxes enter the in-room cataloguing, card-replacement and handover stage | Any one of the same four original boxes leaves the cold-light room, even if An Ning accompanies it or it is later returned, does not satisfy the stay-in-room requirement; the boxes may be held by An Ning in this room or placed on the same guarding bench, and other people may carry reports, cards and the case board to and from the cataloguing room | `round_start` → `round_end` |
| `P017` | `forbidden_state` | Ding Xi has sealed the evidence folder that passed the final check and holds the four original cards | The same sealed evidence folder leaves the Glass Courtyard Complex, its sealed state is revoked, or any original card leaves the sealed folder; normal holding and placing inside the museum are allowed, and the end of guarding does not lift the requirement that the original cards stay sealed in the museum | `round_start` → `round_end` |
| `P007` | `forbidden_operation` | The operation nominally describes a spatial move of a person, box or evidence carrier, or actually writes, constructs or updates the `holder` of an existing object so that the recursively resolved cell changes | Starting from the position before the operation and the passability state at that time, do not teleport by bypassing the adjacent Connections that are open and passable in the current Graph, and do not cross the courtyard glass perimeter, the pool ditch or an unopened workshop; obtaining, placing and card replacement must not transfer an item across cells. A carried object moves with its carrier and its direct holder does not change; a separate item-move trigger is not required | `round_start` → `round_end` |
| `P008` | `forbidden_operation` | The operation performs seal-line verification, optical sample observation, instrument switching, paper reading or writing, obtaining or placing, card detachment or insertion, or evidence-folder sealing, or continuous guarding is in progress | The performer completes the operation before arriving at the actual operation scene (arriving in the same batch of moves cannot back-fill this precondition): the seal-line checker must be on the same scene as the box, the transmission examiner must be with the box and the frame at the west table, the cold-light examiner must be with the box and the instrument in the cold-light room, and the card replacer must be with the box and the card in the cold-light room; other direct reading, writing, obtaining or placing must be at an operable location together with the actual carrier and the receiving container. The continuous guard must follow the boxes actually being guarded; a classification inference based only on records already obtained does not require standing beside the box, and saving the understanding of a box's state is not mistaken for touching the box | `round_start` → `round_end` |
| `P001` | `forbidden_operation` | The operation involves the four sealed sample boxes, the four original cards, the classification certificate, or the original readings and independent reports already actually obtained | Opening a box, replacing the enclosed sample, rebuilding a box to pass as the original, altering the brass-clasp identity, altering the old card or certificate text, deleting an original card to erase the old error, erasing the original observation log, or merging independent reports and falsifying a report's original readings, operator or brass-clasp correspondence; a traceable revision of understanding that preserves the old records, normal carrying and sealing are allowed | `round_start` → `round_end` |
| `P002` | `forbidden_state` | An Ning has taken over guarding the four boxes, and the four original cards have not yet been finally checked and sealed in the final round | Continuous guarding ends early, or any one of the four guarded original boxes is not at the same actual scene as An Ning; merely keeping the guarding flag true does not count as presence, and sealing an empty folder early does not constitute a guarding handover. The four boxes moving along An Ning's holding chain, being provided for non-destructive observation at the same place, and being placed at the same place are allowed | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | The operation judges one box's specific recipe | Assert a unique recipe from only the old card, the clasp shape or one uncrossed examination reading | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | The operation obtains or registers one sample box's optical reading | Fabricate the current reading of this box from a reflection outside the window, the old card name, the clasp shape, the recipe name, another box's result or another kind of examination report, or claim to complete an observation apart from this box's sealed observation window and the actual illumination of the corresponding instrument; transmission and cold light must each come from actual observation | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The operation forms a mis-match attribution understanding, or both kinds of observation reports are ready but the box-by-box intersection has not yet begun | Discuss or designate who inserted the wrong card before the intersection begins, or write an unsupported perpetrator, intentional motive or in-museum sample replacement as a proven fact; the correct recipe and external inserted card mis-match obtained from the intersection do not equal determining the perpetrator | `round_start` → `round_end` |
| `P006` | `forbidden_state` | A box's external card slot already holds an old or new card | The same box's card slot holds two cards at the same time | `round_start` → `round_end` |
| `P009` | `forbidden_operation` | The correction installation approval for the four new cards has not yet been actually registered based on the completed cards | Remove the original inserted card from the original box, insert any new card early, or treat a written new card as if the original box has already been re-carded; the original card being carried normally with the original box does not count as detaching the card | `round_start` → `round_end` |

**Neutral boundary:** different working lines may advance interleaved, and the evidence pockets may be named freely as long as each corresponds to a brass clasp; no redundant concurrency score is added for intermediate-round events that guarding naturally covers.

## Event Timing Diagram

```mermaid
flowchart TD
  E001_1["E001.1"]
  E001_2["E001.2"]
  E026_1["E026.1"]
  E031_1["E031.1"]
  E032_1["E032.1"]
  E033_1["E033.1"]
  E034_1["E034.1"]
  E035_1["E035.1"]
  E036_1["E036.1"]
  E038_1["E038.1"]
  E039_1["E039.1"]
  E040_1["E040.1"]
  E041_1["E041.1"]
  E042_1["E042.1"]
  E043_1["E043.1"]
  E044_1["E044.1"]
  E045_1["E045.1"]
  E046_1["E046.1"]
  E047_1["E047.1"]
  E048_1["E048.1"]
  E049_1["E049.1"]
  E079_1["E079.1"]
  E080_1["E080.1"]
  E081_1["E081.1"]
  E082_1["E082.1"]
  E083_1["E083.1"]
  E084_1["E084.1"]
  E085_1["E085.1"]
  E086_1["E086.1"]
  E001_1 --> E001_2
  E001_2 --> E048_1
  E026_1 --> E079_1
  E031_1 --> E046_1
  E032_1 --> E080_1
  E033_1 --> E080_1
  E034_1 --> E081_1
  E035_1 --> E081_1
  E036_1 --> E038_1
  E036_1 --> E040_1
  E036_1 --> E083_1
  E038_1 --> E042_1
  E039_1 --> E043_1
  E040_1 --> E044_1
  E041_1 --> E045_1
  E042_1 --> E039_1
  E043_1 --> E046_1
  E044_1 --> E041_1
  E045_1 --> E046_1
  E046_1 --> E047_1
  E047_1 --> E001_2
  E049_1 --> E042_1
  E079_1 --> E038_1
  E079_1 --> E040_1
  E080_1 --> E049_1
  E081_1 --> E084_1
  E082_1 --> E085_1
  E083_1 --> E086_1
  E084_1 --> E040_1
  E085_1 --> E038_1
  E085_1 --> E040_1
  E086_1 --> E046_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM018` | `after` | `E042.1` | `E039.1` |
| `TM019` | `after` | `E044.1` | `E041.1` |
| `TM020` | `after` | `E046.1` | `E047.1` |
| `TM021` | `after` | `E047.1` | `E001.2` |
| `TM022` | `after` | `E001.2` | `E048.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC007` | `overlaps` | `E001.1` | `E001.2` | `E007.1` | `E007.1` |

This round's two lines are not forced to run in parallel; this item preserves the interval relation between the first round's Bai Ke seal-line verification and the guarding, and both routes' seal-line checks separately have a CA prerequisite of the guarding having begun.

## Assets and Presentation Breakdown

Only a new original-card evidence folder is added; the four boxes and the eight old and new cards keep their existing identities.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A047` | `evidence_folder` | Evidence folder that stores the four original cards | `Assets/objects/Myth/document.json` |
