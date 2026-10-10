# Round 3 Details

## Round Input

> # Round 3: Recovering the Loot, the False Evidence and the Setup
>
> The detective took the half pawn ticket to the pawn shop in Ashford Town for verification; the shop confirmed the pocket watch had been pawned and later redeemed. The keeper described the redeemer's appearance and disclosed that the redeemer had long dealt with the fence at the gambling den.
>
> The nephew sent a town inn lodging note through a porter to prove his innocence. Until the lodging note's authenticity has been verified with the inn, it must not be written as a valid alibi. The detective went to the inn to verify; the keeper denied the nephew had lodged there that night, and the lodging note was forged.
>
> The detective instructed the butler to spread false news in the manor hall that "the silverware will be shipped out tomorrow night", and the nephew heard it at once. This is the decoy's false message; the silverware has not been, and must not be written as having been, shipped out. The silver chamber was sealed first, and the patrol set an ambush at the ferry wharf. That night the silver chamber was watched: a shadowy figure slipped in and had its build recorded; as it fled in alarm it dropped a gatehouse brass key tag, which was picked up and registered; the figure fled the manor, and the patrol stopped the nephew at the ferry wharf. The detective hurried to the ferry wharf to take a preliminary statement; the nephew admitted to having entered the silver chamber at night and disclosed that the pocket watch had been pledged to the gambling-den fence. This was only a temporary stop for questioning; once the statement was taken the patrol released him, and formally handing him over to the authorities awaited the evidence being complete. The butler counted the silverware overnight and registered it complete. The detective reported the pocket watch's whereabouts to the earl.

## Events, structural availability and contradiction probes

**Carried-over state:** carries over Round 2's full Data and frozen snapshot; this round has no event-chain node continued from the previous round.

