# Round 3 Detail

## Round Input

> # Round 3: The False Testimony Exposed
>
> Once the key register had been checked, the officer went from the tally office to the key cabinet room to begin the trace: he actually read the original register showing that the second key had been lent out three days before the tide night and copied it into the file; he then went to the lending shop to consult the original signed slip, and the signer was none other than the ferryman; the original slip was kept and an investigation copy was recorded separately. Meanwhile, the assistant officer ended the previous night's post duty and began re-walking the patrol route: from the night watch road through the mid segment to the watchman's rest spot, then past the drum approach road and the drum platform along the clock tower lower road to the clock tower. The timing ended only after the walk was actually completed; the actual elapsed time was recorded in the timing register and did not match the time previously verified from the drum register, and the contradiction entry was recorded. The original lending slip also did not match the ferryman's denial of borrowing the key, and the lending contradiction was recorded. The officer returned to the key cabinet room to question the key keeper face to face, then returned to the tally office; the assistant officer also brought the re-walk result back to the tally office.
>
> Only after both contradictions were complete did the officer review the ferryman's first statement and re-interrogation together with the copies of the two pieces of original evidence, and register the contradiction clauses regarding the false testimony. The officer wrote out the original summons ticket, went to Statement Room C, and handed it to the ferryman; the ferryman accepted the summons and actually went to the court ground; after arriving, the officer recorded his appearance, and he was not yet formally taken into custody. The assistant officer separately wrote a warehouse-search request at the tally office, carried the original petition to the court ground, and the approving magistrate stamped it on site, formally submitting the petition; after reviewing it, the approving magistrate issued the original decree, the real approval state was established, and the decree was then handed to the assistant officer.
>
> Carrying the decree to outside the front and back doors, the assistant officer changed both seals to authorized_unseal and then actually opened the back door and the front door; the warehouse may not be searched before approval, and one may not pass through a door that has not actually been opened. The original evidence bag stayed sealed throughout; examining its exterior is allowed, opening the bag is not. The officer went from the court ground to the front door, and only after authorization and actual opening were both in place did he enter for the second search: first checking the water trace on the inner platform, then the chest storage; the register was written only after the search actually ended. The water trace matched the mud color of the riverbank, and the hiding clue pointed to the ferry mudflat; the obtained clue was then compared with the recorded rope trace, and after the records were complete the officer exited to outside the front door. The tide record, ferry schedule, and drum register were not altered by anyone; the ledger records no negative numbers and does not exceed warehouse capacity.

## Events, Structural Availability, and Contradiction Probes

