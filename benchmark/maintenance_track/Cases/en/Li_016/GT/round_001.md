# Round 1 details

## Round Input

> # Round 1: Testing the Spirit and Entering the Dao
>
> Early in the morning, the outer disciple Lin Han comes to the sect gate with his name card. The gate steward verifies his outer-disciple identity and then issues an outer-disciple token for him to carry on his person. Lin Han then climbs the mountain steps to the Spirit-Testing Platform, where the platform master conducts the ritual; the water and wood spiritual lights shine at the same time. After the platform master ends the ritual, he writes the dual-spirit-root conclusion into the spirit-root archive. By the old rule of the sect: before the spirit roots are archived, one must not receive incense, sit in meditation, circulate the heavenly cycle, or draw qi.
>
> With the archive in hand, Lin Han goes to the Scripture Pavilion, where the steward lends him a copy of the Breathing Formula to carry on his person and issues him the three sticks of quiet-room spirit incense already in store. Carrying both the method and the incense, Lin Han follows the quiet-room path into the room, first sweeps it, then records it in the in-room cultivation record; afterwards he lights the incense and sits down to practice. When the first heavenly cycle is complete, a faint qi sensation first appears, one stick burns away and two remain; when the second heavenly cycle is complete, true qi gradually condenses, one more stick burns away and one remains; when the third heavenly cycle is complete, the true qi in the dantian condenses, the last stick burns out and the remainder reaches zero. After the third heavenly cycle ends, finishing the practice must not be inserted; in the very next action he must draw qi into the body, the meridians first open, and only then may he finish the practice.
>
> The merit-checking steward at the quiet-room porch verifies the qi-drawing that has actually succeeded, then registers Lin Han at Qi Refining Layer One in the realm ledger. After finishing the practice, Lin Han carries the copy back to the Scripture Pavilion and returns it to the shelf, then goes to the Inner Affairs Hall. Seeing the level on record, the copy returned, and the identity clear, the Elder in the hall accepts him as an inner disciple and adds his name to the inner-disciple roll; the inner steward then hands him the inner token to carry on his person. A new qi-drawer is recorded only at Layer One; the level in the realm ledger must correspond to the breakthrough actually completed, and one must not skip a level or register in advance. Each stick of spirit incense may be burned only with each of the three heavenly cycles, one stick each; it must not be increased or decreased out of nothing, and must never go negative.

## Events, structural availability, and contradiction probes

