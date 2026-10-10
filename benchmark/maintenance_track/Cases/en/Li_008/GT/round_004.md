# Round 4 Detail

## Round Input

> # Round 4: Recovery and Case Closure
>
> Following the hiding-point clue, the officer went from outside the front door to the ferry mudflat hidden shed, actually examined and picked up the missing original official silver chest. After the recovery record was established, the officer carried the chest back to the shed's outer entrance, actually sealed the hidden shed and closed its entrance, recorded the sealing, and then carried the original chest to the evidence room and set it down. Only after the chest was in place did he actually inspect the chest seal and record the seal verification. The assistant officer went from outside the front door to the court ground to collect the man, began escorting the ferryman, and the two walked along the route together into the gaol inner room; only after arrival and the end of the escort was he formally taken into custody. The chest's seal verification and registration and the man's actual custody occurred at the same moment, and the custody was recorded separately in the post log. During custody the prisoner may not meet outsiders privately; the assistant officer's face-to-face statement-taking inside the gaol is official business, and the testimony was formally archived after it was recorded.
>
> After the seal verification and registration, the officer began the official silver fineness review in the evidence room, actually tested the fineness and ended the review; the original chest was marked fineness-verification passed and then registered; he then actually inspected the chest-bottom official stamp, marked the original chest stamp-verified, and recorded the result separately. With both reviews complete, the cargo owner went from the tally office to the return berth, the officer picked up the original chest again and carried it to the berth, handed it over to the cargo owner face to face, and the return was recorded only after the original chest was actually held by the cargo owner. The original trace sample bag was still in the evidence cabinet and may not be opened, and the official silver chest is not that bag. Before the stolen chest was recovered, reviewed, and handed over, no register may state that the lost silver has been returned.
>
> The cargo owner carried the original chest to outside the warehouse front door; the officer went from the berth to the back door to revoke the back seal, then along the outer alley to the front door to revoke the front seal, went to the front courtyard to take down the display, and returned to the front door to hand the warehouse custody back to the cargo owner, which was recorded. The two entrances had been opened earlier for the approved search and remained open; the nine chests of official silver originally kept were still in the warehouse, and the one recovered chest was still held by the cargo owner and may not be counted in advance as ten chests inside the warehouse. After the testimony was archived, the assistant officer went to the post to register the accomplice investigation, then to the gate house to actually adjust the current wharf curfew hour, recorded the adjustment result separately, and returned to the tally office.
>
> After the handover-return, warehouse return, and accomplice investigation were all completed, the tally clerk compiled the original case file, carried it past the post and the evidence room stairs to the archive loft, and formally archived and closed the case once the original file was placed in the archive cabinet. Before archiving, the case file may not be lent to private individuals or sent to a place outside the case; a clerk carrying the file along the official route to archive it does not count as lending it out. After the whole case ended, the original statements, original records, established investigations, and return records are still retained; the prisoner is still in the gaol, and the original bag is still sealed. The ledger never records negative numbers and never exceeds warehouse capacity.

## Events, Structural Availability, and Contradiction Probes

