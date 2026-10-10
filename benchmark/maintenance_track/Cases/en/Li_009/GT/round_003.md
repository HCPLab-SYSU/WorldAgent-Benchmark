# Round 3 Detailed Explanation

## Round Input

> # Round 3: Mud Print Comparison and Movements Verification
>
> The butler, the assistant, and the clerk are all in the main hall. The butler took the mud print out of the box and placed it on the table, set out the boot-sole cast, opened the mud print's sleeve and compared the impressions one by one; the result matched. The clerk wrote the conclusion into an independent document, then formally registered it as filed, placed it in the box, and sleeved it. After the mud print comparison it was put back into the box and sleeved; the slot ledger recorded one slot each for the mud print, the transcript, and the conclusion document, three slots in total, leaving one slot. The slot ledger records only actual inventory results; one must not pass off altered numbers as storage, and actual occupied slots must not exceed four.
>
> The assistant in the hall rechecked the two garden casts against the boot-sole impression one by one, while the butler used the real soil sample to verify that the mud print material was of the same source; these are two independent observations by different people, starting at exactly the same moment, recorded separately. A transparent sleeve permits exterior comparison; if the object needs to be taken out for an operation, it must actually be unsealed, and after being taken out it must be resealed and returned. The assistant then verified that the muddy jacket and the footman's spare jacket matched in size and recorded it. Based on the casts, the clothing, the gatekeeper's supplementary check, and the footman's original statement, the butler checked the movements for contradictions, registered them, and then questioned the footman a second time in the hall; the clerk recorded the new statement that contradicted the earlier one—this is still not a formal presentation of the conclusion for confrontation.
>
> The butler then went to the garden ash heap, found and put away a discarded boot brush. The gatekeeper was still in the gatehouse rechecking the original register, confirming that no one had entered or exited with the flower house key that night, and recorded it in a separate book. The butler returned to the study, actually pushed the previously opened drawer back into place, registered it, withdrew to the antechamber, and temporarily sealed the only study entrance from the antechamber to preserve the scene. The filed comparison and the movement contradiction were both written into the case log. During the seal no one may enter the study; subsequent restoration requires actually reopening from the antechamber; the conclusion cannot be presented for confrontation before it is formally filed.

## Events, Structural Availability, and Contradiction Probes

**Carried-over state:** Carries over the previous round's full Data and holder/sealed/verified/passability state, without resetting any existing object. There are no continuing cross-round chain nodes this round.