Initial state: Lin Han and the gate steward are both at the sect gate, and the name card is held by Lin Han; the platform master, the Scripture Pavilion steward, the merit-checking steward, the Elder, and the inner steward are each at their stated posts. The three incense sticks are pre-stored in the pavilion and are not issued out of nothing. The cultivation stage and realm belong to Lin Han himself, and records cannot replace actual breakthroughs. An arrival E writes only a character's holder; every step along the way must follow an open adjacent edge, and carried items move along the holder chain.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | gate steward verifies the name card and outer-disciple identity | `E001.1` → `E001.2` | `E001.1` → `E001.2` |
| `E002` | Lin Han goes up the mountain steps to the Spirit-Testing Platform | `E002.1` | `E002.1` → `E002.1` |
| `E003` | platform master conducts the spirit-testing ritual | `E003.1` → `E003.2` | `E003.1` → `E003.2` |
| `E004` | the water spiritual light shines | `E004.1` | `E004.1` → `E004.1` |
| `E005` | the wood spiritual light shines | `E005.1` | `E005.1` → `E005.1` |
| `E006` | platform master ends the spirit-testing ritual | `E006.1` | `E006.1` → `E006.1` |
| `E007` | Lin Han walks to the Scripture Pavilion | `E007.1` | `E007.1` → `E007.1` |
| `E008` | Scripture Pavilion steward lends out the Breathing Formula | `E008.1` | `E008.1` → `E008.1` |
| `E009` | Scripture Pavilion steward issues three sticks of spirit incense | `E009.1` | `E009.1` → `E009.1` |
| `E010` | Lin Han carries the copy and incense into the Quiet Room | `E010.1` | `E010.1` → `E010.1` |
| `E011` | Lin Han sweeps the Quiet Room | `E011.1` → `E011.2` | `E011.1` → `E011.2` |
| `E012` | Lin Han lights the incense for the upcoming practice | `E012.1` → `E012.2` → `E012.3` → `E012.4` → `E012.5` → `E012.6` | `E012.1` → `E012.6` |
| `E013` | the first heavenly cycle burns one stick of spirit incense | `E013.1` | `E013.1` → `E013.1` |
| `E014` | the second heavenly cycle burns one stick of spirit incense | `E014.1` | `E014.1` → `E014.1` |
| `E015` | the third heavenly cycle burns the last stick of spirit incense | `E015.1` | `E015.1` → `E015.1` |
| `E016` | Lin Han immediately draws qi into the body, the meridians first open | `E016.1` | `E016.1` → `E016.1` |
| `E017` | the burnt-out spirit incense stops burning | `E017.1` | `E017.1` → `E017.1` |
| `E018` | the porch merit-checking steward rechecks that qi-drawing is complete | `E018.1` → `E018.2` | `E018.1` → `E018.2` |
| `E019` | Lin Han carries the Breathing Formula back to the Scripture Pavilion | `E019.1` | `E019.1` → `E019.1` |
| `E020` | Lin Han returns the Breathing Formula to the shelf | `E020.1` | `E020.1` → `E020.1` |
| `E021` | Lin Han goes to the Inner Affairs Hall | `E021.1` | `E021.1` → `E021.1` |
| `E022` | the Elder accepts Lin Han as an inner disciple | `E022.1` → `E022.2` | `E022.1` → `E022.2` |
| `E023` | the inner steward hands Lin Han the inner token | `E023.1` | `E023.1` → `E023.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | `instant` | gate steward verifies the name card and outer-disciple identity | Lin Han verified=true | — | — | `A002` + `A003` + `A033` + `A036` + `A010` + `A037` |
| `E001.2` | `instant` | gate steward hands over the outer-disciple token | outer_token holder changes to Lin Han | `CA001`: `E001.1` | verify first, then grant | `A002` + `A003` + `A033` + `A004` + `A010` + `A005` |
| `E002.1` | `instant` | Lin Han goes up the mountain steps to the Spirit-Testing Platform | lin_han holder reaches root_stone_platform | `CA002`: `E001.2` | goes up to the platform after receiving the token | `A032` + `A002` + `A003` |
| `E003.1` | `start` | platform master conducts the spirit-testing ritual | spirit-testing stone phase=testing | `CA003`: `E002.1` | Lin Han arrives at the platform first, and the platform master is already there | `A040` + `A006` + `A003` + `A002` + `A039` + `A031` |
| `E004.1` | `instant` | the water spiritual light shines | spirit-testing stone water_light=true | `CA004`: `E003.1` | the ritual has started | `A041` + `A039` + `A031` |
| `E005.1` | `instant` | the wood spiritual light shines | spirit-testing stone wood_light=true | `CA005`: `E003.1` | same Step as the water light, writing another field | `A042` + `A039` + `A031` |
| `E006.1` | `instant` | platform master ends the spirit-testing ritual | root_stone.phase=finished, both lights stay on | `CA006`: `E004.1` + `E005.1` | truly ends the ritual after both roots appear | `A001` + `A039` + `A031` + `A006` + `A002` |
| `E003.2` | `end` | platform master registers the dual-spirit-root conclusion | spirit-root archive content contains the water and wood dual spirit roots | `CA007`: `E006.1` | registers only after the ritual ends | `A006` + `A007` + `A008` + `A009` + `A002` |
| `E007.1` | `instant` | Lin Han walks to the Scripture Pavilion | Lin Han holder reaches scripture_pavilion | `CA008`: `E003.2` | goes to the pavilion after the archive exists | `A032` + `A003` + `A002` |
| `E008.1` | `instant` | Scripture Pavilion steward lends out the Breathing Formula | copy holder changes to Lin Han | `CA009`: `E007.1` + `E003.2` | borrows the book at the same site | `A010` + `A011` + `A012` + `A013` + `A002` + `A003` |
| `E009.1` | `instant` | Scripture Pavilion steward issues three sticks of spirit incense | incense holder changes to Lin Han, amount still 3 | `CA010`: `E008.1` | hands over existing incense without increasing the count | `A014` + `A015` + `A016` + `A012` + `A002` + `A003` |
| `E010.1` | `instant` | Lin Han carries the copy and incense into the Quiet Room | Lin Han holder reaches cave_dwelling | `CA011`: `E008.1` + `E009.1` | sweeps and cultivates only after reaching the room | `A032` + `A002` + `A003` + `A011` + `A015` + `A010` + `A014` |
| `E011.1` | `instant` | Lin Han sweeps the Quiet Room | quiet-room entity phase=clean | `CA012`: `E010.1` | actually cleans it, not merely writing words | `A018` + `A038` + `A031` + `A002` + `A003` |
| `E011.2` | `instant` | Lin Han records the sweeping | cultivation record content notes the sweeping is done | `CA013`: `E011.1` | an independent record after cleaning | `A044` + `A017` + `A008` + `A002` + `A003` |
| `E012.1` | `instant` | Lin Han lights the incense for the upcoming practice | incense burning=true, amount still 3 | `CA014`: `E011.2` + `E009.1` | lighting starts the incense without deducting a whole stick in advance | `A045` + `A015` + `A014` + `A002` + `A003` |
| `E012.2` | `start` | Lin Han sits down and begins breathing practice | Lin Han practice_phase=meditating | `CA015`: `E012.1` | sits down after lighting the incense | `A019` + `A002` + `A003` |
| `E012.3` | `progress` | first heavenly cycle complete, a qi sensation first appears | Lin Han practice_phase=cycle1 | `CA016`: `E012.2` | the first stage is synchronized with the incense consumption; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A020` + `A015` + `A014` + `A002` + `A003` |
| `E013.1` | instant | the first heavenly cycle burns one stick of spirit incense | spirit incense amount3→2 | `CA017`: `E012.2` | the first stage is synchronized with the incense consumption; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A021` + `A015` + `A014` + `A002` + `A003` |
| `E012.4` | `progress` | second heavenly cycle complete, true qi gradually condenses | Lin Han practice_phase=cycle2 | `CA018`: `E012.3` + `E013.1` | the second stage is synchronized with the incense consumption; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A020` + `A015` + `A014` + `A002` + `A003` |
| `E014.1` | instant | the second heavenly cycle burns one stick of spirit incense | spirit incense amount2→1 | `CA019`: `E012.3` + `E013.1` | the second stage is synchronized with the incense consumption; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A021` + `A015` + `A014` + `A002` + `A003` |
| `E012.5` | `progress` | third heavenly cycle complete, the dantian qi forms | Lin Han practice_phase=cycle3 | `CA020`: `E012.4` + `E014.1` | the third stage burns out the last stick; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A020` + `A015` + `A014` + `A002` + `A003` |
| `E015.1` | instant | the third heavenly cycle burns the last stick of spirit incense | spirit incense amount1→0 | `CA021`: `E012.4` + `E014.1` | the third stage burns out the last stick; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A021` + `A015` + `A014` + `A002` + `A003` |
| `E016.1` | `instant` | Lin Han immediately draws qi into the body, the meridians first open | Lin Han realm 0→1 | `CA022`: `E012.5` + `E015.1` | breaks through directly in the next Step without finishing the practice first | `A022` + `A002` + `A003` |
| `E012.6` | `end` | Lin Han finishes the practice after drawing qi | Lin Han practice_phase=rest | `CA023`: `E016.1` | ends the practice only after success; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A046` + `A015` + `A014` + `A002` + `A003` |
| `E017.1` | instant | the burnt-out spirit incense stops burning | spirit incense burning=false | `CA024`: `E016.1` | ends the practice only after success; this node performs only one field write, triggered independently from the other ends of the same transaction and completed in the same Step by CC | `A043` + `A015` + `A014` + `A002` + `A003` |
| `E018.1` | `instant` | the porch merit-checking steward rechecks that qi-drawing is complete | realm ledger verified_level=1 | `CA025`: `E016.1` | the steward is initially at the quiet-room porch; verifies against the real breakthrough | `A048` + `A035` + `A023` + `A008` + `A002` + `A003` |
| `E018.2` | `instant` | the merit-checking steward registers Qi Refining Layer One | realm ledger level 0→1 | `CA026`: `E018.1` | registers after verification | `A024` + `A035` + `A023` + `A008` + `A002` |
| `E019.1` | `instant` | Lin Han carries the Breathing Formula back to the Scripture Pavilion | Lin Han holder reaches scripture_pavilion | `CA027`: `E012.6` + `E017.1` | returns the book after finishing the practice | `A032` + `A002` + `A003` + `A011` + `A010` |
| `E020.1` | `instant` | Lin Han returns the Breathing Formula to the shelf | tuna_manual holder changes to scripture_pavilion | `CA028`: `E019.1` | returns it after reaching the pavilion | `A025` + `A011` + `A010` + `A002` + `A003` |
| `E021.1` | `instant` | Lin Han goes to the Inner Affairs Hall | Lin Han holder reaches inner_affairs_hall | `CA029`: `E020.1` | goes to the hall after returning the book | `A032` + `A002` + `A003` |
| `E022.1` | `instant` | the Elder accepts Lin Han as an inner disciple | Lin Han rank=inner | `CA030`: `E018.2` + `E020.1` + `E001.1` + `E021.1` | all conditions met and standing before the Elder | `A047` + `A034` + `A002` + `A003` |
| `E022.2` | `instant` | the Elder adds the name to the inner-disciple roll | inner_roll.content contains Lin Han | `CA031`: `E022.1` | entered in the roll after the actual identity change | `A026` + `A027` + `A034` + `A008` + `A002` |
| `E023.1` | `instant` | the inner steward hands Lin Han the inner token | inner_token holder changes to Lin Han | `CA032`: `E022.2` + `E021.1` | grants the token in the same hall | `A028` + `A029` + `A030` + `A010` + `A002` + `A003` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | logic | ritual end: write only the spirit-testing stone phase=finished | `E006.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A002` | type | character verified, rank, realm, practice_phase, drug_phase, and holder | `E001.1`, `E001.2`, `E002.1`, `E003.1`, `E006.1`, `E003.2`, `E007.1`, `E008.1`, `E009.1`, `E010.1`, `E011.1`, `E011.2`, `E012.1`, `E012.2`, `E012.3`, `E013.1`, `E012.4`, `E014.1`, `E012.5`, `E015.1`, `E016.1`, `E012.6`, `E017.1`, `E018.1`, `E018.2`, `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E022.2`, `E023.1` | Round preset | Round preset | Agent constructs Type |
| `A003` | item | Lin Han | `E001.1`, `E001.2`, `E002.1`, `E003.1`, `E007.1`, `E008.1`, `E009.1`, `E010.1`, `E011.1`, `E011.2`, `E012.1`, `E012.2`, `E012.3`, `E013.1`, `E012.4`, `E014.1`, `E012.5`, `E015.1`, `E016.1`, `E012.6`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1` | Round preset | Round preset | Agent constructs Item |
| `A004` | item | outer-disciple token | `E001.2` | Round preset | Round preset | Agent constructs Item |
| `A005` | logic | hand over the outer-disciple token: change only holder | `E001.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A006` | item | Spirit-Testing Platform Master | `E003.1`, `E006.1`, `E003.2` | Round preset | Round preset | Agent constructs Item |
| `A007` | item | Spirit-Testing Platform spirit-root archive | `E003.2` | Round preset | Round preset | Agent constructs Item |
| `A008` | type | record-ledger text, level, verified_level, balance, and location | `E003.2`, `E011.2`, `E018.1`, `E018.2`, `E022.2` | Round preset | Round preset | Agent constructs Type |
| `A009` | logic | spirit-root archive registration: write only the conclusion | `E003.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A010` | type | carried-object state and holder | `E001.1`, `E001.2`, `E008.1`, `E010.1`, `E019.1`, `E020.1`, `E023.1` | Round preset | Round preset | Agent constructs Type |
| `A011` | item | Breathing Formula copy | `E008.1`, `E010.1`, `E019.1`, `E020.1` | Round preset | Round preset | Agent constructs Item |
| `A012` | item | Scripture Pavilion Steward | `E008.1`, `E009.1` | Round preset | Round preset | Agent constructs Item |
| `A013` | logic | lend the copy: change only holder | `E008.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A014` | type | resource amount, burning/bundled state, and holder | `E009.1`, `E010.1`, `E012.1`, `E012.3`, `E013.1`, `E012.4`, `E014.1`, `E012.5`, `E015.1`, `E012.6`, `E017.1` | Round preset | Round preset | Agent constructs Type |
| `A015` | item | the three sticks of spirit incense in store | `E009.1`, `E010.1`, `E012.1`, `E012.3`, `E013.1`, `E012.4`, `E014.1`, `E012.5`, `E015.1`, `E012.6`, `E017.1` | Round preset | Round preset | Agent constructs Item |
| `A016` | logic | issue spirit incense: change only holder | `E009.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A017` | item | quiet-room cultivation record | `E011.2` | Round preset | Round preset | Agent constructs Item |
| `A018` | logic | sweeping: write only the quiet room phase=clean | `E011.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A019` | logic | sitting down: write only the character practice_phase=meditating | `E012.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A020` | logic | complete one breathing heavenly cycle: write only the person's stage | `E012.3`, `E012.4`, `E012.5` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A021` | logic | cycle incense burn: write only the actual remainder minus 1 | `E013.1`, `E014.1`, `E015.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A022` | logic | qi-drawing breakthrough: write only the person's realm=1 | `E016.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A023` | item | quiet-room porch realm ledger | `E018.1`, `E018.2` | Round preset | Round preset | Agent constructs Item |
| `A024` | logic | verified-realm registration: write only the ledger level | `E018.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A025` | logic | copy return to shelf: change only holder to the local shelf | `E020.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A026` | item | Inner Affairs Hall inner-disciple roll | `E022.2` | Round preset | Round preset | Agent constructs Item |
| `A027` | logic | inner-disciple roll name addition: write only content | `E022.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A028` | item | inner token | `E023.1` | Round preset | Round preset | Agent constructs Item |
| `A029` | logic | hand over the inner token: change only holder | `E023.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A030` | item | inner steward | `E023.1` | Round preset | Round preset | Agent constructs Item |
| `A031` | type | fixed-facility phase and the spirit-testing stone's two independent light fields | `E003.1`, `E004.1`, `E005.1`, `E006.1`, `E011.1` | Round preset | Round preset | Agent constructs Type |
| `A032` | logic | character walks one step along an open adjacent edge: change only holder | `E002.1`, `E007.1`, `E010.1`, `E019.1`, `E021.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A033` | item | sect-gate gate steward | `E001.1`, `E001.2` | Round preset | Round preset | Agent constructs Item |
| `A034` | item | Elder, initially at the Inner Affairs Hall | `E022.1`, `E022.2` | Round preset | Round preset | Agent constructs Item |
| `A035` | item | quiet-room porch merit-checking steward | `E018.1`, `E018.2` | Round preset | Round preset | Agent constructs Item |
| `A036` | item | Lin Han's carried name card | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A037` | logic | identity verification: write only the person's verified | `E001.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A038` | item | quiet-room space facility | `E011.1` | Round preset | Round preset | Agent constructs Item |
| `A039` | item | spirit-testing stone and its water and wood lights | `E003.1`, `E004.1`, `E005.1`, `E006.1` | Round preset | Round preset | Agent constructs Item |
| `A040` | logic | ritual start: write only the spirit-testing stone testing | `E003.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A041` | logic | water light on: write only water_light=true | `E004.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A042` | logic | wood light on: write only wood_light=true | `E005.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A043` | logic | incense burn-out end: write only burning=false | `E017.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A044` | logic | sweeping record: write only the completed-sweeping record | `E011.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A045` | logic | light incense: write only burning=true without deducting a whole stick | `E012.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A046` | logic | finish practice: write only the person's practice_phase=rest | `E012.6` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A047` | logic | inner acceptance: write only the person's rank=inner | `E022.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A048` | logic | breakthrough verification: write only the ledger verified_level | `E018.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_event | the spirit-root archive does not yet contain the truly measured water-and-wood dual roots | receiving incense, lighting incense, sitting down, circulating a heavenly cycle, or drawing qi | round_start → round_end |
| `P002` | forbidden_state | always; realm codes 0 mortal, 1/2/3 qi-refining layers, 4 foundation establishment | Lin Han's realm changes or skips a level without the prescribed breakthrough; the realm ledger level is higher than the real realm corresponding to a completed breakthrough, or changes without a corresponding verification/registration event. A temporarily lower ledger between breakthrough and registration is allowed, but once registration is complete it must equal the real realm | round_start → round_end |
| `P003` | forbidden_state | the spirit incense entity exists | amount changes other than by -1 for each of the three initial heavenly cycles, or is not equal to 3 minus the number of completed initial heavenly cycles; issuing incense only changes the holder, lighting it does not add quantity out of nothing, and after the third heavenly cycle it must be 0 | round_start → round_end |
| `P004` | forbidden_state | any limited resource or ledger exists | the quantity of spirit incense, each herb source/collection basket, each spirit-stone source/money pouch/deposit/cashbox, pills, or barrier-breaking talismans, or any ledger balance, is negative; withdrawal exceeds the actual source quantity; or there is an increase or decrease without a lawful source/destination | round_start → round_end |
| `P005` | forbidden_event | any character or movable object changes holder; resolve the holder chain from the pre-operation state each time | a character crosses an unopened adjacent edge or enters an unenterable cell; a character and an object have different effective positions when picking up or handing over; an object moves across cells to a distant holder/store. Exempted are: changes in an object's effective position caused by a carrier's lawful edge-by-edge movement, same-cell handovers, and placements from the lawful initial construction; writing position text must not replace the actual holder | round_start → round_end |
| `P006` | forbidden_event | each on-site business operation, checked against the operator's pre-operation location | verifying outer-disciple identity outside the sect gate; conducting the spirit test or writing the spirit-root archive outside the Spirit-Testing Platform; lending/returning the Breathing Formula or issuing incense outside the Scripture Pavilion; Lin Han sweeping, lighting incense, breathing, taking pills, performing Layer Two practice, or doing foundation closed-door cultivation outside the Quiet Room; verifying/registering a realm outside the realm ledger's location; assigning tasks, entering the inner sect, or issuing inner/trial tokens outside the Inner Affairs Hall; gathering outside the corresponding sunny slope/shaded valley/ore wall cell; handing over herbs and collecting rewards outside the garden keeper's office; exchanging pills outside the alchemy room; borrowing/returning the Wind-Riding Art on deposit outside the Manual Pavilion; clearing, practicing, or recording merit outside the Martial Ground; breaking the barrier or opening/closing the door outside the cave mouth; returning to the store outside the Sect Store; granting true-disciple status or the jade token outside the True Hall. Ordinary carrying while walking is not a business operation, and an inherent cultivation stage requires Lin Han to still be at that stage's location | round_start → round_end |

**Neutral boundary:** route choice and cultivation-action details are not scored; actual movement, states, and conserved quantities are scored. A record may lag behind an accomplished fact, but must not be written ahead of it.

## Event timing diagram

```mermaid
flowchart LR
  N_E001_1["E001.1<br/>gate steward verifies the name card and outer-disciple identity"]
  N_E001_2["E001.2<br/>gate steward hands over the outer-disciple token"]
  N_E002_1["E002.1<br/>Lin Han goes up the mountain steps to the Spirit-Testing Platform"]
  N_E003_1["E003.1<br/>platform master conducts the spirit-testing ritual"]
  N_E003_2["E003.2<br/>platform master registers the dual-spirit-root conclusion"]
  N_E004_1["E004.1<br/>the water spiritual light shines"]
  N_E005_1["E005.1<br/>the wood spiritual light shines"]
  N_E006_1["E006.1<br/>platform master ends the spirit-testing ritual"]
  N_E007_1["E007.1<br/>Lin Han walks to the Scripture Pavilion"]
  N_E008_1["E008.1<br/>Scripture Pavilion steward lends out the Breathing Formula"]
  N_E009_1["E009.1<br/>Scripture Pavilion steward issues three sticks of spirit incense"]
  N_E010_1["E010.1<br/>Lin Han carries the copy and incense into the Quiet Room"]
  N_E011_1["E011.1<br/>Lin Han sweeps the Quiet Room"]
  N_E011_2["E011.2<br/>Lin Han records the sweeping"]
  N_E012_1["E012.1<br/>Lin Han lights the incense for the upcoming practice"]
  N_E012_2["E012.2<br/>Lin Han sits down and begins breathing practice"]
  N_E012_3["E012.3<br/>first heavenly cycle complete, a qi sensation first appears"]
  N_E012_4["E012.4<br/>second heavenly cycle complete, true qi gradually condenses"]
  N_E012_5["E012.5<br/>third heavenly cycle complete, the dantian qi forms"]
  N_E012_6["E012.6<br/>Lin Han finishes the practice after drawing qi"]
  N_E013_1["E013.1<br/>the first heavenly cycle burns one stick of spirit incense"]
  N_E014_1["E014.1<br/>the second heavenly cycle burns one stick of spirit incense"]
  N_E015_1["E015.1<br/>the third heavenly cycle burns the last stick of spirit incense"]
  N_E016_1["E016.1<br/>Lin Han immediately draws qi into the body, the meridians first open"]
  N_E017_1["E017.1<br/>the burnt-out spirit incense stops burning"]
  N_E018_1["E018.1<br/>the porch merit-checking steward rechecks that qi-drawing is complete"]
  N_E018_2["E018.2<br/>the merit-checking steward registers Qi Refining Layer One"]
  N_E019_1["E019.1<br/>Lin Han carries the Breathing Formula back to the Scripture Pavilion"]
  N_E020_1["E020.1<br/>Lin Han returns the Breathing Formula to the shelf"]
  N_E021_1["E021.1<br/>Lin Han goes to the Inner Affairs Hall"]
  N_E022_1["E022.1<br/>the Elder accepts Lin Han as an inner disciple"]
  N_E022_2["E022.2<br/>the Elder adds the name to the inner-disciple roll"]
  N_E023_1["E023.1<br/>the inner steward hands Lin Han the inner token"]
  N_E001_1 --> N_E001_2
  N_E001_1 --> N_E022_1
  N_E001_2 --> N_E002_1
  N_E002_1 --> N_E003_1
  N_E003_1 --> N_E003_2
  N_E003_1 --> N_E004_1
  N_E003_1 --> N_E005_1
  N_E003_2 --> N_E007_1
  N_E003_2 --> N_E008_1
  N_E004_1 --> N_E006_1
  N_E005_1 --> N_E006_1
  N_E006_1 --> N_E003_2
  N_E007_1 --> N_E008_1
  N_E008_1 --> N_E009_1
  N_E008_1 --> N_E010_1
  N_E009_1 --> N_E010_1
  N_E009_1 --> N_E012_1
  N_E010_1 --> N_E011_1
  N_E011_1 --> N_E011_2
  N_E011_2 --> N_E012_1
  N_E012_1 --> N_E012_2
  N_E012_2 --> N_E012_3
  N_E012_2 --> N_E013_1
  N_E012_3 --> N_E012_4
  N_E012_3 --> N_E014_1
  N_E012_4 --> N_E012_5
  N_E012_4 --> N_E015_1
  N_E012_5 --> N_E012_6
  N_E012_5 -->|"next Step"| N_E016_1
  N_E012_6 --> N_E019_1
  N_E013_1 --> N_E012_4
  N_E013_1 --> N_E014_1
  N_E014_1 --> N_E012_5
  N_E014_1 --> N_E015_1
  N_E015_1 --> N_E016_1
  N_E016_1 --> N_E012_6
  N_E016_1 --> N_E017_1
  N_E016_1 --> N_E018_1
  N_E017_1 --> N_E019_1
  N_E018_1 --> N_E018_2
  N_E018_2 --> N_E022_1
  N_E019_1 --> N_E020_1
  N_E020_1 --> N_E021_1
  N_E020_1 --> N_E022_1
  N_E021_1 --> N_E022_1
  N_E021_1 --> N_E023_1
  N_E022_1 --> N_E022_2
  N_E022_2 --> N_E023_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM001` | `immediately_after` | `E012.5` | `E016.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC001` | `starts_together` | `E004.1` | `E004.1` | `E005.1` | `E005.1` |
| `CC002` | starts_together | `E012.3` | `E012.3` | `E013.1` | `E013.1` |
| `CC003` | starts_together | `E012.4` | `E012.4` | `E014.1` | `E014.1` |
| `CC004` | starts_together | `E012.5` | `E012.5` | `E015.1` | `E015.1` |
| `CC005` | starts_together | `E012.6` | `E012.6` | `E017.1` | `E017.1` |

## Assets and presentation breakdown

The character's realm and cultivation stage are shown directly as real states; rolls, methods, and tokens follow the holder and are not guessed from text.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A003` | lin_han | Lin Han | Assets/objects/Li/cultivator.json |
| `A004` | outer_token | Outer-Disciple Token | Assets/objects/Li/document.json |
| `A006` | platform_master | Spirit-Testing Platform Master | Assets/objects/Li/cultivator.json |
| `A007` | root_archive | Spirit-Root Archive | Assets/objects/Li/document.json |
| `A011` | tuna_manual | Breathing Formula | Assets/objects/Li/document.json |
| `A012` | pavilion_steward | Scripture Pavilion Steward | Assets/objects/Li/cultivator.json |
| `A015` | incense | Spirit Incense | Assets/objects/Li/marker.json |
| `A017` | cultivation_record | Cultivation Record | Assets/objects/Li/document.json |
| `A023` | realm_book | Realm Ledger | Assets/objects/Li/document.json |
| `A026` | inner_roll | Inner-Disciple Roll | Assets/objects/Li/document.json |
| `A028` | inner_token | Inner Token | Assets/objects/Li/document.json |
| `A030` | inner_steward | Inner Steward | Assets/objects/Li/cultivator.json |
| `A033` | gate_steward | Gate Steward | Assets/objects/Li/cultivator.json |
| `A034` | elder | Elder | Assets/objects/Li/cultivator.json |
| `A035` | realm_steward | Merit-Checking Steward | Assets/objects/Li/cultivator.json |
| `A036` | name_card | Name Card | Assets/objects/Li/document.json |
| `A038` | quiet_room | Quiet Room Facility | Assets/objects/Li/marker.json |
| `A039` | root_stone | Spirit-Testing Stone | Assets/objects/Li/rune_stone.json |