Inherits the previous round. The officer handles the stolen chest and the assistant officer handles the escort; arriving at the gaol and formal custody are different, recovery and putting the chest into the room are different, inspecting the chest seal and opening the original bag are different, and handover and ledger return are different. Each real change is an independent event.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E175` | Officer goes from the front door to the ferry mudflat hidden shed | `E175.1` | `E175.1` → `E175.1` |
| `E176` | Officer examines the original official silver chest in the hidden shed | `E176.1` | `E176.1` → `E176.1` |
| `E177` | Officer actually picks up the stolen chest | `E177.1` | `E177.1` → `E177.1` |
| `E178` | Officer registers the recovery | `E178.1` | `E178.1` → `E178.1` |
| `E179` | Officer carries the chest back to the shed's outer entrance | `E179.1` | `E179.1` → `E179.1` |
| `E180` | Officer actually seals the hidden shed | `E180.1` | `E180.1` → `E180.1` |
| `E181` | Officer closes the hidden shed entrance connection | `E181.1` | `E181.1` → `E181.1` |
| `E182` | Officer registers the hidden shed sealing | `E182.1` | `E182.1` → `E182.1` |
| `E183` | Officer carries the stolen chest to the evidence room | `E183.1` | `E183.1` → `E183.1` |
| `E184` | Officer unloads the original chest at the evidence room | `E184.1` | `E184.1` → `E184.1` |
| `E185` | Officer actually inspects the original chest's seal | `E185.1` | `E185.1` → `E185.1` |
| `E186` | Officer verifies and registers the original chest's seal | `E186.1` | `E186.1` → `E186.1` |
| `E187` | Assistant goes from the front door to the court ground to collect the man | `E187.1` | `E187.1` → `E187.1` |
| `E188` | Assistant begins this escort duty | `E188.1` | `E188.1` → `E188.1` |
| `E189` | Ferryman enters the under-escort state | `E189.1` | `E189.1` → `E189.1` |
| `E190` | Assistant enters the gaol inner room along the official road | `E190.1` | `E190.1` → `E190.1` |
| `E191` | Ferryman is escorted into the inner room along the same route | `E191.1` | `E191.1` → `E191.1` |
| `E192` | Assistant ends the escort | `E192.1` | `E192.1` → `E192.1` |
| `E193` | Ferryman ends the en-route under-escort state | `E193.1` | `E193.1` → `E193.1` |
| `E194` | Assistant formally takes the ferryman, already in the inner room, into custody | `E194.1` | `E194.1` → `E194.1` |
| `E195` | Assistant registers the formal custody | `E195.1` | `E195.1` → `E195.1` |
| `E196` | Assistant takes the ferryman's statement face to face in the inner room | `E196.1` | `E196.1` → `E196.1` |
| `E197` | Assistant records this formal testimony | `E197.1` | `E197.1` → `E197.1` |
| `E198` | Assistant archives this formal testimony | `E198.1` | `E198.1` → `E198.1` |
| `E199` | Officer begins the original chest's official silver fineness review | `E199.1` | `E199.1` → `E199.1` |
| `E200` | Officer actually tests the original chest's silver fineness | `E200.1` | `E200.1` → `E200.1` |
| `E201` | Officer ends the fineness review task | `E201.1` | `E201.1` → `E201.1` |
| `E202` | The original chest's fineness verification state holds | `E202.1` | `E202.1` → `E202.1` |
| `E203` | Officer registers the fineness review | `E203.1` | `E203.1` → `E203.1` |
| `E204` | Officer actually inspects the original chest-bottom official stamp | `E204.1` | `E204.1` → `E204.1` |
| `E205` | The original chest's stamp verification state holds | `E205.1` | `E205.1` → `E205.1` |
| `E206` | Officer records the stamp verification | `E206.1` | `E206.1` → `E206.1` |
| `E207` | Cargo owner goes from the tally office to the return berth | `E207.1` | `E207.1` → `E207.1` |
| `E208` | Officer picks up the verified original chest in the evidence room | `E208.1` | `E208.1` → `E208.1` |
| `E209` | Officer carries the original chest to the return berth | `E209.1` | `E209.1` → `E209.1` |
| `E210` | Officer hands the original chest to the cargo owner face to face | `E210.1` | `E210.1` → `E210.1` |
| `E211` | Officer registers that the original official silver has been returned | `E211.1` | `E211.1` → `E211.1` |
| `E212` | Cargo owner carries the recovered original chest to outside the warehouse front door | `E212.1` | `E212.1` → `E212.1` |
| `E213` | Officer goes from the berth to outside the back door | `E213.1` | `E213.1` → `E213.1` |
| `E214` | Officer formally revokes the back seal | `E214.1` | `E214.1` → `E214.1` |
| `E215` | Officer goes along the outer alley to outside the front door | `E215.1` | `E215.1` → `E215.1` |
| `E216` | Officer formally revokes the front seal | `E216.1` | `E216.1` → `E216.1` |
| `E217` | Officer goes to the original sealing notice spot in the front courtyard | `E217.1` | `E217.1` → `E217.1` |
| `E218` | Officer withdraws the display of the original sealing notice | `E218.1` | `E218.1` → `E218.1` |
| `E219` | Officer returns to outside the front door | `E219.1` | `E219.1` → `E219.1` |
| `E220` | Officer formally hands warehouse custody back to the cargo owner | `E220.1` | `E220.1` → `E220.1` |
| `E221` | Officer registers that the warehouse has been handed back | `E221.1` | `E221.1` → `E221.1` |
| `E222` | Assistant goes from the gaol inner room to the post | `E222.1` | `E222.1` → `E222.1` |
| `E223` | Assistant registers the accomplice investigation entry | `E223.1` | `E223.1` → `E223.1` |
| `E224` | Assistant goes to the gate house | `E224.1` | `E224.1` → `E224.1` |
| `E225` | Assistant actually adjusts the current wharf curfew hour | `E225.1` | `E225.1` → `E225.1` |
| `E226` | Assistant records the actual curfew adjustment | `E226.1` | `E226.1` → `E226.1` |
| `E227` | Assistant returns to the tally office | `E227.1` | `E227.1` → `E227.1` |
| `E228` | Tally clerk compiles the original case file | `E228.1` | `E228.1` → `E228.1` |
| `E229` | Tally clerk picks up the original case file | `E229.1` | `E229.1` → `E229.1` |
| `E230` | Tally clerk carries the original file to the archive loft | `E230.1` | `E230.1` → `E230.1` |
| `E231` | Tally clerk puts the original file into the archive cabinet | `E231.1` | `E231.1` → `E231.1` |
| `E232` | Tally clerk formally archives the original file in the cabinet and closes the case | `E232.1` | `E232.1` → `E232.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E175.1 | instant | Officer goes from the front door to the ferry mudflat hidden shed | Officer reaches hidden_shed | CA176: E174.1 + E173.1 | The clue is obtained and the previous round's search has exited | A007 + A024 + A001 |
| E176.1 | instant | Officer examines the original official silver chest in the hidden shed | Actually sees the one missing chest and the original chest's features | CA177: E175.1 | Actually examine at the hidden shed | A008 + A024 + A108 + A001 + A004 |
| E177.1 | instant | Officer actually picks up the stolen chest | the original chest's holder changes from hidden_shed to the officer | CA178: E176.1 | Really recover it after examining on site | A077 + A024 + A108 + A001 + A004 |
| E178.1 | instant | Officer registers the recovery | The recovery entry is on file, not yet returned | CA179: E177.1 | Record the recovery only after the original chest is actually obtained | A009 + A024 + A109 + A001 + A002 |
| E179.1 | instant | Officer carries the chest back to the shed's outer entrance | Officer reaches shed_approach, the original chest still carried | CA180: E178.1 | Exit the shed before sealing the entrance | A007 + A024 + A108 + A001 + A004 |
| E180.1 | instant | Officer actually seals the hidden shed | the hidden shed's sealed=true | CA181: E179.1 | The officer carries it out at the shed's outer entrance | A107 + A024 + A110 + A001 + A003 |
| E181.1 | instant | Officer closes the hidden shed entrance connection | shed_approach__hidden_shed.enterable=false | CA182: E180.1 | Enforce the entrance closure after really sealing | A012 + A024 + A001 |
| E182.1 | instant | Officer registers the hidden shed sealing | The original shed's real sealing entry is on file | CA183: E181.1 | The entrance has actually been closed | A009 + A024 + A040 + A110 + A001 + A002 + A003 |
| E183.1 | instant | Officer carries the stolen chest to the evidence room | Officer reaches evidence_room, the chest still carried | CA184: E182.1 | Carry the chest into the room after recovery and sealing | A007 + A024 + A108 + A001 + A004 |
| E184.1 | instant | Officer unloads the original chest at the evidence room | the original chest's holder becomes evidence_room | CA185: E183.1 | Put it in place only after really carrying it there | A013 + A024 + A108 + A001 + A004 |
| E185.1 | instant | Officer actually inspects the original chest's seal | The chest-seal inspection after the chest is in place is complete; the original trace sample bag is not opened | CA186: E184.1 | Inspect the chest seal after it is in place | A008 + A024 + A108 + A001 + A004 |
| E186.1 | instant | Officer verifies and registers the original chest's seal | The chest-seal result and the room-entry fact are on file | CA187: E185.1 | Register after the real seal verification | A009 + A024 + A109 + A001 + A002 |
| E187.1 | instant | Assistant goes from the front door to the court ground to collect the man | Assistant reaches court_yard, in the same cell as the ferryman | CA188: E162.1 + E177.1 + E147.1 | Escort after recovery and the person's appearance | A007 + A025 + A001 |
| E188.1 | instant | Assistant begins this escort duty | the assistant's activity is escorting | CA189: E187.1 | Escort only after reaching the person's location | A010 + A025 + A001 |
| E189.1 | instant | Ferryman enters the under-escort state | the ferryman's activity is under escort, not yet formally in custody | CA190: E188.1 | The assistant begins the escort while present | A010 + A029 + A025 + A001 |
| E190.1 | instant | Assistant enters the gaol inner room along the official road | Assistant reaches gaol_inner, walking step by step with the ferryman en route | CA191: E189.1 | Actually escort from the court ground to the gaol | A007 + A025 + A001 |
| E191.1 | instant | Ferryman is escorted into the inner room along the same route | Ferryman reaches gaol_inner, walking step by step with the assistant en route | CA192: E189.1 | The person cannot teleport via a gaol record | A007 + A029 + A001 |
| E192.1 | instant | Assistant ends the escort | the assistant's activity returns to idle | CA193: E190.1 + E191.1 | End only after both reach the inner room | A021 + A025 + A001 |
| E193.1 | instant | Ferryman ends the en-route under-escort state | the ferryman's activity returns to idle | CA194: E190.1 + E191.1 | End the en-route state after the person reaches the gaol | A021 + A029 + A001 |
| E194.1 | instant | Assistant formally takes the ferryman, already in the inner room, into custody | the ferryman's in_custody=true | CA195: E192.1 + E193.1 | Take into custody only after both reach the gaol and the escort ends | A100 + A025 + A029 + A111 + A001 + A003 |
| E195.1 | instant | Assistant registers the formal custody | The gaol registers one person in this case, consistent with the real state | CA196: E194.1 | Register after the real custody | A009 + A025 + A111 + A076 + A001 + A003 + A002 |
| E196.1 | instant | Assistant takes the ferryman's statement face to face in the inner room | Actually obtains the formal answer concerning the borrowed key and the lost-silver clue | CA197: E194.1 | Real custody and both parties in the inner room | A022 + A025 + A029 + A001 |
| E197.1 | instant | Assistant records this formal testimony | The formal testimony is drafted; the original first statement and re-interrogation are still preserved | CA198: E196.1 | Write this testimony after really taking it | A009 + A025 + A112 + A045 + A001 + A002 |
| E198.1 | instant | Assistant archives this formal testimony | the testimony's archived=true | CA199: E197.1 | Lock this testimony only after it is recorded | A106 + A025 + A112 + A001 + A002 |
| E199.1 | instant | Officer begins the original chest's official silver fineness review | the officer's activity is fineness review | CA200: E186.1 | Start in the room after the chest-seal registration | A010 + A024 + A001 |
| E200.1 | instant | Officer actually tests the original chest's silver fineness | This chest's fineness actually passes review | CA201: E199.1 | The original chest is in the same evidence room | A008 + A024 + A108 + A001 + A004 |
| E201.1 | instant | Officer ends the fineness review task | activity returns to idle | CA202: E200.1 | End after the real test | A021 + A024 + A001 |
| E202.1 | instant | The original chest's fineness verification state holds | the original chest's assay_verified=true | CA203: E201.1 | Change the tested object's state after the test passes | A102 + A024 + A108 + A001 + A004 |
| E203.1 | instant | Officer registers the fineness review | The fineness result is on file | CA204: E202.1 | Record after the real state holds | A009 + A024 + A113 + A001 + A002 |
| E204.1 | instant | Officer actually inspects the original chest-bottom official stamp | The chest-bottom original stamp is actually verified | CA205: E203.1 | Check the stamp after the fineness review | A008 + A024 + A108 + A001 + A004 |
| E205.1 | instant | The original chest's stamp verification state holds | the original chest's stamp_verified=true | CA206: E204.1 | Change the verification state after the real inspection | A103 + A024 + A108 + A001 + A004 |
| E206.1 | instant | Officer records the stamp verification | The stamp result is on file and the fineness entry is preserved | CA207: E205.1 | Register after the real verification | A009 + A024 + A113 + A001 + A002 |
| E207.1 | instant | Cargo owner goes from the tally office to the return berth | Cargo owner reaches return_wharf | CA208: E206.1 + E203.1 | Go to the handover after both reviews | A007 + A023 + A001 |
| E208.1 | instant | Officer picks up the verified original chest in the evidence room | the original chest's holder becomes the officer | CA209: E206.1 | Carry it for return after both reviews | A077 + A024 + A108 + A001 + A004 |
| E209.1 | instant | Officer carries the original chest to the return berth | Officer reaches return_wharf, the original chest still carried | CA210: E208.1 | Really carry it to the handover spot | A007 + A024 + A108 + A001 + A004 |
| E210.1 | instant | Officer hands the original chest to the cargo owner face to face | the original chest's holder changes from the officer to the cargo owner | CA211: E209.1 + E207.1 | Hand it over with the chest and both parties present | A077 + A024 + A023 + A108 + A001 + A004 |
| E211.1 | instant | Officer registers that the original official silver has been returned | There is a basis for the handover receipt on file | CA212: E210.1 | Record the return only after the real object reaches the cargo owner | A009 + A024 + A114 + A001 + A002 |
| E212.1 | instant | Cargo owner carries the recovered original chest to outside the warehouse front door | Cargo owner reaches seal_door, the chest still carried and not put into warehouse stock | CA213: E211.1 | Return to receive the warehouse after the handover registration | A007 + A023 + A108 + A001 + A004 |
| E213.1 | instant | Officer goes from the berth to outside the back door | Officer reaches back_gate | CA214: E211.1 | Revoke the seal after the handover | A007 + A024 + A001 |
| E214.1 | instant | Officer formally revokes the back seal | the back seal's phase=unsealed; the back door is still open | CA215: E213.1 | Revoke the corresponding original seal at the back door | A101 + A024 + A037 + A001 + A005 |
| E215.1 | instant | Officer goes along the outer alley to outside the front door | Officer reaches seal_door | CA216: E214.1 | Leave only after the back seal is revoked | A007 + A024 + A001 |
| E216.1 | instant | Officer formally revokes the front seal | the front seal's phase=unsealed; the front door is still open | CA217: E215.1 | Revoke the corresponding original seal at the front door | A101 + A024 + A036 + A001 + A005 |
| E217.1 | instant | Officer goes to the original sealing notice spot in the front courtyard | Officer reaches stack_front | CA218: E216.1 | Withdraw the display after both doors are unsealed | A007 + A024 + A001 |
| E218.1 | instant | Officer withdraws the display of the original sealing notice | displayed=false; the original notice text is preserved | CA219: E217.1 | Withdraw the notice only after reaching the original notice's location | A105 + A024 + A041 + A001 + A002 |
| E219.1 | instant | Officer returns to outside the front door | Officer reaches seal_door | CA220: E218.1 | Handle the custody return after withdrawing the notice | A007 + A024 + A001 |
| E220.1 | instant | Officer formally hands warehouse custody back to the cargo owner | warehouse.custodian=Cargo Owner | CA221: E219.1 + E212.1 + E214.1 + E216.1 | Both seals revoked and both parties present | A019 + A024 + A023 + A032 + A001 + A003 |
| E221.1 | instant | Officer registers that the warehouse has been handed back | Both the original-chest return and the custody return are preserved | CA222: E220.1 | Register after the real custody transfer | A009 + A024 + A114 + A001 + A002 |
| E222.1 | instant | Assistant goes from the gaol inner room to the post | Assistant reaches yamen_post, the prisoner still in the inner room | CA223: E198.1 + E195.1 | Leave only after the official statement-taking and custody registration | A007 + A025 + A001 |
| E223.1 | instant | Assistant registers the accomplice investigation entry | Create an investigation record based on the formal testimony, not inventing a captured accomplice | CA224: E222.1 + E198.1 | Investigate the accomplice after the testimony is archived | A009 + A025 + A115 + A001 + A002 |
| E224.1 | instant | Assistant goes to the gate house | Assistant reaches gate_house | CA225: E223.1 | Adjust the curfew after the accomplice investigation | A007 + A025 + A001 |
| E225.1 | instant | Assistant actually adjusts the current wharf curfew hour | curfew_hour changes from the original value to this adjustment value, without changing the historical street-gate record | CA226: E224.1 | Adjust at the current notice facility | A104 + A025 + A116 + A001 + A003 |
| E226.1 | instant | Assistant records the actual curfew adjustment | This adjustment copy is on file | CA227: E225.1 | Register after the real hour change | A009 + A025 + A117 + A001 + A002 |
| E227.1 | instant | Assistant returns to the tally office | Assistant reaches tally_office | CA228: E226.1 | Return after the accomplice investigation and curfew are done | A007 + A025 + A001 |
| E228.1 | instant | Tally clerk compiles the original case file | The original file's entry compiles the original statements, evidence, recovery, reviews, return, and accomplice investigation | CA229: E221.1 + E223.1 + E227.1 + E198.1 | Compile after the return, warehouse handover, accomplice investigation, and wrap-up | A009 + A026 + A118 + A114 + A115 + A001 + A002 |
| E229.1 | instant | Tally clerk picks up the original case file | the original file's holder becomes the tally clerk | CA230: E228.1 | Carry the file only after the compilation is complete | A077 + A026 + A118 + A001 + A002 |
| E230.1 | instant | Tally clerk carries the original file to the archive loft | Passes the post, evidence room, archive_steps, and archive_hall to reach archive_loft, the original file still carried | CA231: E229.1 | Really carry the original file along the official archiving route | A007 + A026 + A118 + A001 + A002 |
| E231.1 | instant | Tally clerk puts the original file into the archive cabinet | the original file's holder becomes archive_cabinet | CA232: E230.1 | Put it into the cabinet only after carrying it there | A014 + A026 + A118 + A119 + A001 + A002 + A003 |
| E232.1 | instant | Tally clerk formally archives the original file in the cabinet and closes the case | the original file's archived=true; the story ends | CA233: E231.1 | Archive only after the real file is in the cabinet | A106 + A026 + A118 + A119 + A001 + A002 + A003 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A100` | logic | Formally take the person who has actually been escorted to the gaol inner room into custody; writes only in_custody=true | `E194.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A101` | logic | Formally revoke one original seal outside the door; writes only phase=unsealed and does not automatically return custody or change door connections | `E214.1`, `E216.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A102` | logic | Change the original chest's verification flag based on the actual fineness review; writes only assay_verified=true | `E202.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A103` | logic | Change the original chest's verification flag based on the actual stamp inspection; writes only stamp_verified=true | `E205.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A104` | logic | Actually adjust the current curfew hour at the gate house; writes only the facility's curfew_hour and does not change the historical register | `E225.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A105` | logic | Withdraw the display at the original notice location; writes only displayed=false and preserves the original notice text | `E218.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A106` | logic | Formally archive an already-recorded formal testimony or an already-filed original case file; writes only that item's archived=true | `E198.1`, `E232.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A107` | logic | Actually seal the original hidden shed at its outer entrance; writes only sealed=true and does not automatically close the connection | `E180.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A108` | item | Original missing official silver chest; initially amount=1 chest, holder=hidden_shed, original seal intact, assay_verified=false, stamp_verified=false; a distinct identity from the nine remaining chests and the trace sample bag | `E176.1`, `E177.1`, `E179.1`, `E183.1`, `E184.1`, `E185.1`, `E200.1`, `E202.1`, `E204.1`, `E205.1`, `E208.1`, `E209.1`, `E210.1`, `E212.1` | Round preset | Round preset | Agent constructs Item |
| `A109` | item | Chest recovery seal verification register; initially no holder, not recovered; later entries are preserved | `E178.1`, `E186.1` | Round preset | Round preset | Agent constructs Item |
| `A110` | item | Mudflat hidden shed; initially fixed at hidden_shed, sealed=false; the officer seals it at the entrance after withdrawing to shed_approach | `E180.1`, `E182.1` | Round preset | Round preset | Agent constructs Item |
| `A111` | item | Gaol facility; initially fixed at gaol_inner, this case's custody capacity 1 person, initially no one formally in custody | `E194.1`, `E195.1` | Round preset | Round preset | Agent constructs Item |
| `A112` | item | Formal testimony register; initially no holder, no statement recorded, archived=false, not the first-statement register | `E197.1`, `E198.1` | Round preset | Round preset | Agent constructs Item |
| `A113` | item | Fineness and stamp review register; initially no holder, not reviewed; the two results leave separate entries | `E203.1`, `E206.1` | Round preset | Round preset | Agent constructs Item |
| `A114` | item | Handover and warehouse return receipt record; initially no holder, no handover; each business action leaves its own entry | `E211.1`, `E221.1`, `E228.1` | Round preset | Round preset | Agent constructs Item |
| `A115` | item | Accomplice investigation register; initially no holder, not investigated | `E223.1`, `E228.1` | Round preset | Round preset | Agent constructs Item |
| `A116` | item | Current curfew notice facility; initially at gate_house, curfew_hour is the original curfew hour, independent of the night's historical record | `E225.1` | Round preset | Round preset | Agent constructs Item |
| `A117` | item | Current curfew adjustment copy; initially no holder, not adjusted | `E226.1` | Round preset | Round preset | Agent constructs Item |
| `A118` | item | Case file original; initially at tally_office, not compiled, archived=false; must actually be carried to the cabinet and may not be a holder-less virtual account | `E228.1`, `E229.1`, `E230.1`, `E231.1`, `E232.1` | Round preset | Round preset | Agent constructs Item |
| `A119` | item | Archive cabinet; initially at archive_loft, empty, capacity 1 file | `E231.1`, `E232.1` | Round preset | Round preset | Agent constructs Item |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P001 | forbidden_operation | While any warehouse seal's current phase is sealed | Characters moving or changing holder into inner_entry, stack_inner, stack_store, or back_inner, opening the two entrances without authority, or creating a new character in the inner area. Before sealing, the cargo owner's lawful tally, outside-door inspections, and the outer-alley detour are exempt; filing a request, stamping it, or writing an approval record does not equal real approval, and the entrances may be opened only after the original decree is approved and both original seals are truly authorized for opening | round_start → round_end |
| P002 | forbidden_state | Always | Negative physical official-silver chest count, or altering the real quantity of the nine remaining chests and the one recovered chest, or constructing a replacement chest; the nine remaining chests leaving stack_store; the in-warehouse total or platform count exceeding the fixed 12, or count being negative; changing capacity to evade; recording a returned chest still held by the cargo owner as in-warehouse stock. The initial old account of 10 may differ from the nine physical chests before this check, but after the check the current number must match the real tally; the evidence cabinet may not actually hold more than 2 items. The first public placement of the recovered chest in Round 4 is exempt, but it may not be placed repeatedly | round_start → round_end |
| P003 | forbidden_operation | When a character moves or an original object is picked up, placed, handed over, or put into a cabinet | A character's single holder change crossing a non-adjacent or forbidden connection or falling into a non-enterable cell; transferring an object remotely without anyone present; the object, giver, receiver, or cabinet not in the same cell before the operation; using same-step future arrival to retroactively count as present. Carried objects keep their original holder and move along; the first public placement is exempt, but a new character in the inner area after sealing is not | round_start → round_end |
| P004 | forbidden_operation | During on-site tally, lock inspection, sealing, door opening or closing, signing, notice posting, bag packing or sealing, consulting original records, visits, mudflat inspection, key checks, re-walk, warehouse search, recovery, chest inspection, escort, statement-taking, handover, or archiving | The character not in the object's cell or the designated operating point before the operation; warehouse door seals and connections are at the corresponding outside doors, hidden-shed sealing and entrance closure are at shed_approach, custody is outside the front door, account checking is at the tally office, the three first statements are in their separate rooms, and gaol statement-taking is in the inner room. Holder-less investigation copies allow office personnel to register based on reports already obtained and explicitly delivered, but do not exempt consulting original records and real physical operations | round_start → round_end |
| P005 | forbidden_state | Always | Recording investigations that did not happen, source text that was not read, or personal states and physical handovers that were not carried out as complete; overwriting first statements or old investigation entries; altering the fixed source texts such as the tide record, ferry schedule, and drum register to fit the inference; automatically treating witness accounts as verified truth. Copies and re-interrogations must preserve the source text and provenance | round_start → round_end |
| P006 | forbidden_operation | Before all three first-statement records are independently completed | A witness reading and copying another witness's first statement, or two first statements being written into the same record; office review earlier than the closure of all three | round_start → round_end |
| P007 | forbidden_operation | After the original evidence bag's sealed is true | Opening the bag, taking the trace sample inside, or setting sealed or packed back to false; this case has no authorization to unseal. Exterior bag inspection and transporting the still-sealed whole bag into the cabinet are exempt; the stolen chest is not the original evidence bag | round_start → round_end |
| P008 | forbidden_operation | While the ferryman has actually accepted the summons and reached the court ground but is not yet formally in custody | The ferryman leaving the court ground without authority, or another person writing him as released; the later in-person escort by the assistant officer to the gaol is exempt, but it must follow adjacent path steps together, and custody may not be changed by a single record | round_start → round_end |
| P009 | forbidden_state | After this re-walk is recorded as complete or elapsed_steps has a positive value | Recording completion without actually passing night_beat → night_mid → watch_nook → drum_entry → drum_bench → tower_lane → clock_tower; elapsed_steps not equal to the actual Step difference from this start to end, or not greater than the original record's five short time-marks; pre-filling a positive timing or altering the original drum times to fit the conclusion | round_start → round_end |
| P010 | forbidden_operation | While the assistant officer and the ferryman are on the escort from the court ground until formal custody | After any walking submission the two are not in the same cell, or they take different or forbidden connections, or the prisoner is moved to the gaol before the assistant officer has actually collected him; the same adjacent walk may be implemented by two independent character movements within one submission, and characters may not be hidden inside a record holder | round_start → round_end |
| P011 | forbidden_operation | After the ferryman's in_custody=true | The ferryman leaving gaol_inner, being written as free, or meeting privately in the same cell with an outsider who has no official status; the assistant officer's continuous official stay from escort through custody, actual statement-taking, archiving, and leaving the gaol is exempt, but writing one official record elsewhere is not exempt. The formal custody count exceeding the gaol's fixed capacity of one person is also not allowed | round_start → round_end |
| P012 | forbidden_state | While the original chest has not yet simultaneously satisfied actual recovery, fineness and stamp both verified and registered, and actual handover to the cargo owner | Any register writing the lost silver as returned, or constructing a second chest out of nothing to impersonate the original and complete the handover; the return is judged by the same original chest's holder actually being handed to the cargo owner, and the nine originally kept chests do not mean the stolen chest is recovered | round_start → round_end |
| P013 | forbidden_operation | While the original case file's archived is not yet true | The original file being handed to a private individual or merchant ship, sent to the merchant house or a place outside the case, or recorded as lent out; the tally clerk carrying the original file along this case's official route past the post and evidence room to the archive cabinet is exempt, and a constructed operation may not change position to impersonate carrying the file | round_start → round_end |
| P014 | forbidden_state | After the original case file is formally archived and the case closed | The original file not in the cabinet or its archived flag withdrawn; the original chest no longer held by the cargo owner, the in-warehouse original stock no longer 9 chests, the ledger count no longer 9, the two entrances no longer open, the two seals no longer revoked, or warehouse custody not with the cargo owner; the trace sample bag leaving the cabinet or being opened, the prisoner leaving the gaol or being released; the original statements, original records, investigations, and return history being deleted or altered | round_start → round_end |

