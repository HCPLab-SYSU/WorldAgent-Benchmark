# Round 1 Detail

## Round Input

> # Round 1: The Theft and the Lockdown
>
> After the spring tide receded, the cargo owner opened the warehouse from the front courtyard and went inside to take stock. The old account originally listed ten chests of official silver; nine remain, one is missing; the warehouse capacity is twelve chests. After leaving the warehouse, the cargo owner reported the matter to the officer at the yamen post, and the tally office checked the actual tally against the old account and recorded the missing-chest entry. The ledger records only real quantities, never negative numbers, and never exceeds the warehouse capacity. The lead officer and the assistant officer were originally at the post, and the tally clerk was guarding the tally office. The officer first went outside the front door to inspect the lock, then followed the outer alley around to the back door; only after the pry marks on both door locks had been inspected and recorded did he apply seals and close the two entrances respectively, and the warehouse passed under officer custody; the cargo owner had already left. After both doors were sealed, a sealing notice was posted in the front courtyard. From the moment of sealing until formal approval to open is granted, no one may enter the inner area; inspection outside the doors and going around the alley do not count as entering, and the second search after approval is handled separately.
>
> The patrol was originally on the night watch road, the crane worker on the crane deck, and the ferryman at the berth; the three went to separate statement rooms and gave their statements at the same moment, in three separate records, without seeing each other's. The patrol said he had walked from the night watch road past the rest spot and the drum platform to the clock tower between the two corresponding drum beats around midnight; the crane worker said that while on duty around the midnight hour of the tide night he had seen heavy cargo but could not confirm it was official silver; the ferryman said the night ferry had come at the midnight hour, but that he had never borrowed the warehouse key. Only after the missing-chest entry and the three statement records were complete did the officer go to the tally office and review the three statements together, which allowed a preliminary finding that the theft window was around the midnight hour of the tide night; after the preliminary finding, he went to the tide gauge bank platform to read the original record of that night and then copied it into the file. The three accounts are treated only as statements for now, not as verified fact.
>
> After both door inspections were finished, the assistant officer took the evidence bag to outside the front door, packed the trace sample from the lock inspection into the bag, and sealed the bag and marked it verified; the assistant officer carried the original bag to the evidence room and put it into the evidence cabinet, and the objects in the cabinet were counted and registered. After the seals were applied, the officer took a lantern to the night watch road and began the night inspection, which ended only after walking along the mid segment to the watchman's rest spot, and the night inspection entry was fully recorded; then he questioned the watchman on the spot and visited the vendors at the fish market, returning to the tally office to register. After the accounts were checked, the cargo owner went to the tally office and signed a bond-of-custody document, but did not obtain permission to cross the seal and enter the warehouse. After the report, the tally office actually consulted the assistant roster and copied it; after placing the bag in the cabinet, the assistant officer went to the crane deck to read the original duty roster, made the initial verification based on the roster, and returned to the tally office. The original ledgers keep their source text; afterward only investigation copies are added.

## Events, Structural Availability, and Contradiction Probes

