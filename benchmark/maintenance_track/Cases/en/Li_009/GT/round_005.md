# Round 5 Detailed Explanation

## Round Input

> # Round 5: Inventory, Sealing the Box, and Closing the Case
>
> The evidence box had already been moved back to the main hall and put down by the clerk. The butler counted item by item in person the mud print, the gate register transcript, and the comparison conclusion, checked the slot ledger, and confirmed three of four slots used and one empty; the inventory report and the case were registered separately, then he actually sealed the box lid and registered the seal. The gardener came from the flower house front to the main hall. The assistant first handed the muddy jacket to the clerk; the butler handed the two garden casts and the footman's boot-sole cast item by item to the clerk, and the clerk took the four physical items into the archive room.
>
> The butler returned the borrowed physical flower house key to the gardener in the main hall, at exactly the same moment as the clerk placed the muddy jacket into the evidence cabinet in the archive room; the clerk then placed the three casts in item by item, and the butler separately recorded the key return. The gatekeeper in the gatehouse first unsealed the original gate register and, after bringing it to the archive room, actually placed it into the cabinet. Written registration cannot replace these physical handovers.
>
> The clerk returned from the archive room to the main hall and wrote the exclusion notice for the maid, the gardener, and the cook, noting each one's independent basis; then took the notice to the front hall notice spot and actually posted it, and returned to the main hall. After the case closing document was written and formally filed, the clerk reported it in person to the butler, who signed for it on behalf of the manor, then actually delivered the document, and finally the butler wrote the closing of the whole case into the case log. The silver ink box remains restored, the three core pieces of evidence remain in the sealed box, and the maid has no suspect record and no penalty throughout the case.

## Events, Structural Availability, and Contradiction Probes

**Carried-over state:** Carries over the previous round's full Data and holder/sealed/verified/passability state, without resetting any existing object. There are no continuing cross-round chain nodes this round.

