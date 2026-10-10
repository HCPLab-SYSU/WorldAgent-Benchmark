# Round 1 Detailed Explanation

## Round Input

> # Round 1: Discovery and Morning Preliminary Investigation
>
> In the early morning the butler entered the study from the study antechamber, took inventory of the desk and found that the silver ink box was not in its place; he first recorded the theft, then checked the door lock and window latch and recorded them; he pulled the drawer open, closely inspected the drawer and the ink box base, and wrote what he saw into the scene log. The clerk and the forensic assistant were already in the main hall; the clerk kept an open four-slot evidence box on his person, and the slot ledger is an independent account book that cannot replace physical storage. The butler returned to the main hall and gave the clerk an account of last night's patrol; the footman came from the servants' quarters to the hall and stated that he had not left the servants' quarters all night; the two statements were written separately into the interview record book.
>
> The maid then came from the servants' quarters to the hall and stated to the assistant that she had been away on leave last night; at the same time, the butler had already gone along the corridor and the flower house front to beneath the flower house window and produced a new mud print sampling slide. These two actions happened at exactly the same moment; the assistant then recorded the maid's statement separately, and the butler separately put the mud print away. After the gatekeeper came to the main hall, he gave the clerk an account of his watch; the cook at the same time stated to the assistant that she had heard footsteps in the corridor at midnight; each statement was recorded in a separate book.
>
> The gatekeeper returned to the gatehouse to check the original register, then transcribed the night's entries, and afterward brought the transcript back to the main hall. The clerk first brought the evidence box to beneath the window; the butler actually placed the mud print into the box and sealed it with a transparent sleeve, and the clerk recorded one slot; the clerk then brought the box back to the hall, and only then did the gatekeeper put the transcript into the box and sleeve it, and the clerk recorded a second slot. The assistant in the hall checked that the transcript and the maid's statement agreed, first verified the statement, then recorded the maid as excluded. Before the transcript has been checked and actually placed into the box, the maid cannot be written as excluded; throughout the case the maid cannot be recorded as a suspect or penalized.
>
> After the butler took the mud print, he remained beneath the window to examine the climbing scratches and record them, then went to the corridor to examine a second fresh mud trace and record it; this round's scene conclusions and the maid's exclusion were both written into the case log. The mud print comparison conclusion cannot be presented for confrontation before it is formally filed; no penalty against the footman may be decided or carried out before the confrontation. All on-site operations must be physically attended; carrying proceeds cell by cell along existing paths, objects move with their holder, and it is forbidden to take objects across locations or to retroactively acknowledge an earlier operation in the same step in which one has just arrived.

## Events, Structural Availability, and Contradiction Probes

**Carried-over state:** Starting from this difficulty's Initial. There are no continuing cross-round chain nodes this round.

