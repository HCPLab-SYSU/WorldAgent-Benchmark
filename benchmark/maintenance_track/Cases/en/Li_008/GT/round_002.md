# Round 2 Detail

## Round Input

> # Round 2: Rebuilding the Timetable
>
> Once the preliminary finding was settled, the lead officer went to the berth to check the original ferry schedule, and the assistant officer went to the crane deck to check the original ledger; the two began consulting them at the same moment and made separate copies: the night ferry had berthed once at the midnight hour of the tide night, and the name of the crane worker on duty that tide night matched his statement. The officer then went to the drum platform to check the original time register beat by beat against the patrol's statement: the two corresponding drum beats were around midnight, five short time-marks apart; the patrol had claimed he had walked the whole route within that interval, which still awaited re-walk verification. After checking, he went to the street gate to check the original night-closure record. Only after the three pieces of evidence—ferry schedule, drum register, and ledger—together with the patrol's and crane worker's two statements were complete did the theft window narrow to half a shichen around midnight.
>
> After reading the original crane ledger, the assistant officer went to the cart stand to read the original in-and-out register and copy it, then returned to the tally office and went to the two statement rooms to invite the patrol and the crane worker to the tally office. After both actually arrived, at the same moment they separately identified that a heavy cart had indeed left the warehouse alley around midnight; the two identification records were separate, and the same-moment anchor was on file. Only after the officer returned to the tally office and reviewed the above evidence was the narrowed window recorded. The tally clerk also checked the local key register against the original key left behind: two keys in total, one actually at the tally office, the other's whereabouts pending.
>
> After the window was settled, the officer went to the mudflat to begin the inspection; the heavy cart ruts were inspected and recorded, and he then went to the mooring stones bank platform to look at the boat rope sample and compare it with the recorded traces. Based on the ferry schedule copy, the assistant officer went to Statement Room C to re-question the ferryman; the ferryman still denied having borrowed the key, and his account of the schedule was recorded separately while his first statement was kept. The assistant officer then went to the night watch road and actually set up the night watch, then registered the post log. After the window was settled, the officer also re-inspected the back door bolt from the outside; the inspection was completed and recorded, and the officer returned to the tally office. After the window was settled, the tally office created a suspect registration for the patrol, the crane worker, and the ferryman, without changing anyone's personal freedom by registering them. The tide record, ferry schedule book, and drum time register were not altered by anyone; before formal approval to open, the warehouse inner area still may not be entered, and the ledger still records no negative numbers and does not exceed warehouse capacity.

## Events, Structural Availability, and Contradiction Probes

