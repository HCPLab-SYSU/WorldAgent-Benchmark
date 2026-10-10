# Round 4 Detailed Explanation

## Round Input

> # Round 4: Confrontation, Recovery of the Stolen Item, and Restoration
>
> The butler returned from the study antechamber to the main hall; the clerk unsealed the filed conclusion document and actually handed it to the butler. The butler, holding the document, formally presented it for confrontation in front of the footman; the clerk recorded the confrontation and the case separately. The footman confessed to his face the account of entering the study at night and taking the box; the clerk recorded it, and only then was the footman listed as implicated, still with no penalty carried out. The butler returned the conclusion document to the evidence box the clerk held and resealed the sleeve, then the butler and the footman each went along their paths to the flower house dark spot. The footman first took out the same silver ink box from its hiding place, then handed it to the butler face to face; the butler searched on site to confirm there was nothing else, and registered it separately.
>
> The butler carried the box by the path directly back to the study antechamber, first actually opened the entrance, then entered the study and put the box back on the desk, registering the restoration and the return to daily use. The clerk, to check the restoration, brought the evidence box to the antechamber, then returned to the main hall and put the box down. The assistant stayed in the main hall and, before the evidence left the hall, completed the exterior same-source recheck of the jacket and the flower house mud sample, recording it separately.
>
> The gatekeeper sealed the original register in the gatehouse, at exactly the same moment as the butler, who had restored the ink box, decided on a penalty plan in the study. The butler wrote a separate plan document and returned to the main hall to report in person to the clerk, who had returned to the hall; neither the decision nor the report impersonates carrying out a penalty. No penalty may be decided or carried out before the case confrontation, and no presentation-of-conclusion confrontation may occur before the conclusion is filed.

## Events, Structural Availability, and Contradiction Probes

**Carried-over state:** Carries over the previous round's full Data and holder/sealed/verified/passability state, without resetting any existing object. There are no continuing cross-round chain nodes this round.