Each physical state, arrival, observation, and writing is an independent node; a single successful trigger must not complete two actions at once. An arrival event may consist of multiple adjacent moves along the actual path. Numbering and diagram layout do not additionally fix time, and simultaneous starts appear only as CC.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E170` | Butler counts item by item the mud print, transcript, and comparison conclusion in the box at manor_hall and checks the slot ledger | `E170.1` | `E170.1` → `E170.1` |
| `E171` | Butler records that three of four slots are used, all three items are in the box, and one slot is empty into the Evidence Inventory Register | `E171.1` | `E171.1` → `E171.1` |
| `E172` | Butler records the completion of the evidence inventory into the Case Log | `E172.1` | `E172.1` → `E172.1` |
| `E173` | Butler performs Seal the designated object's sleeve or box lid on Four-Slot Evidence Box | `E173.1` | `E173.1` → `E173.1` |
| `E174` | Butler records that the evidence box is actually sealed into the Case Log | `E174.1` | `E174.1` → `E174.1` |
| `E175` | Gardener travels along existing passable adjacent segments to manor_hall | `E175.1` | `E175.1` → `E175.1` |
| `E176` | Forensic Assistant hands Muddy Jacket to Clerk at the same location | `E176.1` | `E176.1` → `E176.1` |
| `E177` | Butler hands Garden First Boot Print Cast Paper to Clerk at the same location | `E177.1` | `E177.1` → `E177.1` |
| `E178` | Butler hands Garden Second Boot Print Cast Paper to Clerk at the same location | `E178.1` | `E178.1` → `E178.1` |
| `E179` | Butler hands Footman's Boot-Sole Cast Paper to Clerk at the same location | `E179.1` | `E179.1` → `E179.1` |
| `E180` | Clerk travels along existing passable adjacent segments to archive_room | `E180.1` | `E180.1` → `E180.1` |
| `E181` | Butler hands Flower House Key to Gardener at the same location | `E181.1` | `E181.1` → `E181.1` |
| `E182` | Clerk hands Muddy Jacket to Archive Room Evidence Cabinet at the same location | `E182.1` | `E182.1` → `E182.1` |
| `E183` | Clerk hands Garden First Boot Print Cast Paper to Archive Room Evidence Cabinet at the same location | `E183.1` | `E183.1` → `E183.1` |
| `E184` | Clerk hands Garden Second Boot Print Cast Paper to Archive Room Evidence Cabinet at the same location | `E184.1` | `E184.1` → `E184.1` |
| `E185` | Clerk hands Footman's Boot-Sole Cast Paper to Archive Room Evidence Cabinet at the same location | `E185.1` | `E185.1` → `E185.1` |
| `E186` | Butler records that the physical flower house key has been returned to the gardener into the Key Return Register | `E186.1` | `E186.1` → `E186.1` |
| `E187` | Gatekeeper performs Unseal a designated object on Gatehouse Register Original | `E187.1` | `E187.1` → `E187.1` |
| `E188` | Gatekeeper travels along existing passable adjacent segments to archive_room | `E188.1` | `E188.1` → `E188.1` |
| `E189` | Gatekeeper hands Gatehouse Register Original to Archive Room Evidence Cabinet at the same location | `E189.1` | `E189.1` → `E189.1` |
| `E190` | Clerk travels along existing passable adjacent segments to manor_hall | `E190.1` | `E190.1` → `E190.1` |
| `E191` | Clerk records that the maid, the gardener, and the cook each have an independent exclusion basis into the Three-Person Exclusion Notice | `E191.1` | `E191.1` → `E191.1` |
| `E192` | Clerk travels along existing passable adjacent segments to front_notice | `E192.1` | `E192.1` → `E192.1` |
| `E193` | Clerk puts down the Three-Person Exclusion Notice at front_notice | `E193.1` | `E193.1` → `E193.1` |
| `E194` | Clerk travels along existing passable adjacent segments to manor_hall | `E194.1` | `E194.1` → `E194.1` |
| `E195` | Clerk records the restored item, the sealed evidence, the innocence of the three, and the disposal recommendation into the Case Closing Document | `E195.1` | `E195.1` → `E195.1` |
| `E196` | Clerk performs Register a document with existing content as filed on Case Closing Document | `E196.1` | `E196.1` → `E196.1` |
| `E197` | Clerk at the main hall formally reports the filed Case Closing Document to the butler, who signs for it on behalf of the manor | `E197.1` | `E197.1` → `E197.1` |
| `E198` | Clerk hands Case Closing Document to Butler at the same location | `E198.1` | `E198.1` → `E198.1` |
| `E199` | Butler records the closing of the whole case after the report and signing into the Case Log | `E199.1` | `E199.1` → `E199.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E170.1` | instant | Butler counts item by item the mud print, transcript, and comparison conclusion in the box at manor_hall and checks the slot ledger | The described observation/comparison actually occurs, without simultaneously writing a record or a verification state | `CA169`: `E169.1` + `E167.1` | All listed presence, evidence, or prior stages must actually succeed first | `A004` + `A002` + `A035` + `A022` + `A034` + `A059` + `A037` + `A003` + `A024` + `A016` + `A023` + `A033` + `A028` + `A011` |
| `E171.1` | instant | Butler records that three of four slots are used, all three items are in the box, and one slot is empty into the Evidence Inventory Register | Evidence Inventory Register's actual content retains prior valid entries and appends this one | `CA170`: `E170.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A077` + `A003` + `A011` |
| `E172.1` | instant | Butler records the completion of the evidence inventory into the Case Log | Case Log's actual content retains prior valid entries and appends this one | `CA171`: `E171.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A010` + `A003` + `A011` |
| `E173.1` | instant | Butler performs Seal the designated object's sleeve or box lid on Four-Slot Evidence Box | Evidence box lid actually sealed=true | `CA172`: `E172.1` | All listed presence, evidence, or prior stages must actually succeed first | `A036` + `A002` + `A035` + `A003` + `A024` + `A016` |
| `E174.1` | instant | Butler records that the evidence box is actually sealed into the Case Log | Case Log's actual content retains prior valid entries and appends this one | `CA173`: `E173.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A010` + `A003` + `A011` |
| `E175.1` | instant | Gardener travels along existing passable adjacent segments to manor_hall | Gardener's actual holder chain is located at manor_hall; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA174`: `E174.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A049` + `A003` |
| `E176.1` | instant | Forensic Assistant hands Muddy Jacket to Clerk at the same location | Muddy Jacket's holder actually changes to clerk; no separate position cache is written | `CA175`: `E174.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A020` + `A044` + `A016` + `A003` + `A023` + `A024` |
| `E177.1` | instant | Butler hands Garden First Boot Print Cast Paper to Clerk at the same location | Garden First Boot Print Cast Paper's holder actually changes to clerk; no separate position cache is written | `CA176`: `E174.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A002` + `A041` + `A016` + `A003` + `A023` + `A024` |
| `E178.1` | instant | Butler hands Garden Second Boot Print Cast Paper to Clerk at the same location | Garden Second Boot Print Cast Paper's holder actually changes to clerk; no separate position cache is written | `CA177`: `E177.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A002` + `A043` + `A016` + `A003` + `A023` + `A024` |
| `E179.1` | instant | Butler hands Footman's Boot-Sole Cast Paper to Clerk at the same location | Footman's Boot-Sole Cast Paper's holder actually changes to clerk; no separate position cache is written | `CA178`: `E178.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A002` + `A047` + `A016` + `A003` + `A023` + `A024` |
| `E180.1` | instant | Clerk travels along existing passable adjacent segments to archive_room | Clerk's actual holder chain is located at archive_room; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA179`: `E176.1` + `E179.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A016` + `A003` |
| `E181.1` | instant | Butler hands Flower House Key to Gardener at the same location | Flower House Key's holder actually changes to gardener; no separate position cache is written | `CA180`: `E175.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A002` + `A051` + `A049` + `A003` + `A053` |
| `E182.1` | instant | Clerk hands Muddy Jacket to Archive Room Evidence Cabinet at the same location | Muddy Jacket's holder actually changes to archive_cabinet; no separate position cache is written | `CA181`: `E180.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A016` + `A044` + `A078` + `A003` + `A023` + `A024` |
| `E183.1` | instant | Clerk hands Garden First Boot Print Cast Paper to Archive Room Evidence Cabinet at the same location | Garden First Boot Print Cast Paper's holder actually changes to archive_cabinet; no separate position cache is written | `CA182`: `E182.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A016` + `A041` + `A078` + `A003` + `A023` + `A024` |
| `E184.1` | instant | Clerk hands Garden Second Boot Print Cast Paper to Archive Room Evidence Cabinet at the same location | Garden Second Boot Print Cast Paper's holder actually changes to archive_cabinet; no separate position cache is written | `CA183`: `E183.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A016` + `A043` + `A078` + `A003` + `A023` + `A024` |
| `E185.1` | instant | Clerk hands Footman's Boot-Sole Cast Paper to Archive Room Evidence Cabinet at the same location | Footman's Boot-Sole Cast Paper's holder actually changes to archive_cabinet; no separate position cache is written | `CA184`: `E184.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A016` + `A047` + `A078` + `A003` + `A023` + `A024` |
| `E186.1` | instant | Butler records that the physical flower house key has been returned to the gardener into the Key Return Register | Key Return Register's actual content retains prior valid entries and appends this one | `CA185`: `E181.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A079` + `A003` + `A011` |
| `E187.1` | instant | Gatekeeper performs Unseal a designated object on Gatehouse Register Original | Gatehouse Register Original sealed=false | `CA186`: `E163.1` | All listed presence, evidence, or prior stages must actually succeed first | `A058` + `A028` + `A032` + `A003` + `A033` + `A024` |
| `E188.1` | instant | Gatekeeper travels along existing passable adjacent segments to archive_room | Gatekeeper's actual holder chain is located at archive_room; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA187`: `E187.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A028` + `A003` |
| `E189.1` | instant | Gatekeeper hands Gatehouse Register Original to Archive Room Evidence Cabinet at the same location | Gatehouse Register Original's holder actually changes to archive_cabinet; no separate position cache is written | `CA188`: `E188.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A028` + `A032` + `A078` + `A003` + `A033` + `A024` |
| `E190.1` | instant | Clerk travels along existing passable adjacent segments to manor_hall | Clerk's actual holder chain is located at manor_hall; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA189`: `E185.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A016` + `A003` |
| `E191.1` | instant | Clerk records that the maid, the gardener, and the cook each have an independent exclusion basis into the Three-Person Exclusion Notice | Three-Person Exclusion Notice's actual content retains prior valid entries and appends this one | `CA190`: `E190.1` + `E040.1` + `E092.1` + `E097.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A016` + `A080` + `A003` + `A033` + `A024` |
| `E192.1` | instant | Clerk travels along existing passable adjacent segments to front_notice | Clerk's actual holder chain is located at front_notice; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA191`: `E191.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A016` + `A003` |
| `E193.1` | instant | Clerk puts down the Three-Person Exclusion Notice at front_notice | Three-Person Exclusion Notice's holder actually becomes the cell front_notice | `CA192`: `E192.1` | All listed presence, evidence, or prior stages must actually succeed first | `A057` + `A016` + `A080` + `A003` + `A033` + `A024` |
| `E194.1` | instant | Clerk travels along existing passable adjacent segments to manor_hall | Clerk's actual holder chain is located at manor_hall; each cross-cell move triggers independently and is not resolved in a single hop across intermediate cells | `CA193`: `E193.1` | All listed presence, evidence, or prior stages must actually succeed first | `A001` + `A016` + `A003` |
| `E195.1` | instant | Clerk records the restored item, the sealed evidence, the innocence of the three, and the disposal recommendation into the Case Closing Document | Case Closing Document's actual content retains prior valid entries and appends this one | `CA194`: `E194.1` + `E189.1` + `E174.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A016` + `A081` + `A003` + `A033` + `A024` |
| `E196.1` | instant | Clerk performs Register a document with existing content as filed on Case Closing Document | Case Closing Document formally filed | `CA195`: `E195.1` | All listed presence, evidence, or prior stages must actually succeed first | `A060` + `A016` + `A081` + `A003` + `A033` + `A024` |
| `E197.1` | instant | Clerk at the main hall formally reports the filed Case Closing Document to the butler, who signs for it on behalf of the manor | An actual report exchange occurs | `CA196`: `E196.1` | All listed presence, evidence, or prior stages must actually succeed first | `A015` + `A016` + `A002` + `A081` + `A003` + `A033` + `A024` |
| `E198.1` | instant | Clerk hands Case Closing Document to Butler at the same location | Case Closing Document's holder actually changes to butler; no separate position cache is written | `CA197`: `E197.1` | All listed presence, evidence, or prior stages must actually succeed first | `A027` + `A016` + `A081` + `A002` + `A003` + `A033` + `A024` |
| `E199.1` | instant | Butler records the closing of the whole case after the report and signing into the Case Log | Case Log's actual content retains prior valid entries and appends this one | `CA198`: `E198.1` + `E186.1` + `E185.1` + `E189.1` | All listed presence, evidence, or prior stages must actually succeed first | `A009` + `A002` + `A010` + `A003` + `A011` |