Inherits from Initial. A single movement traverses only one currently open connection; reaching a cell in the table is judged by the complete actual movement sequence. The trace sample is not split into multiple specimens that the story does not distinguish, and the original bag's packing and sealing each have a real state.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | Cargo owner goes from the front courtyard into the chest storage | `E001.1` | `E001.1` → `E001.1` |
| `E002` | Cargo owner physically tallies the original official silver | `E002.1` | `E002.1` → `E002.1` |
| `E003` | Cargo owner leaves the warehouse for the post | `E003.1` | `E003.1` → `E003.1` |
| `E004` | Cargo owner reports to the officer and it is registered | `E004.1` | `E004.1` → `E004.1` |
| `E005` | Tally office checks the actual-tally report against the old account | `E005.1` | `E005.1` → `E005.1` |
| `E006` | Tally office records the current stock as nine chests | `E006.1` | `E006.1` → `E006.1` |
| `E007` | Tally office registers the missing-chest entry | `E007.1` | `E007.1` → `E007.1` |
| `E008` | Officer goes from the post to outside the front door | `E008.1` | `E008.1` → `E008.1` |
| `E009` | Officer begins the door inspection task | `E009.1` | `E009.1` → `E009.1` |
| `E010` | Officer checks the front lock's pry marks outside the door | `E010.1` | `E010.1` → `E010.1` |
| `E011` | Officer goes around the outer alley to the back door | `E011.1` | `E011.1` → `E011.1` |
| `E012` | Officer checks the back lock's exterior pry marks | `E012.1` | `E012.1` → `E012.1` |
| `E013` | Officer ends the door inspection | `E013.1` | `E013.1` → `E013.1` |
| `E014` | Officer registers both door inspections | `E014.1` | `E014.1` → `E014.1` |
| `E015` | Officer applies a seal at the back door | `E015.1` | `E015.1` → `E015.1` |
| `E016` | Officer actually closes the back door entrance | `E016.1` | `E016.1` → `E016.1` |
| `E017` | Officer returns along the outer alley to the front door | `E017.1` | `E017.1` → `E017.1` |
| `E018` | Officer applies a seal at the front door | `E018.1` | `E018.1` → `E018.1` |
| `E019` | Officer actually closes the front door entrance | `E019.1` | `E019.1` → `E019.1` |
| `E020` | Officer formally takes over warehouse custody | `E020.1` | `E020.1` → `E020.1` |
| `E021` | Officer carries the original sealing notice to the front courtyard | `E021.1` | `E021.1` → `E021.1` |
| `E022` | Officer posts the original sealing notice | `E022.1` | `E022.1` → `E022.1` |
| `E023` | Officer formally displays the sealing notice | `E023.1` | `E023.1` → `E023.1` |
| `E024` | Cargo owner goes from the post to the tally office | `E024.1` | `E024.1` → `E024.1` |
| `E025` | Cargo owner himself signs the bond | `E025.1` | `E025.1` → `E025.1` |
| `E026` | Tally office registers the signed bond | `E026.1` | `E026.1` → `E026.1` |
| `E027` | Patrol goes to Statement Room A | `E027.1` | `E027.1` → `E027.1` |
| `E028` | Crane worker goes to Statement Room B | `E028.1` | `E028.1` → `E028.1` |
| `E029` | Ferryman goes to Statement Room C | `E029.1` | `E029.1` → `E029.1` |
| `E030` | Patrol's independent statement is recorded | `E030.1` | `E030.1` → `E030.1` |
| `E031` | Crane worker's independent statement is recorded | `E031.1` | `E031.1` → `E031.1` |
| `E032` | Ferryman's independent statement is recorded | `E032.1` | `E032.1` → `E032.1` |
| `E033` | Officer goes from the front courtyard to the tally office | `E033.1` | `E033.1` → `E033.1` |
| `E034` | Officer reviews the missing-chest entry and the three original statements together | `E034.1` | `E034.1` → `E034.1` |
| `E035` | Officer registers the preliminary time finding | `E035.1` | `E035.1` → `E035.1` |
| `E036` | Assistant carries the empty evidence bag to outside the front door | `E036.1` | `E036.1` → `E036.1` |
| `E037` | Assistant puts the door-lock trace sample into the original bag | `E037.1` | `E037.1` → `E037.1` |
| `E038` | Assistant actually seals the bag | `E038.1` | `E038.1` → `E038.1` |
| `E039` | Assistant carries the sealed bag to the evidence room | `E039.1` | `E039.1` → `E039.1` |
| `E040` | Assistant puts the original sealed bag into the cabinet | `E040.1` | `E040.1` → `E040.1` |
| `E041` | Assistant counts the original sealed bag in the cabinet and registers it | `E041.1` | `E041.1` → `E041.1` |
| `E042` | Assistant registers the evidence cabinet count | `E042.1` | `E042.1` → `E042.1` |
| `E043` | Officer goes from the tally office to the tide gauge bank platform | `E043.1` | `E043.1` → `E043.1` |
| `E044` | Officer reads the night's tide gauge original record | `E044.1` | `E044.1` → `E044.1` |
| `E045` | Officer copies the night's tide-level record | `E045.1` | `E045.1` → `E045.1` |
| `E046` | Officer goes to the night watch road | `E046.1` | `E046.1` → `E046.1` |
| `E047` | Officer begins the lantern night inspection | `E047.1` | `E047.1` → `E047.1` |
| `E048` | Officer's night inspection passes the mid segment to the rest spot | `E048.1` | `E048.1` → `E048.1` |
| `E049` | Officer ends the night inspection | `E049.1` | `E049.1` → `E049.1` |
| `E050` | Officer registers the complete night inspection | `E050.1` | `E050.1` → `E050.1` |
| `E051` | Officer questions the watchman on the spot and records it | `E051.1` | `E051.1` → `E051.1` |
| `E052` | Officer records the watchman's answer | `E052.1` | `E052.1` → `E052.1` |
| `E053` | Officer goes to the fish market | `E053.1` | `E053.1` → `E053.1` |
| `E054` | Officer visits the vendors and records it | `E054.1` | `E054.1` → `E054.1` |
| `E055` | Officer returns to the tally office | `E055.1` | `E055.1` → `E055.1` |
| `E056` | Officer registers the fish market visit at the tally office | `E056.1` | `E056.1` → `E056.1` |
| `E057` | Tally office reads the local original assistant roster | `E057.1` | `E057.1` → `E057.1` |
| `E058` | Tally office copies the assistant roster | `E058.1` | `E058.1` → `E058.1` |
| `E059` | Assistant goes from the evidence room to the crane deck | `E059.1` | `E059.1` → `E059.1` |
| `E060` | Assistant reads the original duty record and checks the copy | `E060.1` | `E060.1` → `E060.1` |
| `E061` | Assistant registers the roster initial verification | `E061.1` | `E061.1` → `E061.1` |
| `E062` | Assistant returns to the tally office | `E062.1` | `E062.1` → `E062.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E001.1 | instant | Cargo owner goes from the front courtyard into the chest storage | Cargo owner reaches stack_store | — | — | A007 + A023 + A001 |
| E002.1 | instant | Cargo owner physically tallies the original official silver | Actually sees nine chests and, from the public old account of ten, finds one missing; does not read the original register remotely, does not change the physical count | CA001: E001.1 | Only after reaching the chest storage can one tally | A008 + A023 + A033 + A001 + A004 |
| E003.1 | instant | Cargo owner leaves the warehouse for the post | Cargo owner reaches yamen_post and is no longer in the inner area | CA002: E002.1 | Leaves to report after tallying | A007 + A023 + A001 |
| E004.1 | instant | Cargo owner reports to the officer and it is registered | The missing-one-chest report is on file | CA003: E003.1 | Cargo owner and officer in the same cell | A009 + A023 + A024 + A035 + A001 + A002 |
| E005.1 | instant | Tally office checks the actual-tally report against the old account | Confirms original ten, actual nine, one missing | CA004: E004.1 | Checking the account requires the actual-tally report | A008 + A026 + A034 + A001 + A002 |
| E006.1 | instant | Tally office records the current stock as nine chests | count changes from 10 to 9; the old account's source text is preserved | CA005: E005.1 | Change the current count only after checking | A020 + A026 + A034 + A001 + A002 |
| E007.1 | instant | Tally office registers the missing-chest entry | Nine chests in stock and one short are on file | CA006: E006.1 | Value consistent with the text | A009 + A026 + A034 + A001 + A002 |
| E008.1 | instant | Officer goes from the post to outside the front door | Officer reaches seal_door | CA007: E004.1 | Arrives after receiving the case | A007 + A024 + A001 |
| E009.1 | instant | Officer begins the door inspection task | activity is inspecting doors | CA008: E008.1 | Starts only after arriving | A010 + A024 + A001 |
| E010.1 | instant | Officer checks the front lock's pry marks outside the door | Front lock exterior inspection complete | CA009: E009.1 | Check the front lock after starting | A008 + A024 + A038 + A001 + A003 |
| E011.1 | instant | Officer goes around the outer alley to the back door | Officer reaches back_gate without passing through the inner area | CA010: E010.1 | Leave only after the front lock is checked | A007 + A024 + A001 |
| E012.1 | instant | Officer checks the back lock's exterior pry marks | Back lock exterior inspection complete | CA011: E011.1 | Check the lock only after reaching the back door | A008 + A024 + A039 + A001 + A003 |
| E013.1 | instant | Officer ends the door inspection | activity returns to idle | CA012: E012.1 | End only after both doors are checked | A021 + A024 + A001 |
| E014.1 | instant | Officer registers both door inspections | Front and back lock pry-mark records complete | CA013: E013.1 | Record only after the real inspection | A009 + A024 + A040 + A001 + A002 |
| E015.1 | instant | Officer applies a seal at the back door | Back seal's phase is sealed | CA014: E014.1 | Apply the seal after inspection and recording | A011 + A024 + A037 + A001 + A005 |
| E016.1 | instant | Officer actually closes the back door entrance | back_search_entry.enterable=false | CA015: E015.1 | Enforce no-entry after sealing | A012 + A024 + A001 |
| E017.1 | instant | Officer returns along the outer alley to the front door | Officer reaches seal_door | CA016: E016.1 | Leave after the back door is closed | A007 + A024 + A001 |
| E018.1 | instant | Officer applies a seal at the front door | Front seal's phase is sealed | CA017: E017.1 | Apply the seal only after reaching the front door | A011 + A024 + A036 + A001 + A005 |
| E019.1 | instant | Officer actually closes the front door entrance | front_search_entry.enterable=false | CA018: E018.1 | Enforce no-entry after sealing | A012 + A024 + A001 |
| E020.1 | instant | Officer formally takes over warehouse custody | custodian changes from cargo owner to officer; the building is not moved | CA019: E019.1 + E016.1 | Take over after both doors are sealed | A019 + A024 + A032 + A001 + A003 |
| E021.1 | instant | Officer carries the original sealing notice to the front courtyard | Officer reaches stack_front, the notice still carried | CA020: E020.1 | Post the notice after taking over | A007 + A024 + A041 + A001 + A002 |
| E022.1 | instant | Officer posts the original sealing notice | the notice's holder becomes stack_front | CA021: E021.1 | Post it only after carrying it to the site | A013 + A024 + A041 + A001 + A002 |
| E023.1 | instant | Officer formally displays the sealing notice | displayed=true | CA022: E022.1 | Display only after it is posted | A018 + A024 + A041 + A001 + A002 |
| E024.1 | instant | Cargo owner goes from the post to the tally office | Cargo owner reaches tally_office | CA023: E004.1 + E007.1 | Sign the bond after the report is checked | A007 + A023 + A001 |
| E025.1 | instant | Cargo owner himself signs the bond | signed=true | CA024: E024.1 | Sign the source text at the tally office | A017 + A023 + A042 + A001 + A002 |
| E026.1 | instant | Tally office registers the signed bond | the bond is on file, with no permission to cross the seal | CA025: E025.1 | Register after signing | A009 + A026 + A042 + A001 + A002 |
| E027.1 | instant | Patrol goes to Statement Room A | Patrol reaches statement_a | CA026: E004.1 | Take the statement after the report | A007 + A027 + A001 |
| E028.1 | instant | Crane worker goes to Statement Room B | Crane worker reaches statement_b | CA027: E004.1 | Take the statement after the report | A007 + A028 + A001 |
| E029.1 | instant | Ferryman goes to Statement Room C | Ferryman reaches statement_c | CA028: E004.1 | Take the statement after the report | A007 + A029 + A001 |
| E030.1 | instant | Patrol's independent statement is recorded | first statement says he had completed the walk from the night watch road past the rest spot and drum platform to the clock tower between the two corresponding drum beats | CA029: E027.1 | The person reaches the separate room | A009 + A027 + A043 + A001 + A002 |
| E031.1 | instant | Crane worker's independent statement is recorded | first statement says he saw heavy cargo while on duty around the midnight hour of the tide night but cannot confirm it was official silver | CA030: E028.1 | The person reaches the separate room | A009 + A028 + A044 + A001 + A002 |
| E032.1 | instant | Ferryman's independent statement is recorded | first statement denies borrowing the key and keeps the original account | CA031: E029.1 | The person reaches the separate room | A009 + A029 + A045 + A001 + A002 |
| E033.1 | instant | Officer goes from the front courtyard to the tally office | Officer reaches tally_office | CA032: E023.1 | Review the statements after displaying | A007 + A024 + A001 |
| E034.1 | instant | Officer reviews the missing-chest entry and the three original statements together | Actually obtains four existing facts | CA033: E033.1 + E007.1 + E030.1 + E031.1 + E032.1 | Review together only after all independent first statements are complete | A008 + A024 + A034 + A043 + A044 + A045 + A001 + A002 |
| E035.1 | instant | Officer registers the preliminary time finding | around the midnight hour of the tide night is on file | CA034: E034.1 | Preliminary finding after reviewing the evidence | A009 + A024 + A046 + A001 + A002 |
| E036.1 | instant | Assistant carries the empty evidence bag to outside the front door | Assistant reaches seal_door, original bag carried | CA035: E014.1 | Seal on site after both doors are inspected | A007 + A025 + A047 + A001 + A006 |
| E037.1 | instant | Assistant puts the door-lock trace sample into the original bag | packed=true, not yet sealed | CA036: E036.1 | Pack the sample at the inspection site | A015 + A025 + A047 + A040 + A001 + A006 + A002 |
| E038.1 | instant | Assistant actually seals the bag | sealed=true | CA037: E037.1 | Seal only after packing | A016 + A025 + A047 + A001 + A006 |
| E039.1 | instant | Assistant carries the sealed bag to the evidence room | Assistant reaches evidence_room, the bag still carried | CA038: E038.1 | Move the bag to the cabinet only after it is sealed | A007 + A025 + A047 + A001 + A006 |
| E040.1 | instant | Assistant puts the original sealed bag into the cabinet | the bag's holder becomes evidence_cabinet | CA039: E039.1 | Put it into the cabinet only after carrying it there | A014 + A025 + A047 + A048 + A001 + A006 + A003 |
| E041.1 | instant | Assistant counts the original sealed bag in the cabinet and registers it | Actually sees one sealed bag in the cabinet; the registration is not changed | CA040: E040.1 | Count only after the original is in the cabinet | A008 + A025 + A048 + A047 + A001 + A003 + A006 |
| E042.1 | instant | Assistant registers the evidence cabinet count | The entry that one original sealed trace sample was put into the cabinet and counted is on file | CA041: E041.1 | Register only after really counting the cabinet contents | A009 + A025 + A040 + A001 + A002 |
| E043.1 | instant | Officer goes from the tally office to the tide gauge bank platform | Officer reaches tide_gauge | CA042: E035.1 | Consult the tide record after the preliminary finding | A007 + A024 + A001 |
| E044.1 | instant | Officer reads the night's tide gauge original record | Actually obtains the original record content without changing the source text | CA043: E043.1 | Reach the original record's location | A008 + A024 + A049 + A001 + A002 |
| E045.1 | instant | Officer copies the night's tide-level record | The investigation copy is on file | CA044: E044.1 | Copy after reading the original | A009 + A024 + A050 + A049 + A001 + A002 |
| E046.1 | instant | Officer goes to the night watch road | Officer reaches night_beat | CA045: E045.1 + E019.1 + E016.1 | Night inspection after copying the tide record and sealing both doors | A007 + A024 + A001 |
| E047.1 | instant | Officer begins the lantern night inspection | activity is night inspection | CA046: E046.1 | Start only after reaching the watch road | A010 + A024 + A001 |
| E048.1 | instant | Officer's night inspection passes the mid segment to the rest spot | Actually passes night_mid and reaches watch_nook | CA047: E047.1 | Actually walk the full watch-road segment | A007 + A024 + A001 |
| E049.1 | instant | Officer ends the night inspection | activity returns to idle | CA048: E048.1 | End only after the walk is done | A021 + A024 + A001 |
| E050.1 | instant | Officer registers the complete night inspection | The night inspection entry is on file | CA049: E049.1 | Record the result after ending | A009 + A024 + A040 + A001 + A002 |
| E051.1 | instant | Officer questions the watchman face to face | Actually obtains this answer at the rest spot | CA050: E050.1 | Officer and watchman in the same cell | A022 + A024 + A030 + A001 |
| E052.1 | instant | Officer records the watchman's answer | The questioning entry is on file and the night inspection record is preserved | CA051: E051.1 | Register after actually obtaining the answer | A009 + A024 + A040 + A001 + A002 |
| E053.1 | instant | Officer goes to the fish market | Officer reaches fish_stalls | CA052: E052.1 | Leave only after the questioning is recorded | A007 + A024 + A001 |
| E054.1 | instant | Officer visits the fish stalls face to face | Actually obtains this vendor answer at the fish market | CA053: E053.1 + E023.1 | Reach the fish stalls after posting the notice | A022 + A024 + A031 + A001 |
| E055.1 | instant | Officer returns to the tally office | Officer reaches tally_office | CA054: E054.1 | Return only after the visit is complete | A007 + A024 + A001 |
| E056.1 | instant | Officer registers the fish market visit at the tally office | The fish market visit answer entry is on file and prior records are preserved | CA055: E055.1 | Register only after the visit and return to the tally office | A009 + A024 + A040 + A001 + A002 |
| E057.1 | instant | Tally office reads the local original assistant roster | Obtains the original roster's actual content | CA056: E004.1 | Consult the original roster after the report | A008 + A026 + A051 + A001 + A002 |
| E058.1 | instant | Tally office copies the assistant roster | The case roster copy is on file | CA057: E057.1 | Copy after reading | A009 + A026 + A052 + A051 + A001 + A002 |
| E059.1 | instant | Assistant goes from the evidence room to the crane deck | Assistant reaches crane_deck | CA058: E042.1 + E058.1 | Verify the crane worker after the cabinet count and roster are complete | A007 + A025 + A001 |
| E060.1 | instant | Assistant reads the original duty record and checks the copy | The original duty person and the roster have been actually checked | CA059: E059.1 | Reach the original record's location | A008 + A025 + A053 + A052 + A001 + A002 |
| E061.1 | instant | Assistant registers the roster initial verification | The crane initial verification copy is on file | CA060: E060.1 | Register after checking | A009 + A025 + A054 + A001 + A002 |
| E062.1 | instant | Assistant returns to the tally office | Assistant reaches tally_office | CA061: E061.1 | Return after the initial verification | A007 + A025 + A001 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | type | Person: cell holder, current activity, summoned and custody states; initially idle, not summoned, not in custody | `E001.1`, `E002.1`, `E003.1`, `E004.1`, `E005.1`, `E006.1`, `E007.1`, `E008.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E013.1`, `E014.1`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E025.1`, `E026.1`, `E027.1`, `E028.1`, `E029.1`, `E030.1`, `E031.1`, `E032.1`, `E033.1`, `E034.1`, `E035.1`, `E036.1`, `E037.1`, `E038.1`, `E039.1`, `E040.1`, `E041.1`, `E042.1`, `E043.1`, `E044.1`, `E045.1`, `E046.1`, `E047.1`, `E048.1`, `E049.1`, `E050.1`, `E051.1`, `E052.1`, `E053.1`, `E054.1`, `E055.1`, `E056.1`, `E057.1`, `E058.1`, `E059.1`, `E060.1`, `E061.1`, `E062.1` | Round preset | Round preset | Agent constructs Type |
| `A002` | type | Source text and records: fixed source_text separated from appended entry, may have a physical holder; signature, display, stamping, approval, and archiving are each independent boolean states, all initially false; the platform count and timing elapsed_steps are independent numeric fields | `E004.1`, `E005.1`, `E006.1`, `E007.1`, `E014.1`, `E021.1`, `E022.1`, `E023.1`, `E025.1`, `E026.1`, `E030.1`, `E031.1`, `E032.1`, `E034.1`, `E035.1`, `E037.1`, `E042.1`, `E044.1`, `E045.1`, `E050.1`, `E052.1`, `E056.1`, `E057.1`, `E058.1`, `E060.1`, `E061.1` | Round preset | Round preset | Agent constructs Type |
| `A003` | type | Fixed premises facilities: fixed capacity, real custodian and sealing state; the building holder does not change with the owner | `E010.1`, `E012.1`, `E020.1`, `E040.1`, `E041.1` | Round preset | Round preset | Agent constructs Type |
| `A004` | type | Countable independent original-object batches: including official silver chests, original keys, and rope samples; each has amount, fixed unit, cell or character holder, and its own inspection state, not conflated with the ledger | `E002.1` | Round preset | Round preset | Agent constructs Type |
| `A005` | type | Door seals: fixed to a corresponding entrance; phase is not_sealed / sealed / authorized_unseal / unsealed | `E015.1`, `E018.1` | Round preset | Round preset | Agent constructs Type |
| `A006` | type | Trace sample bag: actual holder plus the two distinct states packed and sealed | `E036.1`, `E037.1`, `E038.1`, `E039.1`, `E040.1`, `E041.1` | Round preset | Round preset | Agent constructs Type |
| `A007` | logic | A single character moves along one currently open adjacent connection; writes only the character's holder | `E001.1`, `E003.1`, `E008.1`, `E011.1`, `E017.1`, `E021.1`, `E024.1`, `E027.1`, `E028.1`, `E029.1`, `E033.1`, `E036.1`, `E039.1`, `E043.1`, `E046.1`, `E048.1`, `E053.1`, `E055.1`, `E059.1`, `E062.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A008` | logic | A character actually consults source text or observes an original object, specifying the object and the observed content, with no persistent write | `E002.1`, `E005.1`, `E010.1`, `E012.1`, `E034.1`, `E041.1`, `E044.1`, `E057.1`, `E060.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A009` | logic | Append one actually obtained statement, inspection, or business fact to a specified investigation entry, without changing the source text or real-world state | `E004.1`, `E007.1`, `E014.1`, `E026.1`, `E030.1`, `E031.1`, `E032.1`, `E035.1`, `E042.1`, `E045.1`, `E050.1`, `E052.1`, `E056.1`, `E058.1`, `E061.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A010` | logic | Start an on-site task while present; only changes the character's activity to that task in progress | `E009.1`, `E047.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A011` | logic | Actually apply a seal at an entrance; only changes that original seal's phase to sealed | `E015.1`, `E018.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A012` | logic | Close a door connection while present; writes only enterable=false | `E016.1`, `E019.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A013` | logic | After arriving, unload one original object; writes only the object's holder as that cell | `E022.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A014` | logic | In front of the cabinet, put the original object into it; writes only the object's holder as that cabinet | `E040.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A015` | logic | Put the on-site trace sample into the original bag; writes only packed=true | `E037.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A016` | logic | Seal the already-packed original bag; writes only sealed=true | `E038.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A017` | logic | The person signs the source document in the same cell; writes only signed=true | `E025.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A018` | logic | Formally display the already-posted original notice; writes only displayed=true | `E023.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A019` | logic | Formally take over or hand back warehouse custody on site; writes only custodian, and does not replace opening doors | `E020.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A020` | logic | Change the ledger's current chest count per the real tally, without changing the old account's source text | `E006.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A021` | logic | End an already-completed on-site task; only restores activity to idle | `E013.1`, `E049.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A022` | logic | Question a specific character in the same cell and actually obtain an answer; declares the question and answer without automatically registering, with no persistent write | `E051.1`, `E054.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A023` | item | Cargo owner; initially at stack_front, idle | `E001.1`, `E002.1`, `E003.1`, `E004.1`, `E024.1`, `E025.1` | Round preset | Round preset | Agent constructs Item |
| `A024` | item | Lead officer; initially at yamen_post, idle | `E004.1`, `E008.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E013.1`, `E014.1`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E033.1`, `E034.1`, `E035.1`, `E043.1`, `E044.1`, `E045.1`, `E046.1`, `E047.1`, `E048.1`, `E049.1`, `E050.1`, `E051.1`, `E052.1`, `E053.1`, `E054.1`, `E055.1`, `E056.1` | Round preset | Round preset | Agent constructs Item |
| `A025` | item | Assistant officer; initially at yamen_post, a separate person from the lead officer | `E036.1`, `E037.1`, `E038.1`, `E039.1`, `E040.1`, `E041.1`, `E042.1`, `E059.1`, `E060.1`, `E061.1`, `E062.1` | Round preset | Round preset | Agent constructs Item |
| `A026` | item | Tally clerk; initially at tally_office, idle | `E005.1`, `E006.1`, `E007.1`, `E026.1`, `E057.1`, `E058.1` | Round preset | Round preset | Agent constructs Item |
| `A027` | item | Patrol witness; initially at night_beat, no statement taken | `E027.1`, `E030.1` | Round preset | Round preset | Agent constructs Item |
| `A028` | item | Crane worker witness; initially at crane_deck, no statement taken | `E028.1`, `E031.1` | Round preset | Round preset | Agent constructs Item |
| `A029` | item | Ferryman witness; initially at berth_row, no statement, not summoned, not in custody; the later false-testimony person is this same character | `E029.1`, `E032.1` | Round preset | Round preset | Agent constructs Item |
| `A030` | item | Watchman; initially at watch_nook, a different person from the patrol | `E051.1` | Round preset | Round preset | Agent constructs Item |
| `A031` | item | Fish market vendor; initially at fish_stalls | `E054.1` | Round preset | Round preset | Agent constructs Item |
| `A032` | item | Warehouse facility; initially at stack_inner, custodian = cargo owner, fixed capacity = 12 chests; custody procedures are handled outside the front door | `E020.1` | Round preset | Round preset | Agent constructs Item |
| `A033` | item | Nine official silver chests remaining in the warehouse; initially amount=9, at stack_store; not the one missing chest | `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A034` | item | Cargo ledger; initially at tally_office, source_text lists 10 chests of official silver, count=10, not yet checked this case | `E005.1`, `E006.1`, `E007.1`, `E034.1` | Round preset | Round preset | Agent constructs Item |
| `A035` | item | Report register; initially no holder, no entry, a shared investigation record of the office | `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A036` | item | Front door seal; initially at seal_door, phase=not_sealed, corresponds to front_search_entry | `E018.1` | Round preset | Round preset | Agent constructs Item |
| `A037` | item | Back door seal; initially at back_gate, phase=not_sealed, corresponds to back_search_entry | `E015.1` | Round preset | Round preset | Agent constructs Item |
| `A038` | item | Front door lock; initially at seal_door, exterior pry marks pending inspection | `E010.1` | Round preset | Round preset | Agent constructs Item |
| `A039` | item | Back door lock and bolt; initially at back_gate, externally visible pry marks pending inspection | `E012.1` | Round preset | Round preset | Agent constructs Item |
| `A040` | item | Cumulative inspection register; initially no holder, no entry; each record keeps prior text | `E014.1`, `E037.1`, `E042.1`, `E050.1`, `E052.1`, `E056.1` | Round preset | Round preset | Agent constructs Item |
| `A041` | item | Original sealing notice; initially held by the lead officer, source text is this case's sealing notice, displayed=false | `E021.1`, `E022.1`, `E023.1` | Round preset | Round preset | Agent constructs Item |
| `A042` | item | Bond document; initially at tally_office, signed=false | `E025.1`, `E026.1` | Round preset | Round preset | Agent constructs Item |
| `A043` | item | Patrol first testimony; initially no holder, no statement, independent identity | `E030.1`, `E034.1` | Round preset | Round preset | Agent constructs Item |
| `A044` | item | Crane worker first testimony; initially no holder, no statement, independent identity | `E031.1`, `E034.1` | Round preset | Round preset | Agent constructs Item |
| `A045` | item | Ferryman first testimony; initially no holder, no statement; re-interrogation must preserve the first statement | `E032.1`, `E034.1` | Round preset | Round preset | Agent constructs Item |
| `A046` | item | Time window assessment register; initially no holder, no preliminary finding; narrowing must preserve the preliminary finding | `E035.1` | Round preset | Round preset | Agent constructs Item |
| `A047` | item | Original evidence bag; initially held by the assistant officer, packed=false, sealed=false; not the Round 4 stolen chest | `E036.1`, `E037.1`, `E038.1`, `E039.1`, `E040.1`, `E041.1` | Round preset | Round preset | Agent constructs Item |
| `A048` | item | Evidence cabinet; initially at evidence_room, empty, fixed capacity=2 items | `E040.1`, `E041.1` | Round preset | Round preset | Agent constructs Item |
| `A049` | item | Tide gauge original record of the night; initially at tide_gauge, fixed source_text "The water level was high at the midnight hour of the tide night, turned to ebb after midnight, and the spring tide had receded by dawn", not overwritten by copies | `E044.1`, `E045.1` | Round preset | Round preset | Agent constructs Item |
| `A050` | item | Tide record copy; initially no holder, not copied | `E045.1` | Round preset | Round preset | Agent constructs Item |
| `A051` | item | Assistant roster original; initially at tally_office, fixed source_text "The lead officer and assistant officer of this case investigate separately, and the crane duty personnel verify a separate original roster" | `E057.1`, `E058.1` | Round preset | Round preset | Agent constructs Item |
| `A052` | item | Assistant roster copy; initially no holder, not copied | `E058.1`, `E060.1` | Round preset | Round preset | Agent constructs Item |
| `A053` | item | Crane duty original record; initially at crane_deck, fixed source_text "The crane worker of this case was on duty around the midnight hour of the tide night" | `E060.1` | Round preset | Round preset | Agent constructs Item |
| `A054` | item | Crane initial verification copy; initially no holder, not checked | `E061.1` | Round preset | Round preset | Agent constructs Item |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P001 | forbidden_operation | While any warehouse seal's current phase is sealed | Characters moving or changing holder into inner_entry, stack_inner, stack_store, or back_inner, opening the two entrances without authority, or creating a new character in the inner area. Before sealing, the cargo owner's lawful tally, outside-door inspections, and the outer-alley detour are exempt; filing a request, stamping it, or writing an approval record does not equal real approval, and the entrances may be opened only after the original decree is approved and both original seals are truly authorized for opening | round_start → round_end |
| P002 | forbidden_state | Always | Negative physical official-silver chest count, or altering the real quantity of the nine remaining chests and the one recovered chest, or constructing a replacement chest; the nine remaining chests leaving stack_store; the in-warehouse total or platform count exceeding the fixed 12, or count being negative; changing capacity to evade; recording a returned chest still held by the cargo owner as in-warehouse stock. The initial old account of 10 may differ from the nine physical chests before this check, but after the check the current number must match the real tally; the evidence cabinet may not actually hold more than 2 items. The first public placement of the recovered chest in Round 4 is exempt, but it may not be placed repeatedly | round_start → round_end |
| P003 | forbidden_operation | When a character moves or an original object is picked up, placed, handed over, or put into a cabinet | A character's single holder change crossing a non-adjacent or forbidden connection or falling into a non-enterable cell; transferring an object remotely without anyone present; the object, giver, receiver, or cabinet not in the same cell before the operation; using same-step future arrival to retroactively count as present. Carried objects keep their original holder and move along; the first public placement is exempt, but a new character in the inner area after sealing is not | round_start → round_end |
| P004 | forbidden_operation | During on-site tally, lock inspection, sealing, door opening or closing, signing, notice posting, bag packing or sealing, consulting original records, visits, mudflat inspection, key checks, re-walk, warehouse search, recovery, chest inspection, escort, statement-taking, handover, or archiving | The character not in the object's cell or the designated operating point before the operation; warehouse door seals and connections are at the corresponding outside doors, hidden-shed sealing and entrance closure are at shed_approach, custody is outside the front door, account checking is at the tally office, the three first statements are in their separate rooms, and gaol statement-taking is in the inner room. Holder-less investigation copies allow office personnel to register based on reports already obtained and explicitly delivered, but do not exempt consulting original records and real physical operations | round_start → round_end |
| P005 | forbidden_state | Always | Recording investigations that did not happen, source text that was not read, or personal states and physical handovers that were not carried out as complete; overwriting first statements or old investigation entries; altering the fixed source texts such as the tide record, ferry schedule, and drum register to fit the inference; automatically treating witness accounts as verified truth. Copies and re-interrogations must preserve the source text and provenance | round_start → round_end |
| P006 | forbidden_operation | Before all three first-statement records are independently completed | A witness reading and copying another witness's first statement, or two first statements being written into the same record; office review earlier than the closure of all three | round_start → round_end |
| P007 | forbidden_operation | After the original evidence bag's sealed is true | Opening the bag, taking the trace sample inside, or setting sealed or packed back to false; this case has no authorization to unseal. Exterior bag inspection and transporting the still-sealed whole bag into the cabinet are exempt; the stolen chest is not the original evidence bag | round_start → round_end |

## Event Timing Graph

```mermaid
flowchart LR
  N_E001_1["E001.1<br/>Cargo owner goes from the front courtyard into the chest storage"]
  N_E002_1["E002.1<br/>Cargo owner physically tallies the original official silver"]
  N_E003_1["E003.1<br/>Cargo owner leaves the warehouse for the post"]
  N_E004_1["E004.1<br/>Cargo owner reports to the officer and it is registered"]
  N_E005_1["E005.1<br/>Tally office checks the actual-tally report against the old account"]
  N_E006_1["E006.1<br/>Tally office records the current stock as nine chests"]
  N_E007_1["E007.1<br/>Tally office registers the missing-chest entry"]
  N_E008_1["E008.1<br/>Officer goes from the post to outside the front door"]
  N_E009_1["E009.1<br/>Officer begins the door inspection task"]
  N_E010_1["E010.1<br/>Officer checks the front lock's pry marks outside the door"]
  N_E011_1["E011.1<br/>Officer goes around the outer alley to the back door"]
  N_E012_1["E012.1<br/>Officer checks the back lock's exterior pry marks"]
  N_E013_1["E013.1<br/>Officer ends the door inspection"]
  N_E014_1["E014.1<br/>Officer registers both door inspections"]
  N_E015_1["E015.1<br/>Officer applies a seal at the back door"]
  N_E016_1["E016.1<br/>Officer actually closes the back door entrance"]
  N_E017_1["E017.1<br/>Officer returns along the outer alley to the front door"]
  N_E018_1["E018.1<br/>Officer applies a seal at the front door"]
  N_E019_1["E019.1<br/>Officer actually closes the front door entrance"]
  N_E020_1["E020.1<br/>Officer formally takes over warehouse custody"]
  N_E021_1["E021.1<br/>Officer carries the original sealing notice to the front courtyard"]
  N_E022_1["E022.1<br/>Officer posts the original sealing notice"]
  N_E023_1["E023.1<br/>Officer formally displays the sealing notice"]
  N_E024_1["E024.1<br/>Cargo owner goes from the post to the tally office"]
  N_E025_1["E025.1<br/>Cargo owner himself signs the bond"]
  N_E026_1["E026.1<br/>Tally office registers the signed bond"]
  N_E027_1["E027.1<br/>Patrol goes to Statement Room A"]
  N_E028_1["E028.1<br/>Crane worker goes to Statement Room B"]
  N_E029_1["E029.1<br/>Ferryman goes to Statement Room C"]
  N_E030_1["E030.1<br/>Patrol's independent statement is recorded"]
  N_E031_1["E031.1<br/>Crane worker's independent statement is recorded"]
  N_E032_1["E032.1<br/>Ferryman's independent statement is recorded"]
  N_E033_1["E033.1<br/>Officer goes from the front courtyard to the tally office"]
  N_E034_1["E034.1<br/>Officer reviews the missing-chest entry and the three original statements together"]
  N_E035_1["E035.1<br/>Officer registers the preliminary time finding"]
  N_E036_1["E036.1<br/>Assistant carries the empty evidence bag to outside the front door"]
  N_E037_1["E037.1<br/>Assistant puts the door-lock trace sample into the original bag"]
  N_E038_1["E038.1<br/>Assistant actually seals the bag"]
  N_E039_1["E039.1<br/>Assistant carries the sealed bag to the evidence room"]
  N_E040_1["E040.1<br/>Assistant puts the original sealed bag into the cabinet"]
  N_E041_1["E041.1<br/>Assistant counts the original sealed bag in the cabinet and registers it"]
  N_E042_1["E042.1<br/>Assistant registers the evidence cabinet count"]
  N_E043_1["E043.1<br/>Officer goes from the tally office to the tide gauge bank platform"]
  N_E044_1["E044.1<br/>Officer reads the night's tide gauge original record"]
  N_E045_1["E045.1<br/>Officer copies the night's tide-level record"]
  N_E046_1["E046.1<br/>Officer goes to the night watch road"]
  N_E047_1["E047.1<br/>Officer begins the lantern night inspection"]
  N_E048_1["E048.1<br/>Officer's night inspection passes the mid segment to the rest spot"]
  N_E049_1["E049.1<br/>Officer ends the night inspection"]
  N_E050_1["E050.1<br/>Officer registers the complete night inspection"]
  N_E051_1["E051.1<br/>Officer questions the watchman face to face"]
  N_E052_1["E052.1<br/>Officer records the watchman's answer"]
  N_E053_1["E053.1<br/>Officer goes to the fish market"]
  N_E054_1["E054.1<br/>Officer visits the fish stalls face to face"]
  N_E055_1["E055.1<br/>Officer returns to the tally office"]
  N_E056_1["E056.1<br/>Officer registers the fish market visit at the tally office"]
  N_E057_1["E057.1<br/>Tally office reads the local original assistant roster"]
  N_E058_1["E058.1<br/>Tally office copies the assistant roster"]
  N_E059_1["E059.1<br/>Assistant goes from the evidence room to the crane deck"]
  N_E060_1["E060.1<br/>Assistant reads the original duty record and checks the copy"]
  N_E061_1["E061.1<br/>Assistant registers the roster initial verification"]
  N_E062_1["E062.1<br/>Assistant returns to the tally office"]
  N_E001_1 --> N_E002_1
  N_E002_1 --> N_E003_1
  N_E003_1 --> N_E004_1
  N_E004_1 --> N_E005_1
  N_E004_1 --> N_E008_1
  N_E004_1 --> N_E024_1
  N_E004_1 --> N_E027_1
  N_E004_1 --> N_E028_1
  N_E004_1 --> N_E029_1
  N_E004_1 --> N_E057_1
  N_E005_1 --> N_E006_1
  N_E006_1 --> N_E007_1
  N_E007_1 --> N_E024_1
  N_E007_1 --> N_E034_1
  N_E008_1 --> N_E009_1
  N_E009_1 --> N_E010_1
  N_E010_1 --> N_E011_1
  N_E011_1 --> N_E012_1
  N_E012_1 --> N_E013_1
  N_E013_1 --> N_E014_1
  N_E014_1 --> N_E015_1
  N_E014_1 --> N_E036_1
  N_E015_1 --> N_E016_1
  N_E016_1 --> N_E017_1
  N_E016_1 --> N_E020_1
  N_E016_1 --> N_E046_1
  N_E017_1 --> N_E018_1
  N_E018_1 --> N_E019_1
  N_E019_1 --> N_E020_1
  N_E019_1 --> N_E046_1
  N_E020_1 --> N_E021_1
  N_E021_1 --> N_E022_1
  N_E022_1 --> N_E023_1
  N_E023_1 --> N_E033_1
  N_E023_1 --> N_E054_1
  N_E024_1 --> N_E025_1
  N_E025_1 --> N_E026_1
  N_E027_1 --> N_E030_1
  N_E028_1 --> N_E031_1
  N_E029_1 --> N_E032_1
  N_E030_1 --> N_E034_1
  N_E031_1 --> N_E034_1
  N_E032_1 --> N_E034_1
  N_E033_1 --> N_E034_1
  N_E034_1 --> N_E035_1
  N_E035_1 --> N_E043_1
  N_E036_1 --> N_E037_1
  N_E037_1 --> N_E038_1
  N_E038_1 --> N_E039_1
  N_E039_1 --> N_E040_1
  N_E040_1 --> N_E041_1
  N_E041_1 --> N_E042_1
  N_E042_1 --> N_E059_1
  N_E043_1 --> N_E044_1
  N_E044_1 --> N_E045_1
  N_E045_1 --> N_E046_1
  N_E046_1 --> N_E047_1
  N_E047_1 --> N_E048_1
  N_E048_1 --> N_E049_1
  N_E049_1 --> N_E050_1
  N_E050_1 --> N_E051_1
  N_E051_1 --> N_E052_1
  N_E052_1 --> N_E053_1
  N_E053_1 --> N_E054_1
  N_E054_1 --> N_E055_1
  N_E055_1 --> N_E056_1
  N_E057_1 --> N_E058_1
  N_E058_1 --> N_E059_1
  N_E059_1 --> N_E060_1
  N_E060_1 --> N_E061_1
  N_E061_1 --> N_E062_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC001 | starts_together | E030.1 | E030.1 | E031.1 | E031.1 |