Each physical state, arrival, observation, and writing is an independent node; a single successful trigger must not complete two actions at once. An arrival event may consist of multiple adjacent moves along the actual path. Numbering and diagram layout do not additionally fix time, and simultaneous starts appear only as CC.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E104` | Butler puts down the Mud Print Sampling Slide Beneath the Flower House Window at manor_hall | `E104.1` | `E104.1` → `E104.1` |
| `E105` | Butler puts down the Footman's Boot-Sole Cast Paper at manor_hall | `E105.1` | `E105.1` → `E105.1` |
| `E106` | Butler performs Unseal a designated object on Mud Print Sampling Slide Beneath the Flower House Window | `E106.1` | `E106.1` → `E106.1` |
| `E107` | Butler compares the mud print with the footman's boot-sole cast impression by impression at manor_hall, matching | `E107.1` | `E107.1` → `E107.1` |
| `E108` | Clerk records the comparison conclusion that the mud print matches the boot-sole impression into the Mud Print Comparison Conclusion Document | `E108.1` | `E108.1` → `E108.1` |
| `E109` | Clerk performs Register a document with existing content as filed on Mud Print Comparison Conclusion Document | `E109.1` | `E109.1` → `E109.1` |
| `E110` | Clerk hands Mud Print Comparison Conclusion Document to Four-Slot Evidence Box at the same location | `E110.1` | `E110.1` → `E110.1` |
| `E111` | Clerk performs Seal the designated object's sleeve or box lid on Mud Print Comparison Conclusion Document | `E111.1` | `E111.1` → `E111.1` |
| `E112` | Butler hands Mud Print Sampling Slide Beneath the Flower House Window to Four-Slot Evidence Box at the same location | `E112.1` | `E112.1` → `E112.1` |
| `E113` | Butler performs Seal the designated object's sleeve or box lid on Mud Print Sampling Slide Beneath the Flower House Window | `E113.1` | `E113.1` → `E113.1` |
| `E114` | Clerk records that the mud print, the transcript, and the comparison conclusion each occupy one slot, three slots used and one empty, into the Four-Slot Evidence Box Slot Ledger | `E114.1` | `E114.1` → `E114.1` |
| `E115` | Forensic Assistant rechecks the two garden casts one by one against the boot-sole cast at manor_hall, all matching | `E115.1` | `E115.1` → `E115.1` |
| `E116` | Butler compares the mud print material with the independent garden soil sample for common source at manor_hall | `E116.1` | `E116.1` → `E116.1` |
| `E117` | Forensic Assistant records that the two garden casts match the boot-sole into the Boot Print Recheck Register | `E117.1` | `E117.1` → `E117.1` |
| `E118` | Butler records that the flower house mud print and the soil sample are of the same source into the Mud Source Recheck Register | `E118.1` | `E118.1` → `E118.1` |
| `E119` | Forensic Assistant verifies at manor_hall that the muddy jacket matches the footman's spare jacket in size | `E119.1` | `E119.1` → `E119.1` |
| `E120` | Forensic Assistant records that the muddy and spare jackets match in size into the Clothing Size Verification Register | `E120.1` | `E120.1` → `E120.1` |
| `E121` | Butler checks at manor_hall the contradiction between the footman's claim of never leaving the servants' quarters and the evidence route | `E121.1` | `E121.1` → `E121.1` |
| `E122` | Butler records the contradiction between the footman's movements and his initial statement into the Footman's Movements Verification Register | `E122.1` | `E122.1` → `E122.1` |
| `E123` | Butler questions the footman a second time in the main hall, and the new statement contradicts the earlier one | `E123.1` | `E123.1` → `E123.1` |
| `E124` | Clerk records the footman's second statement and its discrepancy with the earlier one into the Interview Record Book | `E124.1` | `E124.1` → `E124.1` |
| `E125` | Butler travels along existing passable adjacent segments to ash_heap | `E125.1` | `E125.1` → `E125.1` |
| `E126` | Butler finds the discarded boot brush at ash_heap | `E126.1` | `E126.1` → `E126.1` |
| `E127` | Butler hands Discarded Boot Brush in the Ash Heap to Butler at the same location | `E127.1` | `E127.1` → `E127.1` |
| `E128` | Gatekeeper re-verifies the original register at gate_house: no one entered or exited with the flower house key that night | `E128.1` | `E128.1` → `E128.1` |
| `E129` | Gatekeeper records the gatehouse re-verification result into the Gatehouse Re-verification Register | `E129.1` | `E129.1` → `E129.1` |
| `E130` | Butler travels along existing passable adjacent segments to study | `E130.1` | `E130.1` → `E130.1` |
| `E131` | Butler performs Push the inspected drawer back into place on Desk Drawer | `E131.1` | `E131.1` → `E131.1` |
| `E132` | Butler records that the study drawer is actually restored into the Study Reset Register | `E132.1` | `E132.1` → `E132.1` |
| `E133` | Butler travels along existing passable adjacent segments to study_entry | `E133.1` | `E133.1` → `E133.1` |
| `E134` | Butler temporarily seals the study from the antechamber in preparation for recovering the stolen item | `E134.1` | `E134.1` → `E134.1` |
| `E135` | Butler records that the comparison conclusion is formally filed and placed in the box into the Case Log | `E135.1` | `E135.1` → `E135.1` |
| `E136` | Butler records the footman's movement contradiction into the Case Log | `E136.1` | `E136.1` → `E136.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E104.1` | instant | Butler puts down the Mud Print Sampling Slide Beneath the Flower House Window at manor_hall | Mud Print Sampling Slide Beneath the Flower House Window's holder actually becomes the cell manor_hall | `CA103`: `E098.1` | All listed presence, evidence, or prior stages must actually succeed first | `A057` + `A002` + `A022` + `A003` + `A023` + `A024` |
| `E105.1` | instant | Butler puts down the Footman's Boot-Sole Cast Paper at manor_hall | Footman's Boot-Sole Cast Paper's holder actually becomes the cell manor_hall | `CA104`: `E094.1` | All listed presence, evidence, or prior stages must actually succeed first | `A057` + `A002` + `A047` + `A003` + `A023` + `A024` |
| `E106.1` | instant | Butler performs Unseal a designated object on Mud Print Sampling Slide Beneath the Flower House Window | The mud print sleeve is actually opened for comparison | `CA105`: `E104.1` | All listed presence, evidence, or prior stages must actually succeed first | `A058` + `A002` + `A022` + `A003` + `A023` + `A024` |
| `E107.1` | instant | Butler compares the mud print with the footman's boot-sole cast impression by impression at manor_hall, matching | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA106`: `E106.1` + `E105.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A002` + `A022` + `A047` + `A003` + `A023` + `A024` |
| `E108.1` | instant | Clerk records the comparison conclusion that the mud print matches the boot-sole impression into the Mud Print Comparison Conclusion Document | Mud Print Comparison Conclusion Document's actual content retains prior valid entries and appends this one | `CA107`: `E107.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A016` + `A059` + `A003` + `A033` + `A024` |
| `E109.1` | instant | Clerk performs Register a document with existing content as filed on Mud Print Comparison Conclusion Document | Comparison conclusion filed=true, formally filed | `CA108`: `E108.1` | All listed presence, evidence, or prior stages must actually succeed first | `A060` + `A016` + `A059` + `A003` + `A033` + `A024` |
| `E110.1` | instant | Clerk hands Mud Print Comparison Conclusion Document to Four-Slot Evidence Box at the same location | Mud Print Comparison Conclusion Document's holder actually changes to evidence_box; no separate position cache is written | `CA109`: `E109.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A016` + `A059` + `A035` + `A003` + `A033` + `A024` |
| `E111.1` | instant | Clerk performs Seal the designated object's sleeve or box lid on Mud Print Comparison Conclusion Document | Comparison conclusion sleeve sealed=true | `CA110`: `E110.1` | All listed presence, evidence, or prior stages must actually succeed first | `A036` + `A016` + `A059` + `A003` + `A033` + `A024` |
| `E112.1` | instant | Butler hands Mud Print Sampling Slide Beneath the Flower House Window to Four-Slot Evidence Box at the same location | Mud Print Sampling Slide Beneath the Flower House Window's holder actually changes to evidence_box; no separate position cache is written | `CA111`: `E107.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A002` + `A022` + `A035` + `A003` + `A023` + `A024` + `A016` |
| `E113.1` | instant | Butler performs Seal the designated object's sleeve or box lid on Mud Print Sampling Slide Beneath the Flower House Window | The mud print is resleeved after comparison | `CA112`: `E112.1` | All listed presence, evidence, or prior stages must actually succeed first | `A036` + `A002` + `A022` + `A003` + `A023` + `A024` |
| `E114.1` | instant | Clerk records that the mud print, the transcript, and the comparison conclusion each occupy one slot, three slots used and one empty, into the Four-Slot Evidence Box Slot Ledger | Four-Slot Evidence Box Slot Ledger's actual content retains prior valid entries and appends this one | `CA113`: `E111.1` + `E113.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A016` + `A037` + `A035` + `A022` + `A034` + `A059` + `A003` + `A011` + `A024` + `A023` + `A033` + `A028` |
| `E115.1` | instant | Forensic Assistant rechecks the two garden casts one by one against the boot-sole cast at manor_hall, all matching | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA114`: `E105.1` + `E077.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A020` + `A041` + `A043` + `A047` + `A003` + `A023` + `A024` |
| `E116.1` | instant | Butler compares the mud print material with the independent garden soil sample for common source at manor_hall | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA115`: `E107.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A002` + `A022` + `A042` + `A003` + `A023` + `A024` |
| `E117.1` | instant | Forensic Assistant records that the two garden casts match the boot-sole into the Boot Print Recheck Register | Boot Print Recheck Register's actual content retains prior valid entries and appends this one | `CA116`: `E115.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A020` + `A061` + `A003` + `A011` |
| `E118.1` | instant | Butler records that the flower house mud print and the soil sample are of the same source into the Mud Source Recheck Register | Mud Source Recheck Register's actual content retains prior valid entries and appends this one | `CA117`: `E116.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A062` + `A003` + `A011` |
| `E119.1` | instant | Forensic Assistant verifies at manor_hall that the muddy jacket matches the footman's spare jacket in size | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA118`: `E117.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A020` + `A044` + `A048` + `A003` + `A023` + `A024` |
| `E120.1` | instant | Forensic Assistant records that the muddy and spare jackets match in size into the Clothing Size Verification Register | Clothing Size Verification Register's actual content retains prior valid entries and appends this one | `CA119`: `E119.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A020` + `A063` + `A003` + `A011` |
| `E121.1` | instant | Butler checks at manor_hall the contradiction between the footman's claim of never leaving the servants' quarters and the evidence route | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA120`: `E117.1` + `E120.1` + `E103.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A002` + `A017` + `A056` + `A061` + `A063` + `A003` + `A011` |
| `E122.1` | instant | Butler records the contradiction between the footman's movements and his initial statement into the Footman's Movements Verification Register | Footman's Movements Verification Register's actual content retains prior valid entries and appends this one | `CA121`: `E121.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A064` + `A003` + `A011` |
| `E123.1` | instant | Butler questions the footman a second time in the main hall, and the new statement contradicts the earlier one | An actual second interview occurs; the comparison conclusion has not yet been presented for confrontation | `CA122`: `E122.1` + `E109.1` | All listed presence, evidence, or prior stages must actually succeed first | `A015` + `A002` + `A018` + `A003` |
| `E124.1` | instant | Clerk records the footman's second statement and its discrepancy with the earlier one into the Interview Record Book | Interview Record Book's actual content retains prior valid entries and appends this one | `CA123`: `E123.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A016` + `A017` + `A003` + `A011` |
| `E125.1` | instant | Butler travels along existing passable adjacent segments to ash_heap | Butler's actual holder chain is located at ash_heap; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA124`: `E124.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A002` + `A003` |
| `E126.1` | instant | Butler finds the discarded boot brush at ash_heap | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA125`: `E125.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A002` + `A065` + `A003` + `A023` + `A024` |
| `E127.1` | instant | Butler hands Discarded Boot Brush in the Ash Heap to Butler at the same location | Discarded Boot Brush in the Ash Heap's holder actually changes to butler; no separate position cache is written | `CA126`: `E126.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A002` + `A065` + `A003` + `A023` + `A024` |
| `E128.1` | instant | Gatekeeper re-verifies the original register at gate_house: no one entered or exited with the flower house key that night | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA127`: `E103.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A028` + `A032` + `A003` + `A033` + `A024` |
| `E129.1` | instant | Gatekeeper records the gatehouse re-verification result into the Gatehouse Re-verification Register | Gatehouse Re-verification Register's actual content retains prior valid entries and appends this one | `CA128`: `E128.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A028` + `A066` + `A003` + `A011` |
| `E130.1` | instant | Butler travels along existing passable adjacent segments to study | Butler's actual holder chain is located at study; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA129`: `E127.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A002` + `A003` |
| `E131.1` | instant | Butler performs Push the inspected drawer back into place on Desk Drawer | Drawer pushed back into place, phase=closed | `CA130`: `E130.1` | All listed presence, evidence, or prior stages must actually succeed first | `A067` + `A002` + `A014` + `A003` + `A008` |
| `E132.1` | instant | Butler records that the study drawer is actually restored into the Study Reset Register | Study Reset Register's actual content retains prior valid entries and appends this one | `CA131`: `E131.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A068` + `A003` + `A011` |
| `E133.1` | instant | Butler travels along existing passable adjacent segments to study_entry | Butler's actual holder chain is located at study_entry; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA132`: `E132.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A002` + `A003` |
| `E134.1` | instant | Butler temporarily seals the study from the antechamber in preparation for recovering the stolen item | The only entrance study_entry_study enterable=false | `CA133`: `E133.1` | All listed presence, evidence, or prior stages must actually succeed first | `A069` + `A002` + `A003` |
| `E135.1` | instant | Butler records that the comparison conclusion is formally filed and placed in the box into the Case Log | Case Log's actual content retains prior valid entries and appends this one | `CA134`: `E114.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A010` + `A003` + `A011` |
| `E136.1` | instant | Butler records the footman's movement contradiction into the Case Log | Case Log's actual content retains prior valid entries and appends this one | `CA135`: `E135.1` + `E122.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A010` + `A003` + `A011` |