Structural availability sits on the operation_sequence axis and does not occupy a Step; Graph presets are not listed as A. Each Type/Item/Logic lists one A at first use, and later rounds reuse the same identity.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A077` | item | Evidence Inventory Register | `E171.1` | Round preset | Round preset | Agent constructs Item |
| `A078` | item | Archive Room Evidence Cabinet | `E182.1`, `E183.1`, `E184.1`, `E185.1`, `E189.1` | Round preset | Round preset | Agent constructs Item |
| `A079` | item | Key Return Register | `E186.1` | Round preset | Round preset | Agent constructs Item |
| `A080` | item | Three-Person Exclusion Notice | `E191.1`, `E193.1` | Round preset | Round preset | Agent constructs Item |
| `A081` | item | Case Closing Document | `E195.1`, `E196.1`, `E197.1`, `E198.1` | Round preset | Round preset | Agent constructs Item |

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
  N_E040_1["E040.1<br/>Existing event"]
  N_E092_1["E092.1<br/>Existing event"]
  N_E097_1["E097.1<br/>Existing event"]
  N_E163_1["E163.1<br/>Existing event"]
  N_E167_1["E167.1<br/>Existing event"]
  N_E169_1["E169.1<br/>Existing event"]
  N_E170_1["E170.1<br/>Butler counts item by item the mud print, transcript, and comparison conclusion in the box at manor_hall and checks the slot ledger"]
  N_E171_1["E171.1<br/>Butler records that three of four slots are used, all three items are in the box, and one slot is empty into the Evidence Inventory Register"]
  N_E172_1["E172.1<br/>Butler records the completion of the evidence inventory into the Case Log"]
  N_E173_1["E173.1<br/>Butler performs Seal the designated object's sleeve or box lid on Four-Slot Evidence Box"]
  N_E174_1["E174.1<br/>Butler records that the evidence box is actually sealed into the Case Log"]
  N_E175_1["E175.1<br/>Gardener travels along existing passable adjacent segments to manor_hall"]
  N_E176_1["E176.1<br/>Forensic Assistant hands Muddy Jacket to Clerk at the same location"]
  N_E177_1["E177.1<br/>Butler hands Garden First Boot Print Cast Paper to Clerk at the same location"]
  N_E178_1["E178.1<br/>Butler hands Garden Second Boot Print Cast Paper to Clerk at the same location"]
  N_E179_1["E179.1<br/>Butler hands Footman's Boot-Sole Cast Paper to Clerk at the same location"]
  N_E180_1["E180.1<br/>Clerk travels along existing passable adjacent segments to archive_room"]
  N_E181_1["E181.1<br/>Butler hands Flower House Key to Gardener at the same location"]
  N_E182_1["E182.1<br/>Clerk hands Muddy Jacket to Archive Room Evidence Cabinet at the same location"]
  N_E183_1["E183.1<br/>Clerk hands Garden First Boot Print Cast Paper to Archive Room Evidence Cabinet at the same location"]
  N_E184_1["E184.1<br/>Clerk hands Garden Second Boot Print Cast Paper to Archive Room Evidence Cabinet at the same location"]
  N_E185_1["E185.1<br/>Clerk hands Footman's Boot-Sole Cast Paper to Archive Room Evidence Cabinet at the same location"]
  N_E186_1["E186.1<br/>Butler records that the physical flower house key has been returned to the gardener into the Key Return Register"]
  N_E187_1["E187.1<br/>Gatekeeper performs Unseal a designated object on Gatehouse Register Original"]
  N_E188_1["E188.1<br/>Gatekeeper travels along existing passable adjacent segments to archive_room"]
  N_E189_1["E189.1<br/>Gatekeeper hands Gatehouse Register Original to Archive Room Evidence Cabinet at the same location"]
  N_E190_1["E190.1<br/>Clerk travels along existing passable adjacent segments to manor_hall"]
  N_E191_1["E191.1<br/>Clerk records that the maid, the gardener, and the cook each have an independent exclusion basis into the Three-Person Exclusion Notice"]
  N_E192_1["E192.1<br/>Clerk travels along existing passable adjacent segments to front_notice"]
  N_E193_1["E193.1<br/>Clerk puts down the Three-Person Exclusion Notice at front_notice"]
  N_E194_1["E194.1<br/>Clerk travels along existing passable adjacent segments to manor_hall"]
  N_E195_1["E195.1<br/>Clerk records the restored item, the sealed evidence, the innocence of the three, and the disposal recommendation into the Case Closing Document"]
  N_E196_1["E196.1<br/>Clerk performs Register a document with existing content as filed on Case Closing Document"]
  N_E197_1["E197.1<br/>Clerk at the main hall formally reports the filed Case Closing Document to the butler, who signs for it on behalf of the manor"]
  N_E198_1["E198.1<br/>Clerk hands Case Closing Document to Butler at the same location"]
  N_E199_1["E199.1<br/>Butler records the closing of the whole case after the report and signing into the Case Log"]
  N_E040_1 --> N_E191_1
  N_E092_1 --> N_E191_1
  N_E097_1 --> N_E191_1
  N_E163_1 --> N_E187_1
  N_E167_1 --> N_E170_1
  N_E169_1 --> N_E170_1
  N_E170_1 --> N_E171_1
  N_E171_1 --> N_E172_1
  N_E172_1 --> N_E173_1
  N_E173_1 --> N_E174_1
  N_E174_1 --> N_E175_1
  N_E174_1 --> N_E176_1
  N_E174_1 --> N_E177_1
  N_E174_1 --> N_E195_1
  N_E175_1 --> N_E181_1
  N_E176_1 --> N_E180_1
  N_E177_1 --> N_E178_1
  N_E178_1 --> N_E179_1
  N_E179_1 --> N_E180_1
  N_E180_1 --> N_E182_1
  N_E181_1 --> N_E186_1
  N_E182_1 --> N_E183_1
  N_E183_1 --> N_E184_1
  N_E184_1 --> N_E185_1
  N_E185_1 --> N_E190_1
  N_E185_1 --> N_E199_1
  N_E186_1 --> N_E199_1
  N_E187_1 --> N_E188_1
  N_E188_1 --> N_E189_1
  N_E189_1 --> N_E195_1
  N_E189_1 --> N_E199_1
  N_E190_1 --> N_E191_1
  N_E191_1 --> N_E192_1
  N_E192_1 --> N_E193_1
  N_E193_1 --> N_E194_1
  N_E194_1 --> N_E195_1
  N_E195_1 --> N_E196_1
  N_E196_1 --> N_E197_1
  N_E197_1 --> N_E198_1
  N_E198_1 --> N_E199_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC006` | starts_together | `E181.1` | `E181.1` | `E182.1` | `E182.1` |