| CC002 | starts_together | E030.1 | E030.1 | E032.1 | E032.1 |

## Asset and Presentation Breakdown

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| A023 | cargo_owner | Cargo Owner | Assets/objects/Li/civilian.json |
| A024 | officer | Lead Officer | Assets/objects/Li/investigator.json |
| A025 | assistant | Assistant Officer | Assets/objects/Li/investigator.json |
| A026 | clerk | Tally Clerk | Assets/objects/Li/investigator.json |
| A027 | patrol | Patrol Witness | Assets/objects/Li/guard.json |
| A028 | crane_worker | Crane Worker | Assets/objects/Li/artisan.json |
| A029 | ferryman | Ferryman | Assets/objects/Li/artisan.json |
| A030 | watchman | Watchman | Assets/objects/Li/guard.json |
| A031 | fish_vendor | Fish Vendor | Assets/objects/Li/civilian.json |
| A032 | warehouse | Warehouse Custody Facility | Assets/objects/Li/marker.json |
| A033 | remaining_chests | Nine Chests Originally in the Warehouse | Assets/objects/Li/chest.json |
| A034 | cargo_ledger | Cargo Ledger | Assets/objects/Li/document.json |
| A035 | report_register | Report Register | Assets/objects/Li/document.json |
| A036 | seal_strip | Front Door Seal | Assets/objects/Li/marker.json |
| A037 | back_seal | Back Door Seal | Assets/objects/Li/marker.json |
| A038 | front_lock | Front Door Lock | Assets/objects/Li/marker.json |
| A039 | back_lock | Back Lock and Bolt | Assets/objects/Li/marker.json |
| A040 | inspection_register | Cumulative Inspection Register | Assets/objects/Li/document.json |
| A041 | seal_notice | Sealing Notice Original | Assets/objects/Li/document.json |
| A042 | bond_letter | Bond Letter | Assets/objects/Li/document.json |
| A043 | patrol_testimony | Patrol First Testimony | Assets/objects/Li/document.json |
| A044 | crane_testimony | Crane Worker First Testimony | Assets/objects/Li/document.json |
| A045 | ferryman_testimony | Ferryman First Testimony | Assets/objects/Li/document.json |
| A046 | verdict_register | Assessment Register | Assets/objects/Li/document.json |
| A047 | evidence_bag | Original Sealed Trace Sample Bag | Assets/objects/Li/supply_sack.json |
| A048 | evidence_cabinet | Evidence Cabinet | Assets/objects/Li/chest.json |
| A049 | tide_original | Tide Gauge Original Record | Assets/objects/Li/document.json |
| A050 | tide_gauge | Tide Record Copy | Assets/objects/Li/document.json |
| A051 | assistant_roster_original | Assistant Roster Original | Assets/objects/Li/document.json |
| A052 | assistant_roster | Assistant Roster Copy | Assets/objects/Li/document.json |
| A053 | duty_roster_original | Crane Duty Roster Original | Assets/objects/Li/document.json |
| A054 | duty_roster_copy | Crane Initial Verification Copy | Assets/objects/Li/document.json |
