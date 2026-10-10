# Round 1 Details

## Round Input

> # Round 1: Three Runes, Two Fusions
>
> On the opening day of the Rune Artisan Guild exam, the apprentice walks from the Gate Court into the Exam Lobby to check in, then receives the exam token from the examiner waiting there; the assigned topic is "Steam and Flame-Wind." The exam rules state from the outset: before the exam token is issued, the apprentice must not touch the rune stones in the Elemental Vault, and must not carve any finished rune; combining a water pattern with a wind pattern is taboo, and no annihilation-type synthesis may appear at all; rune-stone stock and every ledger may change only for a justified reason, no balance may be written as negative, and after synthesis the remainder must agree with the quota minus the amount used, so any unjustified increase or decrease is non-compliant.
>
> With the exam token, the apprentice goes to the Elemental Vault and draws four rune stones at the quota, then goes to the Inscribing Desk and begins carving. Two fire runes are to be carved: first fire rune one, then fire rune two; the water rune's first cut is flawed, so its old pattern must be ground away and recarved before it is complete; the wind rune is carved afterward. With each rune carved, the rune-stone stock must be reduced and its remainder recorded at once; the water rune is recarved on the original stone and consumes no further stone. Once the four runes are complete comes synthesis: fire rune one combines with the water rune into one steam rune; fire rune two combines with the wind rune into one flame-wind rune, each fusion consuming the corresponding material runes. After both fusions, the apprentice rechecks the materials used and the finished runes, and enters them in the rune-material ledger at the Inscribing Desk.
>
> The apprentice picks up the two finished runes, carries them along the hall corridor to the Judging Desk, and hands them in together. After issuing the order, the examiner also walks to the Judging Desk, inspects the two runes, records the passing assessment, and adds the apprentice's name to the Artisan Register. This first exam ends here.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** the apprentice starts at the Gate Court, and the examiner and exam token are in the Exam Lobby; an unformed rune is only a result slot on the Inscribing Desk and does not count as a finished product. Each E may be completed by one of several single-path Logics for that behavior, and a record cannot replace the actual state; movement must change the holder, and carried objects are resolved along the holding chain.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | The apprentice enters the Exam Lobby along the path | `E001.1` | `E001.1` → `E001.1` |
| `E002` | The apprentice checks in at the lobby | `E002.1` | `E002.1` → `E002.1` |
| `E003` | The examiner hands the exam token to the apprentice | `E003.1` | `E003.1` → `E003.1` |
| `E004` | The apprentice walks to the Elemental Vault | `E004.1` | `E004.1` → `E004.1` |
| `E005` | The apprentice draws four rune stones at the quota | `E005.1` | `E005.1` → `E005.1` |
| `E006` | The apprentice carries the rune stones to the Inscribing Desk | `E006.1` | `E006.1` → `E006.1` |
| `E007` | The apprentice carves fire rune one and spends one stone | `E007.1` | `E007.1` → `E007.1` |
| `E008` | Carving fire rune one spends one rune stone | `E008.1` | `E008.1` → `E008.1` |
| `E009` | The apprentice carves fire rune two, spending one stone | `E009.1` | `E009.1` → `E009.1` |
| `E010` | Carving fire rune two spends one rune stone | `E010.1` | `E010.1` → `E010.1` |
| `E011` | The apprentice's first cut of the water rune is flawed and spends one stone | `E011.1` | `E011.1` → `E011.1` |
| `E012` | The first cut of the water rune spends one rune stone | `E012.1` | `E012.1` → `E012.1` |
| `E013` | The apprentice grinds away the water rune's old pattern | `E013.1` → `E013.2` | `E013.1` → `E013.2` |
| `E014` | The apprentice carves the wind rune and spends the last stone | `E014.1` | `E014.1` → `E014.1` |
| `E015` | Carving the wind rune spends the last rune stone | `E015.1` | `E015.1` → `E015.1` |
| `E016` | The apprentice synthesizes the steam rune | `E016.1` | `E016.1` → `E016.1` |
| `E017` | Steam synthesis consumes fire rune one | `E017.1` | `E017.1` → `E017.1` |
| `E018` | Steam synthesis consumes the water rune | `E018.1` | `E018.1` → `E018.1` |
| `E019` | The apprentice synthesizes the flame-wind rune | `E019.1` | `E019.1` → `E019.1` |
| `E020` | Flame-wind synthesis consumes fire rune two | `E020.1` | `E020.1` → `E020.1` |
| `E021` | Flame-wind synthesis consumes the wind rune | `E021.1` | `E021.1` → `E021.1` |
| `E022` | The apprentice rechecks materials at the Inscribing Desk and enters the ledger | `E022.1` → `E022.2` → `E022.3` | `E022.1` → `E022.3` |
| `E023` | The apprentice carries the two runes to the Judging Desk | `E023.1` | `E023.1` → `E023.1` |
| `E024` | The examiner walks from the lobby to the Judging Desk | `E024.1` | `E024.1` → `E024.1` |
| `E025` | The apprentice hands in the steam rune | `E025.1` | `E025.1` → `E025.1` |
| `E026` | The apprentice hands in the flame-wind rune | `E026.1` | `E026.1` → `E026.1` |
| `E027` | The examiner inspects the steam rune | `E027.1` → `E027.2` → `E027.3` | `E027.1` → `E027.3` |
| `E028` | The examiner adds the apprentice's name to the Artisan Register | `E028.1` | `E028.1` → `E028.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | `instant` | The apprentice enters the Exam Lobby along the path | The apprentice's actual holder is exam_lobby | — | — | `A031` + `A012` + `A025` |
| `E002.1` | `instant` | The apprentice checks in at the lobby | The apprentice's ready=true | `CA001`: `E001.1` | Checks in after arriving | `A001` + `A012` + `A025` |
| `E003.1` | `instant` | The examiner hands the exam token to the apprentice | The token's holder transfers to the apprentice; token receipt is judged by actual holding | `CA002`: `E002.1` | Hand-over in the same hall | `A002` + `A012` + `A013` + `A014` + `A025` + `A028` |
| `E004.1` | `instant` | The apprentice walks to the Elemental Vault | The apprentice's holder is elemental_vault | `CA003`: `E003.1` | Goes to the vault with the token | `A031` + `A012` + `A025` |
| `E005.1` | `instant` | The apprentice draws four rune stones at the quota | Rune-stone amount stays 4, holder transfers to the apprentice | `CA004`: `E004.1` + `E003.1` | Draws on the spot; does not produce stones from nothing | `A003` + `A012` + `A015` + `A025` + `A027` + `A014` + `A028` |
| `E006.1` | `instant` | The apprentice carries the rune stones to the Inscribing Desk | The apprentice's holder is inscribing_desk, and the rune stones travel along | `CA005`: `E005.1` | Carves only after reaching the desk | `A031` + `A012` + `A015` + `A025` + `A027` |
| `E007.1` | `instant` | The apprentice carves fire rune one | Fire rune one status=ready | `CA006`: `E006.1` | Made from the drawn rune stone; the legal holder-type reference for the rune category must already be resolved; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A004` + `A012` + `A015` + `A016` + `A025` + `A026` + `A027` + `A035` + `A036` |
| `E008.1` | instant | Carving fire rune one spends one rune stone | Rune-stone amount 4→3 | `CA007`: `E006.1` | Made from the drawn rune stone; the legal holder-type reference for the rune category must already be resolved; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A005` + `A012` + `A015` + `A016` + `A025` + `A026` + `A027` + `A035` + `A036` |
| `E009.1` | `instant` | The apprentice carves fire rune two | Fire rune two status=ready | `CA008`: `E007.1` + `E008.1` | The source states an explicit order; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A004` + `A012` + `A015` + `A017` + `A025` + `A026` + `A027` |
| `E010.1` | instant | Carving fire rune two spends one rune stone | Rune-stone amount 3→2 | `CA009`: `E007.1` + `E008.1` | The source states an explicit order; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A005` + `A012` + `A015` + `A017` + `A025` + `A026` + `A027` |
| `E011.1` | `instant` | The apprentice's first cut of the water rune is flawed | Water rune status=flawed | `CA010`: `E009.1` + `E010.1` | Carved in sequence; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A004` + `A012` + `A015` + `A018` + `A025` + `A026` + `A027` |
| `E012.1` | instant | The first cut of the water rune spends one rune stone | Rune-stone amount 2→1 | `CA011`: `E009.1` + `E010.1` | Carved in sequence; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A005` + `A012` + `A015` + `A018` + `A025` + `A026` + `A027` |
| `E013.1` | `instant` | The apprentice grinds away the water rune's old pattern | The same water rune flawed→ground, rune stones still 1 | `CA012`: `E011.1` + `E012.1` | Ground only when flawed | `A032` + `A012` + `A018` + `A025` + `A026` |
| `E013.2` | `instant` | The apprentice recarves the water rune on the original stone | The same water rune ground→ready, with no extra stone deducted | `CA013`: `E013.1` | Recarved after being ground clean | `A033` + `A012` + `A018` + `A025` + `A026` |
| `E014.1` | `instant` | The apprentice carves the wind rune | Wind rune status=ready | `CA014`: `E013.2` | Carves the wind rune after the water rune is finished; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A004` + `A012` + `A015` + `A019` + `A025` + `A026` + `A027` |
| `E015.1` | instant | Carving the wind rune spends the last rune stone | Rune-stone amount 1→0 | `CA015`: `E013.2` | Carves the wind rune after the water rune is finished; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A005` + `A012` + `A015` + `A019` + `A025` + `A026` + `A027` |
| `E016.1` | `instant` | The apprentice synthesizes the steam rune | Steam rune status unmade→ready | `CA016`: `E007.1` + `E008.1` + `E013.2` + `E014.1` + `E015.1` | Synthesizes only when all four runes are ready; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A006` + `A012` + `A016` + `A018` + `A020` + `A025` + `A026` |
| `E017.1` | `instant` | Steam synthesis consumes fire rune one | Fire rune one status ready→consumed | `CA017`: `E007.1` + `E008.1` + `E013.2` + `E014.1` + `E015.1` | Synthesizes only when all four runes are ready; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A007` + `A012` + `A016` + `A018` + `A020` + `A025` + `A026` |
| `E018.1` | `instant` | Steam synthesis consumes the water rune | Water rune status ready→consumed | `CA018`: `E007.1` + `E008.1` + `E013.2` + `E014.1` + `E015.1` | Synthesizes only when all four runes are ready; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A007` + `A012` + `A016` + `A018` + `A020` + `A025` + `A026` |
| `E019.1` | `instant` | The apprentice synthesizes the flame-wind rune | Flame-wind rune status unmade→ready | `CA019`: `E009.1` + `E010.1` + `E014.1` + `E015.1` | All four runes ready and materials unconsumed; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A006` + `A012` + `A017` + `A019` + `A021` + `A025` + `A026` |
| `E020.1` | `instant` | Flame-wind synthesis consumes fire rune two | Fire rune two status ready→consumed | `CA020`: `E009.1` + `E010.1` + `E014.1` + `E015.1` | All four runes ready and materials unconsumed; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A007` + `A012` + `A017` + `A019` + `A021` + `A025` + `A026` |
| `E021.1` | `instant` | Flame-wind synthesis consumes the wind rune | Wind rune status ready→consumed | `CA021`: `E009.1` + `E010.1` + `E014.1` + `E015.1` | All four runes ready and materials unconsumed; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A007` + `A012` + `A017` + `A019` + `A021` + `A025` + `A026` |
| `E022.1` | `instant` | The apprentice rechecks materials at the Inscribing Desk and enters the ledger | The rune-material ledger records 4 drawn, 4 used, 0 remaining, all 4 base runes consumed and 2 composite runes | `CA022`: `E016.1` + `E017.1` + `E018.1` + `E019.1` + `E020.1` + `E021.1` | The ledger entry reflects the actual state | `A008` + `A012` + `A015` + `A022` + `A025` + `A027` + `A029` |
| `E022.2` | `instant` | The apprentice picks up the steam rune | Steam rune holder transfers to the apprentice | `CA023`: `E022.1` | Checks the ledger before picking up the rune | `A030` + `A012` + `A020` + `A025` + `A026` |
| `E022.3` | `instant` | The apprentice picks up the flame-wind rune | Flame-wind rune holder transfers to the apprentice | `CA024`: `E022.1` | Checks the ledger before picking up the rune | `A030` + `A012` + `A021` + `A025` + `A026` |
| `E023.1` | `instant` | The apprentice carries the two runes to the Judging Desk | The apprentice's holder is judging_desk, both runes still held by the apprentice | `CA025`: `E022.2` + `E022.3` | Transport and hand-over are separate | `A031` + `A012` + `A020` + `A021` + `A025` + `A026` |
| `E024.1` | `instant` | The examiner walks from the lobby to the Judging Desk | The examiner's holder is judging_desk | `CA026`: `E003.1` | Goes to the judging point after issuing the order | `A031` + `A013` + `A025` |
| `E025.1` | `instant` | The apprentice hands in the steam rune | Steam rune holder transfers to judging_desk | `CA027`: `E023.1` | Already at the delivery point | `A009` + `A012` + `A020` + `A025` + `A026` |
| `E026.1` | `instant` | The apprentice hands in the flame-wind rune | Flame-wind rune holder transfers to judging_desk | `CA028`: `E023.1` | Already at the delivery point | `A009` + `A012` + `A021` + `A025` + `A026` |
| `E027.1` | `instant` | The examiner inspects the steam rune | Steam rune inspected=true | `CA029`: `E025.1` + `E026.1` + `E024.1` | Both runes have arrived and the examiner is at the desk | `A034` + `A013` + `A020` + `A025` + `A026` |
| `E027.2` | `instant` | The examiner inspects the flame-wind rune | Flame-wind rune inspected=true | `CA030`: `E025.1` + `E026.1` + `E024.1` | Both runes have arrived and the examiner is at the desk | `A034` + `A013` + `A021` + `A025` + `A026` |
| `E027.3` | `instant` | The examiner records the passing first-exam assessment | The assessment record notes both runes qualified | `CA031`: `E027.1` + `E027.2` | Records only after inspection is complete | `A010` + `A013` + `A023` + `A025` + `A029` |
| `E028.1` | `instant` | The examiner adds the apprentice's name to the Artisan Register | The Artisan Register contains the apprentice's first-exam pass | `CA032`: `E027.3` | Enters the register after the assessment passes | `A011` + `A012` + `A013` + `A024` + `A025` + `A029` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | logic | Check-in: writes only the person's ready | `E002.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A002` | logic | Issue the exam token: only transfers the token holder | `E003.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A003` | logic | Quota stone draw: only transfers the stock holder, no amount increase | `E005.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A004` | logic | First carve of one base rune: writes only ready or flawed | `E007.1`, `E009.1`, `E011.1`, `E014.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A005` | logic | Carving stone deduction: writes only the rune stone's actual remainder | `E008.1`, `E010.1`, `E012.1`, `E015.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A006` | logic | Produce one composite rune: writes only the product's ready | `E016.1`, `E019.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A007` | logic | Synthesis consumes one material rune: writes only consumed | `E017.1`, `E018.1`, `E020.1`, `E021.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A008` | logic | Rune-material ledger entry: writes only that ledger's content | `E022.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A009` | logic | Deliver one rune at the Judging Desk: only transfers the holder | `E025.1`, `E026.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A010` | logic | Record the assessment conclusion of a completed inspection | `E027.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A011` | logic | Add a name to the Artisan Register: writes only the register content | `E028.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A012` | item | Apprentice | `E001.1`, `E002.1`, `E003.1`, `E004.1`, `E005.1`, `E006.1`, `E007.1`, `E008.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E013.1`, `E013.2`, `E014.1`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E022.2`, `E022.3`, `E023.1`, `E025.1`, `E026.1`, `E028.1` | Round preset | Round preset | Agent constructs Item |
| `A013` | item | Examiner | `E003.1`, `E024.1`, `E027.1`, `E027.2`, `E027.3`, `E028.1` | Round preset | Round preset | Agent constructs Item |
| `A014` | item | Exam Token | `E003.1`, `E005.1` | Round preset | Round preset | Agent constructs Item |
| `A015` | item | stock object of the same batch of four rune stones | `E005.1`, `E006.1`, `E007.1`, `E008.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E014.1`, `E015.1`, `E022.1` | Round preset | Round preset | Agent constructs Item |
| `A016` | item | Fire Rune One | `E007.1`, `E008.1`, `E016.1`, `E017.1`, `E018.1` | Round preset | Round preset | Agent constructs Item |
| `A017` | item | Fire Rune Two | `E009.1`, `E010.1`, `E019.1`, `E020.1`, `E021.1` | Round preset | Round preset | Agent constructs Item |
| `A018` | item | Water Rune (the same identity through first carving, grinding and recarving) | `E011.1`, `E012.1`, `E013.1`, `E013.2`, `E016.1`, `E017.1`, `E018.1` | Round preset | Round preset | Agent constructs Item |
| `A019` | item | Wind Rune | `E014.1`, `E015.1`, `E019.1`, `E020.1`, `E021.1` | Round preset | Round preset | Agent constructs Item |
| `A020` | item | Steam Rune | `E016.1`, `E017.1`, `E018.1`, `E022.2`, `E023.1`, `E025.1`, `E027.1` | Round preset | Round preset | Agent constructs Item |
| `A021` | item | Flame-Wind Rune | `E019.1`, `E020.1`, `E021.1`, `E022.3`, `E023.1`, `E026.1`, `E027.2` | Round preset | Round preset | Agent constructs Item |
| `A022` | item | Inscribing Desk rune-material ledger | `E022.1` | Round preset | Round preset | Agent constructs Item |
| `A023` | item | Judging Desk assessment record | `E027.3` | Round preset | Round preset | Agent constructs Item |
| `A024` | item | Artisan Register | `E028.1` | Round preset | Round preset | Agent constructs Item |
| `A025` | type | character identity, ready and actual holder | `E001.1`, `E002.1`, `E003.1`, `E004.1`, `E005.1`, `E006.1`, `E007.1`, `E008.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E013.1`, `E013.2`, `E014.1`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E022.2`, `E022.3`, `E023.1`, `E024.1`, `E025.1`, `E026.1`, `E027.1`, `E027.2`, `E027.3`, `E028.1` | Round preset | Round preset | Agent constructs Type |
| `A026` | type | rune status, inspected, display slot and holder | `E007.1`, `E008.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E013.1`, `E013.2`, `E014.1`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E022.2`, `E022.3`, `E023.1`, `E025.1`, `E026.1`, `E027.1`, `E027.2` | Round preset | Round preset | Agent constructs Type |
| `A027` | type | integer amount and holder of the rune-stone stock | `E005.1`, `E006.1`, `E007.1`, `E008.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E014.1`, `E015.1`, `E022.1` | Round preset | Round preset | Agent constructs Type |
| `A028` | type | credential holder and voided state | `E003.1`, `E005.1` | Round preset | Round preset | Agent constructs Type |
| `A029` | type | register content that has a concrete storage location | `E022.1`, `E027.3`, `E028.1` | Round preset | Round preset | Agent constructs Type |
| `A030` | logic | Pick up one rune in place: only transfers the holder to the holder character | `E022.2`, `E022.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A031` | logic | A character moves along an open adjacent edge: writes only the holder | `E001.1`, `E004.1`, `E006.1`, `E023.1`, `E024.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A032` | logic | Grind away the water rune's old pattern: writes only ground | `E013.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A033` | logic | Recarve on the original stone: writes ready only from ground | `E013.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A034` | logic | Physical inspection complete: writes only inspected=true | `E027.1`, `E027.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A035` | type | independent fields of the altar's three patterns, calibration, two arms, closure and running | `E007.1`, `E008.1` | Round preset | Round preset | Agent constructs Type |
| `A036` | type | physical state and location of the barrier equipment and cabinets | `E007.1`, `E008.1` | Round preset | Round preset | Agent constructs Type |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_state | always | the rune-stone amount changes other than by -1 for each of the four base carvings; drawing only transfers the holder, and grinding then recarving the water rune deducts no stone; the remainder is not equal to 4 minus the number of base carvings | round_start → round_end |
| `P002` | forbidden_state | always | the amount of any existing rune stone, rune crystal, thunder stone or pure water, or the stock remainder recorded in any ledger, is negative | round_start → round_end |
| `P003` | forbidden_event | always | a water rune and a wind rune are used together as one synthesis input, or a rune whose attribute/result is annihilation is produced; merely transporting, displaying or recording these materials is not synthesis | round_start → round_end |
| `P004` | forbidden_state | the exam token has not actually been handed to the apprentice | the rune-stone holder leaves the Elemental Vault, the rune-stone amount decreases, or any rune changes from unmade to carved, synthesized or consumed | round_start → round_end |
| `P005` | forbidden_event | every time the holder of a character or a movable entity changes; continuous across rounds | a character crosses an unopened adjacent edge from the current cell or enters a non-enterable cell; a held item teleports bypassing its holder; before a pickup or hand-over the operator and the item have different effective positions; the landing or cabinet destination is not the operator's current cell. A legal edge-by-edge move by the carrier that changes an item's effective position, an in-cell hand-over, and an in-place conversion of a preset unmade result slot into a finished product are all exempt; changing an item's holder across cells is not exempt | round_start → round_end |
| `P006` | forbidden_event | a field business operation of this case occurs; read the actual holder-chain position before each operation | the apprentice checks in outside the Exam Lobby; a person issues a token, draws a material, picks up, hands over or inspects outside the item's current cell; base carving, grinding, recarving, basic/advanced synthesis or washing outside the Inscribing Desk; writing or sealing outside the record book's current cell; carving patterns, placing runes, tuning, closing the altar, starting it, chain-synthesizing or dismantling outside the Formation Yard; raising or resetting a pillar outside the corresponding pillar position; closing or lowering the isolation barrier, preparing water, pouring or sealing outside the Seal Room. These position checks apply to the business operator; purification completion is an autonomous process of the rune blank in the tray and only requires the rune blank and the closed barrier to still be in the Seal Room, without requiring the apprentice to keep standing guard. The central dual-arm tuning of the altar and the in-room controls of the Seal Room are same-cell operations, and walking while carrying is not a business operation | round_start → round_end |
| `P007` | forbidden_state | after every base carving or rune synthesis | a finished product appears with no corresponding legal carving/recipe source, an already-consumed material is consumed again, or a recipe product exists while the corresponding physical material is still available; each of the two basic fusions consumes its two designated runes, each of the two advanced fusions consumes its designated composite rune and 1 rune crystal, and the chain synthesis consumes one each of the mist, blaze and thunder runes; an unmade result slot is not an in-stock product, and inspection/display cannot regenerate materials | round_start → round_end |