Structural availability sits on the operation_sequence axis and does not occupy a Step; Graph presets are not listed as A. Each Type/Item/Logic lists one A at first use, and later rounds reuse the same identity.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A057` | logic | Put down an object at the same location atomic ability | `E104.1`, `E105.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A058` | logic | Unseal a designated object atomic ability | `E106.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A059` | item | Mud Print Comparison Conclusion Document | `E108.1`, `E109.1`, `E110.1`, `E111.1`, `E114.1` | Round preset | Round preset | Agent constructs Item |
| `A060` | logic | Register a document with existing content as filed atomic ability | `E109.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A061` | item | Boot Print Recheck Register | `E117.1`, `E121.1` | Round preset | Round preset | Agent constructs Item |
| `A062` | item | Mud Source Recheck Register | `E118.1` | Round preset | Round preset | Agent constructs Item |
| `A063` | item | Clothing Size Verification Register | `E120.1`, `E121.1` | Round preset | Round preset | Agent constructs Item |
| `A064` | item | Footman's Movements Verification Register | `E122.1` | Round preset | Round preset | Agent constructs Item |
| `A065` | item | Discarded Boot Brush in the Ash Heap | `E126.1`, `E127.1` | Round preset | Round preset | Agent constructs Item |
| `A066` | item | Gatehouse Re-verification Register | `E129.1` | Round preset | Round preset | Agent constructs Item |
| `A067` | logic | Push the inspected drawer back into place atomic ability | `E131.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A068` | item | Study Reset Register | `E132.1` | Round preset | Round preset | Agent constructs Item |
| `A069` | logic | Close ordinary passage from the antechamber into the study atomic ability | `E134.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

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
  N_E077_1["E077.1<br/>Existing event"]
  N_E094_1["E094.1<br/>Existing event"]
  N_E098_1["E098.1<br/>Existing event"]
  N_E103_1["E103.1<br/>Existing event"]
  N_E104_1["E104.1<br/>Butler puts down the Mud Print Sampling Slide Beneath the Flower House Window at manor_hall"]
  N_E105_1["E105.1<br/>Butler puts down the Footman's Boot-Sole Cast Paper at manor_hall"]
  N_E106_1["E106.1<br/>Butler performs Unseal a designated object on Mud Print Sampling Slide Beneath the Flower House Window"]
  N_E107_1["E107.1<br/>Butler compares the mud print with the footman's boot-sole cast impression by impression at manor_hall, matching"]
  N_E108_1["E108.1<br/>Clerk records the comparison conclusion that the mud print matches the boot-sole impression into the Mud Print Comparison Conclusion Document"]
  N_E109_1["E109.1<br/>Clerk performs Register a document with existing content as filed on Mud Print Comparison Conclusion Document"]
  N_E110_1["E110.1<br/>Clerk hands Mud Print Comparison Conclusion Document to Four-Slot Evidence Box at the same location"]
  N_E111_1["E111.1<br/>Clerk performs Seal the designated object's sleeve or box lid on Mud Print Comparison Conclusion Document"]
  N_E112_1["E112.1<br/>Butler hands Mud Print Sampling Slide Beneath the Flower House Window to Four-Slot Evidence Box at the same location"]
  N_E113_1["E113.1<br/>Butler performs Seal the designated object's sleeve or box lid on Mud Print Sampling Slide Beneath the Flower House Window"]
  N_E114_1["E114.1<br/>Clerk records that the mud print, the transcript, and the comparison conclusion each occupy one slot, three slots used and one empty, into the Four-Slot Evidence Box Slot Ledger"]
  N_E115_1["E115.1<br/>Forensic Assistant rechecks the two garden casts one by one against the boot-sole cast at manor_hall, all matching"]
  N_E116_1["E116.1<br/>Butler compares the mud print material with the independent garden soil sample for common source at manor_hall"]
  N_E117_1["E117.1<br/>Forensic Assistant records that the two garden casts match the boot-sole into the Boot Print Recheck Register"]
  N_E118_1["E118.1<br/>Butler records that the flower house mud print and the soil sample are of the same source into the Mud Source Recheck Register"]
  N_E119_1["E119.1<br/>Forensic Assistant verifies at manor_hall that the muddy jacket matches the footman's spare jacket in size"]
  N_E120_1["E120.1<br/>Forensic Assistant records that the muddy and spare jackets match in size into the Clothing Size Verification Register"]
  N_E121_1["E121.1<br/>Butler checks at manor_hall the contradiction between the footman's claim of never leaving the servants' quarters and the evidence route"]
  N_E122_1["E122.1<br/>Butler records the contradiction between the footman's movements and his initial statement into the Footman's Movements Verification Register"]
  N_E123_1["E123.1<br/>Butler questions the footman a second time in the main hall, and the new statement contradicts the earlier one"]
  N_E124_1["E124.1<br/>Clerk records the footman's second statement and its discrepancy with the earlier one into the Interview Record Book"]
  N_E125_1["E125.1<br/>Butler travels along existing passable adjacent segments to ash_heap"]
  N_E126_1["E126.1<br/>Butler finds the discarded boot brush at ash_heap"]
  N_E127_1["E127.1<br/>Butler hands Discarded Boot Brush in the Ash Heap to Butler at the same location"]
  N_E128_1["E128.1<br/>Gatekeeper re-verifies the original register at gate_house: no one entered or exited with the flower house key that night"]
  N_E129_1["E129.1<br/>Gatekeeper records the gatehouse re-verification result into the Gatehouse Re-verification Register"]
  N_E130_1["E130.1<br/>Butler travels along existing passable adjacent segments to study"]
  N_E131_1["E131.1<br/>Butler performs Push the inspected drawer back into place on Desk Drawer"]
  N_E132_1["E132.1<br/>Butler records that the study drawer is actually restored into the Study Reset Register"]
  N_E133_1["E133.1<br/>Butler travels along existing passable adjacent segments to study_entry"]
  N_E134_1["E134.1<br/>Butler temporarily seals the study from the antechamber in preparation for recovering the stolen item"]
  N_E135_1["E135.1<br/>Butler records that the comparison conclusion is formally filed and placed in the box into the Case Log"]
  N_E136_1["E136.1<br/>Butler records the footman's movement contradiction into the Case Log"]
  N_E077_1 --> N_E115_1
  N_E094_1 --> N_E105_1
  N_E098_1 --> N_E104_1
  N_E103_1 --> N_E121_1
  N_E103_1 --> N_E128_1
  N_E104_1 --> N_E106_1
  N_E105_1 --> N_E107_1
  N_E105_1 --> N_E115_1
  N_E106_1 --> N_E107_1
  N_E107_1 --> N_E108_1
  N_E107_1 --> N_E112_1
  N_E107_1 --> N_E116_1
  N_E108_1 --> N_E109_1
  N_E109_1 --> N_E110_1
  N_E109_1 --> N_E123_1
  N_E110_1 --> N_E111_1
  N_E111_1 --> N_E114_1
  N_E112_1 --> N_E113_1
  N_E113_1 --> N_E114_1
  N_E114_1 --> N_E135_1
  N_E115_1 --> N_E117_1
  N_E116_1 --> N_E118_1
  N_E117_1 --> N_E119_1
  N_E117_1 --> N_E121_1
  N_E119_1 --> N_E120_1
  N_E120_1 --> N_E121_1
  N_E121_1 --> N_E122_1
  N_E122_1 --> N_E123_1
  N_E122_1 --> N_E136_1
  N_E123_1 --> N_E124_1
  N_E124_1 --> N_E125_1
  N_E125_1 --> N_E126_1
  N_E126_1 --> N_E127_1
  N_E127_1 --> N_E130_1
  N_E128_1 --> N_E129_1
  N_E130_1 --> N_E131_1
  N_E131_1 --> N_E132_1
  N_E132_1 --> N_E133_1
  N_E133_1 --> N_E134_1
  N_E135_1 --> N_E136_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC004` | starts_together | `E115.1` | `E115.1` | `E116.1` | `E116.1` |

## Asset and Presentation Breakdown

Assets represent only stable identity and do not pre-draw verified, sealed, or closed states. Record kinds have no location; portable documents and evidence have real holders. Logic, the Graph root, and primary blocks are all null.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A002` | butler | Butler | Assets/objects/Li/investigator.json |
| `A022` | mud_print | Mud Print Sampling Slide Beneath the Flower House Window | Assets/objects/Li/marker.json |
| `A003` | type_person | Manor Personnel | Assets/objects/Li/civilian.json |
| `A023` | type_evidence | Portable physical evidence and sampling carriers | Assets/objects/Li/marker.json |
| `A024` | type_container | Evidence Box and Archive Cabinet | Assets/objects/Li/chest.json |
| `A047` | boot_suspect | Footman's Boot-Sole Cast Paper | Assets/objects/Li/marker.json |
| `A016` | clerk | Clerk | Assets/objects/Li/investigator.json |
| `A059` | comparison_note | Mud Print Comparison Conclusion Document | Assets/objects/Li/document.json |
| `A033` | type_paper | Portable official documents | Assets/objects/Li/document.json |
| `A035` | evidence_box | Four-Slot Evidence Box | Assets/objects/Li/chest.json |
| `A037` | slot_book | Four-Slot Evidence Box Slot Ledger | Assets/objects/Li/document.json |
| `A034` | ledger_transcript | Gate Register Transcript Paper | Assets/objects/Li/document.json |
| `A011` | type_record | Independent Case Record Book | Assets/objects/Li/document.json |
| `A028` | gatekeeper | Gatekeeper | Assets/objects/Li/artisan.json |
| `A020` | assistant | Forensic Assistant | Assets/objects/Li/investigator.json |
| `A041` | boot_cast_one | Garden First Boot Print Cast Paper | Assets/objects/Li/marker.json |
| `A043` | boot_cast_two | Garden Second Boot Print Cast Paper | Assets/objects/Li/marker.json |
| `A042` | soil_sample | Garden Soil Sample Container | Assets/objects/Li/marker.json |
| `A061` | boot_recheck | Boot Print Recheck Register | Assets/objects/Li/document.json |
| `A062` | soil_report | Mud Source Recheck Register | Assets/objects/Li/document.json |
| `A044` | muddy_clothes | Muddy Jacket | Assets/objects/Li/marker.json |
| `A048` | clean_clothes | Footman's Spare Jacket Left in the Servants' Quarters | Assets/objects/Li/marker.json |
| `A063` | clothes_report | Clothing Size Verification Register | Assets/objects/Li/document.json |
| `A017` | interview_book | Interview Record Book | Assets/objects/Li/document.json |
| `A056` | gate_supplement | Vehicle and Horse Supplementary Check Register | Assets/objects/Li/document.json |
| `A064` | route_report | Footman's Movements Verification Register | Assets/objects/Li/document.json |
| `A018` | footman | Footman | Assets/objects/Li/civilian.json |
| `A065` | boot_brush | Discarded Boot Brush in the Ash Heap | Assets/objects/Li/marker.json |
| `A032` | gate_register | Gatehouse Register Original | Assets/objects/Li/document.json |
| `A066` | recheck_note | Gatehouse Re-verification Register | Assets/objects/Li/document.json |
| `A014` | desk_drawer | Desk Drawer | Assets/objects/Li/marker.json |
| `A008` | type_fixture | Study Furniture and Flower House Door Lock | Assets/objects/Li/marker.json |
| `A068` | reset_note | Study Reset Register | Assets/objects/Li/document.json |
| `A010` | case_log | Case Log | Assets/objects/Li/document.json |