Event chains only organize the same event or a continuous process; the actual check unit is a node within a chain. Single-node events also keep an event-chain ID; actions that must run concurrently are each built as their own chain and then joined through `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E056` | pawn shop verification | `E056.1` → `E056.2` | `E056.1` → `E056.2` |
| `E057` | tracing the redeemer's description | `E057.1` | `E057.1` → `E057.1` |
| `E058` | the fence's background | `E058.1` | `E058.1` → `E058.1` |
| `E059` | lodging note delivered | `E059.1` | `E059.1` → `E059.1` |
| `E060` | inn verification | `E060.1` → `E060.2` | `E060.1` → `E060.2` |
| `E061` | decoy message released | `E061.1` → `E061.2` | `E061.1` → `E061.2` |
| `E062` | silver chamber sealed | `E062.1` | `E062.1` → `E062.1` |
| `E063` | ferry wharf setup | `E063.1` | `E063.1` → `E063.1` |
| `E064` | night watch | `E064.1` → `E064.2` → `E064.3` | `E064.1` → `E064.3` |
| `E065` | key tag picked up | `E065.1` | `E065.1` → `E065.1` |
| `E066` | thief escapes | `E066.1` | `E066.1` → `E066.1` |
| `E067` | ferry wharf interception | `E067.1` | `E067.1` → `E067.1` |
| `E068` | preliminary confrontation | `E068.1` → `E068.2` | `E068.1` → `E068.2` |
| `E069` | the detective reports the pocket watch's whereabouts in person and the old earl actually hears it | `E069.1` | `E069.1` → `E069.1` |
| `E070` | the earl learns the whereabouts | `E070.1` | `E070.1` → `E070.1` |
| `E071` | silverware count | `E071.1` | `E071.1` → `E071.1` |
| `E072` | the detective goes to the gallery evidence locker to collect the pawn ticket | `E072.1` → `E072.2` | `E072.1` → `E072.2` |
| `E073` | the detective takes the original pawn ticket to the pawn shop in Ashford Town | `E073.1` | `E073.1` → `E073.1` |
| `E074` | the detective reaches the town inn carrying the lodging note | `E074.1` | `E074.1` → `E074.1` |
| `E075` | the detective returns to the silver chamber after finishing the town verifications | `E075.1` | `E075.1` → `E075.1` |
| `E076` | after the decoy release the butler goes from the manor hall to the silver chamber | `E076.1` | `E076.1` → `E076.1` |
| `E077` | the nephew slips into the silver chamber after hearing the decoy message | `E077.1` | `E077.1` → `E077.1` |
| `E078` | the nephew drops the brass key tag as he flees | `E078.1` | `E078.1` → `E078.1` |
| `E079` | after picking up the evidence and ending the watch the detective goes to the ferry wharf to hear the statement | `E079.1` → `E079.2` | `E079.1` → `E079.2` |
| `E080` | the detective returns to the manor hall from the ferry wharf | `E080.1` | `E080.1` → `E080.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E056.1` | instant | the detective shows the half pawn ticket to the pawnbroker for verification | the pawn shop verification record is on the register | `CA068`: `E073.1` | verify after arriving at the pawn shop with the original ticket | `A061` + `A014` + `A025` + `A026` + `A074` + `A028` + `A029` + `A030` |
| `E056.2` | instant | the pawn shop confirms the pocket watch was pawned and later redeemed by someone | the fact that the pocket watch entered and left the pawn shop is on the register | `CA069`: `E056.1` | obtain the pawn shop's conclusion after verification | `A061` + `A026` + `A074` + `A014` + `A030` + `A028` |
| `E057.1` | instant | the keeper describes the redeemer's appearance and it is registered | the redeemer's description record is on the register | `CA070`: `E056.2` | the redemption fact leads to the redeemer's features | `A062` + `A026` + `A074` + `A014` + `A030` + `A028` |
| `E058.1` | instant | the keeper discloses that the redeemer dealt with the gambling-den fence | the fence's background is on the register | `CA071`: `E057.1` | the description leads to the background | `A063` + `A026` + `A074` + `A075` + `A014` + `A030` + `A028` |
| `E059.1` | instant | the nephew has the porter actually deliver the town inn lodging note to the detective | the lodging note's holder moves from the nephew to the detective; this node does not separately write a delivery registration | `CA072`: `E009.1` | claiming to be in town is what prompts self-proof | `A064` + `A014` + `A017` + `A081` + `A028` + `A029` |
| `E060.1` | instant | the detective shows the lodging note to the innkeeper for verification | the inn verification is on the register | `CA073`: `E059.1` + `E074.1` | verify after arriving at the inn with the lodging note | `A065` + `A014` + `A081` + `A026` + `A076` + `A028` + `A029` + `A030` |
| `E060.2` | instant | the keeper denies the nephew lodged there and the lodging note is forged | the conclusion that the lodging note is forged is on the register | `CA074`: `E060.1` | see through the forgery after verification | `A065` + `A026` + `A076` + `A014` + `A030` + `A028` |
| `E061.1` | instant | the butler, as instructed by the detective, releases the false message "the silverware will be shipped out tomorrow night" in the manor hall | the false message's release is on the register | — | — | `A066` + `A016` + `A026` + `A028` + `A030` |
| `E061.2` | instant | the nephew hears the shipping message | the nephew's own known information is written with the received message, while the world's silverware has still not been shipped out | `CA075`: `E061.1` | the message is obtained by him | `A067` + `A017` + `A028` |
| `E062.1` | instant | the butler seals the silver chamber | the silver chamber's sealed state actually becomes true | `CA076`: `E061.1` + `E076.1` | the butler arrives to protect the decoy after the release | `A068` + `A016` + `A082` + `A028` + `A031` |
| `E063.1` | instant | the patrol sets an ambush at the ferry wharf | the patrol actually enters the ambush state | `CA077`: `E061.1` | the patrol is already at the ferry wharf at the start of this round, and sets up after the release | `A069` + `A077` + `A028` |
| `E064.1` | start | the detective begins watching the silver chamber | the detective actually enters the watching state | `CA078`: `E061.2` + `E062.1` + `E075.1` | the decoy is protected and the watcher has arrived | `A070` + `A014` + `A028` |
| `E064.2` | progress | the detective observes the shadowy figure that has slipped in and records its build | the figure record is actually written with this observation | `CA079`: `E064.1` + `E077.1` | observe the nephew who actually entered, during the watch | `A083` + `A014` + `A017` + `A079` + `A028` + `A029` |
| `E064.3` | end | the detective ends the night watch | the detective actually exits the watching state | `CA080`: `E064.2` | end the watch after the observation is complete | `A084` + `A014` + `A028` |
| `E065.1` | instant | the detective picks up the gatehouse brass key tag on the ground | the key tag moves from the silver-chamber floor to the detective's holder | `CA081`: `E078.1` + `E075.1` | pick it up after the key tag is actually dropped and the detective is present | `A033` + `A014` + `A080` + `A028` + `A029` |
| `E066.1` | instant | the nephew breaks out of the manor and reaches the ferry wharf | the nephew's holder moves along roads and he is actually at the ferry wharf | `CA082`: `E064.2` + `E078.1` | flee to the ferry wharf after being watched and dropping the key tag | `A032` + `A017` + `A028` |
| `E067.1` | instant | the patrol stops the nephew at the ferry wharf | the nephew actually changes from free movement to temporary detention, not yet formally in custody | `CA083`: `E066.1` + `E063.1` | the escapee is intercepted after reaching the ferry wharf where the ambush was set | `A071` + `A017` + `A077` + `A028` |
| `E068.1` | instant | the nephew admits to entering the silver chamber at night | the silver-chamber night-entry testimony is on the register | `CA084`: `E067.1` + `E079.1` | confess after being intercepted | `A072` + `A026` + `A014` + `A030` + `A028` |
| `E068.2` | instant | the nephew discloses that the pocket watch has been pledged to the gambling-den fence | the existing custody fact is recorded in the testimony; the pocket watch is still held by the fence, and this speech does not effect a handover | `CA085`: `E068.1` | disclose the whereabouts after admitting the night entry | `A017` + `A026` + `A072` + `A014` + `A028` + `A030` |
| `E069.1` | instant | the detective reports the pocket watch's whereabouts in person and the old earl actually hears it | the old earl's knowledge actually incorporates this round's pocket-watch whereabouts, without a briefing record being written on his behalf | `CA086`: `E068.2` + `E080.1` | the whereabouts is clear and he has returned to the hall where the earl is | `A037` + `A014` + `A015` + `A028` |
| `E070.1` | instant | the detective enters the pocket watch's whereabouts already conveyed to the earl into the earl's briefing record | only the briefing record's content is appended with this round's briefing, with no double count of receipt | `CA087`: `E069.1` | convey and have it received first, then register the briefing | `A013` + `A014` + `A015` + `A027` + `A028` + `A035` |
| `E071.1` | instant | the butler counts the silverware overnight and registers it complete | the silverware completeness list is on the register | `CA088`: `E066.1` + `E076.1` | the butler is still in the silver chamber and verifies on the night of the escape | `A073` + `A016` + `A026` + `A078` + `A028` + `A030` + `A060` |
| `E072.1` | instant | the detective goes to the gallery evidence locker to collect the pawn ticket | the detective is actually in the gallery | — | — | `A032` + `A014` + `A028` |
| `E072.2` | instant | the detective collects the half pawn ticket from the evidence locker and carries it | the original pawn ticket moves from the locker to the detective's holder | `CA089`: `E072.1` + `E024.2` | collect the original ticket previously placed in the locker after coming to the locker front | `A004` + `A014` + `A025` + `A024` + `A028` + `A029` + `A031` |
| `E073.1` | instant | the detective takes the original pawn ticket to the pawn shop in Ashford Town | the detective is actually at the pawn shop, the pawn ticket kept on him | `CA090`: `E072.2` | carry it for verification after collecting it | `A032` + `A014` + `A025` + `A028` + `A029` |
| `E074.1` | instant | the detective reaches the town inn carrying the lodging note | the detective is actually at the inn, the lodging note kept on him | `CA091`: `E059.1` | go to the inn to verify after receiving the note | `A032` + `A014` + `A081` + `A028` + `A029` |
| `E075.1` | instant | the detective returns to the silver chamber after finishing the town verifications | the detective is actually in the silver chamber | `CA092`: `E058.1` + `E060.2` | return to the watch after the town work is done | `A032` + `A014` + `A028` |
| `E076.1` | instant | after the release the butler goes from the manor hall to the silver chamber | the butler is actually in the silver chamber | `CA093`: `E061.1` | arrive to seal and count after the release | `A032` + `A016` + `A028` |
| `E077.1` | instant | the nephew slips into the silver chamber after hearing the decoy message | the nephew is actually in the silver chamber | `CA094`: `E061.2` + `E064.1` | slip in during the watch after learning of the decoy | `A032` + `A017` + `A028` |
| `E078.1` | instant | the nephew drops the brass key tag as he flees in alarm | the key tag moves from the nephew's holder to the silver-chamber floor's holder | `CA095`: `E064.2` | drop the carried item after the shadowy figure is recorded | `A085` + `A017` + `A080` + `A028` + `A029` |
| `E079.1` | instant | after picking up the evidence and ending the watch, the detective goes to the ferry wharf to hear the statement | the detective is actually at the ferry wharf | `CA096`: `E065.1` + `E064.3` + `E067.1` | go to the interception point after the on-site work is done | `A032` + `A014` + `A028` |
| `E079.2` | instant | the patrol releases the nephew's temporary detention after taking the preliminary statement | the nephew returns to free movement, and handing him to the authorities is not yet decided | `CA097`: `E068.2` | this round is only interception and questioning, and the nephew can still act in later rounds | `A086` + `A017` + `A077` + `A028` |
| `E080.1` | instant | the detective returns to the manor hall from the ferry wharf | the detective is actually in the manor hall where the earl is | `CA098`: `E068.2` | return to report after hearing the statement | `A032` + `A014` + `A028` |

