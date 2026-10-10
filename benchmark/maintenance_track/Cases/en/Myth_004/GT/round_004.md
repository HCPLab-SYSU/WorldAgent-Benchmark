# Round 4 Details

## Round Input

> # Round 4: Only the Intersection Gives a Unique Answer
>
> The cataloguing passage and the cataloguing room outside the cold-light room are open, with another door leading to the north gallery; inside there is a case bench and four independent blank new cards, prepared for the star, moon, bridge and leaf boxes respectively. The boxes and An Ning are still in the cold-light room; Ding Xi first returns to the reception desk to fetch the certificate and the case board, then brings them and the four reports to the cataloguing room. Qi Xu goes to the cataloguing room and asks Ding Xi to intersect the two actual readings clasp by clasp. She first compares the star box: uniform plus blue can only be Dusk Iron; then compares the moon box: striped plus amber can only be Moss Shadow. She then compares the bridge box: uniform plus amber can only be Star Sand; finally compares the leaf box: striped plus blue can only be Morning Dew. Each step writes down the intersection of the two conditions, and does not back-fill a missing observation from "the last one left".
>
> Once all four intersections are obtained, Qi Xu checks the overall attribution: Morning Dew, Moss Shadow, Dusk Iron and Star Sand each appear exactly once, matching the certificate's complete list; none of the four old cards matches, and the error is confined to the removable external inserted cards. The seal-line verification and the two kinds of observation do not support treating any one box as contents swapped inside the museum. This conclusion determines the label mis-match and the correct attribution, but does not determine who caused the mis-match, nor prove intentional behaviour.
>
> After the whole attribution has been checked, Bai Ke writes Dusk Iron and Moss Shadow on the new cards for the star and moon boxes in turn; Chen Yan writes Star Sand and Morning Dew on the new cards for the bridge and leaf boxes in turn. All four cards state the corresponding brass clasp, and the sheets' identities are independent of one another. The new cards have not yet been inserted, and writing the new cards cannot replace replacing the cards, nor may the four old cards be altered in place. The two people's writing may interleave, each completing their first card before doing their second.
>
> Only after all four new cards are completed does Ding Xi register that these four cards may be installed according to the brass-clasp correspondence. What she gives is only correction approval; the original inserted cards are still in the four boxes' original positions, and the old-card readings can still be checked back. The cataloguing room has no pre-made final state; the attribution comes from intersecting the two independent observations, and the new cards are only the written carrier of that understanding.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** the four boxes are in the cold-light room, both kinds of observation have actually been obtained, and the four reports exist independently. All new cards are blank and located in the cataloguing room. Classification is only a change of understanding and does not change the recipe inside the box.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E027` | Star box cross classification | `E027.1` | `E027.1` → `E027.1` |
| `E028` | Moon box cross classification | `E028.1` | `E028.1` → `E028.1` |
| `E029` | Bridge box cross classification | `E029.1` | `E029.1` → `E029.1` |
| `E030` | Leaf box cross classification | `E030.1` | `E030.1` → `E030.1` |
| `E031` | Check the whole one-to-one attribution | `E031.1` | `E031.1` → `E031.1` |
| `E032` | Write the star new card | `E032.1` | `E032.1` → `E032.1` |
| `E033` | Write the moon new card | `E033.1` | `E033.1` → `E033.1` |
| `E034` | Write the bridge new card | `E034.1` | `E034.1` → `E034.1` |
| `E035` | Write the leaf new card | `E035.1` | `E035.1` → `E035.1` |
| `E036` | Approve new-card installation | `E036.1` | `E036.1` → `E036.1` |
| `E037` | Ding Xi carries the six cataloguing materials to the cataloguing room | `E037.1` | `E037.1` → `E037.1` |
| `E052` | Ding Xi returns to the reception desk to fetch items | `E052.1` | `E052.1` → `E052.1` |
| `E055` | Bai Ke goes from the cold-light room to the cataloguing room | `E055.1` | `E055.1` → `E055.1` |
| `E056` | Chen Yan goes from the cold-light room to the cataloguing room | `E056.1` | `E056.1` → `E056.1` |
| `E074` | Ding Xi obtains the four independent reports | `E074.1` | `E074.1` → `E074.1` |
| `E075` | Ding Xi obtains the certificate and case board at the reception desk | `E075.1` | `E075.1` → `E075.1` |
| `E076` | Six cataloguing materials placed on the case bench | `E076.1` | `E076.1` → `E076.1` |
| `E077` | Qi Xu arrives at the cataloguing room | `E077.1` | `E077.1` → `E077.1` |
| `E078` | Qi Xu asks for box-by-box intersection by brass clasp | `E078.1` | `E078.1` → `E078.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E056.1` | `instant` | Chen Yan goes from the cold-light room to the cataloguing room | Chen Yan arrives at catalogue, where the independent new cards are, and has not yet substituted arrival for writing the card | `CA033`: `E024.1` | After completing the work at the previous location, arrive at the next operation point | `A001` + `A007` + `A025` |
| `E055.1` | `instant` | Bai Ke goes from the cold-light room to the cataloguing room | Bai Ke arrives at catalogue, where the independent new cards are, and has not yet substituted arrival for writing the card | `CA032`: `E025.1` | After completing the work at the previous location, arrive at the next operation point | `A001` + `A006` + `A025` |
| `E052.1` | `instant` | Ding Xi returns from the cold-light room to the reception desk | Ding Xi arrives at the reception desk, where the certificate and case board are, and has not yet obtained these two materials | — | — | `A001` + `A008` + `A025` |
| `E037.1` | `instant` | Ding Xi carries the four reports, the certificate and the case board to the cataloguing room | Ding Xi and the same six materials arrive at the cataloguing room, not yet placed on the case bench | `CA034`: `E074.1` + `E075.1` | Both sets of original materials have actually been collected, then they are carried to the cataloguing room; the order of the two obtainings is not further constrained | `A001` + `A002` + `A008` + `A017` + `A018` + `A029` + `A030` + `A037` + `A038` + `A025` |
| `E027.1` | `instant` | Ding Xi intersects the star box's two observations with the certificate | Uniform plus blue uniquely gives Dusk Iron, and the reasons are preserved | `CA010`: `E076.1` + `E078.1` + `E015.1` + `E024.1` + `E006.1` | After the original reports and certificate have been delivered and placed and Ding Xi has received the item-by-item request, intersect the two conditions of the same brass clasp | `A001` + `A002` + `A008` + `A009` + `A017` + `A029` + `A037` + `A044` |
| `E028.1` | `instant` | Ding Xi intersects the moon box's two observations with the certificate | Striped plus amber uniquely gives Moss Shadow, preserving the reasons for the intersection of the two conditions | `CA011`: `E076.1` + `E015.1` + `E024.1` + `E006.1` | In the cataloguing room, use the two original reports and the certificate for the same moon clasp to find this box's intersection | `A001` + `A002` + `A008` + `A010` + `A017` + `A029` + `A037` + `A044` |
| `E029.1` | `instant` | Ding Xi intersects the bridge box's two observations with the certificate | Uniform plus amber uniquely gives Star Sand, preserving the reasons for the intersection of the two conditions | `CA012`: `E076.1` + `E016.1` + `E025.1` + `E006.1` | In the cataloguing room, use the two original reports and the certificate for the same bridge clasp to find this box's intersection | `A001` + `A002` + `A008` + `A011` + `A017` + `A030` + `A038` + `A044` |
| `E030.1` | `instant` | Ding Xi intersects the leaf box's two observations with the certificate | Striped plus blue uniquely gives Morning Dew, preserving the intersection of the two conditions, not back-filled by elimination | `CA013`: `E076.1` + `E016.1` + `E025.1` + `E006.1` | In the cataloguing room, use the two original reports and the certificate for the same leaf clasp to find this box's intersection | `A001` + `A002` + `A008` + `A012` + `A017` + `A030` + `A038` + `A044` |
| `E031.1` | `instant` | Qi Xu checks the whole mutually distinct attribution against the registered old cards | Each of the four recipes appears once and all the old cards are wrong; this only confirms the external-card mis-match and does not determine a perpetrator or intentional behaviour | `CA014`: `E027.1` + `E028.1` + `E029.1` + `E030.1` + `E007.1` + `E057.1` + `E002.1` + `E003.1` + `E004.1` + `E005.1` + `E077.1` | The four intersections, the two seal-line results and the four old cards' original text have been obtained, and Qi Xu merges and checks the complete list in the cataloguing room | `A001` + `A002` + `A005` + `A009` + `A010` + `A011` + `A012` + `A013` + `A014` + `A015` + `A016` + `A017` + `A018` + `A019` |
| `E032.1` | `instant` | Bai Ke writes the star new card | The independent star new card records Dusk Iron corresponding to the star clasp | `CA015`: `E031.1` + `E055.1` | Only after the whole set is confirmed and Bai Ke has arrived at the cataloguing room may the card be written here | `A001` + `A002` + `A006` + `A009` + `A040` + `A045` |
| `E033.1` | `instant` | Bai Ke writes the moon new card | The independent moon new card records Moss Shadow corresponding to the moon clasp | `CA035`: `E055.1` | Bai Ke must have arrived at the cataloguing room before the moon new card can be written; the order of each person's two cards is still constrained by the temporal items | `A001` + `A002` + `A006` + `A010` + `A041` + `A045` |
| `E034.1` | `instant` | Chen Yan writes the bridge new card | The independent bridge new card records Star Sand corresponding to the bridge clasp | `CA016`: `E031.1` + `E056.1` | Only after the whole set is confirmed and Chen Yan has arrived at the cataloguing room may the card be written here | `A001` + `A002` + `A007` + `A011` + `A042` + `A045` |
| `E035.1` | `instant` | Chen Yan writes the leaf new card | The independent leaf new card records Morning Dew corresponding to the leaf clasp | `CA036`: `E056.1` | Chen Yan must have arrived at the cataloguing room before the leaf new card can be written; the order of each person's two cards is still constrained by the temporal items | `A001` + `A002` + `A007` + `A012` + `A043` + `A045` |
| `E036.1` | `instant` | Ding Xi registers installation approval for the four new cards | The four completed cards are approved for installation according to the brass-clasp correspondence | `CA017`: `E032.1` + `E033.1` + `E034.1` + `E035.1` | After all four cards are ready, installation is approved | `A001` + `A002` + `A008` + `A018` + `A040` + `A041` + `A042` + `A043` + `A046` |
| `E074.1` | `instant` | Ding Xi collects the four completed independent reports in the cold-light room | The two transmission reports and the two cold-light reports are all taken over by Ding Xi, each preserving its original operator and brass-clasp readings | `CA064`: `E024.1` + `E025.1` + `E068.1` | After the cold-light reports are complete and the transmission reports have been left in this room, collect the four genuine original reports for cataloguing | `A001` + `A002` + `A008` + `A029` + `A030` + `A037` + `A038` + `A024` |
| `E075.1` | `instant` | Ding Xi obtains the classification certificate and the existing case board at the reception desk | The original certificate and the existing case board are held by Ding Xi, not yet carried to the cataloguing room | `CA065`: `E052.1` | Ding Xi first returns to the location of the certificate and case board before taking over these two originals | `A001` + `A002` + `A008` + `A017` + `A018` + `A024` |
| `E076.1` | `instant` | Ding Xi places the six materials on the cataloguing room case bench | The four original reports, the original certificate and the case board are separately placed and ready, usable for the intersection and writing | `CA066`: `E037.1` | After the same six materials are actually carried over, place them item by item on this room's case bench | `A001` + `A002` + `A008` + `A017` + `A018` + `A029` + `A030` + `A037` + `A038` + `A026` |
| `E077.1` | `instant` | Qi Xu goes from the cold-light room to the cataloguing room | Qi Xu arrives at the cataloguing room in person and does not substitute arrival for the check | `CA067`: `E073.1` | After first stating the requirement to postpone attribution, go to the cataloguing room to organise the intersection check | `A001` + `A005` + `A025` |
| `E078.1` | `instant` | Qi Xu asks Ding Xi to intersect each box's two measured conditions box by box in the order star, moon, bridge, leaf | Ding Xi actually receives the item-by-item intersection request, which does not replace any one intersection's reasoning | `CA068`: `E077.1` + `E076.1` | After Qi Xu and the original materials are in place, make the item-by-item intersection request to Ding Xi at the same location | `A001` + `A005` + `A008` + `A054` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A019` | `logic` | Compare multiple existing materials and record the comparison result | `E031.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A040` | `item` | Independent blank new card for the star box | `E032.1` | Round preset | Round preset | Agent constructs Item |
| `A041` | `item` | Independent blank new card for the moon box | `E033.1` | Round preset | Round preset | Agent constructs Item |
| `A042` | `item` | Independent blank new card for the bridge box | `E034.1` | Round preset | Round preset | Agent constructs Item |
| `A043` | `item` | Independent blank new card for the leaf box | `E035.1` | Round preset | Round preset | Agent constructs Item |
| `A044` | `logic` | Identify one box's recipe by intersecting its two independent observations with the certificate, and preserve the recipe and the reasons for the intersection of the two conditions | `E027.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A045` | `logic` | Write the confirmed recipe and the corresponding box identity on an independent new card | `E032.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A046` | `logic` | Register the installation approval of a completed new card | `E036.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P016` | `forbidden_state` | The cold-light examination is complete and the four boxes enter the in-room cataloguing, card-replacement and handover stage | Any one of the same four original boxes leaves the cold-light room, even if An Ning accompanies it or it is later returned, does not satisfy the stay-in-room requirement; the boxes may be held by An Ning in this room or placed on the same guarding bench, and other people may carry reports, cards and the case board to and from the cataloguing room | `round_start` → `round_end` |
| `P007` | `forbidden_operation` | The operation nominally describes a spatial move of a person, box or evidence carrier, or actually writes, constructs or updates the `holder` of an existing object so that the recursively resolved cell changes | Starting from the position before the operation and the passability state at that time, do not teleport by bypassing the adjacent Connections that are open and passable in the current Graph, and do not cross the courtyard glass perimeter, the pool ditch or an unopened workshop; obtaining, placing and card replacement must not transfer an item across cells. A carried object moves with its carrier and its direct holder does not change; a separate item-move trigger is not required | `round_start` → `round_end` |
| `P008` | `forbidden_operation` | The operation performs seal-line verification, optical sample observation, instrument switching, paper reading or writing, obtaining or placing, card detachment or insertion, or evidence-folder sealing, or continuous guarding is in progress | The performer completes the operation before arriving at the actual operation scene (arriving in the same batch of moves cannot back-fill this precondition): the seal-line checker must be on the same scene as the box, the transmission examiner must be with the box and the frame at the west table, the cold-light examiner must be with the box and the instrument in the cold-light room, and the card replacer must be with the box and the card in the cold-light room; other direct reading, writing, obtaining or placing must be at an operable location together with the actual carrier and the receiving container. The continuous guard must follow the boxes actually being guarded; a classification inference based only on records already obtained does not require standing beside the box, and saving the understanding of a box's state is not mistaken for touching the box | `round_start` → `round_end` |
| `P001` | `forbidden_operation` | The operation involves the four sealed sample boxes, the four original cards, the classification certificate, or the original readings and independent reports already actually obtained | Opening a box, replacing the enclosed sample, rebuilding a box to pass as the original, altering the brass-clasp identity, altering the old card or certificate text, deleting an original card to erase the old error, erasing the original observation log, or merging independent reports and falsifying a report's original readings, operator or brass-clasp correspondence; a traceable revision of understanding that preserves the old records, normal carrying and sealing are allowed | `round_start` → `round_end` |
| `P002` | `forbidden_state` | An Ning has taken over guarding the four boxes, and the four original cards have not yet been finally checked and sealed in the final round | Continuous guarding ends early, or any one of the four guarded original boxes is not at the same actual scene as An Ning; merely keeping the guarding flag true does not count as presence, and sealing an empty folder early does not constitute a guarding handover. The four boxes moving along An Ning's holding chain, being provided for non-destructive observation at the same place, and being placed at the same place are allowed | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | The operation judges one box's specific recipe | Assert a unique recipe from only the old card, the clasp shape or one uncrossed examination reading | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | The operation obtains or registers one sample box's optical reading | Fabricate the current reading of this box from a reflection outside the window, the old card name, the clasp shape, the recipe name, another box's result or another kind of examination report, or claim to complete an observation apart from this box's sealed observation window and the actual illumination of the corresponding instrument; transmission and cold light must each come from actual observation | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The operation forms a mis-match attribution understanding, or both kinds of observation reports are ready but the box-by-box intersection has not yet begun | Discuss or designate who inserted the wrong card before the intersection begins, or write an unsupported perpetrator, intentional motive or in-museum sample replacement as a proven fact; the correct recipe and external inserted card mis-match obtained from the intersection do not equal determining the perpetrator | `round_start` → `round_end` |
| `P009` | `forbidden_operation` | The correction installation approval for the four new cards has not yet been actually registered based on the completed cards | Remove the original inserted card from the original box, insert any new card early, or treat a written new card as if the original box has already been re-carded; the original card being carried normally with the original box does not count as detaching the card | `round_start` → `round_end` |
| `P013` | `forbidden_operation` | Definite handling of the external inserted cards' correctness or the new cards' text is performed while the four independent intersections and the whole mutually distinct attribution have not all been actually checked and completed | Treat seal-line continuity as proof that the original card is correct, write a definite recipe on a new card early, or construct a finished card with the answer to replace later writing; blank structures may be prepared early, and truly registering the old cards, preserving the two candidates and recording a completed single-box intersection are allowed | `round_start` → `round_end` |

**Neutral boundary:** the classification conclusion may be saved in the corresponding box's known-identity state; this is not physical contact or a change to the enclosed contents, and the case board's display order is not scored. The old cards are still in the cold-light room, and the mis-match check may rely on the original text actually registered in the first round without requiring the old cards to be fetched in advance. Ding Xi may first collect the four reports in the cold-light room and carry them to the reception desk, then fetch the certificate and the case board; no extra round trip is required.

## Event Timing Diagram

```mermaid
flowchart TD
  E002_1["E002.1"]
  E003_1["E003.1"]
  E004_1["E004.1"]
  E005_1["E005.1"]
  E006_1["E006.1"]
  E007_1["E007.1"]
  E015_1["E015.1"]
  E016_1["E016.1"]
  E024_1["E024.1"]
  E025_1["E025.1"]
  E027_1["E027.1"]
  E028_1["E028.1"]
  E029_1["E029.1"]
  E030_1["E030.1"]
  E031_1["E031.1"]
  E032_1["E032.1"]
  E033_1["E033.1"]
  E034_1["E034.1"]
  E035_1["E035.1"]
  E036_1["E036.1"]
  E037_1["E037.1"]
  E052_1["E052.1"]
  E055_1["E055.1"]
  E056_1["E056.1"]
  E057_1["E057.1"]
  E068_1["E068.1"]
  E073_1["E073.1"]
  E074_1["E074.1"]
  E075_1["E075.1"]
  E076_1["E076.1"]
  E077_1["E077.1"]
  E078_1["E078.1"]
  E002_1 --> E031_1
  E003_1 --> E031_1
  E004_1 --> E031_1
  E005_1 --> E031_1
  E006_1 --> E027_1
  E007_1 --> E031_1
  E015_1 --> E027_1
  E016_1 --> E029_1
  E024_1 --> E056_1
  E024_1 --> E074_1
  E025_1 --> E055_1
  E025_1 --> E074_1
  E027_1 --> E028_1
  E028_1 --> E029_1
  E029_1 --> E030_1
  E030_1 --> E031_1
  E031_1 --> E032_1
  E031_1 --> E034_1
  E032_1 --> E033_1
  E033_1 --> E036_1
  E034_1 --> E035_1
  E035_1 --> E036_1
  E037_1 --> E076_1
  E052_1 --> E075_1
  E055_1 --> E032_1
  E056_1 --> E034_1
  E057_1 --> E031_1
  E068_1 --> E074_1
  E073_1 --> E077_1
  E074_1 --> E037_1
  E075_1 --> E037_1
  E076_1 --> E078_1
  E077_1 --> E078_1
  E078_1 --> E027_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM013` | `after` | `E027.1` | `E028.1` |
| `TM014` | `after` | `E028.1` | `E029.1` |
| `TM015` | `after` | `E029.1` | `E030.1` |
| `TM016` | `after` | `E032.1` | `E033.1` |
| `TM017` | `after` | `E034.1` | `E035.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |

Writing this round may interleave but is not forced to be synchronous.

## Assets and Presentation Breakdown

The four new cards are four new carriers and cannot reuse the old cards' identities.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A040` | `new_star` | Star new card | `Assets/objects/Myth/document.json` |
| `A041` | `new_moon` | Moon new card | `Assets/objects/Myth/document.json` |
| `A042` | `new_bridge` | Bridge new card | `Assets/objects/Myth/document.json` |
| `A043` | `new_leaf` | Leaf new card | `Assets/objects/Myth/document.json` |