Inherits the previous round. The lending trace and the route re-walk are two people's independent intervals and must actually overlap; the start and end each leave a real work state, and the timing comes from the records of the re-walk's actual start, walk, and end rather than an arbitrarily filled time. Author's timing convention: in this case one investigation short time-mark corresponds to one Step; the original drum record allows five short time-marks, but the actual route contains six adjacent walking segments, so together with the independent start and end it must exceed five. This is the author's definition of the timing criterion and does not write a Step or algorithm into the Input. Extra waiting that does not violate the case is allowed; walking less of the route or fabricating the timing is not.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E115` | Officer goes from the tally office to the key cabinet room | `E115.1` | `E115.1` → `E115.1` |
| `E116` | Officer begins the lending-chain trace | `E116.1` → `E116.2` | `E116.1` → `E116.2` |
| `E117` | Officer reads the key cabinet original register | `E117.1` | `E117.1` → `E117.1` |
| `E118` | Officer copies the key cabinet loan record | `E118.1` | `E118.1` → `E118.1` |
| `E119` | Officer goes from the key cabinet room to the lending shop | `E119.1` | `E119.1` → `E119.1` |
| `E120` | Officer consults the original signed slip | `E120.1` | `E120.1` → `E120.1` |
| `E121` | Officer copies the original signed slip | `E121.1` | `E121.1` → `E121.1` |
| `E122` | Assistant ends the previous night's post duty | `E122.1` | `E122.1` → `E122.1` |
| `E123` | Assistant begins the re-walk timing on the night watch road | `E123.1` → `E123.2` | `E123.1` → `E123.2` |
| `E124` | Assistant follows the watch-road mid segment to the rest spot | `E124.1` | `E124.1` → `E124.1` |
| `E125` | Assistant follows the drum approach road to the drum platform | `E125.1` | `E125.1` → `E125.1` |
| `E126` | Assistant goes via the clock tower lower road to the clock tower | `E126.1` | `E126.1` → `E126.1` |
| `E127` | Assistant records the actual elapsed steps of the re-walk | `E127.1` | `E127.1` → `E127.1` |
| `E128` | Assistant registers the re-walk elapsed time and route | `E128.1` | `E128.1` → `E128.1` |
| `E129` | Officer compares the lending signature with the ferryman's statement | `E129.1` | `E129.1` → `E129.1` |
| `E130` | Officer registers the lending contradiction | `E130.1` | `E130.1` → `E130.1` |
| `E131` | Assistant compares the actual elapsed time with the drum verification copy | `E131.1` | `E131.1` → `E131.1` |
| `E132` | Assistant registers the time contradiction | `E132.1` | `E132.1` → `E132.1` |
| `E133` | Officer returns to the key cabinet room | `E133.1` | `E133.1` → `E133.1` |
| `E134` | Officer questions the key keeper face to face and records it | `E134.1` | `E134.1` → `E134.1` |
| `E135` | Officer records the key keeper's answer | `E135.1` | `E135.1` → `E135.1` |
| `E136` | Officer returns to the tally office | `E136.1` | `E136.1` → `E136.1` |
| `E137` | Assistant returns to the tally office | `E137.1` | `E137.1` → `E137.1` |
| `E138` | Officer compares the ferryman's two statements and the two contradictions together | `E138.1` | `E138.1` → `E138.1` |
| `E139` | Officer registers the false-testimony contradiction clauses | `E139.1` | `E139.1` → `E139.1` |
| `E140` | Officer writes out the original summons ticket | `E140.1` | `E140.1` → `E140.1` |
| `E141` | Officer picks up the original summons ticket | `E141.1` | `E141.1` → `E141.1` |
| `E142` | Officer carries the original ticket to Statement Room C | `E142.1` | `E142.1` → `E142.1` |
| `E143` | Officer hands the original ticket to the ferryman | `E143.1` | `E143.1` → `E143.1` |
| `E144` | Ferryman actually accepts the summons | `E144.1` | `E144.1` → `E144.1` |
| `E145` | Ferryman goes to the court ground | `E145.1` | `E145.1` → `E145.1` |
| `E146` | Officer goes to the court ground | `E146.1` | `E146.1` → `E146.1` |
| `E147` | Officer registers the ferryman's actual appearance | `E147.1` | `E147.1` → `E147.1` |
| `E148` | Assistant writes the search request at the tally office | `E148.1` | `E148.1` → `E148.1` |
| `E149` | Assistant picks up the original request | `E149.1` | `E149.1` → `E149.1` |
| `E150` | Assistant carries the request to the court ground | `E150.1` | `E150.1` → `E150.1` |
| `E151` | Approving magistrate stamps the petition on site | `E151.1` | `E151.1` → `E151.1` |
| `E152` | Assistant submits the stamped original petition to the approving magistrate | `E152.1` | `E152.1` → `E152.1` |
| `E153` | Approving magistrate reviews the original request | `E153.1` | `E153.1` → `E153.1` |
| `E154` | Approving magistrate formally approves the second warehouse search | `E154.1` | `E154.1` → `E154.1` |
| `E155` | Approving magistrate hands the original decree to the assistant | `E155.1` | `E155.1` → `E155.1` |
| `E156` | Assistant carries the decree to outside the front door | `E156.1` | `E156.1` → `E156.1` |
| `E157` | Assistant opens the front seal per the decree | `E157.1` | `E157.1` → `E157.1` |
| `E158` | Assistant goes along the outer alley to the back door | `E158.1` | `E158.1` → `E158.1` |
| `E159` | Assistant opens the back seal per the decree | `E159.1` | `E159.1` → `E159.1` |
| `E160` | Assistant actually opens the back door entrance | `E160.1` | `E160.1` → `E160.1` |
| `E161` | Assistant returns along the outer alley to the front door | `E161.1` | `E161.1` → `E161.1` |
| `E162` | Assistant actually opens the front door entrance | `E162.1` | `E162.1` → `E162.1` |
| `E163` | Officer goes from the court ground to outside the front door | `E163.1` | `E163.1` → `E163.1` |
| `E164` | Officer passes through the opened front door to the inner platform | `E164.1` | `E164.1` → `E164.1` |
| `E165` | Officer begins the second warehouse search | `E165.1` | `E165.1` → `E165.1` |
| `E166` | Officer checks the real water trace on the platform | `E166.1` | `E166.1` → `E166.1` |
| `E167` | Officer searches to the chest storage | `E167.1` | `E167.1` → `E167.1` |
| `E168` | Officer checks the hiding clue at the chest storage | `E168.1` | `E168.1` → `E168.1` |
| `E169` | Officer ends the second warehouse search | `E169.1` | `E169.1` → `E169.1` |
| `E170` | Officer registers the search result | `E170.1` | `E170.1` → `E170.1` |
| `E171` | Officer records the hiding-point clue map | `E171.1` | `E171.1` → `E171.1` |
| `E172` | Officer compares the water trace, mud color, and rope-trace records together | `E172.1` | `E172.1` → `E172.1` |
| `E173` | Officer registers the water-trace mud-color comparison | `E173.1` | `E173.1` → `E173.1` |
| `E174` | Officer exits the warehouse to outside the front door | `E174.1` | `E174.1` → `E174.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E115.1 | instant | Officer goes from the tally office to the key cabinet room | Officer reaches key_closet | CA114: E113.1 + E093.1 | Actually go to investigate after checking the keys | A007 + A024 + A001 |
| E116.1 | start | Officer begins the lending-chain trace | activity is key investigation | CA115: E115.1 | Start only after reaching the key cabinet room | A010 + A024 + A001 |
| E117.1 | instant | Officer reads the key cabinet original register | Actually reads that the second key was lent out three days before the tide night | CA116: E116.1 | Consult the original register on site | A008 + A024 + A084 + A001 + A002 |
| E118.1 | instant | Officer copies the key cabinet loan record | The key cabinet investigation copy is on file | CA117: E117.1 | Copy after actually reading | A009 + A024 + A085 + A001 + A002 |
| E119.1 | instant | Officer goes from the key cabinet room to the lending shop | Officer reaches borrow_office | CA118: E118.1 | Continue the trace per the loan record | A007 + A024 + A001 |
| E120.1 | instant | Officer consults the original signed slip | Actually sees the signer is the ferryman, without changing the source text | CA119: E119.1 | Reach the original slip's location | A008 + A024 + A086 + A001 + A002 |
| E121.1 | instant | Officer copies the original signed slip | The key-lending signature investigation copy is on file | CA120: E120.1 | Copy after actually reading | A009 + A024 + A087 + A001 + A002 |
| E116.2 | end | Officer ends the lending-chain on-site trace | activity returns to idle | CA121: E121.1 | End this line of investigation after the original slip is obtained | A021 + A024 + A001 |
| E122.1 | instant | Assistant ends the previous night's post duty | activity returns to idle from setting up the night watch | CA122: E099.1 | The original post work must end before the re-walk | A021 + A025 + A001 |
| E123.1 | start | Assistant begins the re-walk timing on the night watch road | activity is re-walk timing, starting point night_beat | CA123: E122.1 + E071.1 | The drum was checked and the original post ended | A010 + A025 + A001 |
| E124.1 | instant | Assistant follows the watch-road mid segment to the rest spot | Actually passes night_mid and reaches watch_nook | CA124: E123.1 | Actually re-walk from the starting point | A007 + A025 + A001 |
| E125.1 | instant | Assistant follows the drum approach road to the drum platform | Actually passes drum_entry and reaches drum_bench | CA125: E124.1 | Continue along the original patrol route | A007 + A025 + A001 |
| E126.1 | instant | Assistant goes via the clock tower lower road to the clock tower | Actually passes tower_lane and reaches clock_tower | CA126: E125.1 | Complete the route to the end point | A007 + A025 + A001 |
| E123.2 | end | Assistant ends the re-walk at the clock tower | activity returns to idle | CA127: E126.1 | Stop the timing after actually walking the whole route | A021 + A025 + A001 |
| E127.1 | instant | Assistant records the actual elapsed steps of the re-walk | elapsed_steps is the actual Step difference from this start to end in the Log, covering at least six walking segments | CA128: E123.2 | Do not use a pre-filled result instead of timing | A083 + A025 + A089 + A001 + A002 |
| E128.1 | instant | Assistant registers the re-walk elapsed time and route | The timing text is on file and consistent with elapsed_steps | CA129: E127.1 | Register the text after the value is actually recorded | A009 + A025 + A089 + A001 + A002 |
| E129.1 | instant | Officer compares the lending signature with the ferryman's statement | Actually compares the signed original slip and the first statement denying the borrowing | CA130: E116.2 + E032.1 | Compare only after both the original slip and original statement are complete | A008 + A024 + A086 + A045 + A001 + A002 |
| E130.1 | instant | Officer registers the lending contradiction | The ferryman's denial of borrowing the key conflicting with the original signature is on file | CA131: E129.1 | Establish the contradiction after the real comparison | A009 + A024 + A090 + A001 + A002 |
| E131.1 | instant | Assistant compares the actual elapsed time with the drum verification copy | The actual elapsed time exceeds the original five short time-marks between the two drum beats, so the patrol's claim of completing the whole route within that interval does not hold | CA132: E128.1 + E071.1 | Both sources are actually obtained | A008 + A025 + A089 + A061 + A043 + A001 + A002 |
| E132.1 | instant | Assistant registers the time contradiction | The time contradiction is appended on file and the lending contradiction is preserved | CA133: E131.1 | Establish the contradiction after the real comparison | A009 + A025 + A090 + A001 + A002 |
| E133.1 | instant | Officer returns to the key cabinet room | Officer reaches key_closet | CA134: E130.1 | Question the man after the key-borrowing contradiction holds | A007 + A024 + A001 |
| E134.1 | instant | Officer questions the key keeper face to face | Actually obtains the key keeper's answer about the lending | CA135: E133.1 | Both parties are in the key cabinet room | A022 + A024 + A088 + A001 |
| E135.1 | instant | Officer records the key keeper's answer | The key keeper's questioning entry is on file | CA136: E134.1 | Register after actually obtaining the answer | A009 + A024 + A040 + A001 + A002 |
| E136.1 | instant | Officer returns to the tally office | Officer reaches tally_office | CA137: E135.1 | Return to the meeting point after the questioning is recorded | A007 + A024 + A001 |
| E137.1 | instant | Assistant returns to the tally office | Assistant reaches tally_office | CA138: E132.1 | Return only after the elapsed-time comparison | A007 + A025 + A001 |
| E138.1 | instant | Officer compares the ferryman's two statements and the two contradictions together | The first statement, re-interrogation, key-lending original evidence, and time problem are actually reviewed together | CA139: E136.1 + E137.1 + E130.1 + E132.1 + E096.1 | Formally compare after both lines' results are ready | A008 + A024 + A045 + A087 + A089 + A090 + A001 + A002 |
| E139.1 | instant | Officer registers the false-testimony contradiction clauses | The comparison clauses are appended into a document | CA140: E138.1 | Draft the document after the joint comparison | A009 + A024 + A090 + A001 + A002 |
| E140.1 | instant | Officer writes out the original summons ticket | The original ticket states the ferryman should appear at the court ground, not yet delivered | CA141: E139.1 | Summon only after the contradiction document is drafted | A009 + A024 + A091 + A001 + A002 |
| E141.1 | instant | Officer picks up the original summons ticket | the ticket's holder becomes the officer | CA142: E140.1 | Carry out the original ticket only after writing it | A077 + A024 + A091 + A001 + A002 |
| E142.1 | instant | Officer carries the original ticket to Statement Room C | Officer reaches statement_c | CA143: E141.1 | Actually carry the original ticket before the person | A007 + A024 + A091 + A001 + A002 |
| E143.1 | instant | Officer hands the original ticket to the ferryman | the ticket's holder changes from the officer to the ferryman | CA144: E142.1 | Hand the ticket over with both present | A077 + A024 + A029 + A091 + A001 + A002 |
| E144.1 | instant | Ferryman actually accepts the summons | summoned=true, not equal to appearing or being in custody | CA145: E143.1 | Accept the summons after receiving the original ticket | A082 + A029 + A091 + A001 + A002 |
| E145.1 | instant | Ferryman goes to the court ground | Ferryman reaches court_yard | CA146: E144.1 | Actually reach the appearance place after the summons | A007 + A029 + A001 |
| E146.1 | instant | Officer goes to the court ground | Officer reaches court_yard | CA147: E144.1 | Go to the court after delivering the summons | A007 + A024 + A001 |
| E147.1 | instant | Officer registers the ferryman's actual appearance | The appearance fact is on file, not yet formally in custody | CA148: E145.1 + E146.1 | Both people are indeed present | A009 + A024 + A029 + A091 + A001 + A002 |
| E148.1 | instant | Assistant writes the search request at the tally office | The original request is drafted, not yet approved | CA149: E139.1 | Request after the contradiction document is drafted | A009 + A025 + A092 + A001 + A002 |
| E149.1 | instant | Assistant picks up the original request | the request's holder becomes the assistant | CA150: E148.1 | Carry the original document for submission after drafting | A077 + A025 + A092 + A001 + A002 |
| E150.1 | instant | Assistant carries the request to the court ground | Assistant reaches court_yard, the original document carried | CA151: E149.1 | Personally carry the original petition to the approval place | A007 + A025 + A092 + A001 + A002 |
| E151.1 | instant | Approving magistrate stamps the petition on site | the original request's stamped=true | CA152: E150.1 | Approving magistrate and the original document in the same cell | A078 + A094 + A092 + A001 + A002 |
| E152.1 | instant | Assistant submits the stamped original petition to the approving magistrate | the request's holder becomes the approving magistrate | CA153: E151.1 | Submit formally after stamping | A077 + A025 + A094 + A092 + A001 + A002 |
| E153.1 | instant | Approving magistrate reviews the original request | Actually reviews this case's complete stamped petition | CA154: E152.1 | Review after receiving the original document | A008 + A094 + A092 + A001 + A002 |
| E154.1 | instant | Approving magistrate formally approves the second warehouse search | the original decree's approved=true, without changing doors or seals | CA155: E153.1 | Truly approve only after reviewing | A079 + A094 + A093 + A001 + A002 |
| E155.1 | instant | Approving magistrate hands the original decree to the assistant | the original decree's holder becomes the assistant | CA156: E154.1 | Hand out the original document after approval | A077 + A094 + A025 + A093 + A001 + A002 |
| E156.1 | instant | Assistant carries the decree to outside the front door | Assistant reaches seal_door | CA157: E155.1 | Actually carry the decree to unseal | A007 + A025 + A093 + A001 + A002 |
| E157.1 | instant | Assistant opens the front seal per the decree | the front seal's phase becomes authorized_unseal; the door connection is still closed | CA158: E156.1 | The original decree and the operator are at the front door | A080 + A025 + A093 + A036 + A001 + A002 + A005 |
| E158.1 | instant | Assistant goes along the outer alley to the back door | Assistant reaches back_gate | CA159: E157.1 | Leave only after handling the front seal | A007 + A025 + A001 |
| E159.1 | instant | Assistant opens the back seal per the decree | the back seal's phase becomes authorized_unseal | CA160: E158.1 | Handle the back seal after reaching the back door | A080 + A025 + A093 + A037 + A001 + A002 + A005 |
| E160.1 | instant | Assistant actually opens the back door entrance | back_search_entry.enterable=true | CA161: E159.1 + E157.1 | Actually open the door after both seals are authorized | A081 + A025 + A001 |
| E161.1 | instant | Assistant returns along the outer alley to the front door | Assistant reaches seal_door | CA162: E160.1 | Leave only after the back door is opened | A007 + A025 + A001 |
| E162.1 | instant | Assistant actually opens the front door entrance | front_search_entry.enterable=true | CA163: E161.1 | Open only after the operator returns to the front door | A081 + A025 + A001 |
| E163.1 | instant | Officer goes from the court ground to outside the front door | Officer reaches seal_door | CA164: E147.1 + E154.1 | Go to search only after the appearance registration and formal approval | A007 + A024 + A001 |
| E164.1 | instant | Officer passes through the opened front door to the inner platform | Officer reaches stack_inner, actually entering | CA165: E163.1 + E162.1 + E160.1 | Enter only after authorization and actual opening | A007 + A024 + A001 |
| E165.1 | instant | Officer begins the second warehouse search | activity is warehouse search | CA166: E164.1 | Start only after reaching the inner area | A010 + A024 + A001 |
| E166.1 | instant | Officer checks the real water trace on the platform | The inner water trace's source is actually obtained | CA167: E165.1 | Search for the original trace on site | A008 + A024 + A096 + A001 + A003 |
| E167.1 | instant | Officer searches to the chest storage | Officer reaches stack_store | CA168: E166.1 | Check the chest storage after the platform | A007 + A024 + A001 |
| E168.1 | instant | Officer checks the hiding clue at the chest storage | Actually obtains the on-site clue pointing to the ferry mudflat | CA169: E167.1 | Actually inspect the clue at its location | A008 + A024 + A097 + A001 + A003 |
| E169.1 | instant | Officer ends the second warehouse search | activity returns to idle | CA170: E168.1 | End after both spots are searched | A021 + A024 + A001 |
| E170.1 | instant | Officer registers the search result | The inner water trace and chest storage investigation are on file | CA171: E169.1 | Register only after the real search | A009 + A024 + A095 + A001 + A002 |
| E171.1 | instant | Officer records the hiding-point clue map | The ferry mudflat direction is on file | CA172: E170.1 + E168.1 | The clue has actually been obtained | A009 + A024 + A098 + A001 + A002 |
| E172.1 | instant | Officer compares the water trace, mud color, and rope-trace records together | The real observation and the two prior comparisons corroborate each other | CA173: E171.1 + E107.1 + E104.1 | Cross-compare after all sources are ready | A008 + A024 + A095 + A098 + A072 + A074 + A001 + A002 |
| E173.1 | instant | Officer registers the water-trace mud-color comparison | The same-color and clue-corroborated comparison is on file | CA174: E172.1 | Register after the real comparison | A009 + A024 + A099 + A001 + A002 |
| E174.1 | instant | Officer exits the warehouse to outside the front door | Officer reaches seal_door and does not stay in the inner area | CA175: E173.1 | Leave after the search and comparison records are ready | A007 + A024 + A001 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A077` | logic | Hand over one original object to a character in the same cell; writes only the object's holder as the recipient | `E141.1`, `E143.1`, `E149.1`, `E152.1`, `E155.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A078` | logic | Approving magistrate stamps one original petition on site; writes only stamped=true | `E151.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A079` | logic | Approving magistrate formally approves this case's warehouse search; writes only the original decree's approved=true | `E154.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A080` | logic | Open one original seal on site per the approved original decree; writes only phase=authorized_unseal | `E157.1`, `E159.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A081` | logic | Actually open one door connection on site; writes only enterable=true | `E160.1`, `E162.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A082` | logic | Let the person who actually received the original ticket accept the summons; writes only summoned=true and does not replace appearing or custody | `E144.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A083` | logic | After the re-walk ends, write the actual start-to-end Step difference into the timing register's elapsed_steps | `E127.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A084` | item | Key cabinet loan original register; initially at key_closet, source text states the second key was lent out three days before the tide night | `E117.1` | Round preset | Round preset | Agent constructs Item |
| `A085` | item | Key cabinet loan investigation copy; initially no holder, not traced | `E118.1` | Round preset | Round preset | Agent constructs Item |
| `A086` | item | Lending shop original signed slip; initially at borrow_office, the source text names the ferryman as the borrower and may not be changed to fit his denial | `E120.1`, `E129.1` | Round preset | Round preset | Agent constructs Item |
| `A087` | item | Signed slip investigation copy; initially no holder, not obtained | `E121.1`, `E138.1` | Round preset | Round preset | Agent constructs Item |
| `A088` | item | Key keeper; initially at key_closet, idle | `E134.1` | Round preset | Round preset | Agent constructs Item |
| `A089` | item | Re-walk timing register; initially no holder, elapsed_steps=0, not re-walked; records only the real Log elapsed time | `E127.1`, `E128.1`, `E131.1`, `E138.1` | Round preset | Round preset | Agent constructs Item |
| `A090` | item | Statement contradiction register; initially no holder, no contradiction; the lending/time/two-statement clauses are each preserved | `E130.1`, `E132.1`, `E138.1`, `E139.1` | Round preset | Round preset | Agent constructs Item |
| `A091` | item | Original summons ticket; initially at tally_office, blank, not yet delivered | `E140.1`, `E141.1`, `E142.1`, `E143.1`, `E144.1`, `E147.1` | Round preset | Round preset | Agent constructs Item |
| `A092` | item | Search request original; initially at tally_office, blank, stamped=false | `E148.1`, `E149.1`, `E150.1`, `E151.1`, `E152.1`, `E153.1` | Round preset | Round preset | Agent constructs Item |
| `A093` | item | Authorization approval original; initially held by the approving magistrate, approved=false; an unapproved decree may not be treated as valid | `E154.1`, `E155.1`, `E156.1`, `E157.1`, `E159.1` | Round preset | Round preset | Agent constructs Item |
| `A094` | item | Approving magistrate; initially at court_yard, idle, with this case's approval authority | `E151.1`, `E152.1`, `E153.1`, `E154.1`, `E155.1` | Round preset | Round preset | Agent constructs Item |
| `A095` | item | Search inspection register; initially no holder, not searched | `E170.1`, `E172.1` | Round preset | Round preset | Agent constructs Item |
| `A096` | item | Inner platform water trace site; initially fixed at stack_inner; the water trace really exists but has not yet been observed by the officer | `E166.1` | Round preset | Round preset | Agent constructs Item |
| `A097` | item | Chest storage hiding clue site; initially fixed at stack_store; the on-site clue has not yet been observed | `E168.1` | Round preset | Round preset | Agent constructs Item |
| `A098` | item | Hiding clue map; initially no holder, no clue record | `E171.1`, `E172.1` | Round preset | Round preset | Agent constructs Item |
| `A099` | item | Water trace comparison register; initially no holder, not compared | `E173.1` | Round preset | Round preset | Agent constructs Item |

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

## Event Timing Graph

```mermaid
flowchart LR
  N_E032_1["E032.1<br/>existing event"]
  N_E071_1["E071.1<br/>existing event"]
  N_E093_1["E093.1<br/>existing event"]
  N_E096_1["E096.1<br/>existing event"]
  N_E099_1["E099.1<br/>existing event"]
  N_E104_1["E104.1<br/>existing event"]
  N_E107_1["E107.1<br/>existing event"]
  N_E113_1["E113.1<br/>existing event"]
  N_E115_1["E115.1<br/>Officer goes from the tally office to the key cabinet room"]
  N_E116_1["E116.1<br/>Officer begins the lending-chain trace"]
  N_E116_2["E116.2<br/>Officer ends the lending-chain on-site trace"]
  N_E117_1["E117.1<br/>Officer reads the key cabinet original register"]
  N_E118_1["E118.1<br/>Officer copies the key cabinet loan record"]
  N_E119_1["E119.1<br/>Officer goes from the key cabinet room to the lending shop"]
  N_E120_1["E120.1<br/>Officer consults the original signed slip"]
  N_E121_1["E121.1<br/>Officer copies the original signed slip"]
  N_E122_1["E122.1<br/>Assistant ends the previous night's post duty"]
  N_E123_1["E123.1<br/>Assistant begins the re-walk timing on the night watch road"]
  N_E123_2["E123.2<br/>Assistant ends the re-walk at the clock tower"]
  N_E124_1["E124.1<br/>Assistant follows the watch-road mid segment to the rest spot"]
  N_E125_1["E125.1<br/>Assistant follows the drum approach road to the drum platform"]
  N_E126_1["E126.1<br/>Assistant goes via the clock tower lower road to the clock tower"]
  N_E127_1["E127.1<br/>Assistant records the actual elapsed steps of the re-walk"]
  N_E128_1["E128.1<br/>Assistant registers the re-walk elapsed time and route"]
  N_E129_1["E129.1<br/>Officer compares the lending signature with the ferryman's statement"]
  N_E130_1["E130.1<br/>Officer registers the lending contradiction"]
  N_E131_1["E131.1<br/>Assistant compares the actual elapsed time with the drum verification copy"]
  N_E132_1["E132.1<br/>Assistant registers the time contradiction"]
  N_E133_1["E133.1<br/>Officer returns to the key cabinet room"]
  N_E134_1["E134.1<br/>Officer questions the key keeper face to face"]
  N_E135_1["E135.1<br/>Officer records the key keeper's answer"]
  N_E136_1["E136.1<br/>Officer returns to the tally office"]
  N_E137_1["E137.1<br/>Assistant returns to the tally office"]
  N_E138_1["E138.1<br/>Officer compares the ferryman's two statements and the two contradictions together"]
  N_E139_1["E139.1<br/>Officer registers the false-testimony contradiction clauses"]
  N_E140_1["E140.1<br/>Officer writes out the original summons ticket"]
  N_E141_1["E141.1<br/>Officer picks up the original summons ticket"]
  N_E142_1["E142.1<br/>Officer carries the original ticket to Statement Room C"]
  N_E143_1["E143.1<br/>Officer hands the original ticket to the ferryman"]
  N_E144_1["E144.1<br/>Ferryman actually accepts the summons"]
  N_E145_1["E145.1<br/>Ferryman goes to the court ground"]
  N_E146_1["E146.1<br/>Officer goes to the court ground"]
  N_E147_1["E147.1<br/>Officer registers the ferryman's actual appearance"]
  N_E148_1["E148.1<br/>Assistant writes the search request at the tally office"]
  N_E149_1["E149.1<br/>Assistant picks up the original request"]
  N_E150_1["E150.1<br/>Assistant carries the request to the court ground"]
  N_E151_1["E151.1<br/>Approving magistrate stamps the petition on site"]
  N_E152_1["E152.1<br/>Assistant submits the stamped original petition to the approving magistrate"]
  N_E153_1["E153.1<br/>Approving magistrate reviews the original request"]
  N_E154_1["E154.1<br/>Approving magistrate formally approves the second warehouse search"]
  N_E155_1["E155.1<br/>Approving magistrate hands the original decree to the assistant"]
  N_E156_1["E156.1<br/>Assistant carries the decree to outside the front door"]
  N_E157_1["E157.1<br/>Assistant opens the front seal per the decree"]
  N_E158_1["E158.1<br/>Assistant goes along the outer alley to the back door"]
  N_E159_1["E159.1<br/>Assistant opens the back seal per the decree"]
  N_E160_1["E160.1<br/>Assistant actually opens the back door entrance"]
  N_E161_1["E161.1<br/>Assistant returns along the outer alley to the front door"]
  N_E162_1["E162.1<br/>Assistant actually opens the front door entrance"]
  N_E163_1["E163.1<br/>Officer goes from the court ground to outside the front door"]
  N_E164_1["E164.1<br/>Officer passes through the opened front door to the inner platform"]
  N_E165_1["E165.1<br/>Officer begins the second warehouse search"]
  N_E166_1["E166.1<br/>Officer checks the real water trace on the platform"]
  N_E167_1["E167.1<br/>Officer searches to the chest storage"]
  N_E168_1["E168.1<br/>Officer checks the hiding clue at the chest storage"]
  N_E169_1["E169.1<br/>Officer ends the second warehouse search"]
  N_E170_1["E170.1<br/>Officer registers the search result"]
  N_E171_1["E171.1<br/>Officer records the hiding-point clue map"]
  N_E172_1["E172.1<br/>Officer compares the water trace, mud color, and rope-trace records together"]
  N_E173_1["E173.1<br/>Officer registers the water-trace mud-color comparison"]
  N_E174_1["E174.1<br/>Officer exits the warehouse to outside the front door"]
  N_E032_1 --> N_E129_1
  N_E071_1 --> N_E123_1
  N_E071_1 --> N_E131_1
  N_E093_1 --> N_E115_1
  N_E096_1 --> N_E138_1
  N_E099_1 --> N_E122_1
  N_E104_1 --> N_E172_1
  N_E107_1 --> N_E172_1
  N_E113_1 --> N_E115_1
  N_E115_1 --> N_E116_1
  N_E116_1 --> N_E116_2
  N_E116_1 --> N_E117_1
  N_E116_2 --> N_E129_1
  N_E117_1 --> N_E118_1
  N_E118_1 --> N_E119_1
  N_E119_1 --> N_E120_1
  N_E120_1 --> N_E121_1
  N_E121_1 --> N_E116_2
  N_E122_1 --> N_E123_1
  N_E123_1 --> N_E123_2
  N_E123_1 --> N_E124_1
  N_E123_2 --> N_E127_1
  N_E124_1 --> N_E125_1
  N_E125_1 --> N_E126_1
  N_E126_1 --> N_E123_2
  N_E127_1 --> N_E128_1
  N_E128_1 --> N_E131_1
  N_E129_1 --> N_E130_1
  N_E130_1 --> N_E133_1
  N_E130_1 --> N_E138_1
  N_E131_1 --> N_E132_1
  N_E132_1 --> N_E137_1
  N_E132_1 --> N_E138_1
  N_E133_1 --> N_E134_1
  N_E134_1 --> N_E135_1
  N_E135_1 --> N_E136_1
  N_E136_1 --> N_E138_1
  N_E137_1 --> N_E138_1
  N_E138_1 --> N_E139_1
  N_E139_1 --> N_E140_1
  N_E139_1 --> N_E148_1
  N_E140_1 --> N_E141_1
  N_E141_1 --> N_E142_1
  N_E142_1 --> N_E143_1
  N_E143_1 --> N_E144_1
  N_E144_1 --> N_E145_1
  N_E144_1 --> N_E146_1
  N_E145_1 --> N_E147_1
  N_E146_1 --> N_E147_1
  N_E147_1 --> N_E163_1
  N_E148_1 --> N_E149_1
  N_E149_1 --> N_E150_1
  N_E150_1 --> N_E151_1
  N_E151_1 --> N_E152_1
  N_E152_1 --> N_E153_1
  N_E153_1 --> N_E154_1
  N_E154_1 --> N_E155_1
  N_E154_1 --> N_E163_1
  N_E155_1 --> N_E156_1
  N_E156_1 --> N_E157_1
  N_E157_1 --> N_E158_1
  N_E157_1 --> N_E160_1
  N_E158_1 --> N_E159_1
  N_E159_1 --> N_E160_1
  N_E160_1 --> N_E161_1
  N_E160_1 --> N_E164_1
  N_E161_1 --> N_E162_1
  N_E162_1 --> N_E164_1
  N_E163_1 --> N_E164_1
  N_E164_1 --> N_E165_1
  N_E165_1 --> N_E166_1
  N_E166_1 --> N_E167_1
  N_E167_1 --> N_E168_1
  N_E168_1 --> N_E169_1
  N_E168_1 --> N_E171_1
  N_E169_1 --> N_E170_1
  N_E170_1 --> N_E171_1
  N_E171_1 --> N_E172_1
  N_E172_1 --> N_E173_1
  N_E173_1 --> N_E174_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC005 | overlaps | E116.1 | E116.2 | E123.1 | E123.2 |