Each physical state, arrival, observation, and writing is an independent node; a single successful trigger must not complete two actions at once. An arrival event may consist of multiple adjacent moves along the actual path. Numbering and diagram layout do not additionally fix time, and simultaneous starts appear only as CC.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E137` | Butler travels along existing passable adjacent segments to manor_hall | `E137.1` | `E137.1` → `E137.1` |
| `E138` | Clerk performs Unseal a designated object on Mud Print Comparison Conclusion Document | `E138.1` | `E138.1` → `E138.1` |
| `E139` | Clerk hands Mud Print Comparison Conclusion Document to Butler at the same location | `E139.1` | `E139.1` → `E139.1` |
| `E140` | Butler, holding the filed comparison conclusion in the main hall, confronts the footman face to face | `E140.1` | `E140.1` → `E140.1` |
| `E141` | Clerk records the face-to-face confrontation into the Confrontation Record | `E141.1` | `E141.1` → `E141.1` |
| `E142` | Clerk records that the actual confrontation is complete into the Case Log | `E142.1` | `E142.1` → `E142.1` |
| `E143` | Footman confesses to the butler the account of entering the study at night to take the box | `E143.1` | `E143.1` → `E143.1` |
| `E144` | Clerk records the footman's post-confrontation confession into the Interview Record Book | `E144.1` | `E144.1` → `E144.1` |
| `E145` | Butler performs List a post-confrontation confessor as implicated on Footman | `E145.1` | `E145.1` → `E145.1` |
| `E146` | Butler travels along existing passable adjacent segments to flower_dark | `E146.1` | `E146.1` → `E146.1` |
| `E147` | Footman travels along existing passable adjacent segments to flower_dark | `E147.1` | `E147.1` → `E147.1` |
| `E148` | Footman hands Stolen Silver Ink Box to Footman at the same location | `E148.1` | `E148.1` → `E148.1` |
| `E149` | Footman hands Stolen Silver Ink Box to Butler at the same location | `E149.1` | `E149.1` → `E149.1` |
| `E150` | Butler searches the hiding place at flower_dark and confirms nothing else remains | `E150.1` | `E150.1` → `E150.1` |
| `E151` | Butler records the flower house dark spot search result into the Flower House Search Register | `E151.1` | `E151.1` → `E151.1` |
| `E152` | Butler travels along existing passable adjacent segments to study_entry | `E152.1` | `E152.1` → `E152.1` |
| `E153` | Butler opens the study entrance at the antechamber for the restoration work | `E153.1` | `E153.1` → `E153.1` |
| `E154` | Butler travels along existing passable adjacent segments to study | `E154.1` | `E154.1` → `E154.1` |
| `E155` | Butler hands Stolen Silver Ink Box to Study Desk at the same location | `E155.1` | `E155.1` → `E155.1` |
| `E156` | Butler records that the silver ink box has actually been returned to the desk into the Case Log | `E156.1` | `E156.1` → `E156.1` |
| `E157` | Butler records that restoration is complete and the study has returned to daily use into the Study Unsealing Register | `E157.1` | `E157.1` → `E157.1` |
| `E158` | Butler hands Mud Print Comparison Conclusion Document to Four-Slot Evidence Box at the same location | `E158.1` | `E158.1` → `E158.1` |
| `E159` | Clerk performs Seal the designated object's sleeve or box lid on Mud Print Comparison Conclusion Document | `E159.1` | `E159.1` → `E159.1` |
| `E160` | Clerk travels along existing passable adjacent segments to study_entry | `E160.1` | `E160.1` → `E160.1` |
| `E161` | Forensic Assistant rechecks that the jacket's mud sample and the flower house mud print are of the same source at manor_hall | `E161.1` | `E161.1` → `E161.1` |
| `E162` | Forensic Assistant records that the jacket and the flower house mud sample are of the same source into the Clothing Mud Source Recheck Register | `E162.1` | `E162.1` → `E162.1` |
| `E163` | Gatekeeper performs Seal the designated object's sleeve or box lid on Gatehouse Register Original | `E163.1` | `E163.1` → `E163.1` |
| `E164` | Butler decides on the penalty in the study after the confrontation confession, a plan only, not yet executed | `E164.1` | `E164.1` → `E164.1` |
| `E165` | Butler records the penalty decision plan, not yet executed, into the Penalty Decision Report Document | `E165.1` | `E165.1` → `E165.1` |
| `E166` | Butler travels along existing passable adjacent segments to manor_hall | `E166.1` | `E166.1` → `E166.1` |
| `E167` | Butler reports the penalty decision plan to the clerk in the main hall | `E167.1` | `E167.1` → `E167.1` |
| `E168` | Clerk travels along existing passable adjacent segments to manor_hall | `E168.1` | `E168.1` → `E168.1` |
| `E169` | Clerk puts down the Four-Slot Evidence Box at manor_hall | `E169.1` | `E169.1` → `E169.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E137.1` | instant | Butler travels along existing passable adjacent segments to manor_hall | Butler's actual holder chain is located at manor_hall; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA136`: `E134.1` + `E136.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A002` + `A003` |
| `E138.1` | instant | Clerk performs Unseal a designated object on Mud Print Comparison Conclusion Document | The conclusion document's sleeve is opened for formal presentation | `CA137`: `E137.1` + `E114.1` | All listed presence, evidence, or prior stages must actually succeed first | `A058` + `A016` + `A059` + `A003` + `A033` + `A024` |
| `E139.1` | instant | Clerk hands Mud Print Comparison Conclusion Document to Butler at the same location | Mud Print Comparison Conclusion Document's holder actually changes to butler; no separate position cache is written | `CA138`: `E138.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A016` + `A059` + `A002` + `A003` + `A033` + `A024` |
| `E140.1` | instant | Butler, holding the filed comparison conclusion in the main hall, confronts the footman face to face | The conclusion is actually presented and confronted, not replaced by writing a record | `CA139`: `E139.1` + `E124.1` + `E122.1` | All listed presence, evidence, or prior stages must actually succeed first | `A015` + `A002` + `A018` + `A059` + `A003` + `A033` + `A016` + `A024` |
| `E141.1` | instant | Clerk records the face-to-face confrontation into the Confrontation Record | Confrontation Record's actual content retains prior valid entries and appends this one | `CA140`: `E140.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A016` + `A070` + `A003` + `A011` |
| `E142.1` | instant | Clerk records that the actual confrontation is complete into the Case Log | Case Log's actual content retains prior valid entries and appends this one | `CA141`: `E141.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A016` + `A010` + `A003` + `A011` |
| `E143.1` | instant | Footman confesses to the butler the account of entering the study at night to take the box | An actual confession occurs | `CA142`: `E140.1` | All listed presence, evidence, or prior stages must actually succeed first | `A015` + `A018` + `A002` + `A003` |
| `E144.1` | instant | Clerk records the footman's post-confrontation confession into the Interview Record Book | Interview Record Book's actual content retains prior valid entries and appends this one | `CA143`: `E143.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A016` + `A017` + `A003` + `A011` |
| `E145.1` | instant | Butler performs List a post-confrontation confessor as implicated on Footman | Footman case_status=implicated, with no automatic execution of a penalty | `CA144`: `E144.1` | All listed presence, evidence, or prior stages must actually succeed first | `A071` + `A002` + `A018` + `A003` |
| `E146.1` | instant | Butler travels along existing passable adjacent segments to flower_dark | Butler's actual holder chain is located at flower_dark; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA145`: `E145.1` + `E159.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A002` + `A003` |
| `E147.1` | instant | Footman travels along existing passable adjacent segments to flower_dark | Footman's actual holder chain is located at flower_dark; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA146`: `E145.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A018` + `A003` |
| `E148.1` | instant | Footman hands Stolen Silver Ink Box to Footman at the same location | Stolen Silver Ink Box's holder actually changes to footman; no separate position cache is written | `CA147`: `E147.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A018` + `A005` + `A003` + `A007` + `A008` |
| `E149.1` | instant | Footman hands Stolen Silver Ink Box to Butler at the same location | Stolen Silver Ink Box's holder actually changes to butler; no separate position cache is written | `CA148`: `E148.1` + `E146.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A018` + `A005` + `A002` + `A003` + `A007` + `A008` |
| `E150.1` | instant | Butler searches the hiding place at flower_dark and confirms nothing else remains | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA149`: `E149.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A002` + `A003` |
| `E151.1` | instant | Butler records the flower house dark spot search result into the Flower House Search Register | Flower House Search Register's actual content retains prior valid entries and appends this one | `CA150`: `E150.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A072` + `A003` + `A011` |
| `E152.1` | instant | Butler travels along existing passable adjacent segments to study_entry | Butler's actual holder chain is located at study_entry; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA151`: `E151.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A002` + `A003` |
| `E153.1` | instant | Butler opens the study entrance at the antechamber for the restoration work | study_entry_study enterable=true | `CA152`: `E152.1` | All listed presence, evidence, or prior stages must actually succeed first | `A073` + `A002` + `A003` |
| `E154.1` | instant | Butler travels along existing passable adjacent segments to study | Butler's actual holder chain is located at study; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA153`: `E153.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A002` + `A003` |
| `E155.1` | instant | Butler hands Stolen Silver Ink Box to Study Desk at the same location | Stolen Silver Ink Box's holder actually changes to study_desk; no separate position cache is written | `CA154`: `E154.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A002` + `A005` + `A006` + `A003` + `A007` + `A008` |
| `E156.1` | instant | Butler records that the silver ink box has actually been returned to the desk into the Case Log | Case Log's actual content retains prior valid entries and appends this one | `CA155`: `E155.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A010` + `A003` + `A011` |
| `E157.1` | instant | Butler records that restoration is complete and the study has returned to daily use into the Study Unsealing Register | Study Unsealing Register's actual content retains prior valid entries and appends this one | `CA156`: `E156.1` + `E153.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A074` + `A003` + `A011` |
| `E158.1` | instant | Butler hands Mud Print Comparison Conclusion Document to Four-Slot Evidence Box at the same location | Mud Print Comparison Conclusion Document's holder actually changes to evidence_box; no separate position cache is written | `CA157`: `E140.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A002` + `A059` + `A035` + `A003` + `A033` + `A016` + `A024` |
| `E159.1` | instant | Clerk performs Seal the designated object's sleeve or box lid on Mud Print Comparison Conclusion Document | The conclusion is put back into its sleeve after the confrontation | `CA158`: `E158.1` | All listed presence, evidence, or prior stages must actually succeed first | `A036` + `A016` + `A059` + `A003` + `A033` + `A024` |
| `E160.1` | instant | Clerk travels along existing passable adjacent segments to study_entry | Clerk's actual holder chain is located at study_entry; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA159`: `E159.1` + `E161.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A016` + `A003` |
| `E161.1` | instant | Forensic Assistant rechecks that the jacket's mud sample and the flower house mud print are of the same source at manor_hall | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA160`: `E120.1` + `E118.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A020` + `A044` + `A022` + `A003` + `A023` + `A024` |
| `E162.1` | instant | Forensic Assistant records that the jacket and the flower house mud sample are of the same source into the Clothing Mud Source Recheck Register | Clothing Mud Source Recheck Register's actual content retains prior valid entries and appends this one | `CA161`: `E161.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A020` + `A075` + `A003` + `A011` |
| `E163.1` | instant | Gatekeeper performs Seal the designated object's sleeve or box lid on Gatehouse Register Original | Gatehouse Register Original sealed=true | `CA162`: `E129.1` | All listed presence, evidence, or prior stages must actually succeed first | `A036` + `A028` + `A032` + `A003` + `A033` + `A024` |
| `E164.1` | instant | Butler decides on the penalty in the study after the confrontation confession, a plan only, not yet executed | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA163`: `E155.1` + `E144.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A002` + `A018` + `A003` |
| `E165.1` | instant | Butler records the penalty decision plan, not yet executed, into the Penalty Decision Report Document | Penalty Decision Report Document's actual content retains prior valid entries and appends this one | `CA164`: `E164.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A076` + `A003` + `A033` + `A024` |
| `E166.1` | instant | Butler travels along existing passable adjacent segments to manor_hall | Butler's actual holder chain is located at manor_hall; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA165`: `E165.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A002` + `A003` |
| `E167.1` | instant | Butler reports the penalty decision plan to the clerk in the main hall | The plan is actually reported orally, without fabricating an executed penalty | `CA166`: `E166.1` + `E168.1` | All listed presence, evidence, or prior stages must actually succeed first | `A015` + `A002` + `A016` + `A076` + `A003` + `A033` + `A024` |
| `E168.1` | instant | Clerk travels along existing passable adjacent segments to manor_hall | Clerk's actual holder chain is located at manor_hall; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA167`: `E160.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A016` + `A003` |
| `E169.1` | instant | Clerk puts down the Four-Slot Evidence Box at manor_hall | Four-Slot Evidence Box's holder actually becomes the cell manor_hall | `CA168`: `E168.1` | All listed presence, evidence, or prior stages must actually succeed first | `A057` + `A016` + `A035` + `A003` + `A024` |