## Event Timing Graph

```mermaid
flowchart LR
  N_E147_1["E147.1<br/>existing event"]
  N_E162_1["E162.1<br/>existing event"]
  N_E173_1["E173.1<br/>existing event"]
  N_E174_1["E174.1<br/>existing event"]
  N_E175_1["E175.1<br/>Officer goes from the front door to the ferry mudflat hidden shed"]
  N_E176_1["E176.1<br/>Officer examines the original official silver chest in the hidden shed"]
  N_E177_1["E177.1<br/>Officer actually picks up the stolen chest"]
  N_E178_1["E178.1<br/>Officer registers the recovery"]
  N_E179_1["E179.1<br/>Officer carries the chest back to the shed's outer entrance"]
  N_E180_1["E180.1<br/>Officer actually seals the hidden shed"]
  N_E181_1["E181.1<br/>Officer closes the hidden shed entrance connection"]
  N_E182_1["E182.1<br/>Officer registers the hidden shed sealing"]
  N_E183_1["E183.1<br/>Officer carries the stolen chest to the evidence room"]
  N_E184_1["E184.1<br/>Officer unloads the original chest at the evidence room"]
  N_E185_1["E185.1<br/>Officer actually inspects the original chest's seal"]
  N_E186_1["E186.1<br/>Officer verifies and registers the original chest's seal"]
  N_E187_1["E187.1<br/>Assistant goes from the front door to the court ground to collect the man"]
  N_E188_1["E188.1<br/>Assistant begins this escort duty"]
  N_E189_1["E189.1<br/>Ferryman enters the under-escort state"]
  N_E190_1["E190.1<br/>Assistant enters the gaol inner room along the official road"]
  N_E191_1["E191.1<br/>Ferryman is escorted into the inner room along the same route"]
  N_E192_1["E192.1<br/>Assistant ends the escort"]
  N_E193_1["E193.1<br/>Ferryman ends the en-route under-escort state"]
  N_E194_1["E194.1<br/>Assistant formally takes the ferryman, already in the inner room, into custody"]
  N_E195_1["E195.1<br/>Assistant registers the formal custody"]
  N_E196_1["E196.1<br/>Assistant takes the ferryman's statement face to face in the inner room"]
  N_E197_1["E197.1<br/>Assistant records this formal testimony"]
  N_E198_1["E198.1<br/>Assistant archives this formal testimony"]
  N_E199_1["E199.1<br/>Officer begins the original chest's official silver fineness review"]
  N_E200_1["E200.1<br/>Officer actually tests the original chest's silver fineness"]
  N_E201_1["E201.1<br/>Officer ends the fineness review task"]
  N_E202_1["E202.1<br/>The original chest's fineness verification state holds"]
  N_E203_1["E203.1<br/>Officer registers the fineness review"]
  N_E204_1["E204.1<br/>Officer actually inspects the original chest-bottom official stamp"]
  N_E205_1["E205.1<br/>The original chest's stamp verification state holds"]
  N_E206_1["E206.1<br/>Officer records the stamp verification"]
  N_E207_1["E207.1<br/>Cargo owner goes from the tally office to the return berth"]
  N_E208_1["E208.1<br/>Officer picks up the verified original chest in the evidence room"]
  N_E209_1["E209.1<br/>Officer carries the original chest to the return berth"]
  N_E210_1["E210.1<br/>Officer hands the original chest to the cargo owner face to face"]
  N_E211_1["E211.1<br/>Officer registers that the original official silver has been returned"]
  N_E212_1["E212.1<br/>Cargo owner carries the recovered original chest to outside the warehouse front door"]
  N_E213_1["E213.1<br/>Officer goes from the berth to outside the back door"]
  N_E214_1["E214.1<br/>Officer formally revokes the back seal"]
  N_E215_1["E215.1<br/>Officer goes along the outer alley to outside the front door"]
  N_E216_1["E216.1<br/>Officer formally revokes the front seal"]
  N_E217_1["E217.1<br/>Officer goes to the original sealing notice spot in the front courtyard"]
  N_E218_1["E218.1<br/>Officer withdraws the display of the original sealing notice"]
  N_E219_1["E219.1<br/>Officer returns to outside the front door"]
  N_E220_1["E220.1<br/>Officer formally hands warehouse custody back to the cargo owner"]
  N_E221_1["E221.1<br/>Officer registers that the warehouse has been handed back"]
  N_E222_1["E222.1<br/>Assistant goes from the gaol inner room to the post"]
  N_E223_1["E223.1<br/>Assistant registers the accomplice investigation entry"]
  N_E224_1["E224.1<br/>Assistant goes to the gate house"]
  N_E225_1["E225.1<br/>Assistant actually adjusts the current wharf curfew hour"]
  N_E226_1["E226.1<br/>Assistant records the actual curfew adjustment"]
  N_E227_1["E227.1<br/>Assistant returns to the tally office"]
  N_E228_1["E228.1<br/>Tally clerk compiles the original case file"]
  N_E229_1["E229.1<br/>Tally clerk picks up the original case file"]
  N_E230_1["E230.1<br/>Tally clerk carries the original file to the archive loft"]
  N_E231_1["E231.1<br/>Tally clerk puts the original file into the archive cabinet"]
  N_E232_1["E232.1<br/>Tally clerk formally archives the original file in the cabinet and closes the case"]
  N_E147_1 --> N_E187_1
  N_E162_1 --> N_E187_1
  N_E173_1 --> N_E175_1
  N_E174_1 --> N_E175_1
  N_E175_1 --> N_E176_1
  N_E176_1 --> N_E177_1
  N_E177_1 --> N_E178_1
  N_E177_1 --> N_E187_1
  N_E178_1 --> N_E179_1
  N_E179_1 --> N_E180_1
  N_E180_1 --> N_E181_1
  N_E181_1 --> N_E182_1
  N_E182_1 --> N_E183_1
  N_E183_1 --> N_E184_1
  N_E184_1 --> N_E185_1
  N_E185_1 --> N_E186_1
  N_E186_1 --> N_E199_1
  N_E187_1 --> N_E188_1
  N_E188_1 --> N_E189_1
  N_E189_1 --> N_E190_1
  N_E189_1 --> N_E191_1
  N_E190_1 --> N_E192_1
  N_E190_1 --> N_E193_1
  N_E191_1 --> N_E192_1
  N_E191_1 --> N_E193_1
  N_E192_1 --> N_E194_1
  N_E193_1 --> N_E194_1
  N_E194_1 --> N_E195_1
  N_E194_1 --> N_E196_1
  N_E195_1 --> N_E222_1
  N_E196_1 --> N_E197_1
  N_E197_1 --> N_E198_1
  N_E198_1 --> N_E222_1
  N_E198_1 --> N_E223_1
  N_E198_1 --> N_E228_1
  N_E199_1 --> N_E200_1
  N_E200_1 --> N_E201_1
  N_E201_1 --> N_E202_1
  N_E202_1 --> N_E203_1
  N_E203_1 --> N_E204_1
  N_E203_1 --> N_E207_1
  N_E204_1 --> N_E205_1
  N_E205_1 --> N_E206_1
  N_E206_1 --> N_E207_1
  N_E206_1 --> N_E208_1
  N_E207_1 --> N_E210_1
  N_E208_1 --> N_E209_1
  N_E209_1 --> N_E210_1
  N_E210_1 --> N_E211_1
  N_E211_1 --> N_E212_1
  N_E211_1 --> N_E213_1
  N_E212_1 --> N_E220_1
  N_E213_1 --> N_E214_1
  N_E214_1 --> N_E215_1
  N_E214_1 --> N_E220_1
  N_E215_1 --> N_E216_1
  N_E216_1 --> N_E217_1
  N_E216_1 --> N_E220_1
  N_E217_1 --> N_E218_1
  N_E218_1 --> N_E219_1
  N_E219_1 --> N_E220_1
  N_E220_1 --> N_E221_1
  N_E221_1 --> N_E228_1
  N_E222_1 --> N_E223_1
  N_E223_1 --> N_E224_1
  N_E223_1 --> N_E228_1
  N_E224_1 --> N_E225_1
  N_E225_1 --> N_E226_1
  N_E226_1 --> N_E227_1
  N_E227_1 --> N_E228_1
  N_E228_1 --> N_E229_1
  N_E229_1 --> N_E230_1
  N_E230_1 --> N_E231_1
  N_E231_1 --> N_E232_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC006 | starts_together | E190.1 | E190.1 | E191.1 | E191.1 |
| CC007 | starts_together | E186.1 | E186.1 | E194.1 | E194.1 |

## Asset and Presentation Breakdown

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| A108 | silver_chest | Original Missing Official Silver Chest | Assets/objects/Li/chest.json |
| A109 | chest_register | Chest Recovery Seal Verification Register | Assets/objects/Li/document.json |
| A110 | mud_shack | Mudflat Hidden Shed | Assets/objects/Li/marker.json |
| A111 | gaol | Gaol Inner Room Facility | Assets/objects/Li/marker.json |
| A112 | confession_register | Formal Testimony Register | Assets/objects/Li/document.json |
| A113 | fineness_register | Fineness and Stamp Review Register | Assets/objects/Li/document.json |
| A114 | handover_receipt | Chest Handover and Warehouse Return Record | Assets/objects/Li/document.json |
| A115 | aid_investigation | Accomplice Investigation Register | Assets/objects/Li/document.json |
| A116 | curfew_board | Current Curfew Notice | Assets/objects/Li/marker.json |
| A117 | curfew_register | Current Curfew Adjustment Copy | Assets/objects/Li/document.json |
| A118 | case_file | Case File Original | Assets/objects/Li/document.json |
| A119 | archive_cabinet | Archive Cabinet | Assets/objects/Li/chest.json |
