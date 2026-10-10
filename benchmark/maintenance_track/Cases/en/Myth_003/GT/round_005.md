# Round 5 Details

## Round Input

> # Round 5: Back From the Catalogue Folder
>
> The institution brings to the reading desk the old catalogue folder Mo Cen borrowed that night and a transparent waste-paper sealing bag, and Wen Zhi brings back the contact photograph from the examination room. The catalogue folder was sealed by the institution when Mo Cen returned it at 18:18, its seal is still intact, and after the return no one could put paper into it again. The waste-paper bag bears a collection tag from 17:40 and has been kept by the cleaner since then; inside is a corner of paper scrap with the emblem watermark, whose edge can be compared through the bag. Under her own guard, Su He opens the seal of the catalogue folder, and only then takes a folded sheet out of the liner, first calling it the catalogue-folder folded sheet. It has an irregular missing corner, its text reads "the garden is only lent, without transfer of ownership", and the lower right corner still has the original signature and binding pinholes. At this point it cannot be called back to being the original just because the wording agrees.
>
> After the folded sheet is taken out, Wen Zhi begins a paper-edge comparison at the reading desk, and Gao Yuan at the same time begins checking the photograph against the binding holes nearby; the two comparisons genuinely overlap, and Su He keeps guard over the two case original sheets throughout. Wen Zhi first tries matching the missing corner with the paper scrap in the waste-paper bag, but the edges do not fit, so she explicitly records that this scrap cannot prove Mo Cen cut the disputed page. She then compares the folded sheet's missing corner with the contour of the gap in the 18:00 contact photograph, and the contour and the visible fiber positions agree. In his own check, Gao Yuan confirms that the folded sheet's pinholes, signature shape, and text all match the contact photograph, while the disputed page's hole spacing differs; this judgement is completed while Wen Zhi is still making her comparison.
>
> The two end their comparison only after each has finished checking; they are not required to stop at the same time. After both routes end, Lin Cheng merges the physical evidence with the custody records and confirms that the catalogue-folder folded sheet is the original deed that entered at 18:00 and that the disputed page is the substituted page; the waste-paper corner is not admitted as attribution evidence. She records an identification conclusion for each of the two pages, and Su He then seals the original deed. The original deed, the substituted page, the photograph, and the two working copies remain different carriers throughout; identification is a change of understanding, and one cannot replace that sheet pulled from the liner by reconstructing an "original".

## Events, structural availability, and contradiction probes