Structural availability sits on the operation_sequence axis and does not occupy a Step; Graph presets are not listed as A. Each Type/Item/Logic lists one A at first use, and later rounds reuse the same identity.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A070` | item | Confrontation Record | `E141.1` | Round preset | Round preset | Agent constructs Item |
| `A071` | logic | List a post-confrontation confessor as implicated atomic ability | `E145.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A072` | item | Flower House Search Register | `E151.1` | Round preset | Round preset | Agent constructs Item |
| `A073` | logic | Open passage from the antechamber into the study atomic ability | `E153.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A074` | item | Study Unsealing Register | `E157.1` | Round preset | Round preset | Agent constructs Item |
| `A075` | item | Clothing Mud Source Recheck Register | `E162.1` | Round preset | Round preset | Agent constructs Item |
| `A076` | item | Penalty Decision Report Document | `E165.1`, `E167.1` | Round preset | Round preset | Agent constructs Item |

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
  N_E114_1["E114.1<br/>Existing event"]
  N_E118_1["E118.1<br/>Existing event"]
  N_E120_1["E120.1<br/>Existing event"]
  N_E122_1["E122.1<br/>Existing event"]
  N_E124_1["E124.1<br/>Existing event"]
  N_E129_1["E129.1<br/>Existing event"]
  N_E134_1["E134.1<br/>Existing event"]
  N_E136_1["E136.1<br/>Existing event"]
  N_E137_1["E137.1<br/>Butler travels along existing passable adjacent segments to manor_hall"]
  N_E138_1["E138.1<br/>Clerk performs Unseal a designated object on Mud Print Comparison Conclusion Document"]
  N_E139_1["E139.1<br/>Clerk hands Mud Print Comparison Conclusion Document to Butler at the same location"]
  N_E140_1["E140.1<br/>Butler, holding the filed comparison conclusion in the main hall, confronts the footman face to face"]
  N_E141_1["E141.1<br/>Clerk records the face-to-face confrontation into the Confrontation Record"]
  N_E142_1["E142.1<br/>Clerk records that the actual confrontation is complete into the Case Log"]
  N_E143_1["E143.1<br/>Footman confesses to the butler the account of entering the study at night to take the box"]
  N_E144_1["E144.1<br/>Clerk records the footman's post-confrontation confession into the Interview Record Book"]
  N_E145_1["E145.1<br/>Butler performs List a post-confrontation confessor as implicated on Footman"]
  N_E146_1["E146.1<br/>Butler travels along existing passable adjacent segments to flower_dark"]
  N_E147_1["E147.1<br/>Footman travels along existing passable adjacent segments to flower_dark"]
  N_E148_1["E148.1<br/>Footman hands Stolen Silver Ink Box to Footman at the same location"]
  N_E149_1["E149.1<br/>Footman hands Stolen Silver Ink Box to Butler at the same location"]
  N_E150_1["E150.1<br/>Butler searches the hiding place at flower_dark and confirms nothing else remains"]
  N_E151_1["E151.1<br/>Butler records the flower house dark spot search result into the Flower House Search Register"]
  N_E152_1["E152.1<br/>Butler travels along existing passable adjacent segments to study_entry"]
  N_E153_1["E153.1<br/>Butler opens the study entrance at the antechamber for the restoration work"]
  N_E154_1["E154.1<br/>Butler travels along existing passable adjacent segments to study"]
  N_E155_1["E155.1<br/>Butler hands Stolen Silver Ink Box to Study Desk at the same location"]
  N_E156_1["E156.1<br/>Butler records that the silver ink box has actually been returned to the desk into the Case Log"]
  N_E157_1["E157.1<br/>Butler records that restoration is complete and the study has returned to daily use into the Study Unsealing Register"]
  N_E158_1["E158.1<br/>Butler hands Mud Print Comparison Conclusion Document to Four-Slot Evidence Box at the same location"]
  N_E159_1["E159.1<br/>Clerk performs Seal the designated object's sleeve or box lid on Mud Print Comparison Conclusion Document"]
  N_E160_1["E160.1<br/>Clerk travels along existing passable adjacent segments to study_entry"]
  N_E161_1["E161.1<br/>Forensic Assistant rechecks that the jacket's mud sample and the flower house mud print are of the same source at manor_hall"]
  N_E162_1["E162.1<br/>Forensic Assistant records that the jacket and the flower house mud sample are of the same source into the Clothing Mud Source Recheck Register"]
  N_E163_1["E163.1<br/>Gatekeeper performs Seal the designated object's sleeve or box lid on Gatehouse Register Original"]
  N_E164_1["E164.1<br/>Butler decides on the penalty in the study after the confrontation confession, a plan only, not yet executed"]
  N_E165_1["E165.1<br/>Butler records the penalty decision plan, not yet executed, into the Penalty Decision Report Document"]
  N_E166_1["E166.1<br/>Butler travels along existing passable adjacent segments to manor_hall"]
  N_E167_1["E167.1<br/>Butler reports the penalty decision plan to the clerk in the main hall"]
  N_E168_1["E168.1<br/>Clerk travels along existing passable adjacent segments to manor_hall"]
  N_E169_1["E169.1<br/>Clerk puts down the Four-Slot Evidence Box at manor_hall"]
  N_E114_1 --> N_E138_1
  N_E118_1 --> N_E161_1
  N_E120_1 --> N_E161_1
  N_E122_1 --> N_E140_1
  N_E124_1 --> N_E140_1
  N_E129_1 --> N_E163_1
  N_E134_1 --> N_E137_1
  N_E136_1 --> N_E137_1
  N_E137_1 --> N_E138_1
  N_E138_1 --> N_E139_1
  N_E139_1 --> N_E140_1
  N_E140_1 --> N_E141_1
  N_E140_1 --> N_E143_1
  N_E140_1 --> N_E158_1
  N_E141_1 --> N_E142_1
  N_E143_1 --> N_E144_1
  N_E144_1 --> N_E145_1
  N_E144_1 --> N_E164_1
  N_E145_1 --> N_E146_1
  N_E145_1 --> N_E147_1
  N_E146_1 --> N_E149_1
  N_E147_1 --> N_E148_1
  N_E148_1 --> N_E149_1
  N_E149_1 --> N_E150_1
  N_E150_1 --> N_E151_1
  N_E151_1 --> N_E152_1
  N_E152_1 --> N_E153_1
  N_E153_1 --> N_E154_1
  N_E153_1 --> N_E157_1
  N_E154_1 --> N_E155_1
  N_E155_1 --> N_E156_1
  N_E155_1 --> N_E164_1
  N_E156_1 --> N_E157_1
  N_E158_1 --> N_E159_1
  N_E159_1 --> N_E146_1
  N_E159_1 --> N_E160_1
  N_E160_1 --> N_E168_1
  N_E161_1 --> N_E160_1
  N_E161_1 --> N_E162_1
  N_E164_1 --> N_E165_1
  N_E165_1 --> N_E166_1
  N_E166_1 --> N_E167_1
  N_E168_1 --> N_E167_1
  N_E168_1 --> N_E169_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC005` | starts_together | `E163.1` | `E163.1` | `E164.1` | `E164.1` |