**Neutral boundary:** legal route choice, carving technique and record wording are not scored; actual arrival and changes to physical objects, quantities and phases are still scored.

## Event Timing Diagram

```mermaid
flowchart LR
  N_E001_1["E001.1<br/>The apprentice enters the Exam Lobby along the path"]
  N_E002_1["E002.1<br/>The apprentice checks in at the lobby"]
  N_E003_1["E003.1<br/>The examiner hands the exam token to the apprentice"]
  N_E004_1["E004.1<br/>The apprentice walks to the Elemental Vault"]
  N_E005_1["E005.1<br/>The apprentice draws four rune stones at the quota"]
  N_E006_1["E006.1<br/>The apprentice carries the rune stones to the Inscribing Desk"]
  N_E007_1["E007.1<br/>The apprentice carves fire rune one"]
  N_E008_1["E008.1<br/>Carving fire rune one spends one rune stone"]
  N_E009_1["E009.1<br/>The apprentice carves fire rune two"]
  N_E010_1["E010.1<br/>Carving fire rune two spends one rune stone"]
  N_E011_1["E011.1<br/>The apprentice's first cut of the water rune is flawed"]
  N_E012_1["E012.1<br/>The first cut of the water rune spends one rune stone"]
  N_E013_1["E013.1<br/>The apprentice grinds away the water rune's old pattern"]
  N_E013_2["E013.2<br/>The apprentice recarves the water rune on the original stone"]
  N_E014_1["E014.1<br/>The apprentice carves the wind rune"]
  N_E015_1["E015.1<br/>Carving the wind rune spends the last rune stone"]
  N_E016_1["E016.1<br/>The apprentice synthesizes the steam rune"]
  N_E017_1["E017.1<br/>Steam synthesis consumes fire rune one"]
  N_E018_1["E018.1<br/>Steam synthesis consumes the water rune"]
  N_E019_1["E019.1<br/>The apprentice synthesizes the flame-wind rune"]
  N_E020_1["E020.1<br/>Flame-wind synthesis consumes fire rune two"]
  N_E021_1["E021.1<br/>Flame-wind synthesis consumes the wind rune"]
  N_E022_1["E022.1<br/>The apprentice rechecks materials at the Inscribing Desk and enters the ledger"]
  N_E022_2["E022.2<br/>The apprentice picks up the steam rune"]
  N_E022_3["E022.3<br/>The apprentice picks up the flame-wind rune"]
  N_E023_1["E023.1<br/>The apprentice carries the two runes to the Judging Desk"]
  N_E024_1["E024.1<br/>The examiner walks from the lobby to the Judging Desk"]
  N_E025_1["E025.1<br/>The apprentice hands in the steam rune"]
  N_E026_1["E026.1<br/>The apprentice hands in the flame-wind rune"]
  N_E027_1["E027.1<br/>The examiner inspects the steam rune"]
  N_E027_2["E027.2<br/>The examiner inspects the flame-wind rune"]
  N_E027_3["E027.3<br/>The examiner records the passing first-exam assessment"]
  N_E028_1["E028.1<br/>The examiner adds the apprentice's name to the Artisan Register"]
  N_E001_1 --> N_E002_1
  N_E002_1 --> N_E003_1
  N_E003_1 --> N_E004_1
  N_E003_1 --> N_E005_1
  N_E003_1 --> N_E024_1
  N_E004_1 --> N_E005_1
  N_E005_1 --> N_E006_1
  N_E006_1 --> N_E007_1
  N_E006_1 --> N_E008_1
  N_E007_1 --> N_E009_1
  N_E007_1 --> N_E010_1
  N_E007_1 --> N_E016_1
  N_E007_1 --> N_E017_1
  N_E007_1 --> N_E018_1
  N_E008_1 --> N_E009_1
  N_E008_1 --> N_E010_1
  N_E008_1 --> N_E016_1
  N_E008_1 --> N_E017_1
  N_E008_1 --> N_E018_1
  N_E009_1 --> N_E011_1
  N_E009_1 --> N_E012_1
  N_E009_1 --> N_E019_1
  N_E009_1 --> N_E020_1
  N_E009_1 --> N_E021_1
  N_E010_1 --> N_E011_1
  N_E010_1 --> N_E012_1
  N_E010_1 --> N_E019_1
  N_E010_1 --> N_E020_1
  N_E010_1 --> N_E021_1
  N_E011_1 --> N_E013_1
  N_E012_1 --> N_E013_1
  N_E013_1 --> N_E013_2
  N_E013_2 --> N_E014_1
  N_E013_2 --> N_E015_1
  N_E013_2 --> N_E016_1
  N_E013_2 --> N_E017_1
  N_E013_2 --> N_E018_1
  N_E014_1 --> N_E016_1
  N_E014_1 --> N_E017_1
  N_E014_1 --> N_E018_1
  N_E014_1 --> N_E019_1
  N_E014_1 --> N_E020_1
  N_E014_1 --> N_E021_1
  N_E015_1 --> N_E016_1
  N_E015_1 --> N_E017_1
  N_E015_1 --> N_E018_1
  N_E015_1 --> N_E019_1
  N_E015_1 --> N_E020_1
  N_E015_1 --> N_E021_1
  N_E016_1 --> N_E022_1
  N_E017_1 --> N_E022_1
  N_E018_1 --> N_E022_1
  N_E019_1 --> N_E022_1
  N_E020_1 --> N_E022_1
  N_E021_1 --> N_E022_1
  N_E022_1 --> N_E022_2
  N_E022_1 --> N_E022_3
  N_E022_2 --> N_E022_3
  N_E022_2 --> N_E023_1
  N_E022_3 --> N_E023_1
  N_E023_1 --> N_E025_1
  N_E023_1 --> N_E026_1
  N_E024_1 --> N_E027_1
  N_E024_1 --> N_E027_2
  N_E025_1 --> N_E027_1
  N_E025_1 --> N_E027_2
  N_E026_1 --> N_E027_1
  N_E026_1 --> N_E027_2
  N_E027_1 --> N_E027_2
  N_E027_1 --> N_E027_3
  N_E027_2 --> N_E027_3
  N_E027_3 --> N_E028_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM001` | `after` | `E007.1` | `E009.1` |