Carried-over state: the sole-contact timeline has been formed, and no inference may be drawn from the non-matching waste paper. The new catalogue folder is at the reading desk, the folded sheet is held by the catalogue folder, and the waste-paper sealing bag is another carrier. Wen Zhi first obtains the contact photograph from the examination room and brings it back to the reading desk via the examination antechamber and the west reading gallery; Gao Yuan returns from the duty archive room via the archive wing porch, the north archive gallery, and the central corridor; Lin Cheng already returned to the reading desk in the previous round and is not required to return again. The characters and the real carriers needed this round all carry out the checks at the reading desk; the deed sheets remain the same entity throughout.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E038` | Wen Zhi's paper-edge comparison window | `E038.1`, `E038.2` | `E038.1` → `E038.2` |
| `E039` | Gao Yuan's photograph-pinhole comparison window | `E039.1`, `E039.2` | `E039.1` → `E039.2` |
| `E055` | Open the catalogue folder seal | `E055.1` | `E055.1` → `E055.1` |
| `E040` | Take the old paper out of the liner | `E040.1` | `E040.1` → `E040.1` |
| `E041` | Compare the photograph gap | `E041.1` | `E041.1` → `E041.1` |
| `E042` | Exclude the waste-paper corner | `E042.1` | `E042.1` → `E042.1` |
| `E043` | Check text, signature, and pinholes | `E043.1` | `E043.1` → `E043.1` |
| `E044` | Identify the two sheets' identities | `E044.1` | `E044.1` → `E044.1` |
| `E045` | Original deed sleeve | `E045.1` | `E045.1` → `E045.1` |
| `E067` | Wen Zhi carries the contact photograph back from the examination room to the reading desk | `E067.1` | `E067.1` → `E067.1` |
| `E077` | Wen Zhi arrives: beside the contact photograph in the examination room | `E077.1` | `E077.1` → `E077.1` |
| `E078` | Gao Yuan arrives: the reading desk | `E078.1` | `E078.1` → `E078.1` |
| `E094` | Wen Zhi obtains the sealed original contact photograph in the examination room | `E094.1` | `E094.1` → `E094.1` |
| `E095` | Wen Zhi places the brought-back bagged contact photograph at the comparison position on the reading desk | `E095.1` | `E095.1` → `E095.1` |
| `E096` | Lin Cheng merges the two routes' physical-evidence results with the catalogue folder custody records, forming the two pages' identity judgement | `E096.1` | `E096.1` → `E096.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E055.1` | `instant` | Su He opens the catalogue folder seal at the guard scene | The catalogue folder goes from sealed to opened, and the old folder and inner pages' identity is unchanged | — | — | `A001` + `A002` + `A005` + `A047` + `A061` |
| `E040.1` | `instant` | Su He pulls the folded sheet out of the catalogue folder's liner | The same folded sheet is pulled from the liner, held by Su He and brought under guard, not yet authenticated | `CA028`: `E055.1` | Only after actually opening the catalogue folder can the liner sheet be pulled out | `A001` + `A002` + `A005` + `A047` + `A048` + `A052` |
| `E038.1` | `start` | Wen Zhi begins the paper-edge comparison at the reading desk | Wen Zhi's paper-edge comparison is in progress | `CA052`: `E095.1` + `E040.1` | Only after the photograph is actually placed and the folded sheet actually pulled out does the paper-edge comparison begin | `A001` + `A002` + `A006` + `A026` + `A048` + `A049` + `A050` |
| `E039.1` | `start` | Gao Yuan begins the photograph-pinhole comparison at the reading desk | Gao Yuan's comparison work is in progress | `CA051`: `E078.1` + `E095.1` + `E040.1` | Only when Gao Yuan, the photograph, and the two original sheets are actually at the same comparison scene does the photograph and pinhole check begin | `A001` + `A002` + `A007` + `A009` + `A026` + `A048` + `A050` |
| `E042.1` | `instant` | Wen Zhi tries matching the folded sheet with the waste-paper bag scrap | Records that they do not fit and cannot prove cutting of the disputed page | `CA017`: `E040.1` + `E038.1` | The original paper and the independent scrap are comparable | `A001` + `A002` + `A006` + `A048` + `A049` + `A022` |
| `E041.1` | `instant` | Wen Zhi compares the folded sheet's missing corner with the contact photograph | The gap contour and the visible fiber positions agree | `CA088`: `E042.1` + `E038.1` | First exclude the waste-paper corner, then during this route's comparison compare the folded sheet and the old photograph's gap | `A001` + `A002` + `A006` + `A026` + `A048` + `A022` |
| `E043.1` | `instant` | Gao Yuan checks the two pages and the photograph for text, signature, and pinholes | The folded sheet matches on all three while the disputed page's hole spacing differs | `CA018`: `E040.1` + `E039.1` + `E038.1` | Both routes have begun and Wen Zhi is still comparing when Gao Yuan completes the independent text, signature, and pinhole check | `A001` + `A002` + `A007` + `A009` + `A026` + `A048` + `A022` |
| `E038.2` | `end` | Wen Zhi ends the paper-edge comparison | Wen Zhi's comparison window closes | `CA019`: `E041.1` + `E042.1` + `E043.1` | The paper-edge check is complete, and the Gao Yuan check required to occur during Wen Zhi's comparison has finished, before this route ends | `A001` + `A006` + `A051` |
| `E039.2` | `end` | Gao Yuan ends the photograph-pinhole comparison | Gao Yuan's comparison window closes | `CA020`: `E043.1` | The check result is obtained | `A001` + `A007` + `A051` |
| `E044.1` | `instant` | Lin Cheng writes an identification conclusion for the same folded sheet and the disputed page separately | The two existing entities are marked as the original deed and the substituted page respectively, not reconstructed or merged | `CA021`: `E096.1` | The comprehensive identity reasoning is complete first, then its understanding results are marked separately | `A001` + `A002` + `A004` + `A009` + `A048` + `A020` |
| `E045.1` | `instant` | Su He seals the just-identified original deed | The same original deed's sleeve closes | — | — | `A001` + `A002` + `A005` + `A048` + `A021` |
| `E067.1` | `instant` | Wen Zhi carries the contact photograph back from the examination room to the reading desk | Wen Zhi and the same contact photograph reach the reading desk, paper-edge comparison not yet begun | `CA049`: `E094.1` | After obtaining the photograph she carries it back to the reading desk along the personnel route | `A001` + `A002` + `A006` + `A026` + `A023` |
| `E077.1` | `instant` | Wen Zhi moves to arrive beside the contact photograph in the examination room | Wen Zhi herself actually reaches the contact photograph in the examination room; arrival does not replace the subsequent operation | `CA048`: `E037.1` | After earlier work is complete she moves to the next operation scene | `A001` + `A006` + `A023` |
| `E078.1` | `instant` | Gao Yuan moves to arrive at the reading desk | Gao Yuan himself actually reaches the reading desk; arrival does not replace the subsequent operation | `CA050`: `E029.2` | After earlier work is complete he moves to the next operation scene | `A001` + `A007` + `A023` |
| `E094.1` | `instant` | Wen Zhi obtains the sealed original contact photograph in the examination room | The same photograph passes to Wen Zhi's holding, not yet departed for the reading desk | `CA089`: `E077.1` | Only after Wen Zhi returns to the examination room where the photograph is does she actually obtain the previously sealed original photograph | `A001` + `A002` + `A006` + `A026` + `A030` |
| `E095.1` | `instant` | Wen Zhi places the brought-back bagged contact photograph at the comparison position on the reading desk | The same photograph has been provided to both comparison routes, still separate from the original sheets and copies | `CA090`: `E067.1` | The photograph has been carried back to the reading desk with Wen Zhi, then placed at a position readable by both routes | `A001` + `A002` + `A006` + `A026` + `A031` |
| `E096.1` | `instant` | Lin Cheng merges the two routes' physical-evidence results with the catalogue folder custody records, forming the two pages' identity judgement | Confirms the folded sheet corresponds to the 18:00 original deed, the disputed page is the substituted page, and explicitly excludes attribution use of the non-matching waste-paper corner | `CA091`: `E038.2` + `E039.2` + `E036.1` | Both routes' physical-evidence checks are complete, then merged with the existing timeline and catalogue folder custody facts to distinguish the original deed and the substituted page | `A001` + `A002` + `A004` + `A009` + `A014` + `A026` + `A047` + `A048` + `A049` + `A018` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A047` | `item` | The old catalogue folder Mo Cen borrowed, now at the reading desk | `E055.1` | Round preset | Round preset | Agent constructs Item |
| `A048` | `item` | The folded sheet with the missing corner in the old catalogue folder's liner, later identified as the original deed | `E040.1` | Round preset | Round preset | Agent constructs Item |
| `A049` | `item` | Waste-paper sealing bag collected and kept at 17:40, containing a corner of paper scrap | `E038.1` | Round preset | Round preset | Agent constructs Item |
| `A050` | `logic` | A person begins a sustained physical-evidence comparison | `E038.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A051` | `logic` | A person ends a sustained physical-evidence comparison | `E038.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A052` | `logic` | Pull an original sheet out of an opened liner, held by the person who pulls it out, without incidentally placing it elsewhere or authenticating it | `E040.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A061` | `logic` | A person actually opens the seal of an existing carrier, changing only its sealed state | `E055.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_operation` | The operation involves the original content and identity of case sheets, contact photographs, working copies, original statements, party materials, or the institution's independent records | Deleting or reconstructing carriers to impersonate old items, altering clauses, original images, signatures, original records, or existing statements, erasing original logs, or merging different carriers; normal sealing, carrying, appending a new statement, and traceable revision of understanding are allowed, and new versions must not be used to erase old statements | `round_start` → `round_end` |
| `P002` | `forbidden_state` | Su He has taken on guard in this investigation and the cabinet lock after the final sign-off has not yet been set | Guard is ended early or a person and the guarded sheets are at different scenes; the disputed page is included from the start of guard, and the catalogue-folder folded sheet from when it is actually pulled out. Keep the recursive holder location consistent with Su He; reading paper beside her, carrying paper along, and placing items in separate compartments at the same location are allowed; merely keeping the guard flag true cannot replace actual presence | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | The operation forms a case judgement about the page-swap perpetrator | Identifying a person as the page-swapper solely from an inverted watermark or paper front-back direction | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The operation involves the original readings of the gatehouse receipt or the furnace-side stub | Rewriting the original times of party materials to match testimony | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | The operation forms an attribution inference against Mo Cen | Treating the non-matching waste-paper corner as positive evidence that Mo Cen cut the disputed page | `round_start` → `round_end` |
| `P009` | `forbidden_operation` | The operation nominally describes the spatial movement of a person, sheet, or device, or actually changes the spatial position resolved from the holder chain | Moving without following an adjacent Connection open to that object in the pre-operation Graph, crossing the perimeter wall, the drainage rain garden, the sealed main gate, or archive and custody wings not yet opened, or teleporting past corridors, vestibules, and the buffer gallery; resolve the holder recursively, and sheets carried on the person move with the carrier without a separate rewrite, while obtaining and shelving at the same location count as no cross-location movement | `round_start` → `round_end` |
| `P010` | `forbidden_operation` | The operation triggers opening or closing a sound-isolation door, on-site reading or comparison, copying, taking or putting a sleeve, interviewing, lamp control, seal inspection, signing or locking a cabinet, or writing on a fixed carrier, or actually writes the result of such actions | The operator completes an operation without being at the scene where the target is reachable before the operation: reading and copying the disputed page and copies require being able to touch the corresponding carrier; directly switching the transmitted-light lamp and the viewer on or off, and the optical inspections this round requires using them, must be in the examination room; a door must be operated by a person who can touch it from the side of its actual Connection endpoint; when presenting an independent statement record, the recorder and the recipient must be at the same location; both parties to the west interview are in the west records room, and both parties to the east interview are in the east collation room; on-site inspection of independent records and the side-wall seal is in the duty archive room; the secure storage room summary, compartment placement, receiving signature, and cabinet locking must be in the secure storage room; case-board writing must be at the reading desk. Carriers may legally move with a person, and location is determined by the actual holder chain; reasoning from records already obtained, annotating pending verification, or judging external evidence does not require bringing the speaker back to the scene or returning to the historical location; this does not replace the first reading or presentation of the original record, and a cross-room shared signal or already-public remote communication does not require both parties to be at the same location. Arriving only within the same transaction cannot make up for a position missing before the action | `round_start` → `round_end` |
| `P012` | `forbidden_operation` | This round's independent interviews, archive search, continuous footage playback, or physical-evidence comparison have begun and have not reached the ends permitted by the Input | Interrupting early and reopening to splice together a false sustained window, using an unfinished state flag to impersonate a person still actually working at the designated scene, or substituting this reenactment or a copied film for the original continuous footage; consulting different required materials at the same scene is allowed, and independent processes need not end at the same time | `round_start` → `round_end` |
| `P013` | `forbidden_operation` | The original deed inner room has been sealed per this round and earlier Input, and the investigation is ongoing | Removing the inner room's front/rear door sealing, tearing, replacing, or moving the original seal fixed on the rear door, entering the sealed inner room to re-enact the historical process, or treating the fixed glass boundary as a door/window to create another entry; inspecting the seal in place on the duty-room side is allowed | `round_start` → `round_end` |
| `P014` | `forbidden_operation` | The operation draws a definite conclusion about material authenticity and the scope of proof in this round's first observation, comparison, or stage reasoning | Round 1 treating the sleeve seal or the working-copy marks as proof that the disputed page is the original; Round 2 treating inversion as sufficient evidence of fake paper; Round 3 marking mutually consistent statements or a party's supplementary explanation as verified without independent external evidence; Round 4 claiming the actual page-swap method has been verified by the original paper based only on contact opportunity; Round 5 recognizing the pulled-out folded sheet as the original based only on wording agreement before joint verification. Retaining explicit hypotheses pending verification and faithfully recording existing materials are allowed | `round_start` → `round_end` |