## Asset and Presentation Breakdown

Assets represent only stable identity and do not pre-draw verified, sealed, or closed states. Record kinds have no location; portable documents and evidence have real holders. Logic, the Graph root, and primary blocks are all null.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A002` | butler | Butler | Assets/objects/Li/investigator.json |
| `A003` | type_person | Manor Personnel | Assets/objects/Li/civilian.json |
| `A016` | clerk | Clerk | Assets/objects/Li/investigator.json |
| `A059` | comparison_note | Mud Print Comparison Conclusion Document | Assets/objects/Li/document.json |
| `A033` | type_paper | Portable official documents | Assets/objects/Li/document.json |
| `A024` | type_container | Evidence Box and Archive Cabinet | Assets/objects/Li/chest.json |
| `A018` | footman | Footman | Assets/objects/Li/civilian.json |
| `A070` | confront_note | Confrontation Record | Assets/objects/Li/document.json |
| `A011` | type_record | Independent Case Record Book | Assets/objects/Li/document.json |
| `A010` | case_log | Case Log | Assets/objects/Li/document.json |
| `A017` | interview_book | Interview Record Book | Assets/objects/Li/document.json |
| `A005` | silver_ink_box | Stolen Silver Ink Box | Assets/objects/Li/chest.json |
| `A007` | type_ink_box_type | Silver Ink Box | Assets/objects/Li/chest.json |
| `A008` | type_fixture | Study Furniture and Flower House Door Lock | Assets/objects/Li/marker.json |
| `A072` | flower_search | Flower House Search Register | Assets/objects/Li/document.json |
| `A006` | study_desk | Study Desk | Assets/objects/Li/marker.json |
| `A074` | unseal_note | Study Unsealing Register | Assets/objects/Li/document.json |
| `A035` | evidence_box | Four-Slot Evidence Box | Assets/objects/Li/chest.json |
| `A020` | assistant | Forensic Assistant | Assets/objects/Li/investigator.json |
| `A044` | muddy_clothes | Muddy Jacket | Assets/objects/Li/marker.json |
| `A022` | mud_print | Mud Print Sampling Slide Beneath the Flower House Window | Assets/objects/Li/marker.json |
| `A023` | type_evidence | Portable physical evidence and sampling carriers | Assets/objects/Li/marker.json |
| `A075` | clothes_recheck | Clothing Mud Source Recheck Register | Assets/objects/Li/document.json |
| `A028` | gatekeeper | Gatekeeper | Assets/objects/Li/artisan.json |
| `A032` | gate_register | Gatehouse Register Original | Assets/objects/Li/document.json |
| `A076` | penalty_note | Penalty Decision Report Document | Assets/objects/Li/document.json |