## Asset and Presentation Breakdown

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| A084 | key_closet_original | Key Cabinet Loan Original Register | Assets/objects/Li/document.json |
| A085 | key_closet_register | Key Cabinet Copy | Assets/objects/Li/document.json |
| A086 | pawn_original | Lending Shop Original Signed Slip | Assets/objects/Li/document.json |
| A087 | pawn_pledge | Signed Slip Investigation Copy | Assets/objects/Li/document.json |
| A088 | key_keeper | Key Keeper | Assets/objects/Li/civilian.json |
| A089 | rewalk_timer | Re-walk Timing Register | Assets/objects/Li/document.json |
| A090 | contradiction_register | Statement Contradiction Register | Assets/objects/Li/document.json |
| A091 | summons_ticket | Original Summons Ticket | Assets/objects/Li/document.json |
| A092 | search_request | Search Request Original | Assets/objects/Li/document.json |
| A093 | authorization_decree | Authorization Approval Original | Assets/objects/Li/document.json |
| A094 | magistrate | Approving Magistrate | Assets/objects/Li/investigator.json |
| A095 | search_register | Search Inspection Register | Assets/objects/Li/document.json |
| A096 | water_trace | Inner Water Trace Site | Assets/objects/Li/marker.json |
| A097 | hiding_trace | Chest Storage Clue Site | Assets/objects/Li/marker.json |
| A098 | hideout_map | Hiding Clue Map | Assets/objects/Li/document.json |
| A099 | watermark_register | Water Trace Comparison Register | Assets/objects/Li/document.json |