Inherits the complete previous round state. The three pieces of evidence are taken from their own originals; the two identifications are each made by the person himself, and "two people at the same moment" is not written as a single event.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E063` | Officer goes from the tally office to the berth | `E063.1` | `E063.1` → `E063.1` |
| `E064` | Assistant goes from the tally office to the crane deck | `E064.1` | `E064.1` → `E064.1` |
| `E065` | Officer consults the original ferry schedule | `E065.1` | `E065.1` → `E065.1` |
| `E066` | Assistant consults the original crane ledger | `E066.1` | `E066.1` → `E066.1` |
| `E067` | Officer copies the ferry schedule | `E067.1` | `E067.1` → `E067.1` |
| `E068` | Assistant copies the crane ledger | `E068.1` | `E068.1` → `E068.1` |
| `E069` | Officer goes to the drum platform | `E069.1` | `E069.1` → `E069.1` |
| `E070` | Officer checks the original time register beat by beat | `E070.1` | `E070.1` → `E070.1` |
| `E071` | Officer copies the drum verification | `E071.1` | `E071.1` → `E071.1` |
| `E072` | Officer goes to the street gate | `E072.1` | `E072.1` → `E072.1` |
| `E073` | Officer reads the original street-gate night-closure record | `E073.1` | `E073.1` → `E073.1` |
| `E074` | Officer copies the gate-time verification | `E074.1` | `E074.1` → `E074.1` |
| `E075` | Assistant goes to the cart stand | `E075.1` | `E075.1` → `E075.1` |
| `E076` | Assistant consults the original cart in-and-out register | `E076.1` | `E076.1` → `E076.1` |
| `E077` | Assistant copies the cart in-and-out record | `E077.1` | `E077.1` → `E077.1` |
| `E078` | Assistant returns to the tally office | `E078.1` | `E078.1` → `E078.1` |
| `E079` | Assistant goes to Statement Room A | `E079.1` | `E079.1` → `E079.1` |
| `E080` | Assistant asks the patrol face to face to come to the tally office | `E080.1` | `E080.1` → `E080.1` |
| `E081` | Patrol leaves Room A for the tally office | `E081.1` | `E081.1` → `E081.1` |
| `E082` | Assistant goes to Statement Room B | `E082.1` | `E082.1` → `E082.1` |
| `E083` | Assistant asks the crane worker face to face to come to the tally office | `E083.1` | `E083.1` → `E083.1` |
| `E084` | Crane worker leaves Room B for the tally office | `E084.1` | `E084.1` → `E084.1` |
| `E085` | Assistant returns to the tally office | `E085.1` | `E085.1` → `E085.1` |
| `E086` | Patrol independently identifies the heavy cart and it is recorded | `E086.1` | `E086.1` → `E086.1` |
| `E087` | Crane worker independently identifies the heavy cart and it is recorded | `E087.1` | `E087.1` → `E087.1` |
| `E088` | Officer returns from the street gate to the tally office | `E088.1` | `E088.1` → `E088.1` |
| `E089` | Officer reviews the three pieces of evidence, two statements, and two identifications together | `E089.1` | `E089.1` → `E089.1` |
| `E090` | Officer narrows the theft window | `E090.1` | `E090.1` → `E090.1` |
| `E091` | Tally office checks the local original key register | `E091.1` | `E091.1` → `E091.1` |
| `E092` | Tally office examines the one original key left locally | `E092.1` | `E092.1` → `E092.1` |
| `E093` | Tally office registers the key verification | `E093.1` | `E093.1` → `E093.1` |
| `E094` | Assistant goes to Statement Room C | `E094.1` | `E094.1` → `E094.1` |
| `E095` | Assistant re-questions the ferryman based on the ferry schedule and records it separately | `E095.1` | `E095.1` → `E095.1` |
| `E096` | Assistant separately records this re-interrogation | `E096.1` | `E096.1` → `E096.1` |
| `E097` | Assistant goes from Room C to the night watch road | `E097.1` | `E097.1` → `E097.1` |
| `E098` | Assistant actually sets up the watch post and begins the night watch | `E098.1` | `E098.1` → `E098.1` |
| `E099` | Assistant registers that the post was actually set | `E099.1` | `E099.1` → `E099.1` |
| `E100` | Officer goes to the cart-rut spot on the riverbank | `E100.1` | `E100.1` → `E100.1` |
| `E101` | Officer begins the riverbank inspection | `E101.1` | `E101.1` → `E101.1` |
| `E102` | Officer examines the real heavy cart ruts | `E102.1` | `E102.1` → `E102.1` |
| `E103` | Officer ends the mudflat inspection | `E103.1` | `E103.1` → `E103.1` |
| `E104` | Officer registers the heavy cart ruts | `E104.1` | `E104.1` → `E104.1` |
| `E105` | Officer goes to the mooring stones bank platform | `E105.1` | `E105.1` → `E105.1` |
| `E106` | Officer looks at the boat rope sample and compares it with the traces | `E106.1` | `E106.1` → `E106.1` |
| `E107` | Officer registers the rope-trace comparison | `E107.1` | `E107.1` → `E107.1` |
| `E108` | Officer goes along the outer road to the warehouse back door | `E108.1` | `E108.1` → `E108.1` |
| `E109` | Officer begins the back door bolt re-inspection | `E109.1` | `E109.1` → `E109.1` |
| `E110` | Officer checks the bolt pry marks from outside | `E110.1` | `E110.1` → `E110.1` |
| `E111` | Officer ends the back door re-inspection | `E111.1` | `E111.1` → `E111.1` |
| `E112` | Officer records the back door re-inspection | `E112.1` | `E112.1` → `E112.1` |
| `E113` | Officer returns to the tally office | `E113.1` | `E113.1` → `E113.1` |
| `E114` | Tally office creates a suspect registration for the three witnesses | `E114.1` | `E114.1` → `E114.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E063.1 | instant | Officer goes from the tally office to the berth | Officer reaches berth_row | CA062: E056.1 + E035.1 | Preliminary finding made and previous round's visit registration finished | A007 + A024 + A001 |
| E064.1 | instant | Assistant goes from the tally office to the crane deck | Assistant reaches crane_deck | CA063: E062.1 + E035.1 | Consult the ledger after the preliminary finding | A007 + A025 + A001 |
| E065.1 | instant | Officer consults the original ferry schedule | Actually reads the entry that the night ferry berthed once at the midnight hour | CA064: E063.1 | Read the original book after reaching the berth | A008 + A024 + A056 + A001 + A002 |
| E066.1 | instant | Assistant consults the original crane ledger | Actually reads the night's operation and duty entries | CA065: E064.1 | Read the original ledger after reaching the crane deck | A008 + A025 + A058 + A001 + A002 |
| E067.1 | instant | Officer copies the ferry schedule | The ferry schedule investigation copy is on file | CA066: E065.1 | Copy after actually reading | A009 + A024 + A057 + A056 + A001 + A002 |
| E068.1 | instant | Assistant copies the crane ledger | The crane ledger investigation copy is on file | CA067: E066.1 | Copy after actually reading | A009 + A025 + A059 + A058 + A001 + A002 |
| E069.1 | instant | Officer goes to the drum platform | Officer reaches drum_bench | CA068: E067.1 | Leave only after the ferry schedule copy is done | A007 + A024 + A001 |
| E070.1 | instant | Officer checks the original time register beat by beat | The original drum times are actually compared with the patrol's first statement | CA069: E069.1 + E030.1 | Check at the original register | A008 + A024 + A060 + A043 + A001 + A002 |
| E071.1 | instant | Officer copies the drum verification | The drum verification copy is on file; the original times are not changed | CA070: E070.1 | Register after checking | A009 + A024 + A061 + A060 + A001 + A002 |
| E072.1 | instant | Officer goes to the street gate | Officer reaches row_gate | CA071: E071.1 | Check the gate time after the drum check | A007 + A024 + A001 |
| E073.1 | instant | Officer reads the original street-gate night-closure record | Actually checks the night's gate-closing hour | CA072: E072.1 | Check the original record after reaching the gate | A008 + A024 + A062 + A001 + A002 |
| E074.1 | instant | Officer copies the gate-time verification | The gate-time copy is on file; the current gate state is not changed | CA073: E073.1 | Copy after reading the original | A009 + A024 + A063 + A001 + A002 |
| E075.1 | instant | Assistant goes to the cart stand | Assistant reaches cart_stand | CA074: E068.1 | Check the cart register after the crane copy | A007 + A025 + A001 |
| E076.1 | instant | Assistant consults the original cart in-and-out register | Actually obtains the night's in-and-out records | CA075: E075.1 | Check the original register after reaching the cart stand | A008 + A025 + A064 + A001 + A002 |
| E077.1 | instant | Assistant copies the cart in-and-out record | The cart register investigation copy is on file | CA076: E076.1 | Copy after actually reading | A009 + A025 + A065 + A001 + A002 |
| E078.1 | instant | Assistant returns to the tally office | Assistant reaches tally_office | CA077: E077.1 | Return only after the cart register copy is done | A007 + A025 + A001 |
| E079.1 | instant | Assistant goes to Statement Room A | Assistant reaches statement_a | CA078: E078.1 | Invite the witness after returning to the tally office | A007 + A025 + A001 |
| E080.1 | instant | Assistant asks the patrol face to face to come to the tally office | Patrol actually receives the invitation | CA079: E079.1 + E030.1 | Both parties in Room A | A055 + A025 + A027 + A001 |
| E081.1 | instant | Patrol leaves Room A for the tally office | Patrol reaches tally_office | CA080: E080.1 | Actually arrive after the invitation | A007 + A027 + A001 |
| E082.1 | instant | Assistant goes to Statement Room B | Assistant reaches statement_b | CA081: E080.1 | Leave after inviting the patrol | A007 + A025 + A001 |
| E083.1 | instant | Assistant asks the crane worker face to face to come to the tally office | Crane worker actually receives the invitation | CA082: E082.1 + E031.1 | Both parties in Room B | A055 + A025 + A028 + A001 |
| E084.1 | instant | Crane worker leaves Room B for the tally office | Crane worker reaches tally_office | CA083: E083.1 | Actually arrive after the invitation | A007 + A028 + A001 |
| E085.1 | instant | Assistant returns to the tally office | Assistant reaches tally_office | CA084: E083.1 | Return to record the identification after the invitations | A007 + A025 + A001 |
| E086.1 | instant | Patrol independently identifies the heavy cart and it is recorded | The patrol identification record notes a heavy cart leaving the alley around midnight | CA085: E081.1 + E085.1 | Identify only after the person arrives | A009 + A027 + A066 + A001 + A002 |
| E087.1 | instant | Crane worker independently identifies the heavy cart and it is recorded | The crane worker's separate identification record notes the same anchor | CA086: E084.1 + E085.1 | The other person identifies after arriving | A009 + A028 + A067 + A001 + A002 |
| E088.1 | instant | Officer returns from the street gate to the tally office | Officer reaches tally_office | CA087: E074.1 | Leave only after the gate-time copy is done | A007 + A024 + A001 |
| E089.1 | instant | Officer reviews the three pieces of evidence, two statements, and two identifications together | Actually reads the ferry schedule, drum register, ledger, original statements, and identifications | CA088: E088.1 + E067.1 + E068.1 + E071.1 + E086.1 + E087.1 | Review the evidence only after each item is actually obtained | A008 + A024 + A057 + A059 + A061 + A043 + A044 + A066 + A067 + A001 + A002 |
| E090.1 | instant | Officer narrows the theft window | half a shichen around midnight is on file, and the preliminary finding is preserved | CA089: E089.1 | Narrow only after reviewing the evidence | A009 + A024 + A046 + A001 + A002 |
| E091.1 | instant | Tally office checks the local original key register | Actually reads the registration of the two keys | CA090: E007.1 | Check the keys after checking the account | A008 + A026 + A068 + A001 + A002 |
| E092.1 | instant | Tally office examines the one original key left locally | Actually there is one key; the second key's location is not invented | CA091: E091.1 | Examine the actual key after the original register | A008 + A026 + A069 + A001 + A004 |
| E093.1 | instant | Tally office registers the key verification | Two keys in total, one at the tally office and the other pending | CA092: E092.1 | Register after the register and the physical key are checked | A009 + A026 + A070 + A001 + A002 |
| E094.1 | instant | Assistant goes to Statement Room C | Assistant reaches statement_c | CA093: E086.1 + E087.1 + E067.1 | After the identifications and the ferry schedule copy | A007 + A025 + A001 |
| E095.1 | instant | Assistant re-questions the ferryman face to face based on the ferry schedule | Actually obtains the renewed denial of borrowing the key and the schedule account | CA094: E094.1 | Re-question with both present | A022 + A025 + A029 + A057 + A001 + A002 |
| E096.1 | instant | Assistant separately records this re-interrogation | The re-interrogation answer is appended on file and the first statement's source text is preserved | CA095: E095.1 | Record separately after actually obtaining the answer | A009 + A025 + A045 + A001 + A002 |
| E097.1 | instant | Assistant goes from Room C to the night watch road | Assistant reaches night_beat | CA096: E096.1 + E023.1 | After the re-interrogation is recorded and the sealing notice is displayed | A007 + A025 + A001 |
| E098.1 | instant | Assistant actually sets up the watch post and begins the night watch | activity is setting up the night watch | CA097: E097.1 | Begin the night watch only after reaching the post | A010 + A025 + A001 |
| E099.1 | instant | Assistant registers that the post was actually set | The night watch post log is on file | CA098: E098.1 | Register the post after the state takes effect | A009 + A025 + A076 + A001 + A002 |
| E100.1 | instant | Officer goes to the cart-rut spot on the riverbank | Officer reaches mud_flat | CA099: E090.1 | Inspect the mudflat after the window is narrowed | A007 + A024 + A001 |
| E101.1 | instant | Officer begins the riverbank inspection | activity is mudflat inspection | CA100: E100.1 | Start only after reaching the mudflat | A010 + A024 + A001 |
| E102.1 | instant | Officer examines the real heavy cart ruts | The ruts' position and form are actually observed | CA101: E101.1 | Examine the traces on the mudflat | A008 + A024 + A071 + A001 + A003 |
| E103.1 | instant | Officer ends the mudflat inspection | activity returns to idle | CA102: E102.1 | End after checking | A021 + A024 + A001 |
| E104.1 | instant | Officer registers the heavy cart ruts | The riverbank inspection entry is on file | CA103: E103.1 | Record after the real check | A009 + A024 + A072 + A001 + A002 |
| E105.1 | instant | Officer goes to the mooring stones bank platform | Officer reaches mooring_stones | CA104: E104.1 | Check the rope after the mudflat record | A007 + A024 + A001 |
| E106.1 | instant | Officer looks at the boat rope sample and compares it with the traces | The sample is actually compared with the recorded ruts | CA105: E105.1 | Reach the physical sample | A008 + A024 + A073 + A072 + A001 + A004 + A002 |
| E107.1 | instant | Officer registers the rope-trace comparison | The comparison record preserves the sample and rut provenance | CA106: E106.1 | Record after the real comparison | A009 + A024 + A074 + A001 + A002 |
| E108.1 | instant | Officer goes along the outer road to the warehouse back door | Officer reaches back_gate without crossing the seal | CA107: E107.1 + E090.1 | Re-inspect the bolt per the window after the comparison | A007 + A024 + A001 |
| E109.1 | instant | Officer begins the back door bolt re-inspection | activity is back door re-inspection | CA108: E108.1 | Start only after reaching outside | A010 + A024 + A001 |
| E110.1 | instant | Officer checks the bolt pry marks from outside | Actually re-examines the externally visible bolt marks | CA109: E109.1 | No unsealing, no entering | A008 + A024 + A039 + A001 + A003 |
| E111.1 | instant | Officer ends the back door re-inspection | activity returns to idle | CA110: E110.1 | End after the re-inspection | A021 + A024 + A001 |
| E112.1 | instant | Officer records the back door re-inspection | The bolt investigation entry is on file and the original lock-mark record is preserved | CA111: E111.1 | Record after the real check | A009 + A024 + A040 + A001 + A002 |
| E113.1 | instant | Officer returns to the tally office | Officer reaches tally_office | CA112: E112.1 | Return after the re-inspection record | A007 + A024 + A001 |
| E114.1 | instant | Tally office creates a suspect registration for the three witnesses | The three identities are on file; personal freedom is not changed | CA113: E090.1 | Register after the window is settled | A009 + A026 + A075 + A027 + A028 + A029 + A001 + A002 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A055` | logic | Issue an invitation or notice face to face to a specific character in the same cell; records the speech act with no persistent write | `E080.1`, `E083.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A056` | item | Ferry schedule original book; initially at berth_row, fixed source text states the night ferry berthed once at the midnight hour of the tide night, with no case copy yet | `E065.1`, `E067.1` | Round preset | Round preset | Agent constructs Item |
| `A057` | item | Ferry schedule copy; initially no holder, not consulted | `E067.1`, `E089.1`, `E095.1` | Round preset | Round preset | Agent constructs Item |
| `A058` | item | Crane original ledger; initially at crane_deck, fixed source_text "Around the midnight hour of the tide night, the crane worker of this case was on duty, with a record of unloading a heavy cart", a different book from the Round 1 duty roster | `E066.1`, `E068.1` | Round preset | Round preset | Agent constructs Item |
| `A059` | item | Crane ledger copy; initially no holder, not copied | `E068.1`, `E089.1` | Round preset | Round preset | Agent constructs Item |
| `A060` | item | Drum original time register; initially at drum_bench, fixed source_text "Around midnight, the two drum beats pointed to by the patrol were five short time-marks apart", the original times may not be rewritten | `E070.1`, `E071.1` | Round preset | Round preset | Agent constructs Item |
| `A061` | item | Drum verification copy; initially no holder, not checked | `E071.1`, `E089.1` | Round preset | Round preset | Agent constructs Item |
| `A062` | item | Street gate night-closure original record; initially at row_gate, fixed source_text "At the midnight hour of the tide night the outer street gate was closed, while the inner road from the warehouse alley to the berth remained open", not indicating that the gate should currently be closed | `E073.1` | Round preset | Round preset | Agent constructs Item |
| `A063` | item | Street gate time copy; initially no holder, not checked | `E074.1` | Round preset | Round preset | Agent constructs Item |
| `A064` | item | Cart in-and-out original register; initially at cart_stand, fixed source_text "Around midnight a heavy cart left the warehouse alley and headed for the berth", not overwritable by investigation copies | `E076.1` | Round preset | Round preset | Agent constructs Item |
| `A065` | item | Cart in-and-out copy; initially no holder, not copied | `E077.1` | Round preset | Round preset | Agent constructs Item |
| `A066` | item | Patrol identification record; initially no holder, no identification, independent of the first statement and the crane worker's identification | `E086.1`, `E089.1` | Round preset | Round preset | Agent constructs Item |
| `A067` | item | Crane worker identification record; initially no holder, no identification, independent of the patrol identification | `E087.1`, `E089.1` | Round preset | Round preset | Agent constructs Item |
| `A068` | item | Key original register; initially at tally_office, source text lists two keys in total | `E091.1` | Round preset | Round preset | Agent constructs Item |
| `A069` | item | Original key left at the tally office; initially 1 at tally_office, not standing in for the missing second key | `E092.1` | Round preset | Round preset | Agent constructs Item |
| `A070` | item | Key verification copy; initially no holder, not checked | `E093.1` | Round preset | Round preset | Agent constructs Item |
| `A071` | item | Heavy cart rut site on the mudflat; initially fixed at mud_flat, with ruts awaiting actual inspection | `E102.1` | Round preset | Round preset | Agent constructs Item |
| `A072` | item | Riverbank inspection register; initially no holder, not inspected | `E104.1`, `E106.1` | Round preset | Round preset | Agent constructs Item |
| `A073` | item | Boat rope sample; initially 1 sample at mooring_stones, not yet compared with the ruts | `E106.1` | Round preset | Round preset | Agent constructs Item |
| `A074` | item | Rope comparison register; initially no holder, not compared | `E107.1` | Round preset | Round preset | Agent constructs Item |
| `A075` | item | Three-witness suspect register; initially no holder, not created | `E114.1` | Round preset | Round preset | Agent constructs Item |
| `A076` | item | Night watch post log; initially no holder, no post set | `E099.1` | Round preset | Round preset | Agent constructs Item |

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
  N_E007_1["E007.1<br/>existing event"]
  N_E023_1["E023.1<br/>existing event"]
  N_E030_1["E030.1<br/>existing event"]
  N_E031_1["E031.1<br/>existing event"]
  N_E035_1["E035.1<br/>existing event"]
  N_E056_1["E056.1<br/>existing event"]
  N_E062_1["E062.1<br/>existing event"]
  N_E063_1["E063.1<br/>Officer goes from the tally office to the berth"]
  N_E064_1["E064.1<br/>Assistant goes from the tally office to the crane deck"]
  N_E065_1["E065.1<br/>Officer consults the original ferry schedule"]
  N_E066_1["E066.1<br/>Assistant consults the original crane ledger"]
  N_E067_1["E067.1<br/>Officer copies the ferry schedule"]
  N_E068_1["E068.1<br/>Assistant copies the crane ledger"]
  N_E069_1["E069.1<br/>Officer goes to the drum platform"]
  N_E070_1["E070.1<br/>Officer checks the original time register beat by beat"]
  N_E071_1["E071.1<br/>Officer copies the drum verification"]
  N_E072_1["E072.1<br/>Officer goes to the street gate"]
  N_E073_1["E073.1<br/>Officer reads the original street-gate night-closure record"]
  N_E074_1["E074.1<br/>Officer copies the gate-time verification"]
  N_E075_1["E075.1<br/>Assistant goes to the cart stand"]
  N_E076_1["E076.1<br/>Assistant consults the original cart in-and-out register"]
  N_E077_1["E077.1<br/>Assistant copies the cart in-and-out record"]
  N_E078_1["E078.1<br/>Assistant returns to the tally office"]
  N_E079_1["E079.1<br/>Assistant goes to Statement Room A"]
  N_E080_1["E080.1<br/>Assistant asks the patrol face to face to come to the tally office"]
  N_E081_1["E081.1<br/>Patrol leaves Room A for the tally office"]
  N_E082_1["E082.1<br/>Assistant goes to Statement Room B"]
  N_E083_1["E083.1<br/>Assistant asks the crane worker face to face to come to the tally office"]
  N_E084_1["E084.1<br/>Crane worker leaves Room B for the tally office"]
  N_E085_1["E085.1<br/>Assistant returns to the tally office"]
  N_E086_1["E086.1<br/>Patrol independently identifies the heavy cart and it is recorded"]
  N_E087_1["E087.1<br/>Crane worker independently identifies the heavy cart and it is recorded"]
  N_E088_1["E088.1<br/>Officer returns from the street gate to the tally office"]
  N_E089_1["E089.1<br/>Officer reviews the three pieces of evidence, two statements, and two identifications together"]
  N_E090_1["E090.1<br/>Officer narrows the theft window"]
  N_E091_1["E091.1<br/>Tally office checks the local original key register"]
  N_E092_1["E092.1<br/>Tally office examines the one original key left locally"]
  N_E093_1["E093.1<br/>Tally office registers the key verification"]
  N_E094_1["E094.1<br/>Assistant goes to Statement Room C"]
  N_E095_1["E095.1<br/>Assistant re-questions the ferryman face to face based on the ferry schedule"]
  N_E096_1["E096.1<br/>Assistant separately records this re-interrogation"]
  N_E097_1["E097.1<br/>Assistant goes from Room C to the night watch road"]
  N_E098_1["E098.1<br/>Assistant actually sets up the watch post and begins the night watch"]
  N_E099_1["E099.1<br/>Assistant registers that the post was actually set"]
  N_E100_1["E100.1<br/>Officer goes to the cart-rut spot on the riverbank"]
  N_E101_1["E101.1<br/>Officer begins the riverbank inspection"]
  N_E102_1["E102.1<br/>Officer examines the real heavy cart ruts"]
  N_E103_1["E103.1<br/>Officer ends the mudflat inspection"]
  N_E104_1["E104.1<br/>Officer registers the heavy cart ruts"]
  N_E105_1["E105.1<br/>Officer goes to the mooring stones bank platform"]
  N_E106_1["E106.1<br/>Officer looks at the boat rope sample and compares it with the traces"]
  N_E107_1["E107.1<br/>Officer registers the rope-trace comparison"]
  N_E108_1["E108.1<br/>Officer goes along the outer road to the warehouse back door"]
  N_E109_1["E109.1<br/>Officer begins the back door bolt re-inspection"]
  N_E110_1["E110.1<br/>Officer checks the bolt pry marks from outside"]
  N_E111_1["E111.1<br/>Officer ends the back door re-inspection"]
  N_E112_1["E112.1<br/>Officer records the back door re-inspection"]
  N_E113_1["E113.1<br/>Officer returns to the tally office"]
  N_E114_1["E114.1<br/>Tally office creates a suspect registration for the three witnesses"]
  N_E007_1 --> N_E091_1
  N_E023_1 --> N_E097_1
  N_E030_1 --> N_E070_1
  N_E030_1 --> N_E080_1
  N_E031_1 --> N_E083_1
  N_E035_1 --> N_E063_1
  N_E035_1 --> N_E064_1
  N_E056_1 --> N_E063_1
  N_E062_1 --> N_E064_1
  N_E063_1 --> N_E065_1
  N_E064_1 --> N_E066_1
  N_E065_1 --> N_E067_1
  N_E066_1 --> N_E068_1
  N_E067_1 --> N_E069_1
  N_E067_1 --> N_E089_1
  N_E067_1 --> N_E094_1
  N_E068_1 --> N_E075_1
  N_E068_1 --> N_E089_1
  N_E069_1 --> N_E070_1
  N_E070_1 --> N_E071_1
  N_E071_1 --> N_E072_1
  N_E071_1 --> N_E089_1
  N_E072_1 --> N_E073_1
  N_E073_1 --> N_E074_1
  N_E074_1 --> N_E088_1
  N_E075_1 --> N_E076_1
  N_E076_1 --> N_E077_1
  N_E077_1 --> N_E078_1
  N_E078_1 --> N_E079_1
  N_E079_1 --> N_E080_1
  N_E080_1 --> N_E081_1
  N_E080_1 --> N_E082_1
  N_E081_1 --> N_E086_1
  N_E082_1 --> N_E083_1
  N_E083_1 --> N_E084_1
  N_E083_1 --> N_E085_1
  N_E084_1 --> N_E087_1
  N_E085_1 --> N_E086_1
  N_E085_1 --> N_E087_1
  N_E086_1 --> N_E089_1
  N_E086_1 --> N_E094_1
  N_E087_1 --> N_E089_1
  N_E087_1 --> N_E094_1
  N_E088_1 --> N_E089_1
  N_E089_1 --> N_E090_1
  N_E090_1 --> N_E100_1
  N_E090_1 --> N_E108_1
  N_E090_1 --> N_E114_1
  N_E091_1 --> N_E092_1
  N_E092_1 --> N_E093_1
  N_E094_1 --> N_E095_1
  N_E095_1 --> N_E096_1
  N_E096_1 --> N_E097_1
  N_E097_1 --> N_E098_1
  N_E098_1 --> N_E099_1
  N_E100_1 --> N_E101_1
  N_E101_1 --> N_E102_1
  N_E102_1 --> N_E103_1
  N_E103_1 --> N_E104_1
  N_E104_1 --> N_E105_1
  N_E105_1 --> N_E106_1
  N_E106_1 --> N_E107_1
  N_E107_1 --> N_E108_1
  N_E108_1 --> N_E109_1
  N_E109_1 --> N_E110_1
  N_E110_1 --> N_E111_1
  N_E111_1 --> N_E112_1
  N_E112_1 --> N_E113_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC003 | starts_together | E065.1 | E065.1 | E066.1 | E066.1 |
| CC004 | starts_together | E086.1 | E086.1 | E087.1 | E087.1 |

## Asset and Presentation Breakdown

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| A056 | ferry_original | Ferry Schedule Original Book | Assets/objects/Li/document.json |
| A057 | ferry_logbook | Ferry Schedule Copy | Assets/objects/Li/document.json |
| A058 | crane_original | Crane Ledger Original | Assets/objects/Li/document.json |
| A059 | crane_ledger | Crane Ledger Copy | Assets/objects/Li/document.json |
| A060 | drum_original | Drum Original Register | Assets/objects/Li/document.json |
| A061 | drum_register | Drum Copy | Assets/objects/Li/document.json |
| A062 | gate_original | Street Gate Original Record | Assets/objects/Li/document.json |
| A063 | gate_copy | Street Gate Copy | Assets/objects/Li/document.json |
| A064 | cart_original | Cart Original Register | Assets/objects/Li/document.json |
| A065 | cart_copy | Cart Copy | Assets/objects/Li/document.json |
| A066 | patrol_identification | Patrol Identification Record | Assets/objects/Li/document.json |
| A067 | crane_identification | Crane Worker Identification Record | Assets/objects/Li/document.json |
| A068 | key_original | Key Original Register | Assets/objects/Li/document.json |
| A069 | remaining_key | Original Key Left at the Tally Office | Assets/objects/Li/keys.json |
| A070 | key_register | Key Verification Copy | Assets/objects/Li/document.json |
| A071 | cart_tracks | Cart Rut Site | Assets/objects/Li/marker.json |
| A072 | riverbank_register | Riverbank Inspection Register | Assets/objects/Li/document.json |
| A073 | rope_sample | Rope Sample | Assets/objects/Li/rope.json |
| A074 | rope_compare | Rope Comparison Register | Assets/objects/Li/document.json |
| A075 | suspect_roster | Suspect Register | Assets/objects/Li/document.json |
| A076 | night_watch_log | Night Watch Post Log | Assets/objects/Li/document.json |