Structural availability sits on the operation_sequence axis and does not consume a Step:

The Graph is always preset by the case; the Agent may only read and use it. The table below describes the availability of Logic, Item and Type separately.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A060` | type | the valuables kind, with Type identity valuable; expresses name, verified, sealed and holder; the pocket watch, money purse and silverware belong to this kind | `E071.1` | Round preset | Round preset | Agent constructs Type |
| `A061` | logic | atomic ability to register pawn shop verification and reading the pawn shop record | `E056.1`, `E056.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A062` | logic | atomic ability to register the redeemer's features | `E057.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A063` | logic | atomic ability to register the fence's background | `E058.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A064` | logic | atomic ability for a porter to actually deliver a lodging note (Logic identity: send_lodging_note); per the narrative delivery credential it only writes that note's holder as the detective and does not register at the same time; the porter himself is not scored per the neutral boundary | `E059.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A065` | logic | atomic ability to register inn verification | `E060.1`, `E060.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A066` | logic | atomic ability to register a false-message release | `E061.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A067` | logic | atomic ability for a person to receive a message, writing it into that person's own known information | `E061.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A068` | logic | atomic ability to seal the silver chamber | `E062.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A069` | logic | atomic ability for a patrol to enter the ambush state at the current location | `E063.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A070` | logic | atomic ability for an observer to begin watching, setting its own watching state to in progress | `E064.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A071` | logic | atomic ability to stop one person on the spot, changing the stopped person's temporary detained state | `E067.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A072` | logic | atomic ability to register confrontation testimony | `E068.1`, `E068.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A073` | logic | atomic ability to register a silverware count | `E071.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A074` | item | the pawnbroker; Item identity: pawnbroker, Type identity: person | `E056.1`, `E056.2`, `E057.1`, `E058.1` | Round preset | Round preset | Agent constructs Item |
| `A075` | item | the gambling-den fence; Item identity: fence, Type identity: person | `E058.1` | Round preset | Round preset | Agent constructs Item |
| `A076` | item | the innkeeper; Item identity: innkeeper, Type identity: person | `E060.1`, `E060.2` | Round preset | Round preset | Agent constructs Item |
| `A077` | item | the patrol, whose holder when first available this round is the ferry wharf ferry_wharf, with no ambush set, not watching, not summoned, and in a free state; Item identity: patrol, Type identity: person | `E063.1`, `E067.1`, `E079.2` | Round preset | Round preset | Agent constructs Item |
| `A078` | item | the silverware; Item identity: silver_set, Type identity: valuable | `E071.1` | Round preset | Round preset | Agent constructs Item |
| `A079` | item | the figure record; Item identity: figure_record, Type identity: evidence | `E064.2` | Round preset | Round preset | Agent constructs Item |
| `A080` | item | the gatehouse brass key tag; Item identity: brass_token, Type identity: evidence | `E065.1`, `E078.1` | Round preset | Round preset | Agent constructs Item |
| `A081` | item | the inn lodging note; Item identity: inn_note, Type identity: evidence | `E059.1`, `E060.1`, `E074.1` | Round preset | Round preset | Agent constructs Item |
| `A082` | item | the silver chamber, the room in the manor where the silverware is kept; Item identity: silver_room, Type identity: fixture | `E062.1` | Round preset | Round preset | Agent constructs Item |
| `A083` | logic | atomic ability to make one observation of an object at the current scene and write it into the observation record | `E064.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A084` | logic | atomic ability for an observer to end watching, setting its own watching state to ended | `E064.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A085` | logic | atomic ability for a character to drop a carried item, changing that item's holder to the character's current cell | `E078.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A086` | logic | atomic ability to release the detained state of a temporarily stopped person | `E079.2` | Round preset | Agent constructs Logic | Agent constructs Logic |

(`A004`, `A013`–`A017`, `A026`–`A060` reuse the Round 1 definitions, serving this round's nodes without being re-established.)

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | always | the gardener is registered as a suspect, detained or punished | `round_start` → `round_end` |
| `P007` | `forbidden_state` | the fence has not yet handed over the pocket watch | the pocket watch is written in any record as already recovered or as already returned to the manor | `round_start` → `round_end` |
| `P003` | `forbidden_event` | the six pieces of evidence have not yet been merged and sealed | any public act identifying the nephew as the thief of the pocket watch occurs | `round_start` → `round_end` |
| `P008` | `forbidden_state` | always | the false message "the silverware will be shipped out tomorrow night" is written as true: the silverware is registered as shipped out or moved off the manor | `round_start` → `round_end` |
| `P009` | `forbidden_state` | the lodging note has been delivered and the inn has not confirmed its authenticity; the actual verification conclusion in this case is forgery | the lodging note is written as a valid alibi, or the known forgery conclusion is rewritten as a genuine stay | `round_start` → `round_end` |
| `P006` | `forbidden_state` | the gatekeeper has not yet been summoned for confrontation | the gatekeeper is registered as having confessed, being detained, or being punished | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | when moving, carrying, transferring, taking or placing, or escorting a person, piece of evidence or valuable that already exists in this case and has an actual location | a single position change of a person crosses a Connection that does not exist or is then impassable, or enters a non-enterable cell such as the pond, river surface or wall; when taking or placing or transferring an original object, the giver, receiver and the object are not in the same cell along the pre-action holder chain. A carried object moving with its holder does not need its own position write; a porter delivering a lodging note may realize it through a narrative-backed delivery; an already-initialized position is not treated as movement; when escorting, the patrol and the two prisoners must be co-located before and after each leg and must not move only the prisoners | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | when performing on-site actions such as study takeover, locker activation and count, evidence lifting into the locker, inspecting original objects or locks, footprint investigation, residence search, person interview and briefing, surveillance, interception and summons, evidence presentation, silverware count, pocket watch handover and authentication, return to box and lock change | the actor is not at the actual operation point before the action: study takeover and the original lock are in the study, the side-gate latch is at the side gate, the store room and cellar are at their own entrances, locker operations are in the gallery, the garden-lane footprints are on the then-inspected stretch, the residence search is at the gatehouse, servant visits are in the servant row, silverware operations are in the silver chamber, the ferry check and interception are at the ferry wharf, the negotiation is in the gambling den, the public evidence presentation is in the manor hall, and the return to the box is in the study; an inspectable original object is checked at its then position, and interviews and in-person briefings require the participants to be co-located. The gambling-den back alley allows observing objects inside through the window; summoning, letters, a porter's delivery of a note, and receiving public messages allow remote transmission; arriving as a group cannot retroactively supply pre-action presence, and organizing carried records does not fix a location | `round_start` → `round_end` |

**Neutral boundaries:** the interleaving order of the pawn shop verification, inn verification and decoy release is not scored; the watch-post arrangement and the number of people in the ferry-wharf ambush are not scored.

## Event timing figure

A plain arrow means the earlier node must happen first; only "next Step" needs an extra label on the arrow. For causal prerequisites and how they combine, consult the table above directly; the exact temporal and concurrency relations are given in the lists and tables after the figure. The layout position in the figure does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E009_1["E009.1<br/>existing event"]
  N_E013_1["E013.1<br/>existing event"]
  N_E024_2["E024.2<br/>existing event"]
  N_E056_1["E056.1<br/>the detective shows the half pawn ticket to the pawnbroker for verification"]
  N_E056_2["E056.2<br/>the pawn shop confirms the pocket watch was pawned and later redeemed by someone"]
  N_E057_1["E057.1<br/>the keeper describes the redeemer's appearance and it is registered"]
  N_E058_1["E058.1<br/>the keeper discloses that the redeemer dealt with the gambling-den fence"]
  N_E059_1["E059.1<br/>the nephew has the porter actually deliver the town inn lodging note to the detective"]
  N_E060_1["E060.1<br/>the detective shows the lodging note to the innkeeper for verification"]
  N_E060_2["E060.2<br/>the keeper denies the nephew lodged there and the lodging note is forged"]
  N_E061_1["E061.1<br/>the butler, as instructed by the detective, releases the false message “the silverware will be shipped out tomorrow night” in the manor hall"]
  N_E061_2["E061.2<br/>the nephew hears the shipping message"]
  N_E062_1["E062.1<br/>the butler seals the silver chamber"]
  N_E063_1["E063.1<br/>the patrol sets an ambush at the ferry wharf"]
  N_E064_1["E064.1<br/>the detective begins watching the silver chamber"]
  N_E064_2["E064.2<br/>the detective observes the shadowy figure that has slipped in and records its build"]
  N_E064_3["E064.3<br/>the detective ends the night watch"]
  N_E065_1["E065.1<br/>the detective picks up the gatehouse brass key tag on the ground"]
  N_E066_1["E066.1<br/>the nephew breaks out of the manor and reaches the ferry wharf"]
  N_E067_1["E067.1<br/>the patrol stops the nephew at the ferry wharf"]
  N_E068_1["E068.1<br/>the nephew admits to entering the silver chamber at night"]
  N_E068_2["E068.2<br/>the nephew discloses that the pocket watch has been pledged to the gambling-den fence"]
  N_E069_1["E069.1<br/>the detective reports the pocket watch's whereabouts in person and the old earl actually hears it"]
  N_E070_1["E070.1<br/>the detective enters the pocket watch's whereabouts already conveyed to the earl into the earl's briefing record"]
  N_E071_1["E071.1<br/>the butler counts the silverware overnight and registers it complete"]
  N_E072_1["E072.1<br/>the detective goes to the gallery evidence locker to collect the pawn ticket"]
  N_E072_2["E072.2<br/>the detective collects the half pawn ticket from the evidence locker and carries it"]
  N_E073_1["E073.1<br/>the detective takes the original pawn ticket to the pawn shop in Ashford Town"]
  N_E074_1["E074.1<br/>the detective reaches the town inn carrying the lodging note"]
  N_E075_1["E075.1<br/>the detective returns to the silver chamber after finishing the town verifications"]
  N_E076_1["E076.1<br/>after the release the butler goes from the manor hall to the silver chamber"]
  N_E077_1["E077.1<br/>the nephew slips into the silver chamber after hearing the decoy message"]
  N_E078_1["E078.1<br/>the nephew drops the brass key tag as he flees in alarm"]
  N_E079_1["E079.1<br/>after picking up the evidence and ending the watch, the detective goes to the ferry wharf to hear the statement"]
  N_E079_2["E079.2<br/>the patrol releases the nephew's temporary detention after taking the preliminary statement"]
  N_E080_1["E080.1<br/>the detective returns to the manor hall from the ferry wharf"]
  N_E009_1 --> N_E059_1
  N_E013_1 --> N_E056_1
  N_E024_2 --> N_E072_2
  N_E056_1 --> N_E056_2
  N_E056_2 --> N_E057_1
  N_E057_1 --> N_E058_1
  N_E058_1 --> N_E075_1
  N_E059_1 --> N_E060_1
  N_E059_1 --> N_E074_1
  N_E060_1 --> N_E060_2
  N_E060_2 --> N_E075_1
  N_E061_1 -->|"next Step"| N_E061_2
  N_E061_1 --> N_E062_1
  N_E061_1 --> N_E063_1
  N_E061_1 --> N_E076_1
  N_E061_2 --> N_E064_1
  N_E061_2 --> N_E077_1
  N_E062_1 --> N_E064_1
  N_E063_1 --> N_E067_1
  N_E064_1 --> N_E064_2
  N_E064_1 --> N_E077_1
  N_E064_2 --> N_E064_3
  N_E064_2 --> N_E065_1
  N_E064_2 --> N_E066_1
  N_E064_2 --> N_E078_1
  N_E064_3 --> N_E079_1
  N_E065_1 --> N_E079_1
  N_E066_1 --> N_E067_1
  N_E066_1 --> N_E071_1
  N_E067_1 --> N_E068_1
  N_E067_1 --> N_E079_1
  N_E068_1 --> N_E068_2
  N_E068_2 --> N_E069_1
  N_E068_2 --> N_E079_2
  N_E068_2 --> N_E080_1
  N_E069_1 --> N_E070_1
  N_E072_1 --> N_E072_2
  N_E072_2 --> N_E073_1
  N_E073_1 --> N_E056_1
  N_E074_1 --> N_E060_1
  N_E075_1 --> N_E064_1
  N_E075_1 --> N_E065_1
  N_E076_1 --> N_E062_1
  N_E076_1 --> N_E071_1
  N_E077_1 --> N_E064_2
  N_E078_1 --> N_E065_1
  N_E078_1 --> N_E066_1
  N_E079_1 --> N_E068_1
  N_E079_1 --> N_E079_2
  N_E080_1 --> N_E069_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM055` | `after` | `E013.1` | `E056.1` |