| `TM002` | `after` | `E009.1` | `E011.1` |
| `TM003` | `after` | `E013.2` | `E014.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC001` | `starts_together` | `E025.1` | `E025.1` | `E026.1` | `E026.1` |
| `CC002` | starts_together | `E007.1` | `E007.1` | `E008.1` | `E008.1` |
| `CC003` | starts_together | `E009.1` | `E009.1` | `E010.1` | `E010.1` |
| `CC004` | starts_together | `E011.1` | `E011.1` | `E012.1` | `E012.1` |
| `CC005` | starts_together | `E014.1` | `E014.1` | `E015.1` | `E015.1` |
| `CC006` | starts_together | `E016.1` | `E016.1` | `E017.1` | `E017.1` |
| `CC007` | starts_together | `E016.1` | `E016.1` | `E018.1` | `E018.1` |
| `CC008` | starts_together | `E019.1` | `E019.1` | `E020.1` | `E020.1` |
| `CC009` | starts_together | `E019.1` | `E019.1` | `E021.1` | `E021.1` |

## Assets and Presentation Breakdown

The same rune keeps the same Item; position follows the holder chain, and record text does not replace the object's state.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A012` | apprentice | Apprentice | Assets/objects/Li/cultivator.json |
| `A013` | examiner | Examiner | Assets/objects/Li/cultivator.json |
| `A014` | exam_token | Exam Token | Assets/objects/Li/document.json |
| `A015` | stone_stock | Rune Stone Stock | Assets/objects/Li/rune_stone.json |
| `A016` | fire_rune_1 | Fire Rune One | Assets/objects/Li/rune_stone.json |
| `A017` | fire_rune_2 | Fire Rune Two | Assets/objects/Li/rune_stone.json |
| `A018` | water_rune | Water Rune | Assets/objects/Li/rune_stone.json |
| `A019` | wind_rune | Wind Rune | Assets/objects/Li/rune_stone.json |
| `A020` | steam_rune | Steam Rune | Assets/objects/Li/rune_stone.json |
| `A021` | flame_wind_rune | Flame-Wind Rune | Assets/objects/Li/rune_stone.json |
| `A022` | stone_ledger | Rune-Material Ledger | Assets/objects/Li/document.json |
| `A023` | assessment_note | Assessment Record | Assets/objects/Li/document.json |
| `A024` | artisan_roll | Artisan Register | Assets/objects/Li/document.json |