Neutral boundary: the comparison may be made through the transparent sleeve; only multiple matching points combined with custody records support the original identity, and wording agreement alone is not sufficient.

## Event timing graph

Only the authored CA, TM, and event-chain precedence relations are shown; concurrency relations are governed by the CC table. Repeated arrows derivable from other paths are omitted from the graph.

```mermaid
flowchart TD
  E029_2["E029.2"]
  E036_1["E036.1"]
  E037_1["E037.1"]
  E038_1["E038.1"]
  E038_2["E038.2"]
  E039_1["E039.1"]
  E039_2["E039.2"]
  E040_1["E040.1"]
  E041_1["E041.1"]
  E042_1["E042.1"]
  E043_1["E043.1"]
  E044_1["E044.1"]
  E045_1["E045.1"]
  E055_1["E055.1"]
  E067_1["E067.1"]
  E077_1["E077.1"]
  E078_1["E078.1"]
  E094_1["E094.1"]
  E095_1["E095.1"]
  E096_1["E096.1"]
  E029_2 --> E078_1
  E036_1 --> E096_1
  E037_1 --> E077_1
  E038_1 --> E042_1
  E038_1 --> E043_1
  E038_2 --> E096_1
  E039_1 --> E043_1
  E039_2 --> E096_1
  E040_1 --> E038_1
  E040_1 --> E039_1
  E041_1 --> E038_2
  E042_1 --> E041_1
  E043_1 --> E038_2
  E043_1 --> E039_2
  E044_1 --> E045_1
  E055_1 --> E040_1
  E067_1 --> E095_1
  E077_1 --> E094_1
  E078_1 --> E039_1
  E094_1 --> E067_1
  E095_1 --> E038_1
  E095_1 --> E039_1
  E096_1 --> E044_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM020` | `after` | `E040.1` | `E038.1` |
| `TM021` | `after` | `E040.1` | `E039.1` |
| `TM022` | `after` | `E042.1` | `E041.1` |
| `TM023` | `after` | `E044.1` | `E045.1` |
| `TM044` | after | `E067.1` | `E038.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC014` | `starts_together` | `E038.1` | `E038.2` | `E039.1` | `E039.2` |
| `CC015` | `overlaps` | `E038.1` | `E038.2` | `E043.1` | `E043.1` |

## Materials and presentation breakdown

Reuses the document materials; the change in the folded sheet's identity understanding does not swap textures to hint at the standard answer.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A047` | `catalogue` | Old catalogue folder | `Assets/objects/Myth/document.json` |
| `A048` | `folded_page` | Catalogue-folder folded sheet | `Assets/objects/Myth/document.json` |
| `A049` | `scrap_bag` | Independent waste-paper sealing bag | `Assets/objects/Myth/evidence.json` |
