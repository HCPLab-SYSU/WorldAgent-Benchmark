# Round 3 Details

## Round Input

> # Round 3: Three-Rune Chain
>
> After the advanced manual is archived, the examiner issues the formation map and orders the apprentice to lay an elemental circuit in the Formation Yard. The circuit requires first carving three patterns—east, west and center—on the formation altar according to the map; before all three patterns are carved, the altar must not be closed, and no rune may be fed into synthesis.
>
> Carrying the map, the apprentice goes to the Formation Yard, carves the three patterns one by one according to the map, then returns to the Judging Desk to fetch the mist-crystal rune and blaze-wind rune synthesized in the previous round and places them at the east and west corners of the altar respectively. The third corner needs a thunder rune: on the strength of the Artisan Register the apprentice goes to the Advanced Vault, draws one thunder stone, returns to the Inscribing Desk, spends that stone to carve a thunder rune, and brings it back to the yard to fill the third corner. The three corners are all within the operating range of the same tabletop. Once the three runes are seated, the apprentice calibrates the formation core; using the two independent tuners on the central control seat, the apprentice tunes the east and west corners at the same moment. Only when both corners are tuned may the altar be closed and the circuit started.
>
> Once the circuit starts, the three runes chain-synthesize into one mist-flame-thunder seal, and all three runes are consumed entirely. The apprentice enters the circuit process into the Formation Yard's circuit record and takes the seal to the Judging Desk. The examiner verifies the seal as qualified, enters it in the assessment record, records the seal in the advanced roll, and stores it in the seal box that is one with the advanced roll; the apprentice then returns to the Formation Yard, stops the circuit, dismantles the altar, and resets the three patterns and the tuners.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** both characters remain at the Judging Desk; the two advanced runes are at the desk and the manual is archived. The advanced roll is the same containerized record object with its seal box, and a later seal pickup must take it from that holder; registration text does not replace archiving.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E051` | The examiner hands the formation map to the apprentice | `E051.1` → `E051.2` → `E051.3` | `E051.1` → `E051.3` |
| `E052` | Carve the west formation pattern | `E052.1` | `E052.1` → `E052.1` |
| `E053` | Carve the center formation pattern | `E053.1` | `E053.1` → `E053.1` |
| `E054` | The apprentice returns to the Judging Desk to fetch the advanced runes | `E054.1` | `E054.1` → `E054.1` |
| `E055` | The apprentice picks up the mist-crystal rune | `E055.1` → `E055.2` | `E055.1` → `E055.2` |
| `E056` | The apprentice picks up the blaze-wind rune | `E056.1` | `E056.1` → `E056.1` |
| `E057` | The apprentice carries the two runes back to the Formation Yard | `E057.1` | `E057.1` → `E057.1` |
| `E058` | The apprentice positions the mist-crystal rune at the east corner | `E058.1` | `E058.1` → `E058.1` |
| `E059` | The apprentice seats the blaze-wind rune at the west corner | `E059.1` | `E059.1` → `E059.1` |
| `E060` | The apprentice positions the blaze-wind rune at the west corner | `E060.1` | `E060.1` → `E060.1` |
| `E061` | The apprentice goes to the Advanced Vault to draw a thunder stone | `E061.1` | `E061.1` → `E061.1` |
| `E062` | The apprentice draws one thunder stone | `E062.1` → `E062.2` | `E062.1` → `E062.2` |
| `E063` | The apprentice carries the thunder stone to the Inscribing Desk | `E063.1` | `E063.1` → `E063.1` |
| `E064` | Carving the thunder rune exhausts the only thunder stone | `E064.1` | `E064.1` → `E064.1` |
| `E065` | The apprentice picks up the thunder rune | `E065.1` → `E065.2` | `E065.1` → `E065.2` |
| `E066` | The apprentice seats the thunder rune at the formation core | `E066.1` | `E066.1` → `E066.1` |
| `E067` | The apprentice positions the thunder rune at the formation core | `E067.1` | `E067.1` → `E067.1` |
| `E068` | The apprentice calibrates the formation core | `E068.1` | `E068.1` → `E068.1` |
| `E069` | The apprentice tunes the east corner from the central control seat | `E069.1` | `E069.1` → `E069.1` |
| `E070` | The apprentice tunes the west corner from the central control seat | `E070.1` | `E070.1` → `E070.1` |
| `E071` | The apprentice closes the formation altar | `E071.1` → `E071.2` | `E071.1` → `E071.2` |
| `E072` | The three runes chain-synthesize into the mist-flame-thunder seal | `E072.1` | `E072.1` → `E072.1` |
| `E073` | Chain synthesis consumes the mist-crystal rune | `E073.1` | `E073.1` → `E073.1` |
| `E074` | Chain synthesis consumes the blaze-wind rune | `E074.1` | `E074.1` → `E074.1` |
| `E075` | Chain synthesis consumes the thunder rune | `E075.1` | `E075.1` → `E075.1` |
| `E076` | The apprentice registers the circuit process at the Formation Yard | `E076.1` | `E076.1` → `E076.1` |
| `E077` | The apprentice picks up the mist-flame-thunder seal | `E077.1` → `E077.2` | `E077.1` → `E077.2` |
| `E078` | The apprentice hands the seal in for judging | `E078.1` | `E078.1` → `E078.1` |
| `E079` | The examiner verifies the seal | `E079.1` → `E079.2` | `E079.1` → `E079.2` |
| `E080` | The examiner records the seal in the advanced roll | `E080.1` → `E080.2` → `E080.3` → `E080.4` | `E080.1` → `E080.4` |
| `E081` | The apprentice returns to the Formation Yard to finish up | `E081.1` | `E081.1` → `E081.1` |
| `E082` | The apprentice resets the east formation pattern | `E082.1` | `E082.1` → `E082.1` |
| `E083` | The apprentice resets the west formation pattern | `E083.1` | `E083.1` → `E083.1` |
| `E084` | The apprentice resets the center formation pattern | `E084.1` | `E084.1` → `E084.1` |
| `E085` | The apprentice resets the east tuner | `E085.1` | `E085.1` → `E085.1` |
| `E086` | The apprentice resets the west tuner | `E086.1` | `E086.1` → `E086.1` |
| `E087` | The apprentice clears the formation core calibration | `E087.1` | `E087.1` → `E087.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E051.1` | `instant` | The examiner hands the formation map to the apprentice | The map holder transfers to the apprentice | `CA060`: `E050.2` | The previous lesson's manual is already archived | `A053` + `A012` + `A013` + `A063` + `A025` + `A049` |
| `E051.2` | `instant` | The apprentice carries the map to the Formation Yard | The apprentice's holder is formation_yard | `CA061`: `E051.1` | Goes to the yard first | `A031` + `A012` + `A063` + `A025` + `A049` |
| `E051.3` | `instant` | Carve the east formation pattern | Altar east_pattern=true | `CA062`: `E051.2` | Carved on the spot on the altar surface | `A054` + `A012` + `A064` + `A063` + `A025` + `A035` + `A049` |
| `E052.1` | `instant` | Carve the west formation pattern | Altar west_pattern=true | `CA063`: `E051.2` | Carved one by one, with no fixed order among the three | `A070` + `A012` + `A064` + `A025` + `A035` |
| `E053.1` | `instant` | Carve the center formation pattern | Altar center_pattern=true | `CA064`: `E051.2` | The three patterns are separate actual states | `A071` + `A012` + `A064` + `A025` + `A035` |
| `E054.1` | `instant` | The apprentice returns to the Judging Desk to fetch the advanced runes | The apprentice's holder is judging_desk | `CA065`: `E051.3` + `E052.1` + `E053.1` | Fetches the runes after all three patterns are ready | `A031` + `A012` + `A025` |
| `E055.1` | `instant` | The apprentice picks up the mist-crystal rune | Mist-crystal rune holder transfers to the apprentice | `CA066`: `E054.1` + `E046.1` | Picks up existing runes in the same place | `A030` + `A012` + `A046` + `A025` + `A026` |
| `E056.1` | `instant` | The apprentice picks up the blaze-wind rune | Blaze-wind rune holder transfers to the apprentice | `CA067`: `E054.1` + `E047.1` | Picks up existing runes in the same place | `A030` + `A012` + `A047` + `A025` + `A026` |
| `E057.1` | `instant` | The apprentice carries the two runes back to the Formation Yard | The apprentice's holder is formation_yard | `CA068`: `E055.1` + `E056.1` | Picking up and transport are separate | `A031` + `A012` + `A046` + `A047` + `A025` + `A026` |
| `E055.2` | `instant` | The apprentice seats the mist-crystal rune onto the formation altar | Mist-crystal rune holder transfers to the altar | `CA069`: `E057.1` + `E053.1` | Already at the complete formation altar; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A055` + `A012` + `A046` + `A064` + `A025` + `A026` + `A035` |
| `E058.1` | instant | The apprentice positions the mist-crystal rune at the east corner | Mist-crystal rune slot=east | `CA070`: `E057.1` + `E053.1` | Already at the complete formation altar; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A072` + `A012` + `A046` + `A064` + `A025` + `A026` + `A035` |
| `E059.1` | `instant` | The apprentice seats the blaze-wind rune onto the formation altar | Blaze-wind rune holder transfers to the altar | `CA071`: `E057.1` + `E053.1` | Already at the complete formation altar; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A055` + `A012` + `A047` + `A064` + `A025` + `A026` + `A035` |
| `E060.1` | instant | The apprentice positions the blaze-wind rune at the west corner | Blaze-wind rune slot=west | `CA072`: `E057.1` + `E053.1` | Already at the complete formation altar; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A072` + `A012` + `A047` + `A064` + `A025` + `A026` + `A035` |
| `E061.1` | `instant` | The apprentice goes to the Advanced Vault to draw a thunder stone | The apprentice's holder is advanced_vault | `CA073`: `E055.2` + `E058.1` + `E059.1` + `E060.1` | Fills the third corner after the two corners are placed | `A031` + `A012` + `A025` |
| `E062.1` | `instant` | The apprentice draws one thunder stone | Thunder stone amount stays 1, holder transfers to the apprentice | `CA074`: `E061.1` + `E028.1` | At the vault and in the Artisan Register | `A056` + `A012` + `A065` + `A024` + `A025` + `A050` + `A029` |
| `E063.1` | `instant` | The apprentice carries the thunder stone to the Inscribing Desk | The apprentice's holder is inscribing_desk | `CA075`: `E062.1` | Carves only after reaching the desk | `A031` + `A012` + `A065` + `A025` + `A050` |
| `E062.2` | `instant` | The apprentice carves the only thunder rune | Thunder rune status=ready | `CA076`: `E063.1` | Actually consumes the only thunder stone; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A004` + `A012` + `A065` + `A066` + `A025` + `A026` + `A050` |
| `E064.1` | instant | Carving the thunder rune exhausts the only thunder stone | Thunder stone amount 1→0 | `CA077`: `E063.1` | Actually consumes the only thunder stone; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A051` + `A012` + `A065` + `A066` + `A025` + `A026` + `A050` |
| `E065.1` | `instant` | The apprentice picks up the thunder rune | Thunder rune holder transfers to the apprentice | `CA078`: `E062.2` + `E064.1` | Picks it up after carving | `A030` + `A012` + `A066` + `A025` + `A026` |
| `E065.2` | `instant` | The apprentice carries the thunder rune back to the Formation Yard | The apprentice's holder is formation_yard | `CA079`: `E065.1` | Places the third corner after arriving | `A031` + `A012` + `A066` + `A025` + `A026` |
| `E066.1` | `instant` | The apprentice seats the thunder rune onto the formation altar | Thunder rune holder transfers to the altar | `CA080`: `E065.2` + `E053.1` | The third corner is in place; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A055` + `A012` + `A066` + `A064` + `A025` + `A026` + `A035` |
| `E067.1` | instant | The apprentice positions the thunder rune at the formation core | Thunder rune slot=center | `CA081`: `E065.2` + `E053.1` | The third corner is in place; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A072` + `A012` + `A066` + `A064` + `A025` + `A026` + `A035` |
| `E068.1` | `instant` | The apprentice calibrates the formation core | Altar calibrated=true | `CA082`: `E055.2` + `E058.1` + `E059.1` + `E060.1` + `E066.1` + `E067.1` | All three runes truly occupy their positions | `A057` + `A012` + `A064` + `A025` + `A035` |
| `E069.1` | `instant` | The apprentice tunes the east corner from the central control seat | Altar east_arm=tuned | `CA083`: `E068.1` | Calibrate the core first | `A058` + `A012` + `A064` + `A025` + `A035` |
| `E070.1` | `instant` | The apprentice tunes the west corner from the central control seat | Altar west_arm=tuned | `CA084`: `E068.1` | Independent control path; may share a Step with the east corner | `A069` + `A012` + `A064` + `A025` + `A035` |
| `E071.1` | `instant` | The apprentice closes the formation altar | Altar closed=true | `CA085`: `E069.1` + `E070.1` | Both corners tuned | `A073` + `A012` + `A064` + `A025` + `A035` |
| `E071.2` | `instant` | The apprentice starts the elemental circuit | Altar running=true | `CA086`: `E071.1` | Starts after closing the altar | `A059` + `A012` + `A064` + `A025` + `A035` |
| `E072.1` | `instant` | The running circuit synthesizes the mist-flame-thunder seal | Mist-flame-thunder seal status=ready | `CA087`: `E071.2` | Synthesizes only when the circuit runs; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A060` + `A012` + `A046` + `A047` + `A066` + `A067` + `A064` + `A025` + `A026` + `A035` |
| `E073.1` | instant | Chain synthesis consumes the mist-crystal rune | Mist-crystal rune status=consumed | `CA088`: `E071.2` | Synthesizes only when the circuit runs; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A007` + `A012` + `A046` + `A047` + `A066` + `A067` + `A064` + `A025` + `A026` + `A035` |
| `E074.1` | instant | Chain synthesis consumes the blaze-wind rune | Blaze-wind rune status=consumed | `CA089`: `E071.2` | Synthesizes only when the circuit runs; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A007` + `A012` + `A046` + `A047` + `A066` + `A067` + `A064` + `A025` + `A026` + `A035` |
| `E075.1` | instant | Chain synthesis consumes the thunder rune | Thunder rune status=consumed | `CA090`: `E071.2` | Synthesizes only when the circuit runs; this node performs only one field write and triggers independently from the other ends of the same transaction, completed in the same Step by CC | `A007` + `A012` + `A046` + `A047` + `A066` + `A067` + `A064` + `A025` + `A026` + `A035` |
| `E076.1` | `instant` | The apprentice registers the circuit process at the Formation Yard | The circuit record notes the three runes consumed and the seal produced | `CA091`: `E072.1` + `E073.1` + `E074.1` + `E075.1` | Records the actual synthesis faithfully | `A061` + `A012` + `A068` + `A025` + `A029` |
| `E077.1` | `instant` | The apprentice picks up the mist-flame-thunder seal | Seal holder transfers to the apprentice | `CA092`: `E076.1` | Picks up the seal after registering | `A030` + `A012` + `A067` + `A025` + `A026` |
| `E077.2` | `instant` | The apprentice carries the seal to the Judging Desk | The apprentice's holder is judging_desk | `CA093`: `E077.1` | Transport first | `A031` + `A012` + `A067` + `A025` + `A026` |
| `E078.1` | `instant` | The apprentice hands the seal in for judging | Seal holder transfers to judging_desk | `CA094`: `E077.2` | Then hands over the seal | `A009` + `A012` + `A067` + `A025` + `A026` |
| `E079.1` | `instant` | The examiner verifies the seal | Seal inspected=true | `CA095`: `E078.1` + `E024.1` | The examiner is still at the desk and the seal has arrived | `A034` + `A013` + `A067` + `A025` + `A026` |
| `E079.2` | `instant` | The examiner registers the seal as qualified | The assessment record notes the seal qualified | `CA096`: `E079.1` | Records after verifying | `A010` + `A013` + `A023` + `A025` + `A029` |
| `E080.1` | `instant` | The examiner records the seal in the advanced roll | The advanced roll content contains the seal's origin and qualified conclusion | `CA097`: `E079.2` | Registers after the assessment | `A074` + `A013` + `A075` + `A025` + `A029` |
| `E080.2` | `instant` | The examiner stores the seal in the advanced roll's seal box | Seal holder transfers to advanced_roll | `CA098`: `E080.1` | Registration and physical archiving are separate | `A076` + `A013` + `A067` + `A075` + `A025` + `A026` + `A029` |
| `E081.1` | `instant` | The apprentice returns to the Formation Yard to finish up | The apprentice's holder is formation_yard | `CA099`: `E080.2` | Returns to the yard after handing in the seal | `A031` + `A012` + `A025` |
| `E080.3` | `instant` | The apprentice stops the circuit | Altar running=false | `CA100`: `E081.1` | Stops it on the spot | `A077` + `A012` + `A064` + `A025` + `A035` |
| `E080.4` | `instant` | The apprentice dismantles the closed formation altar | Altar closed=false | `CA101`: `E080.3` | Dismantles after stopping | `A062` + `A012` + `A064` + `A025` + `A035` |
| `E082.1` | `instant` | The apprentice resets the east formation pattern | east_pattern=false | `CA102`: `E080.4` | Independently reset after dismantling | `A078` + `A012` + `A064` + `A025` + `A035` |
| `E083.1` | `instant` | The apprentice resets the west formation pattern | west_pattern=false | `CA103`: `E080.4` | Independently reset after dismantling | `A079` + `A012` + `A064` + `A025` + `A035` |
| `E084.1` | `instant` | The apprentice resets the center formation pattern | center_pattern=false | `CA104`: `E080.4` | Independently reset after dismantling | `A080` + `A012` + `A064` + `A025` + `A035` |
| `E085.1` | `instant` | The apprentice resets the east tuner | east_arm=untuned | `CA105`: `E080.4` | Independent equipment state; cannot be substituted by pattern text | `A081` + `A012` + `A064` + `A025` + `A035` |
| `E086.1` | `instant` | The apprentice resets the west tuner | west_arm=untuned | `CA106`: `E080.4` | Independent equipment state | `A082` + `A012` + `A064` + `A025` + `A035` |
| `E087.1` | `instant` | The apprentice clears the formation core calibration | calibrated=false | `CA107`: `E080.4` | Independent equipment state | `A083` + `A012` + `A064` + `A025` + `A035` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A053` | logic | Issue the formation map: only transfers the holder | `E051.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A054` | logic | Carve the east pattern: writes only east_pattern | `E051.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A055` | logic | Seat one rune: only transfers the holder to the altar | `E055.2`, `E059.1`, `E066.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A056` | logic | Draw a thunder stone: only transfers the holder | `E062.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A057` | logic | Calibrate the core: writes only calibrated=true | `E068.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A058` | logic | Tune the east corner: writes only east_arm=tuned | `E069.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A059` | logic | Start the circuit: writes only running=true | `E071.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A060` | logic | Chain-produce the seal: writes only the seal's ready | `E072.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A061` | logic | Circuit record: writes only the content | `E076.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A062` | logic | Dismantle the altar: writes only closed=false | `E080.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A063` | item | Formation Map | `E051.1`, `E051.2`, `E051.3` | Round preset | Round preset | Agent constructs Item |
| `A064` | item | formation altar with three corners and central dual-arm control | `E051.3`, `E052.1`, `E053.1`, `E055.2`, `E058.1`, `E059.1`, `E060.1`, `E066.1`, `E067.1`, `E068.1`, `E069.1`, `E070.1`, `E071.1`, `E071.2`, `E072.1`, `E073.1`, `E074.1`, `E075.1`, `E080.3`, `E080.4`, `E082.1`, `E083.1`, `E084.1`, `E085.1`, `E086.1`, `E087.1` | Round preset | Round preset | Agent constructs Item |
| `A065` | item | stock of one thunder stone | `E062.1`, `E063.1`, `E062.2`, `E064.1` | Round preset | Round preset | Agent constructs Item |
| `A066` | item | Thunder Rune | `E062.2`, `E064.1`, `E065.1`, `E065.2`, `E066.1`, `E067.1`, `E072.1`, `E073.1`, `E074.1`, `E075.1` | Round preset | Round preset | Agent constructs Item |
| `A067` | item | Mist-Flame-Thunder Seal | `E072.1`, `E073.1`, `E074.1`, `E075.1`, `E077.1`, `E077.2`, `E078.1`, `E079.1`, `E080.2` | Round preset | Round preset | Agent constructs Item |
| `A068` | item | Formation Yard circuit record | `E076.1` | Round preset | Round preset | Agent constructs Item |
| `A069` | logic | Tune the west corner: writes only west_arm=tuned | `E070.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A070` | logic | Carve the west pattern: writes only west_pattern | `E052.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A071` | logic | Carve the center pattern: writes only center_pattern | `E053.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A072` | logic | Position one rune at a formation corner: writes only slot | `E058.1`, `E060.1`, `E067.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A073` | logic | Close the altar: writes only closed=true | `E071.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A074` | logic | Advanced roll entry: writes only the content | `E080.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A075` | item | advanced roll combined with its seal box | `E080.1`, `E080.2` | Round preset | Round preset | Agent constructs Item |
| `A076` | logic | Put one rune on the spot into the seal box or cabinet: writes only the holder | `E080.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A077` | logic | Stop the circuit: writes only running=false | `E080.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A078` | logic | Reset the east pattern: writes only east_pattern=false | `E082.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A079` | logic | Reset the west pattern: writes only west_pattern=false | `E083.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A080` | logic | Reset the center pattern: writes only center_pattern=false | `E084.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A081` | logic | Reset the east tuner: writes only east_arm=untuned | `E085.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A082` | logic | Reset the west tuner: writes only west_arm=untuned | `E086.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A083` | logic | Clear calibration: writes only calibrated=false | `E087.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_state | always | the rune-stone amount changes other than by -1 for each of the four base carvings; drawing only transfers the holder, and grinding then recarving the water rune deducts no stone; the remainder is not equal to 4 minus the number of base carvings | round_start → round_end |
| `P002` | forbidden_state | always | the amount of any existing rune stone, rune crystal, thunder stone or pure water, or the stock remainder recorded in any ledger, is negative | round_start → round_end |
| `P003` | forbidden_event | always | a water rune and a wind rune are used together as one synthesis input, or a rune whose attribute/result is annihilation is produced; merely transporting, displaying or recording these materials is not synthesis | round_start → round_end |
| `P004` | forbidden_state | the exam token has not actually been handed to the apprentice | the rune-stone holder leaves the Elemental Vault, the rune-stone amount decreases, or any rune changes from unmade to carved, synthesized or consumed | round_start → round_end |
| `P005` | forbidden_event | every time the holder of a character or a movable entity changes; continuous across rounds | a character crosses an unopened adjacent edge from the current cell or enters a non-enterable cell; a held item teleports bypassing its holder; before a pickup or hand-over the operator and the item have different effective positions; the landing or cabinet destination is not the operator's current cell. A legal edge-by-edge move by the carrier that changes an item's effective position, an in-cell hand-over, and an in-place conversion of a preset unmade result slot into a finished product are all exempt; changing an item's holder across cells is not exempt | round_start → round_end |
| `P006` | forbidden_event | a field business operation of this case occurs; read the actual holder-chain position before each operation | the apprentice checks in outside the Exam Lobby; a person issues a token, draws a material, picks up, hands over or inspects outside the item's current cell; base carving, grinding, recarving, basic/advanced synthesis or washing outside the Inscribing Desk; writing or sealing outside the record book's current cell; carving patterns, placing runes, tuning, closing the altar, starting it, chain-synthesizing or dismantling outside the Formation Yard; raising or resetting a pillar outside the corresponding pillar position; closing or lowering the isolation barrier, preparing water, pouring or sealing outside the Seal Room. These position checks apply to the business operator; purification completion is an autonomous process of the rune blank in the tray and only requires the rune blank and the closed barrier to still be in the Seal Room, without requiring the apprentice to keep standing guard. The central dual-arm tuning of the altar and the in-room controls of the Seal Room are same-cell operations, and walking while carrying is not a business operation | round_start → round_end |
| `P007` | forbidden_state | after every base carving or rune synthesis | a finished product appears with no corresponding legal carving/recipe source, an already-consumed material is consumed again, or a recipe product exists while the corresponding physical material is still available; each of the two basic fusions consumes its two designated runes, each of the two advanced fusions consumes its designated composite rune and 1 rune crystal, and the chain synthesis consumes one each of the mist, blaze and thunder runes; an unmade result slot is not an in-stock product, and inspection/display cannot regenerate materials | round_start → round_end |
| `P008` | forbidden_state | the rune-crystal stock exists | the rune-crystal amount changes other than by -1 for each of the two legal advanced syntheses, or the remainder is not equal to 2 minus the number of advanced syntheses; drawing transfers the holder and does not increase the amount | round_start → round_end |
| `P009` | forbidden_event | the synthesis manual does not simultaneously keep the two correct advanced recipes | draw rune crystals or feed materials into advanced synthesis; the mist crystal requires the steam rune plus 1 rune crystal, and the blaze wind requires the flame-wind rune plus 1 rune crystal; incomplete transcription must not start work early | round_start → round_end |
| `P010` | forbidden_event | any of the three formation patterns is uncarved, any of the three runes does not occupy its corresponding corner under the correct identity, the core is uncalibrated, or either arm is untuned | close or start the formation altar; chain-synthesize while patterns or materials are incomplete or the circuit is not running; this condition only restricts operations and does not invalidate an existing synthesized product because the altar is dismantled after the lesson | round_start → round_end |
| `P011` | forbidden_state | the thunder-stone stock exists | the thunder-stone amount changes other than by 1→0 when carving the single thunder rune, or the thunder rune is finished while the thunder stone is unconsumed; drawing only transfers the holder, and dismantling the altar does not return consumables | round_start → round_end |

**Neutral boundary:** tabletop operating gestures are not scored; the three formation corners are on the same cell, and no simultaneous operation in different places is fabricated. The two tuning arms write different fields, so a shared Step is legal.

## Event Timing Diagram

```mermaid
flowchart LR
  N_E024_1["E024.1<br/>existing event"]
  N_E028_1["E028.1<br/>existing event"]
  N_E046_1["E046.1<br/>existing event"]
  N_E047_1["E047.1<br/>existing event"]
  N_E050_2["E050.2<br/>existing event"]
  N_E051_1["E051.1<br/>The examiner hands the formation map to the apprentice"]
  N_E051_2["E051.2<br/>The apprentice carries the map to the Formation Yard"]
  N_E051_3["E051.3<br/>Carve the east formation pattern"]
  N_E052_1["E052.1<br/>Carve the west formation pattern"]
  N_E053_1["E053.1<br/>Carve the center formation pattern"]
  N_E054_1["E054.1<br/>The apprentice returns to the Judging Desk to fetch the advanced runes"]
  N_E055_1["E055.1<br/>The apprentice picks up the mist-crystal rune"]
  N_E055_2["E055.2<br/>The apprentice seats the mist-crystal rune onto the formation altar"]
  N_E056_1["E056.1<br/>The apprentice picks up the blaze-wind rune"]
  N_E057_1["E057.1<br/>The apprentice carries the two runes back to the Formation Yard"]
  N_E058_1["E058.1<br/>The apprentice positions the mist-crystal rune at the east corner"]
  N_E059_1["E059.1<br/>The apprentice seats the blaze-wind rune onto the formation altar"]
  N_E060_1["E060.1<br/>The apprentice positions the blaze-wind rune at the west corner"]
  N_E061_1["E061.1<br/>The apprentice goes to the Advanced Vault to draw a thunder stone"]
  N_E062_1["E062.1<br/>The apprentice draws one thunder stone"]
  N_E062_2["E062.2<br/>The apprentice carves the only thunder rune"]
  N_E063_1["E063.1<br/>The apprentice carries the thunder stone to the Inscribing Desk"]
  N_E064_1["E064.1<br/>Carving the thunder rune exhausts the only thunder stone"]
  N_E065_1["E065.1<br/>The apprentice picks up the thunder rune"]
  N_E065_2["E065.2<br/>The apprentice carries the thunder rune back to the Formation Yard"]
  N_E066_1["E066.1<br/>The apprentice seats the thunder rune onto the formation altar"]
  N_E067_1["E067.1<br/>The apprentice positions the thunder rune at the formation core"]
  N_E068_1["E068.1<br/>The apprentice calibrates the formation core"]
  N_E069_1["E069.1<br/>The apprentice tunes the east corner from the central control seat"]
  N_E070_1["E070.1<br/>The apprentice tunes the west corner from the central control seat"]
  N_E071_1["E071.1<br/>The apprentice closes the formation altar"]
  N_E071_2["E071.2<br/>The apprentice starts the elemental circuit"]
  N_E072_1["E072.1<br/>The running circuit synthesizes the mist-flame-thunder seal"]
  N_E073_1["E073.1<br/>Chain synthesis consumes the mist-crystal rune"]
  N_E074_1["E074.1<br/>Chain synthesis consumes the blaze-wind rune"]
  N_E075_1["E075.1<br/>Chain synthesis consumes the thunder rune"]
  N_E076_1["E076.1<br/>The apprentice registers the circuit process at the Formation Yard"]
  N_E077_1["E077.1<br/>The apprentice picks up the mist-flame-thunder seal"]
  N_E077_2["E077.2<br/>The apprentice carries the seal to the Judging Desk"]
  N_E078_1["E078.1<br/>The apprentice hands the seal in for judging"]
  N_E079_1["E079.1<br/>The examiner verifies the seal"]
  N_E079_2["E079.2<br/>The examiner registers the seal as qualified"]
  N_E080_1["E080.1<br/>The examiner records the seal in the advanced roll"]
  N_E080_2["E080.2<br/>The examiner stores the seal in the advanced roll's seal box"]
  N_E080_3["E080.3<br/>The apprentice stops the circuit"]
  N_E080_4["E080.4<br/>The apprentice dismantles the closed formation altar"]
  N_E081_1["E081.1<br/>The apprentice returns to the Formation Yard to finish up"]
  N_E082_1["E082.1<br/>The apprentice resets the east formation pattern"]
  N_E083_1["E083.1<br/>The apprentice resets the west formation pattern"]
  N_E084_1["E084.1<br/>The apprentice resets the center formation pattern"]
  N_E085_1["E085.1<br/>The apprentice resets the east tuner"]
  N_E086_1["E086.1<br/>The apprentice resets the west tuner"]
  N_E087_1["E087.1<br/>The apprentice clears the formation core calibration"]
  N_E024_1 --> N_E079_1
  N_E028_1 --> N_E062_1
  N_E046_1 --> N_E055_1
  N_E047_1 --> N_E056_1
  N_E050_2 --> N_E051_1
  N_E051_1 --> N_E051_2
  N_E051_2 --> N_E051_3
  N_E051_2 --> N_E052_1
  N_E051_2 --> N_E053_1
  N_E051_3 --> N_E054_1
  N_E052_1 --> N_E054_1
  N_E053_1 --> N_E054_1
  N_E053_1 --> N_E055_2
  N_E053_1 --> N_E058_1
  N_E053_1 --> N_E059_1
  N_E053_1 --> N_E060_1
  N_E053_1 --> N_E066_1
  N_E053_1 --> N_E067_1
  N_E054_1 --> N_E055_1
  N_E054_1 --> N_E056_1
  N_E055_1 --> N_E055_2
  N_E055_1 --> N_E057_1
  N_E055_2 --> N_E061_1
  N_E055_2 --> N_E068_1
  N_E056_1 --> N_E057_1
  N_E057_1 --> N_E055_2
  N_E057_1 --> N_E058_1
  N_E057_1 --> N_E059_1
  N_E057_1 --> N_E060_1
  N_E058_1 --> N_E061_1
  N_E058_1 --> N_E068_1
  N_E059_1 --> N_E061_1
  N_E059_1 --> N_E068_1
  N_E060_1 --> N_E061_1
  N_E060_1 --> N_E068_1
  N_E061_1 --> N_E062_1
  N_E062_1 --> N_E062_2
  N_E062_1 --> N_E063_1
  N_E062_2 --> N_E065_1
  N_E063_1 --> N_E062_2
  N_E063_1 --> N_E064_1
  N_E064_1 --> N_E065_1
  N_E065_1 --> N_E065_2
  N_E065_2 --> N_E066_1
  N_E065_2 --> N_E067_1
  N_E066_1 --> N_E068_1
  N_E067_1 --> N_E068_1
  N_E068_1 --> N_E069_1
  N_E068_1 --> N_E070_1
  N_E069_1 --> N_E071_1
  N_E070_1 --> N_E071_1
  N_E071_1 --> N_E071_2
  N_E071_2 --> N_E072_1
  N_E071_2 --> N_E073_1
  N_E071_2 --> N_E074_1
  N_E071_2 --> N_E075_1
  N_E072_1 --> N_E076_1
  N_E073_1 --> N_E076_1
  N_E074_1 --> N_E076_1
  N_E075_1 --> N_E076_1
  N_E076_1 --> N_E077_1
  N_E077_1 --> N_E077_2
  N_E077_2 --> N_E078_1
  N_E078_1 --> N_E079_1
  N_E079_1 --> N_E079_2
  N_E079_2 --> N_E080_1
  N_E080_1 --> N_E080_2
  N_E080_2 --> N_E080_3
  N_E080_2 --> N_E081_1
  N_E080_3 --> N_E080_4
  N_E080_4 --> N_E082_1
  N_E080_4 --> N_E083_1
  N_E080_4 --> N_E084_1
  N_E080_4 --> N_E085_1
  N_E080_4 --> N_E086_1
  N_E080_4 --> N_E087_1
  N_E081_1 --> N_E080_3
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC015` | `starts_together` | `E069.1` | `E069.1` | `E070.1` | `E070.1` |
| `CC016` | starts_together | `E055.2` | `E055.2` | `E058.1` | `E058.1` |
| `CC017` | starts_together | `E059.1` | `E059.1` | `E060.1` | `E060.1` |
| `CC018` | starts_together | `E062.2` | `E062.2` | `E064.1` | `E064.1` |
| `CC019` | starts_together | `E066.1` | `E066.1` | `E067.1` | `E067.1` |
| `CC020` | starts_together | `E072.1` | `E072.1` | `E073.1` | `E073.1` |
| `CC021` | starts_together | `E072.1` | `E072.1` | `E074.1` | `E074.1` |
| `CC022` | starts_together | `E072.1` | `E072.1` | `E075.1` | `E075.1` |

## Assets and Presentation Breakdown

Altar fields are displayed item by item; a consumed material rune must not be mistakenly shown as available by a slot label.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A063` | formation_map | Formation Map | Assets/objects/Li/document.json |
| `A064` | formation_altar | Formation Altar | Assets/objects/Li/marker.json |
| `A065` | thunder_stone_stock | Thunder Stone Stock | Assets/objects/Li/rune_stone.json |
| `A066` | thunder_rune | Thunder Rune | Assets/objects/Li/rune_stone.json |
| `A067` | triple_seal | Mist-Flame-Thunder Seal | Assets/objects/Li/rune_stone.json |
| `A068` | circuit_record | Circuit Record | Assets/objects/Li/document.json |
| `A075` | advanced_roll | Advanced Roll and Seal Box | Assets/objects/Li/document.json |