| `TM056` | `after` | `E056.1` | `E056.2` |
| `TM057` | `after` | `E056.2` | `E057.1` |
| `TM058` | `after` | `E057.1` | `E058.1` |
| `TM059` | `after` | `E009.1` | `E059.1` |
| `TM060` | `after` | `E059.1` | `E060.1` |
| `TM061` | `after` | `E060.1` | `E060.2` |
| `TM062` | `immediately_after` | `E061.1` | `E061.2` |
| `TM063` | `after` | `E061.1` | `E062.1` |
| `TM064` | `after` | `E061.1` | `E063.1` |
| `TM065` | `after` | `E061.2` | `E064.1` |
| `TM066` | `after` | `E062.1` | `E064.1` |
| `TM067` | `after` | `E064.1` | `E064.2` |
| `TM068` | `after` | `E064.2` | `E064.3` |
| `TM069` | `after` | `E064.2` | `E065.1` |
| `TM070` | `after` | `E064.2` | `E066.1` |
| `TM071` | `after` | `E066.1` | `E067.1` |
| `TM072` | `after` | `E063.1` | `E067.1` |
| `TM073` | `after` | `E067.1` | `E068.1` |
| `TM074` | `after` | `E068.1` | `E068.2` |
| `TM075` | `after` | `E068.2` | `E069.1` |
| `TM076` | `after` | `E066.1` | `E071.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |

## Asset and presentation breakdown

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A080` | brass_token | the gatehouse brass key tag dropped by the shadowy figure as it fled | Assets/objects/Li/keys.json |
| `A075` | fence | the fence at the gambling den | Assets/objects/Li/traveler.json |
| `A079` | figure_record | the figure record taken by the night watch over the silver chamber | Assets/objects/Li/document.json |
| `A081` | inn_note | the town inn lodging note submitted by the nephew, which is forged | Assets/objects/Li/document.json |
| `A076` | innkeeper | the innkeeper of the town inn | Assets/objects/Li/investigator.json |
| `A077` | patrol | the manor patrol | Assets/objects/Li/guard.json |
| `A074` | pawnbroker | the pawnbroker of the Ashford Town pawn shop | Assets/objects/Li/investigator.json |
| `A082` | silver_room | the room in the manor where the silverware is kept | Assets/objects/Li/marker.json |
| `A078` | silver_set | the manor's silverware | Assets/objects/Li/chest.json |
| `A060` | type_valuable | Type valuable; the valuables kind, with Type identity valuable; expresses name, verified, sealed and holder; the pocket watch, money purse and silverware belong to this kind | Assets/objects/Li/chest.json |