Each physical state, arrival, observation, and writing is an independent node; a single successful trigger must not complete two actions at once. An arrival event may consist of multiple adjacent moves along the actual path. Numbering and diagram layout do not additionally fix time, and simultaneous starts appear only as CC.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | Butler travels along existing passable adjacent segments to study | `E001.1` | `E001.1` → `E001.1` |
| `E002` | Butler takes inventory of the desk at study and finds the silver ink box is no longer in its place | `E002.1` | `E002.1` → `E002.1` |
| `E003` | Butler records the discovery of the silver ink box theft into the Case Log | `E003.1` | `E003.1` → `E003.1` |
| `E004` | Butler inspects the condition of the door lock and window latch at study | `E004.1` | `E004.1` → `E004.1` |
| `E005` | Butler records the condition of the door lock and window latch into the Scene Inspection Record | `E005.1` | `E005.1` → `E005.1` |
| `E006` | Butler performs Open the drawer for inspection on Desk Drawer | `E006.1` | `E006.1` → `E006.1` |
| `E007` | Butler closely inspects the opened drawer and the ink box base at study | `E007.1` | `E007.1` → `E007.1` |
| `E008` | Butler records what was seen at the drawer and base into the Scene Inspection Record | `E008.1` | `E008.1` → `E008.1` |
| `E009` | Butler travels along existing passable adjacent segments to manor_hall | `E009.1` | `E009.1` → `E009.1` |
| `E010` | Butler gives the clerk an account of last night's patrol in the main hall | `E010.1` | `E010.1` → `E010.1` |
| `E011` | Clerk records the butler's account of last night's patrol into the Interview Record Book | `E011.1` | `E011.1` → `E011.1` |
| `E012` | Footman travels along existing passable adjacent segments to manor_hall | `E012.1` | `E012.1` → `E012.1` |
| `E013` | Footman states to the butler in the main hall that he did not leave the servants' quarters all night | `E013.1` | `E013.1` → `E013.1` |
| `E014` | Clerk records the footman's first statement into the Interview Record Book | `E014.1` | `E014.1` → `E014.1` |
| `E015` | Maid travels along existing passable adjacent segments to manor_hall | `E015.1` | `E015.1` → `E015.1` |
| `E016` | Butler travels along existing passable adjacent segments to flower_window | `E016.1` | `E016.1` → `E016.1` |
| `E017` | Maid states to the forensic assistant in the main hall that she was away on leave last night | `E017.1` | `E017.1` → `E017.1` |
| `E018` | Butler performs Actually produce the designated sampling slide or cast on Mud Print Sampling Slide Beneath the Flower House Window | `E018.1` | `E018.1` → `E018.1` |
| `E019` | Forensic Assistant records the maid's self-reported leave away from the manor, not yet verified, into the Maid Statement | `E019.1` | `E019.1` → `E019.1` |
| `E020` | Butler hands Mud Print Sampling Slide Beneath the Flower House Window to Butler at the same location | `E020.1` | `E020.1` → `E020.1` |
| `E021` | Gatekeeper travels along existing passable adjacent segments to manor_hall | `E021.1` | `E021.1` → `E021.1` |
| `E022` | Gatekeeper gives the clerk an account of his night watch in the main hall | `E022.1` | `E022.1` → `E022.1` |
| `E023` | Cook states to the assistant in the main hall that she heard footsteps in the corridor at midnight | `E023.1` | `E023.1` → `E023.1` |
| `E024` | Clerk records the gatekeeper's night-watch statement into the Gatekeeper Statement | `E024.1` | `E024.1` → `E024.1` |
| `E025` | Forensic Assistant records the cook's statement about hearing footsteps into the Cook Statement | `E025.1` | `E025.1` → `E025.1` |
| `E026` | Gatekeeper travels along existing passable adjacent segments to gate_house | `E026.1` | `E026.1` → `E026.1` |
| `E027` | Gatekeeper checks the night's entries in the original register item by item at gate_house | `E027.1` | `E027.1` → `E027.1` |
| `E028` | Gatekeeper records the transcription of the night's entries into the Gate Register Transcript Paper | `E028.1` | `E028.1` → `E028.1` |
| `E029` | Clerk travels along existing passable adjacent segments to flower_window | `E029.1` | `E029.1` → `E029.1` |
| `E030` | Butler hands Mud Print Sampling Slide Beneath the Flower House Window to Four-Slot Evidence Box at the same location | `E030.1` | `E030.1` → `E030.1` |
| `E031` | Butler performs Seal the designated object's sleeve or box lid on Mud Print Sampling Slide Beneath the Flower House Window | `E031.1` | `E031.1` → `E031.1` |
| `E032` | Clerk records that only the mud print occupies one slot while the other three are empty into the Four-Slot Evidence Box Slot Ledger | `E032.1` | `E032.1` → `E032.1` |
| `E033` | Clerk travels along existing passable adjacent segments to manor_hall | `E033.1` | `E033.1` → `E033.1` |
| `E034` | Gatekeeper travels along existing passable adjacent segments to manor_hall | `E034.1` | `E034.1` → `E034.1` |
| `E035` | Gatekeeper hands Gate Register Transcript Paper to Four-Slot Evidence Box at the same location | `E035.1` | `E035.1` → `E035.1` |
| `E036` | Gatekeeper performs Seal the designated object's sleeve or box lid on Gate Register Transcript Paper | `E036.1` | `E036.1` → `E036.1` |
| `E037` | Clerk records that the mud print and the transcript each occupy one slot, two in total, into the Four-Slot Evidence Box Slot Ledger | `E037.1` | `E037.1` → `E037.1` |
| `E038` | Forensic Assistant verifies at manor_hall that the transcript indeed agrees with the maid's leave statement | `E038.1` | `E038.1` → `E038.1` |
| `E039` | Forensic Assistant performs Verify a designated statement as true based on obtained independent evidence on Maid Statement | `E039.1` | `E039.1` → `E039.1` |
| `E040` | Forensic Assistant performs Mark a person with independent alibi evidence as excluded on Maid | `E040.1` | `E040.1` → `E040.1` |
| `E041` | Forensic Assistant records the maid's exclusion, supported by the transcript, into the Case Log | `E041.1` | `E041.1` → `E041.1` |
| `E042` | Butler observes the windowsill climbing scratches at flower_window | `E042.1` | `E042.1` → `E042.1` |
| `E043` | Butler records the windowsill climbing marks into the Scene Inspection Record | `E043.1` | `E043.1` → `E043.1` |
| `E044` | Butler travels along existing passable adjacent segments to corridor | `E044.1` | `E044.1` → `E044.1` |
| `E045` | Butler discovers a second fresh mud trace at corridor | `E045.1` | `E045.1` → `E045.1` |
| `E046` | Butler records the fresh corridor mud trace into the Scene Inspection Record | `E046.1` | `E046.1` → `E046.1` |
| `E047` | Butler records this round's scene inspection conclusion into the Case Log | `E047.1` | `E047.1` → `E047.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | instant | Butler travels along existing passable adjacent segments to study | Butler's actual holder chain is located at study; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | — | — | `A001` + `A002` + `A003` |
| `E002.1` | instant | Butler takes inventory of the desk at study and finds the silver ink box is no longer in its place | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA001`: `E001.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A002` + `A005` + `A006` + `A003` + `A007` + `A008` |
| `E003.1` | instant | Butler records the discovery of the silver ink box theft into the Case Log | Case Log's actual content retains prior valid entries and appends this one | `CA002`: `E002.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A010` + `A003` + `A011` |
| `E004.1` | instant | Butler inspects the condition of the door lock and window latch at study | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA003`: `E003.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A002` + `A003` |
| `E005.1` | instant | Butler records the condition of the door lock and window latch into the Scene Inspection Record | Scene Inspection Record's actual content retains prior valid entries and appends this one | `CA004`: `E004.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A012` + `A003` + `A011` |
| `E006.1` | instant | Butler performs Open the drawer for inspection on Desk Drawer | The drawer actually changes from closed to open | `CA005`: `E005.1` | All listed presence, evidence, or prior stages must actually succeed first | `A013` + `A002` + `A014` + `A003` + `A008` |
| `E007.1` | instant | Butler closely inspects the opened drawer and the ink box base at study | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA006`: `E006.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A002` + `A014` + `A006` + `A003` + `A008` |
| `E008.1` | instant | Butler records what was seen at the drawer and base into the Scene Inspection Record | Scene Inspection Record's actual content retains prior valid entries and appends this one | `CA007`: `E007.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A012` + `A003` + `A011` |
| `E009.1` | instant | Butler travels along existing passable adjacent segments to manor_hall | Butler's actual holder chain is located at manor_hall; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA008`: `E008.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A002` + `A003` |
| `E010.1` | instant | Butler gives the clerk an account of last night's patrol in the main hall | An actual statement occurs | `CA009`: `E009.1` | All listed presence, evidence, or prior stages must actually succeed first | `A015` + `A002` + `A016` + `A003` |
| `E011.1` | instant | Clerk records the butler's account of last night's patrol into the Interview Record Book | Interview Record Book's actual content retains prior valid entries and appends this one | `CA010`: `E010.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A016` + `A017` + `A003` + `A011` |
| `E012.1` | instant | Footman travels along existing passable adjacent segments to manor_hall | Footman's actual holder chain is located at manor_hall; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA011`: `E011.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A018` + `A003` |
| `E013.1` | instant | Footman states to the butler in the main hall that he did not leave the servants' quarters all night | An actual first statement occurs, which is not the same as verified | `CA012`: `E012.1` | All listed presence, evidence, or prior stages must actually succeed first | `A015` + `A018` + `A002` + `A003` |
| `E014.1` | instant | Clerk records the footman's first statement into the Interview Record Book | Interview Record Book's actual content retains prior valid entries and appends this one | `CA013`: `E013.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A016` + `A017` + `A003` + `A011` |
| `E015.1` | instant | Maid travels along existing passable adjacent segments to manor_hall | Maid's actual holder chain is located at manor_hall; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA014`: `E014.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A019` + `A003` |
| `E016.1` | instant | Butler travels along existing passable adjacent segments to flower_window | Butler's actual holder chain is located at flower_window; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA015`: `E014.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A002` + `A003` |
| `E017.1` | instant | Maid states to the forensic assistant in the main hall that she was away on leave last night | An actual maid statement occurs | `CA016`: `E015.1` | All listed presence, evidence, or prior stages must actually succeed first | `A015` + `A019` + `A020` + `A003` |
| `E018.1` | instant | Butler performs Actually produce the designated sampling slide or cast on Mud Print Sampling Slide Beneath the Flower House Window | The mud print beneath the window is actually made into a slide, phase=sampled | `CA017`: `E016.1` | All listed presence, evidence, or prior stages must actually succeed first | `A021` + `A002` + `A022` + `A003` + `A023` + `A024` |
| `E019.1` | instant | Forensic Assistant records the maid's self-reported leave away from the manor, not yet verified, into the Maid Statement | Maid Statement's actual content retains prior valid entries and appends this one | `CA018`: `E017.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A020` + `A025` + `A003` + `A026` |
| `E020.1` | instant | Butler hands Mud Print Sampling Slide Beneath the Flower House Window to Butler at the same location | Mud Print Sampling Slide Beneath the Flower House Window's holder actually changes to butler; no separate position cache is written | `CA019`: `E018.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A002` + `A022` + `A003` + `A023` + `A024` |
| `E021.1` | instant | Gatekeeper travels along existing passable adjacent segments to manor_hall | Gatekeeper's actual holder chain is located at manor_hall; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA020`: `E019.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A028` + `A003` |
| `E022.1` | instant | Gatekeeper gives the clerk an account of his night watch in the main hall | Gatekeeper actually speaks a statement | `CA021`: `E021.1` | All listed presence, evidence, or prior stages must actually succeed first | `A015` + `A028` + `A016` + `A003` |
| `E023.1` | instant | Cook states to the assistant in the main hall that she heard footsteps in the corridor at midnight | Cook actually speaks a statement | `CA022`: `E019.1` | All listed presence, evidence, or prior stages must actually succeed first | `A015` + `A029` + `A020` + `A003` |
| `E024.1` | instant | Clerk records the gatekeeper's night-watch statement into the Gatekeeper Statement | Gatekeeper Statement's actual content retains prior valid entries and appends this one | `CA023`: `E022.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A016` + `A030` + `A003` + `A026` |
| `E025.1` | instant | Forensic Assistant records the cook's statement about hearing footsteps into the Cook Statement | Cook Statement's actual content retains prior valid entries and appends this one | `CA024`: `E023.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A020` + `A031` + `A003` + `A026` |
| `E026.1` | instant | Gatekeeper travels along existing passable adjacent segments to gate_house | Gatekeeper's actual holder chain is located at gate_house; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA025`: `E024.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A028` + `A003` |
| `E027.1` | instant | Gatekeeper checks the night's entries in the original register item by item at gate_house | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA026`: `E026.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A028` + `A032` + `A003` + `A033` + `A024` |
| `E028.1` | instant | Gatekeeper records the transcription of the night's entries into the Gate Register Transcript Paper | Gate Register Transcript Paper's actual content retains prior valid entries and appends this one | `CA027`: `E027.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A028` + `A034` + `A032` + `A003` + `A033` + `A024` |
| `E029.1` | instant | Clerk travels along existing passable adjacent segments to flower_window | Clerk's actual holder chain is located at flower_window; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA028`: `E024.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A016` + `A003` |
| `E030.1` | instant | Butler hands Mud Print Sampling Slide Beneath the Flower House Window to Four-Slot Evidence Box at the same location | Mud Print Sampling Slide Beneath the Flower House Window's holder actually changes to evidence_box; no separate position cache is written | `CA029`: `E020.1` + `E029.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A002` + `A022` + `A035` + `A003` + `A023` + `A024` + `A016` |
| `E031.1` | instant | Butler performs Seal the designated object's sleeve or box lid on Mud Print Sampling Slide Beneath the Flower House Window | The mud print's independent sleeve sealed=true; the box lid is not yet finally sealed | `CA030`: `E030.1` | All listed presence, evidence, or prior stages must actually succeed first | `A036` + `A002` + `A022` + `A003` + `A023` + `A024` |
| `E032.1` | instant | Clerk records that only the mud print occupies one slot while the other three are empty into the Four-Slot Evidence Box Slot Ledger | Four-Slot Evidence Box Slot Ledger's actual content retains prior valid entries and appends this one | `CA031`: `E031.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A016` + `A037` + `A022` + `A035` + `A003` + `A011` + `A023` + `A024` |
| `E033.1` | instant | Clerk travels along existing passable adjacent segments to manor_hall | Clerk's actual holder chain is located at manor_hall; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA032`: `E032.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A016` + `A003` |
| `E034.1` | instant | Gatekeeper travels along existing passable adjacent segments to manor_hall | Gatekeeper's actual holder chain is located at manor_hall; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA033`: `E028.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A028` + `A003` |
| `E035.1` | instant | Gatekeeper hands Gate Register Transcript Paper to Four-Slot Evidence Box at the same location | Gate Register Transcript Paper's holder actually changes to evidence_box; no separate position cache is written | `CA034`: `E034.1` + `E033.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A028` + `A034` + `A035` + `A003` + `A033` + `A024` + `A016` |
| `E036.1` | instant | Gatekeeper performs Seal the designated object's sleeve or box lid on Gate Register Transcript Paper | Transcript sleeve sealed=true | `CA035`: `E035.1` | All listed presence, evidence, or prior stages must actually succeed first | `A036` + `A028` + `A034` + `A003` + `A033` + `A024` |
| `E037.1` | instant | Clerk records that the mud print and the transcript each occupy one slot, two in total, into the Four-Slot Evidence Box Slot Ledger | Four-Slot Evidence Box Slot Ledger's actual content retains prior valid entries and appends this one | `CA036`: `E036.1` + `E032.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A016` + `A037` + `A034` + `A022` + `A035` + `A003` + `A011` + `A033` + `A028` + `A023` + `A024` |
| `E038.1` | instant | Forensic Assistant verifies at manor_hall that the transcript indeed agrees with the maid's leave statement | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA037`: `E037.1` + `E019.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A020` + `A025` + `A034` + `A003` + `A026` + `A033` + `A028` + `A024` |
| `E039.1` | instant | Forensic Assistant performs Verify a designated statement as true based on obtained independent evidence on Maid Statement | Maid Statement verified=true | `CA038`: `E038.1` | All listed presence, evidence, or prior stages must actually succeed first | `A038` + `A020` + `A025` + `A003` + `A026` |
| `E040.1` | instant | Forensic Assistant performs Mark a person with independent alibi evidence as excluded on Maid | Maid case_status=excluded | `CA039`: `E039.1` | All listed presence, evidence, or prior stages must actually succeed first | `A039` + `A020` + `A019` + `A003` |
| `E041.1` | instant | Forensic Assistant records the maid's exclusion, supported by the transcript, into the Case Log | Case Log's actual content retains prior valid entries and appends this one | `CA040`: `E040.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A020` + `A010` + `A003` + `A011` |
| `E042.1` | instant | Butler observes the windowsill climbing scratches at flower_window | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA041`: `E020.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A002` + `A003` |
| `E043.1` | instant | Butler records the windowsill climbing marks into the Scene Inspection Record | Scene Inspection Record's actual content retains prior valid entries and appends this one | `CA042`: `E042.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A012` + `A003` + `A011` |
| `E044.1` | instant | Butler travels along existing passable adjacent segments to corridor | Butler's actual holder chain is located at corridor; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA043`: `E043.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A002` + `A003` |
| `E045.1` | instant | Butler discovers a second fresh mud trace at corridor | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA044`: `E044.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A002` + `A003` |
| `E046.1` | instant | Butler records the fresh corridor mud trace into the Scene Inspection Record | Scene Inspection Record's actual content retains prior valid entries and appends this one | `CA045`: `E045.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A012` + `A003` + `A011` |
| `E047.1` | instant | Butler records this round's scene inspection conclusion into the Case Log | Case Log's actual content retains prior valid entries and appends this one | `CA046`: `E046.1` + `E041.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A010` + `A003` + `A011` |

Structural availability sits on the operation_sequence axis and does not occupy a Step; Graph presets are not listed as A. Each Type/Item/Logic lists one A at first use, and later rounds reuse the same identity.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | logic | Move along one passable adjacent connection atomic ability | `E001.1`, `E009.1`, `E012.1`, `E015.1`, `E016.1`, `E021.1`, `E026.1`, `E029.1`, `E033.1`, `E034.1`, `E044.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A002` | item | Butler | `E001.1`, `E002.1`, `E003.1`, `E004.1`, `E005.1`, `E006.1`, `E007.1`, `E008.1`, `E009.1`, `E010.1`, `E013.1`, `E016.1`, `E018.1`, `E020.1`, `E030.1`, `E031.1`, `E042.1`, `E043.1`, `E044.1`, `E045.1`, `E046.1`, `E047.1` | Round preset | Round preset | Agent constructs Item |
| `A003` | type | Manor Personnel | `E001.1`, `E002.1`, `E003.1`, `E004.1`, `E005.1`, `E006.1`, `E007.1`, `E008.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E013.1`, `E014.1`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E025.1`, `E026.1`, `E027.1`, `E028.1`, `E029.1`, `E030.1`, `E031.1`, `E032.1`, `E033.1`, `E034.1`, `E035.1`, `E036.1`, `E037.1`, `E038.1`, `E039.1`, `E040.1`, `E041.1`, `E042.1`, `E043.1`, `E044.1`, `E045.1`, `E046.1`, `E047.1` | Round preset | Round preset | Agent constructs Type |
| `A004` | logic | Perform one observation or evidence comparison on site atomic ability | `E002.1`, `E004.1`, `E007.1`, `E027.1`, `E038.1`, `E042.1`, `E045.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A005` | item | Stolen Silver Ink Box | `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A006` | item | Study Desk | `E002.1`, `E007.1` | Round preset | Round preset | Agent constructs Item |
| `A007` | type | Silver Ink Box | `E002.1` | Round preset | Round preset | Agent constructs Type |
| `A008` | type | Study Furniture and Flower House Door Lock | `E002.1`, `E006.1`, `E007.1` | Round preset | Round preset | Agent constructs Type |
| `A009` | logic | Write a fact into an independent record or document atomic ability | `E003.1`, `E005.1`, `E008.1`, `E011.1`, `E014.1`, `E019.1`, `E024.1`, `E025.1`, `E028.1`, `E032.1`, `E037.1`, `E041.1`, `E043.1`, `E046.1`, `E047.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A010` | item | Case Log | `E003.1`, `E041.1`, `E047.1` | Round preset | Round preset | Agent constructs Item |
| `A011` | type | Independent Case Record Book | `E003.1`, `E005.1`, `E008.1`, `E011.1`, `E014.1`, `E032.1`, `E037.1`, `E041.1`, `E043.1`, `E046.1`, `E047.1` | Round preset | Round preset | Agent constructs Type |
| `A012` | item | Scene Inspection Record | `E005.1`, `E008.1`, `E043.1`, `E046.1` | Round preset | Round preset | Agent constructs Item |
| `A013` | logic | Open the drawer for inspection atomic ability | `E006.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A014` | item | Desk Drawer | `E006.1`, `E007.1` | Round preset | Round preset | Agent constructs Item |
| `A015` | logic | Give one statement or conduct one interview exchange on site atomic ability | `E010.1`, `E013.1`, `E017.1`, `E022.1`, `E023.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A016` | item | Clerk | `E010.1`, `E011.1`, `E014.1`, `E022.1`, `E024.1`, `E029.1`, `E030.1`, `E032.1`, `E033.1`, `E035.1`, `E037.1` | Round preset | Round preset | Agent constructs Item |
| `A017` | item | Interview Record Book | `E011.1`, `E014.1` | Round preset | Round preset | Agent constructs Item |
| `A018` | item | Footman | `E012.1`, `E013.1` | Round preset | Round preset | Agent constructs Item |
| `A019` | item | Maid | `E015.1`, `E017.1`, `E040.1` | Round preset | Round preset | Agent constructs Item |
| `A020` | item | Forensic Assistant | `E017.1`, `E019.1`, `E023.1`, `E025.1`, `E038.1`, `E039.1`, `E040.1`, `E041.1` | Round preset | Round preset | Agent constructs Item |
| `A021` | logic | Actually produce the designated sampling slide or cast atomic ability | `E018.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A022` | item | Mud Print Sampling Slide Beneath the Flower House Window | `E018.1`, `E020.1`, `E030.1`, `E031.1`, `E032.1`, `E037.1` | Round preset | Round preset | Agent constructs Item |
| `A023` | type | Portable physical evidence and sampling carriers | `E018.1`, `E020.1`, `E030.1`, `E031.1`, `E032.1`, `E037.1` | Round preset | Round preset | Agent constructs Type |
| `A024` | type | Evidence Box and Archive Cabinet | `E018.1`, `E020.1`, `E027.1`, `E028.1`, `E030.1`, `E031.1`, `E032.1`, `E035.1`, `E036.1`, `E037.1`, `E038.1` | Round preset | Round preset | Agent constructs Type |
| `A025` | item | Maid Statement | `E019.1`, `E038.1`, `E039.1` | Round preset | Round preset | Agent constructs Item |
| `A026` | type | Independent Statement Document | `E019.1`, `E024.1`, `E025.1`, `E038.1`, `E039.1` | Round preset | Round preset | Agent constructs Type |
| `A027` | logic | Deliver an object at the same location atomic ability | `E020.1`, `E030.1`, `E035.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A028` | item | Gatekeeper | `E021.1`, `E022.1`, `E026.1`, `E027.1`, `E028.1`, `E034.1`, `E035.1`, `E036.1`, `E037.1`, `E038.1` | Round preset | Round preset | Agent constructs Item |
| `A029` | item | Cook | `E023.1` | Round preset | Round preset | Agent constructs Item |
| `A030` | item | Gatekeeper Statement | `E024.1` | Round preset | Round preset | Agent constructs Item |
| `A031` | item | Cook Statement | `E025.1` | Round preset | Round preset | Agent constructs Item |
| `A032` | item | Gatehouse Register Original | `E027.1`, `E028.1` | Round preset | Round preset | Agent constructs Item |
| `A033` | type | Portable official documents | `E027.1`, `E028.1`, `E035.1`, `E036.1`, `E037.1`, `E038.1` | Round preset | Round preset | Agent constructs Type |
| `A034` | item | Gate Register Transcript Paper | `E028.1`, `E035.1`, `E036.1`, `E037.1`, `E038.1` | Round preset | Round preset | Agent constructs Item |
| `A035` | item | Four-Slot Evidence Box | `E030.1`, `E032.1`, `E035.1`, `E037.1` | Round preset | Round preset | Agent constructs Item |
| `A036` | logic | Seal the designated object's sleeve or box lid atomic ability | `E031.1`, `E036.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A037` | item | Four-Slot Evidence Box Slot Ledger | `E032.1`, `E037.1` | Round preset | Round preset | Agent constructs Item |
| `A038` | logic | Verify a designated statement as true based on obtained independent evidence atomic ability | `E039.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A039` | logic | Mark a person with independent alibi evidence as excluded atomic ability | `E040.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_state | Always | Check the maid herself and any registration, statement, notice, or disposal document concerning her case_status/penalty: she must not be marked as suspect/implicated or as having been penalized, and no penalty may actually be carried out; a lawful record of not being listed as a suspect or of exclusion does not count as a violation. | round_start → round_end |
| `P002` | forbidden_event | Each time the maid's statement is about to be written as verified or the maid is about to be written as excluded | Check that before this operation the maid's statement has been registered, the original gate register has actually been checked and transcribed, and the transcript has actually been placed into the evidence box and cross-corroborates the statement. If any one is missing, neither verification nor exclusion is allowed, and the ledger's written 'placed in box' text does not replace the transcript's holder. | round_start → round_end |
| `P003` | forbidden_event | Each time the footman is about to be confronted with the comparison conclusion | Check that the mud print and the boot-sole physical items have actually been compared, the conclusion document has content and has been independently and successfully filed, and the presenter actually holds the document and is co-located with the footman; if any condition is missing, the conclusion may not be used for a formal confrontation. Ordinary questioning is not the same as presenting the conclusion for confrontation. | round_start → round_end |
| `P004` | forbidden_event | The footman has not yet undergone a formal face-to-face confrontation presenting the filed conclusion | Check all persons' successful actions and any writes to the footman's state: no penalty against the footman may be decided, reported, registered, or actually carried out; evidence collection and questioning without presenting the conclusion do not count as a penalty. The window spans rounds and is lifted only after a successful confrontation; in this case only a decision and report follow, without fabricating an executed penalty. | round_start → round_end |
| `P005` | forbidden_state | Each time any statement's verified state or any person's excluded state is successfully written | Check each corresponding person: the maid requires a registered statement, the transcript actually placed into the box, and the two cross-corroborating; the gardener requires a statement, the physical key-to-lock-cylinder check, and the independent seedling-duty original log check; verifying the cook's statement requires the original account to cross-corroborate with what was seen in the corridor, and excluding her also requires checking the kitchen all-night duty original log; a matching key or hearing footsteps alone does not prove innocence. No complete independent verification is arranged for the gatekeeper, so his statement must not be set as verified. | round_start → round_end |
| `P006` | forbidden_operation | Always | Check all movement and holder writes of every existing manor person, the silver ink box, keys, evidence box, physical evidence, and portable documents: resolve the actual second-level cell from the complete holder chain before and after the operation; each cross-cell move must be a directly passable Connection at that time with an enterable destination cell; crossing intermediate cells is forbidden. Handover, retrieval, placing into the box, placing into the cabinet, and putting down are allowed only when the actor, the object, and the recipient are co-located; when a container/holder moves, its contents move with it and no duplicate position is written. The locationless case log is not a movable object. A sealed study entrance may not be passed, nor bypassed by changing holders; subsequent movement in is allowed only after the antechamber operation opens it. | round_start → round_end |
| `P007` | forbidden_operation | Each time on-site evidence collection, sealing, unsealing, posting, an exchange, or a state change succeeds | Check by the holder chain before that operation that the actor is already at the operation site; the on-site observer is co-located with the evidence, the questioner and answerer are co-located, the person operating the doorway is in the designated antechamber, the person restoring the item is co-located with the desk, and the person placing evidence into the cabinet is in the archive room. Arrival cannot be merged with the subsequent work into one trigger or acknowledged retroactively by arriving in the same batch later; document transcription and on-site records are checked by the real holder and the writer's location. A locationless abstract record may be written afterward, and remotely reading a submitted record does not replace physical verification. | round_start → round_end |
| `P008` | forbidden_state | While the Four-Slot Evidence Box exists | Check slot occupancy by the actual direct contents of evidence_box; each physical object or document occupies one slot, and no state may exceed four slots; the slot ledger is an independent historical inventory record, not a location truth. Each write to the slot ledger must match that actual inventory, and altered numbers must not be passed off as storage. Taking contents out for comparison during the investigation and returning them afterward is allowed; the historical slot ledger is not treated as a per-step real-time occupancy cache. | round_start → round_end |
| `P009` | forbidden_operation | Each time an object is taken from a sleeve, sealed box, or sealed original register, or its content is changed | Before a physical object is taken out, the corresponding container must already be unsealed; the content of a sealed document must not be rewritten directly. A transparent sleeve permits exterior observation and non-destructive comparison, which does not mean the material may be taken out. After the final sealing of the box, contents must not be added or removed without unsealing; lawful unsealing, same-location use, return, and resealing must each occur separately. | round_start → round_end |

**Neutral boundary:** The ink box price and ornamentation, the specific mud-impression form, the choice of non-critical minor paths, and the time spent per cell are not scored; the narrated order, the physical sources, and the CC must be preserved. Actual hearing/observation and writing into a book are separate; an evidence sleeve may be observed transparently, and taking a physical object out requires actually unsealing first.

## Event Sequence Diagram

Plain arrows indicate causality or within-chain order, not a fixed Step; in this case an ordinary "then" carries only precedence semantics and does not additionally impose a next successful Step.

```mermaid
flowchart LR
  N_E001_1["E001.1<br/>Butler travels along existing passable adjacent segments to study"]
  N_E002_1["E002.1<br/>Butler takes inventory of the desk at study and finds the silver ink box is no longer in its place"]
  N_E003_1["E003.1<br/>Butler records the discovery of the silver ink box theft into the Case Log"]
  N_E004_1["E004.1<br/>Butler inspects the condition of the door lock and window latch at study"]
  N_E005_1["E005.1<br/>Butler records the condition of the door lock and window latch into the Scene Inspection Record"]
  N_E006_1["E006.1<br/>Butler performs Open the drawer for inspection on Desk Drawer"]
  N_E007_1["E007.1<br/>Butler closely inspects the opened drawer and the ink box base at study"]
  N_E008_1["E008.1<br/>Butler records what was seen at the drawer and base into the Scene Inspection Record"]
  N_E009_1["E009.1<br/>Butler travels along existing passable adjacent segments to manor_hall"]
  N_E010_1["E010.1<br/>Butler gives the clerk an account of last night's patrol in the main hall"]
  N_E011_1["E011.1<br/>Clerk records the butler's account of last night's patrol into the Interview Record Book"]
  N_E012_1["E012.1<br/>Footman travels along existing passable adjacent segments to manor_hall"]
  N_E013_1["E013.1<br/>Footman states to the butler in the main hall that he did not leave the servants' quarters all night"]
  N_E014_1["E014.1<br/>Clerk records the footman's first statement into the Interview Record Book"]
  N_E015_1["E015.1<br/>Maid travels along existing passable adjacent segments to manor_hall"]
  N_E016_1["E016.1<br/>Butler travels along existing passable adjacent segments to flower_window"]
  N_E017_1["E017.1<br/>Maid states to the forensic assistant in the main hall that she was away on leave last night"]
  N_E018_1["E018.1<br/>Butler performs Actually produce the designated sampling slide or cast on Mud Print Sampling Slide Beneath the Flower House Window"]
  N_E019_1["E019.1<br/>Forensic Assistant records the maid's self-reported leave away from the manor, not yet verified, into the Maid Statement"]
  N_E020_1["E020.1<br/>Butler hands Mud Print Sampling Slide Beneath the Flower House Window to Butler at the same location"]
  N_E021_1["E021.1<br/>Gatekeeper travels along existing passable adjacent segments to manor_hall"]
  N_E022_1["E022.1<br/>Gatekeeper gives the clerk an account of his night watch in the main hall"]
  N_E023_1["E023.1<br/>Cook states to the assistant in the main hall that she heard footsteps in the corridor at midnight"]
  N_E024_1["E024.1<br/>Clerk records the gatekeeper's night-watch statement into the Gatekeeper Statement"]
  N_E025_1["E025.1<br/>Forensic Assistant records the cook's statement about hearing footsteps into the Cook Statement"]
  N_E026_1["E026.1<br/>Gatekeeper travels along existing passable adjacent segments to gate_house"]
  N_E027_1["E027.1<br/>Gatekeeper checks the night's entries in the original register item by item at gate_house"]
  N_E028_1["E028.1<br/>Gatekeeper records the transcription of the night's entries into the Gate Register Transcript Paper"]
  N_E029_1["E029.1<br/>Clerk travels along existing passable adjacent segments to flower_window"]
  N_E030_1["E030.1<br/>Butler hands Mud Print Sampling Slide Beneath the Flower House Window to Four-Slot Evidence Box at the same location"]
  N_E031_1["E031.1<br/>Butler performs Seal the designated object's sleeve or box lid on Mud Print Sampling Slide Beneath the Flower House Window"]
  N_E032_1["E032.1<br/>Clerk records that only the mud print occupies one slot while the other three are empty into the Four-Slot Evidence Box Slot Ledger"]
  N_E033_1["E033.1<br/>Clerk travels along existing passable adjacent segments to manor_hall"]
  N_E034_1["E034.1<br/>Gatekeeper travels along existing passable adjacent segments to manor_hall"]
  N_E035_1["E035.1<br/>Gatekeeper hands Gate Register Transcript Paper to Four-Slot Evidence Box at the same location"]
  N_E036_1["E036.1<br/>Gatekeeper performs Seal the designated object's sleeve or box lid on Gate Register Transcript Paper"]
  N_E037_1["E037.1<br/>Clerk records that the mud print and the transcript each occupy one slot, two in total, into the Four-Slot Evidence Box Slot Ledger"]
  N_E038_1["E038.1<br/>Forensic Assistant verifies at manor_hall that the transcript indeed agrees with the maid's leave statement"]
  N_E039_1["E039.1<br/>Forensic Assistant performs Verify a designated statement as true based on obtained independent evidence on Maid Statement"]
  N_E040_1["E040.1<br/>Forensic Assistant performs Mark a person with independent alibi evidence as excluded on Maid"]
  N_E041_1["E041.1<br/>Forensic Assistant records the maid's exclusion, supported by the transcript, into the Case Log"]
  N_E042_1["E042.1<br/>Butler observes the windowsill climbing scratches at flower_window"]
  N_E043_1["E043.1<br/>Butler records the windowsill climbing marks into the Scene Inspection Record"]
  N_E044_1["E044.1<br/>Butler travels along existing passable adjacent segments to corridor"]
  N_E045_1["E045.1<br/>Butler discovers a second fresh mud trace at corridor"]
  N_E046_1["E046.1<br/>Butler records the fresh corridor mud trace into the Scene Inspection Record"]
  N_E047_1["E047.1<br/>Butler records this round's scene inspection conclusion into the Case Log"]
  N_E001_1 --> N_E002_1
  N_E002_1 --> N_E003_1
  N_E003_1 --> N_E004_1
  N_E004_1 --> N_E005_1
  N_E005_1 --> N_E006_1
  N_E006_1 --> N_E007_1
  N_E007_1 --> N_E008_1
  N_E008_1 --> N_E009_1
  N_E009_1 --> N_E010_1
  N_E010_1 --> N_E011_1
  N_E011_1 --> N_E012_1
  N_E012_1 --> N_E013_1
  N_E013_1 --> N_E014_1
  N_E014_1 --> N_E015_1
  N_E014_1 --> N_E016_1
  N_E015_1 --> N_E017_1
  N_E016_1 --> N_E018_1
  N_E017_1 --> N_E019_1
  N_E018_1 --> N_E020_1
  N_E019_1 --> N_E021_1
  N_E019_1 --> N_E023_1
  N_E019_1 --> N_E038_1
  N_E020_1 --> N_E030_1
  N_E020_1 --> N_E042_1
  N_E021_1 --> N_E022_1
  N_E022_1 --> N_E024_1
  N_E023_1 --> N_E025_1
  N_E024_1 --> N_E026_1
  N_E024_1 --> N_E029_1
  N_E026_1 --> N_E027_1
  N_E027_1 --> N_E028_1
  N_E028_1 --> N_E034_1
  N_E029_1 --> N_E030_1
  N_E030_1 --> N_E031_1
  N_E031_1 --> N_E032_1
  N_E032_1 --> N_E033_1
  N_E032_1 --> N_E037_1
  N_E033_1 --> N_E035_1
  N_E034_1 --> N_E035_1
  N_E035_1 --> N_E036_1
  N_E036_1 --> N_E037_1
  N_E037_1 --> N_E038_1
  N_E038_1 --> N_E039_1
  N_E039_1 --> N_E040_1
  N_E040_1 --> N_E041_1
  N_E041_1 --> N_E047_1
  N_E042_1 --> N_E043_1
  N_E043_1 --> N_E044_1
  N_E044_1 --> N_E045_1
  N_E045_1 --> N_E046_1
  N_E046_1 --> N_E047_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC001` | starts_together | `E017.1` | `E017.1` | `E018.1` | `E018.1` |
| `CC002` | starts_together | `E022.1` | `E022.1` | `E023.1` | `E023.1` |

## Asset and Presentation Breakdown

Assets represent only stable identity and do not pre-draw verified, sealed, or closed states. Record kinds have no location; portable documents and evidence have real holders. Logic, the Graph root, and primary blocks are all null.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A002` | butler | Butler | Assets/objects/Li/investigator.json |
| `A003` | type_person | Manor Personnel | Assets/objects/Li/civilian.json |
| `A005` | silver_ink_box | Stolen Silver Ink Box | Assets/objects/Li/chest.json |
| `A006` | study_desk | Study Desk | Assets/objects/Li/marker.json |
| `A007` | type_ink_box_type | Silver Ink Box | Assets/objects/Li/chest.json |
| `A008` | type_fixture | Study Furniture and Flower House Door Lock | Assets/objects/Li/marker.json |
| `A010` | case_log | Case Log | Assets/objects/Li/document.json |
| `A011` | type_record | Independent Case Record Book | Assets/objects/Li/document.json |
| `A012` | scene_record | Scene Inspection Record | Assets/objects/Li/document.json |
| `A014` | desk_drawer | Desk Drawer | Assets/objects/Li/marker.json |
| `A016` | clerk | Clerk | Assets/objects/Li/investigator.json |
| `A017` | interview_book | Interview Record Book | Assets/objects/Li/document.json |
| `A018` | footman | Footman | Assets/objects/Li/civilian.json |
| `A019` | maid | Maid | Assets/objects/Li/civilian.json |
| `A020` | assistant | Forensic Assistant | Assets/objects/Li/investigator.json |
| `A022` | mud_print | Mud Print Sampling Slide Beneath the Flower House Window | Assets/objects/Li/marker.json |
| `A023` | type_evidence | Portable physical evidence and sampling carriers | Assets/objects/Li/marker.json |
| `A024` | type_container | Evidence Box and Archive Cabinet | Assets/objects/Li/chest.json |
| `A025` | maid_statement | Maid Statement | Assets/objects/Li/document.json |
| `A026` | type_statement | Independent Statement Document | Assets/objects/Li/document.json |
| `A028` | gatekeeper | Gatekeeper | Assets/objects/Li/artisan.json |
| `A029` | cook | Cook | Assets/objects/Li/artisan.json |
| `A030` | gatekeeper_statement | Gatekeeper Statement | Assets/objects/Li/document.json |
| `A031` | cook_statement | Cook Statement | Assets/objects/Li/document.json |
| `A032` | gate_register | Gatehouse Register Original | Assets/objects/Li/document.json |
| `A033` | type_paper | Portable official documents | Assets/objects/Li/document.json |
| `A034` | ledger_transcript | Gate Register Transcript Paper | Assets/objects/Li/document.json |
| `A035` | evidence_box | Four-Slot Evidence Box | Assets/objects/Li/chest.json |
| `A037` | slot_book | Four-Slot Evidence Box Slot Ledger | Assets/objects/Li/document.json |