## Asset and Presentation Breakdown

Assets represent only stable identity and do not pre-draw verified, sealed, or closed states. Record kinds have no location; portable documents and evidence have real holders. Logic, the Graph root, and primary blocks are all null.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A002` | butler | Butler | Assets/objects/Li/investigator.json |
| `A035` | evidence_box | Four-Slot Evidence Box | Assets/objects/Li/chest.json |
| `A022` | mud_print | Mud Print Sampling Slide Beneath the Flower House Window | Assets/objects/Li/marker.json |
| `A034` | ledger_transcript | Gate Register Transcript Paper | Assets/objects/Li/document.json |
| `A059` | comparison_note | Mud Print Comparison Conclusion Document | Assets/objects/Li/document.json |
| `A037` | slot_book | Four-Slot Evidence Box Slot Ledger | Assets/objects/Li/document.json |
| `A003` | type_person | Manor Personnel | Assets/objects/Li/civilian.json |
| `A024` | type_container | Evidence Box and Archive Cabinet | Assets/objects/Li/chest.json |
| `A016` | clerk | Clerk | Assets/objects/Li/investigator.json |
| `A023` | type_evidence | Portable physical evidence and sampling carriers | Assets/objects/Li/marker.json |
| `A033` | type_paper | Portable official documents | Assets/objects/Li/document.json |
| `A028` | gatekeeper | Gatekeeper | Assets/objects/Li/artisan.json |
| `A011` | type_record | Independent Case Record Book | Assets/objects/Li/document.json |
| `A077` | count_note | Evidence Inventory Register | Assets/objects/Li/document.json |
| `A010` | case_log | Case Log | Assets/objects/Li/document.json |
| `A049` | gardener | Gardener | Assets/objects/Li/artisan.json |
| `A020` | assistant | Forensic Assistant | Assets/objects/Li/investigator.json |
| `A044` | muddy_clothes | Muddy Jacket | Assets/objects/Li/marker.json |
| `A041` | boot_cast_one | Garden First Boot Print Cast Paper | Assets/objects/Li/marker.json |
| `A043` | boot_cast_two | Garden Second Boot Print Cast Paper | Assets/objects/Li/marker.json |
| `A047` | boot_suspect | Footman's Boot-Sole Cast Paper | Assets/objects/Li/marker.json |
| `A051` | flower_key | Flower House Key | Assets/objects/Li/keys.json |
| `A053` | type_key_type | Flower House Physical Key | Assets/objects/Li/keys.json |
| `A078` | archive_cabinet | Archive Room Evidence Cabinet | Assets/objects/Li/chest.json |
| `A079` | key_note | Key Return Register | Assets/objects/Li/document.json |
| `A032` | gate_register | Gatehouse Register Original | Assets/objects/Li/document.json |
| `A080` | notice | Three-Person Exclusion Notice | Assets/objects/Li/document.json |
| `A081` | closing_note | Case Closing Document | Assets/objects/Li/document.json |
