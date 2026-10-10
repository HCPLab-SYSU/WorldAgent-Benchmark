# Li_003: Graph Breakdown

- Graph root: `tunnel_rescue_graph`; name: Tunnel Collapse Rescue Map; description: the complete finite area of the tunnel rescue; `asset_path`: `null`
- Initial Graph: all three difficulties contain only the Graph root

## Round 1

The first round publishes the complete map; afterwards conditional passage changes only according to the actual construction/facility state, and roads are not conjured from the plot. The two faces reach their own rear via the existing bypass side drift; the personnel passage through the collapse body and the narrow supply probe hole are two independent conditions. The trapped pocket initially holds two workers, and the closed Connection does not affect their initial position. In the upper/middle/lower shaft sections only the cage may move, and the surface cannot walk around to the underground; the shaft-bottom gallery and the upper platform are not directly connected. All conditions are verified by the corresponding public Item states; a condition object that is not yet usable counts as the condition unmet. A permanent engineering segment being visible in advance only represents its geographic position, not that construction is complete.

| First-level district ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| `portal_camp` | `tunnel_rescue_graph` | Portal Camp | the complete surface area including the camp, hillside observation, outbound road and hospital boundary | `1` | `null` | `portal_gate`, `guard_post`, `muster_yard`, `register_shed`, `vent_pad`, `pipe_yard`, `grout_shed`, `camp_tent`, `power_skid`, `access_road`, `sump_well`, `layby_nook`, `first_aid_room`, `ambulance_bay`, `decon_mat`, `assess_office`, `archive_cabinet`, `tool_return_shed`, `observation_post`, `camp_crossway`, `camp_east_lane`, `assess_lane`, `medical_lane`, `outroad_near`, `outroad_far`, `hospital_gate`, `spoil_yard` |
| `face_one` | `tunnel_rescue_graph` | Face One Collapse Work Area | Face One adit, collapse boundary and trapped pocket | `1` | `null` | `adit_track`, `breast_one`, `muck_heap_one`, `lining_bench`, `breakthrough_point`, `final_lining_seg`, `face_one_entry`, `trapped_pocket`, `one_wall` |
| `face_two` | `tunnel_rescue_graph` | Face Two Collapse Work Area | the work section on the other side reached via the existing bypass side drift | `1` | `null` | `adit_bend`, `breast_two`, `muck_heap_two`, `steel_rack`, `upper_bench`, `invert_arc`, `face_two_entry`, `two_wall` |
| `shaft_vent` | `tunnel_rescue_graph` | Shaft Ventilation Area | upper surface facilities, the dedicated hoist shaft and the lower underground connecting gallery | `1` | `null` | `shaft_collar`, `cage_landing`, `winch_house`, `vent_bore`, `shaft_bottom`, `stretcher_lane`, `relief_gallery`, `vent_silencer`, `shaft_mid`, `cage_lower_landing`, `shaft_bottom_exit` |

| Second-level cell ID | Owning first-level district | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `portal_gate` | `portal_camp` | Portal Gate | tunnel portal and entry checkpoint | `(0, 0)` | `mountain` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `guard_post` | `portal_camp` | Guard Post | portal guard post and barrier position | `(1, 0)` | `mountain` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `muster_yard` | `portal_camp` | Muster Yard | rescue team muster and command ground | `(2, 0)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `register_shed` | `portal_camp` | Register Shed | shed housing the access register | `(2, -1)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `vent_pad` | `portal_camp` | Fan Pad | pad where the fan unit is hoisted into place | `(1, -1)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `pipe_yard` | `portal_camp` | Pipe Yard | yard storing pipe-roof pipes | `(0, -1)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `grout_shed` | `portal_camp` | Grout Shed | shed storing grout bags | `(0, 1)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `camp_tent` | `portal_camp` | Rescue Tent | rescue tent and first-aid shed | `(2, 1)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `power_skid` | `portal_camp` | Power Skid | power skid supplying the tunnel | `(3, 0)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `access_road` | `portal_camp` | Mountain Access Road | mountain access road leading to the portal | `(-1, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `adit_track` | `face_one` | Adit Track | adit track leading to Face One | `(0, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `breast_one` | `face_one` | Face One Collapse Face | Face One collapse boundary; before breakthrough, work may only proceed at the boundary | `(2, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `muck_heap_one` | `face_one` | Muck Heap One | Face One muck heap | `(1, 1)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `adit_bend` | `face_two` | Adit Bend | adit bend leading to Face Two | `(0, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `breast_two` | `face_two` | Face Two Collapse Face | Face Two boundary; its rear is reachable via the existing bypass side drift | `(2, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `muck_heap_two` | `face_two` | Muck Heap Two | Face Two muck heap | `(1, 1)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `sump_well` | `portal_camp` | Sump Well | camp sump well water surface; not a walking shortcut | `(4, -2)` | `camp` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `layby_nook` | `portal_camp` | Layby Nook | layby chamber at the east end of camp; not directly connected across to the tunnel interior | `(4, 1)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `shaft_collar` | `shaft_vent` | Shaft Collar | shaft collar | `(0, 0)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `cage_landing` | `shaft_vent` | Cage Landing | cage docking and loading platform | `(1, 0)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `winch_house` | `shaft_vent` | Winch House | winch machine room | `(0, -1)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `vent_bore` | `shaft_vent` | Vent Bore | shaft vent bore opening | `(1, -1)` | `mountain` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `shaft_bottom` | `shaft_vent` | Shaft Bottom | shaft-bottom connecting gallery; during a lift, no worker not accompanying the cage may enter or remain | `(4, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `lining_bench` | `face_one` | Lining Bench | Face One lining trolley erection position | `(2, -1)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `steel_rack` | `face_two` | Steel Rack | Face Two steel-arch storage position | `(2, 1)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `first_aid_room` | `portal_camp` | First Aid Room | first aid room admitting patients | `(3, -2)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/clinic.json` |
| `breakthrough_point` | `face_one` | Breakthrough Point | convergence point within the blockage; reachable only once the personnel passage is actually breached | `(3, -1)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `upper_bench` | `face_two` | Upper Bench | Face Two upper-bench excavation face | `(3, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `stretcher_lane` | `shaft_vent` | Stretcher Lane | stretcher lane connecting the underground gallery to the shaft bottom; not a shortcut from the shaft collar | `(5, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `relief_gallery` | `shaft_vent` | Relief Gallery | existing underground relief gallery connecting the rear of the Face Two adit to the shaft bottom | `(5, -1)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `ambulance_bay` | `portal_camp` | Ambulance Bay | ambulance parking bay | `(4, 0)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `decon_mat` | `portal_camp` | Decon Mat | decon mat position for personnel raised from the shaft | `(4, -1)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `final_lining_seg` | `face_one` | Final Lining Segment | existing tunnel section requiring final lining; does not by itself mean construction is complete | `(3, -2)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `invert_arc` | `face_two` | Invert Arc Segment | invert arc section beside Face Two | `(3, 1)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `vent_silencer` | `shaft_vent` | Silencer Seat | silencer seat at the vent bore opening | `(2, -1)` | `mountain` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `assess_office` | `portal_camp` | Assessment Office | reopening assessment team office shed | `(3, 2)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `archive_cabinet` | `portal_camp` | Archive Shed | case material and report cabinet shed | `(-1, 1)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `tool_return_shed` | `portal_camp` | Tool Return Shed | shed for returning rescue equipment | `(5, 0)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `observation_post` | `portal_camp` | Observation Post | secondary collapse observation platform reached by a short hillside path beside the fan pad | `(1, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `camp_crossway` | `portal_camp` | Camp Crossway | ordinary camp road linking the material shed and first-aid shed | `(1, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `camp_east_lane` | `portal_camp` | Camp East Lane | ordinary road between the rescue camp and the office area | `(3, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `assess_lane` | `portal_camp` | Office Front Lane | continuous office-area road outside the tent | `(2, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `medical_lane` | `portal_camp` | Med Lane | road between the power skid, decon point and first aid room | `(3, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `outroad_near` | `portal_camp` | Outbound Road Near Section | real road section linking the camp and the hospital beyond the mountain | `(-2, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `outroad_far` | `portal_camp` | Outbound Road Far Section | real road section leading to the hospital gate | `(-3, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `hospital_gate` | `portal_camp` | Hospital Gate | hospital-delivery receiving end at this case's geographic boundary | `(-4, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `spoil_yard` | `portal_camp` | Spoil Yard | surface spoil yard with capacity 20 carts | `(-2, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `face_one_entry` | `face_one` | Face One Entry | continuous working passage between the Face One track and the collapse face | `(1, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `face_two_entry` | `face_two` | Face Two Entry | continuous working passage between the Face Two bend and the collapse face | `(1, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `trapped_pocket` | `face_one` | Trapped Pocket | initial location of the two trapped workers. The borehole can only deliver small supplies; people must wait for the normal passage to breach | `(3, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `one_wall` | `face_one` | Face One Side Wall | impassable rock-wall boundary | `(2, 1)` | `tunnel` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `two_wall` | `face_two` | Face Two Upper Wall | impassable rock-wall boundary | `(2, -1)` | `tunnel` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `shaft_mid` | `shaft_vent` | Shaft Mid | vertical hoist track section; only the lifting cage may pass, and people may not walk it bare | `(2, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `cage_lower_landing` | `shaft_vent` | Cage Lower Landing | cage loading platform; load and unload only while the cage is properly stopped | `(3, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `shaft_bottom_exit` | `shaft_vent` | Shaft Bottom Exit | cage-waiting space independent of the connecting gallery; the B group that has not yet had its turn waits here | `(4, 1)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `access_road__portal_gate` | `access_road` | `portal_gate` | `path` | Mountain Access Road to Portal Gate | surface mountain access road to the portal | `[]` | `true / true` |
| `portal_gate__guard_post` | `portal_gate` | `guard_post` | `path` | Portal Gate to Guard Post | passage beside the surface guard post | `[]` | `true / true` |
| `guard_post__muster_yard` | `guard_post` | `muster_yard` | `path` | Guard Post to Muster Yard | camp muster road | `[]` | `true / true` |
| `muster_yard__register_shed` | `muster_yard` | `register_shed` | `path` | Muster Yard to Register Shed | register shed entrance | `[]` | `true / true` |
| `muster_yard__camp_tent` | `muster_yard` | `camp_tent` | `path` | Muster Yard to Rescue Tent | first-aid shed and muster yard | `[]` | `true / true` |
| `muster_yard__power_skid` | `muster_yard` | `power_skid` | `path` | Muster Yard to Power Skid | power skid road | `[]` | `true / true` |
| `portal_gate__pipe_yard` | `portal_gate` | `pipe_yard` | `path` | Portal Gate to Pipe Yard | surface access to the yard | `[]` | `true / true` |
| `portal_gate__vent_pad` | `portal_gate` | `vent_pad` | `path` | Portal Gate to Fan Pad | fan pad passage | `[]` | `true / true` |
| `portal_gate__grout_shed` | `portal_gate` | `grout_shed` | `path` | Portal Gate to Grout Shed | surface access to the grout shed | `[]` | `true / true` |
| `grout_shed__camp_crossway` | `grout_shed` | `camp_crossway` | `path` | Grout Shed to Camp Crossway | camp cross road | `[]` | `true / true` |
| `camp_crossway__camp_tent` | `camp_crossway` | `camp_tent` | `path` | Camp Crossway to Rescue Tent | crossway connects to the first-aid shed | `[]` | `true / true` |
| `vent_pad__observation_post` | `vent_pad` | `observation_post` | `path` | Fan Pad to Observation Post | short uphill observation path | `[]` | `true / true` |
| `vent_pad__register_shed` | `vent_pad` | `register_shed` | `path` | Fan Pad to Register Shed | camp road north of the fan pad | `[]` | `true / true` |
| `register_shed__medical_lane` | `register_shed` | `medical_lane` | `path` | Register Shed to Med Lane | continuous north camp road | `[]` | `true / true` |
| `power_skid__medical_lane` | `power_skid` | `medical_lane` | `path` | Power Skid to Med Lane | road north of the power skid | `[]` | `true / true` |
| `medical_lane__first_aid_room` | `medical_lane` | `first_aid_room` | `path` | Med Lane to First Aid Room | first aid room entrance | `[]` | `true / true` |
| `medical_lane__decon_mat` | `medical_lane` | `decon_mat` | `path` | Med Lane to Decon Mat | decon crossing; before the barrier is cleared only the clearance worker may reach the barrier, and patient transfer may not pass | `[]` | `true / true` |
| `power_skid__ambulance_bay` | `power_skid` | `ambulance_bay` | `path` | Power Skid to Ambulance Bay | ambulance bay passage | `[]` | `true / true` |
| `ambulance_bay__decon_mat` | `ambulance_bay` | `decon_mat` | `path` | Ambulance Bay to Decon Mat | decon mat passage north of the bay | `[]` | `true / true` |
| `ambulance_bay__tool_return_shed` | `ambulance_bay` | `tool_return_shed` | `path` | Ambulance Bay to Tool Return Shed | tool-return shed road | `[]` | `true / true` |
| `power_skid__camp_east_lane` | `power_skid` | `camp_east_lane` | `path` | Power Skid to Camp East Lane | Camp East Lane | `[]` | `true / true` |
| `camp_tent__camp_east_lane` | `camp_tent` | `camp_east_lane` | `path` | Rescue Tent to Camp East Lane | continuous road outside the first-aid shed | `[]` | `true / true` |
| `camp_tent__assess_lane` | `camp_tent` | `assess_lane` | `path` | Rescue Tent to Office Front Lane | office area entrance | `[]` | `true / true` |
| `assess_lane__assess_office` | `assess_lane` | `assess_office` | `path` | Office Front Lane to Assessment Office | Office Front Lane | `[]` | `true / true` |
| `camp_east_lane__assess_office` | `camp_east_lane` | `assess_office` | `path` | Camp East Lane to Assessment Office | passage east of the office shed | `[]` | `true / true` |
| `camp_east_lane__layby_nook` | `camp_east_lane` | `layby_nook` | `path` | Camp East Lane to Layby Nook | ordinary layby chamber branch | `[]` | `true / true` |
| `grout_shed__archive_cabinet` | `grout_shed` | `archive_cabinet` | `path` | Grout Shed to Archive Shed | archive shed short path | `[]` | `true / true` |
| `archive_cabinet__access_road` | `archive_cabinet` | `access_road` | `path` | Archive Shed to Mountain Access Road | camp ring road outside the archive shed | `[]` | `true / true` |
| `access_road__outroad_near` | `access_road` | `outroad_near` | `path` | Mountain Access Road to Outbound Road Near Section | Outbound Road Near Section | `[]` | `true / true` |
| `outroad_near__outroad_far` | `outroad_near` | `outroad_far` | `path` | Outbound Road Near Section to Outbound Road Far Section | continuous outbound road section | `[]` | `true / true` |
| `outroad_far__hospital_gate` | `outroad_far` | `hospital_gate` | `path` | Outbound Road Far Section to Hospital Gate | road-end hospital receiving point | `[]` | `true / true` |
| `outroad_near__spoil_yard` | `outroad_near` | `spoil_yard` | `path` | Outbound Road Near Section to Spoil Yard | roadside spoil yard branch | `[]` | `true / true` |
| `portal_gate__adit_track` | `portal_gate` | `adit_track` | `path` | Portal Gate to Adit Track | portal doorway at the adjacent-zone boundary; while the guard is up only named rescue personnel and explicitly exempted wet-drill/duct personnel may enter | `[]` | `true / true` |
| `adit_track__face_one_entry` | `adit_track` | `face_one_entry` | `path` | Adit Track to Face One Entry | Face One continuous entry passage | `[]` | `true / true` |
| `face_one_entry__breast_one` | `face_one_entry` | `breast_one` | `path` | Face One Entry to Face One Collapse Face | working section in front of Face One | `[]` | `true / true` |
| `face_one_entry__muck_heap_one` | `face_one_entry` | `muck_heap_one` | `path` | Face One Entry to Muck Heap One | branch to Muck Heap One behind the adit | `[]` | `true / true` |
| `breast_one__lining_bench` | `breast_one` | `lining_bench` | `path` | Face One Collapse Face to Lining Bench | short passage at the trolley support position | `[]` | `true / true` |
| `breast_one__breakthrough_point` | `breast_one` | `breakthrough_point` | `path` | Face One Collapse Face to Breakthrough Point | not passable before the personnel passage is actually breached; work is performed only at the front boundary | `[]` | `true / true` |
| `breakthrough_point__trapped_pocket` | `breakthrough_point` | `trapped_pocket` | `path` | Breakthrough Point to Trapped Pocket | reachable to the trapped pocket after the personnel passage is breached | `[]` | `true / true` |
| `breakthrough_point__final_lining_seg` | `breakthrough_point` | `final_lining_seg` | `path` | Breakthrough Point to Final Lining Segment | lining segment after breakthrough | `[]` | `true / true` |
| `adit_track__adit_bend` | `adit_track` | `adit_bend` | `path` | Adit Track to Adit Bend | existing bypass side drift at the adjacent-zone boundary; connects only the rear of the two work faces and does not enter the trapped pocket | `[]` | `true / true` |
| `adit_bend__face_two_entry` | `adit_bend` | `face_two_entry` | `path` | Adit Bend to Face Two Entry | Face Two continuous entry passage | `[]` | `true / true` |
| `face_two_entry__breast_two` | `face_two_entry` | `breast_two` | `path` | Face Two Entry to Face Two Collapse Face | working section in front of Face Two | `[]` | `true / true` |
| `face_two_entry__muck_heap_two` | `face_two_entry` | `muck_heap_two` | `path` | Face Two Entry to Muck Heap Two | branch to Muck Heap Two behind the adit | `[]` | `true / true` |
| `breast_two__steel_rack` | `breast_two` | `steel_rack` | `path` | Face Two Collapse Face to Steel Rack | steel-arch side branch | `[]` | `true / true` |
| `breast_two__upper_bench` | `breast_two` | `upper_bench` | `path` | Face Two Collapse Face to Upper Bench | Face Two upper-bench boundary section | `[]` | `true / true` |
| `upper_bench__breakthrough_point` | `upper_bench` | `breakthrough_point` | `path` | Upper Bench to Breakthrough Point | adjacent collapse boundaries on both sides; open only after the personnel passage is actually breached | `[]` | `true / true` |
| `upper_bench__invert_arc` | `upper_bench` | `invert_arc` | `path` | Upper Bench to Invert Arc | Face Two invert arc section | `[]` | `true / true` |
| `adit_bend__relief_gallery` | `adit_bend` | `relief_gallery` | `path` | Adit Bend to Relief Gallery | adjacent underground zone boundary: the existing Face Two rear adit connects to the relief gallery | `[]` | `true / true` |
| `relief_gallery__stretcher_lane` | `relief_gallery` | `stretcher_lane` | `path` | Relief Gallery to Stretcher Lane | underground gallery to the stretcher lane | `[]` | `true / true` |
| `stretcher_lane__shaft_bottom` | `stretcher_lane` | `shaft_bottom` | `path` | Stretcher Lane to Shaft Bottom | stretcher route at the shaft bottom | `[]` | `true / true` |
| `shaft_bottom__shaft_bottom_exit` | `shaft_bottom` | `shaft_bottom_exit` | `path` | Shaft Bottom to Shaft Bottom Exit | entrance to the waiting bay beside the shaft bottom; the waiting bay is not part of the connecting gallery | `[]` | `true / true` |
| `shaft_bottom__cage_lower_landing` | `shaft_bottom` | `cage_lower_landing` | `path` | Shaft Bottom to Cage Lower Landing | lower-landing loading entrance; during a lift only the cage crew and the equipment of this chain may use it | `[]` | `true / true` |
| `guard_post__shaft_collar` | `guard_post` | `shaft_collar` | `path` | Guard Post to Shaft Collar | surface adjacent-zone boundary leading to the shaft collar; while the guard is up only rescue tasks are allowed | `[]` | `true / true` |
| `shaft_collar__cage_landing` | `shaft_collar` | `cage_landing` | `path` | Shaft Collar to Cage Landing | surface shaft collar to the upper landing | `[]` | `true / true` |
| `shaft_collar__winch_house` | `shaft_collar` | `winch_house` | `path` | Shaft Collar to Winch House | winch house entrance | `[]` | `true / true` |
| `cage_landing__vent_bore` | `cage_landing` | `vent_bore` | `path` | Cage Landing to Vent Bore | road beside the surface vent bore | `[]` | `true / true` |
| `vent_bore__vent_silencer` | `vent_bore` | `vent_silencer` | `path` | Vent Bore to Silencer Seat | branch to the surface silencer position | `[]` | `true / true` |
| `shaft_collar__decon_mat` | `shaft_collar` | `decon_mat` | `path` | Shaft Collar to Decon Mat | adjacent surface zone boundary: return from the shaft collar to camp passes the decon crossing; patient transfer requires clearance to be complete | `[]` | `true / true` |
| `breast_one__trapped_pocket` | `breast_one` | `trapped_pocket` | `path` | Face One Collapse Face to Trapped Pocket | interface for delivering small supplies only after the probe hole is breached; people, stretchers and machinery are forbidden from passing through the narrow hole | `["small_supply_only"]` | `true / true` |
| `cage_landing__shaft_mid` | `cage_landing` | `shaft_mid` | `path` | Cage Landing to Shaft Mid | upper shaft section; only the lifting cage may move; people and equipment must be descendants inside the cage | `["cage_only"]` | `true / true` |
| `shaft_mid__cage_lower_landing` | `shaft_mid` | `cage_lower_landing` | `path` | Shaft Mid to Cage Lower Landing | lower shaft section; only the lifting cage may move; people and equipment must be descendants inside the cage | `["cage_only"]` | `true / true` |

```mermaid
flowchart LR
  subgraph portal_camp["Portal Camp"]
    G_portal_gate["Portal Gate<br/>portal_gate<br/>(0, 0)"]
    G_guard_post["Guard Post<br/>guard_post<br/>(1, 0)"]
    G_muster_yard["Muster Yard<br/>muster_yard<br/>(2, 0)"]
    G_register_shed["Register Shed<br/>register_shed<br/>(2, -1)"]
    G_vent_pad["Fan Pad<br/>vent_pad<br/>(1, -1)"]
    G_pipe_yard["Pipe Yard<br/>pipe_yard<br/>(0, -1)"]
    G_grout_shed["Grout Shed<br/>grout_shed<br/>(0, 1)"]
    G_camp_tent["Rescue Tent<br/>camp_tent<br/>(2, 1)"]
    G_power_skid["Power Skid<br/>power_skid<br/>(3, 0)"]
    G_access_road["Mountain Access Road<br/>access_road<br/>(-1, 0)"]
    G_sump_well["Sump Well<br/>sump_well<br/>(4, -2)"]
    G_layby_nook["Layby Nook<br/>layby_nook<br/>(4, 1)"]
    G_first_aid_room["First Aid Room<br/>first_aid_room<br/>(3, -2)"]
    G_ambulance_bay["Ambulance Bay<br/>ambulance_bay<br/>(4, 0)"]
    G_decon_mat["Decon Mat<br/>decon_mat<br/>(4, -1)"]
    G_assess_office["Assessment Office<br/>assess_office<br/>(3, 2)"]
    G_archive_cabinet["Archive Shed<br/>archive_cabinet<br/>(-1, 1)"]
    G_tool_return_shed["Tool Return Shed<br/>tool_return_shed<br/>(5, 0)"]
    G_observation_post["Observation Post<br/>observation_post<br/>(1, -2)"]
    G_camp_crossway["Camp Crossway<br/>camp_crossway<br/>(1, 1)"]
    G_camp_east_lane["Camp East Lane<br/>camp_east_lane<br/>(3, 1)"]
    G_assess_lane["Office Front Lane<br/>assess_lane<br/>(2, 2)"]
    G_medical_lane["Med Lane<br/>medical_lane<br/>(3, -1)"]
    G_outroad_near["Outbound Road Near Section<br/>outroad_near<br/>(-2, 0)"]
    G_outroad_far["Outbound Road Far Section<br/>outroad_far<br/>(-3, 0)"]
    G_hospital_gate["Hospital Gate<br/>hospital_gate<br/>(-4, 0)"]
    G_spoil_yard["Spoil Yard<br/>spoil_yard<br/>(-2, 1)"]
  end
  subgraph face_one["Face One Collapse Work Area"]
    G_adit_track["Adit Track<br/>adit_track<br/>(0, 0)"]
    G_breast_one["Face One Collapse Face<br/>breast_one<br/>(2, 0)"]
    G_muck_heap_one["Muck Heap One<br/>muck_heap_one<br/>(1, 1)"]
    G_lining_bench["Lining Bench<br/>lining_bench<br/>(2, -1)"]
    G_breakthrough_point["Breakthrough Point<br/>breakthrough_point<br/>(3, -1)"]
    G_final_lining_seg["Final Lining Segment<br/>final_lining_seg<br/>(3, -2)"]
    G_face_one_entry["Face One Entry<br/>face_one_entry<br/>(1, 0)"]
    G_trapped_pocket["Trapped Pocket<br/>trapped_pocket<br/>(3, 0)"]
    G_one_wall["Face One Side Wall<br/>one_wall<br/>(2, 1)"]
  end
  subgraph face_two["Face Two Collapse Work Area"]
    G_adit_bend["Adit Bend<br/>adit_bend<br/>(0, 0)"]
    G_breast_two["Face Two Collapse Face<br/>breast_two<br/>(2, 0)"]
    G_muck_heap_two["Muck Heap Two<br/>muck_heap_two<br/>(1, 1)"]
    G_steel_rack["Steel Rack<br/>steel_rack<br/>(2, 1)"]
    G_upper_bench["Upper Bench<br/>upper_bench<br/>(3, 0)"]
    G_invert_arc["Invert Arc Segment<br/>invert_arc<br/>(3, 1)"]
    G_face_two_entry["Face Two Entry<br/>face_two_entry<br/>(1, 0)"]
    G_two_wall["Face Two Upper Wall<br/>two_wall<br/>(2, -1)"]
  end
  subgraph shaft_vent["Shaft Ventilation Area"]
    G_shaft_collar["Shaft Collar<br/>shaft_collar<br/>(0, 0)"]
    G_cage_landing["Cage Landing<br/>cage_landing<br/>(1, 0)"]
    G_winch_house["Winch House<br/>winch_house<br/>(0, -1)"]
    G_vent_bore["Vent Bore<br/>vent_bore<br/>(1, -1)"]
    G_shaft_bottom["Shaft Bottom<br/>shaft_bottom<br/>(4, 0)"]
    G_stretcher_lane["Stretcher Lane<br/>stretcher_lane<br/>(5, 0)"]
    G_relief_gallery["Relief Gallery<br/>relief_gallery<br/>(5, -1)"]
    G_vent_silencer["Silencer Seat<br/>vent_silencer<br/>(2, -1)"]
    G_shaft_mid["Shaft Mid<br/>shaft_mid<br/>(2, 0)"]
    G_cage_lower_landing["Cage Lower Landing<br/>cage_lower_landing<br/>(3, 0)"]
    G_shaft_bottom_exit["Shaft Bottom Exit<br/>shaft_bottom_exit<br/>(4, 1)"]
  end
  G_access_road --- G_portal_gate
  G_portal_gate --- G_guard_post
  G_guard_post --- G_muster_yard
  G_muster_yard --- G_register_shed
  G_muster_yard --- G_camp_tent
  G_muster_yard --- G_power_skid
  G_portal_gate --- G_pipe_yard
  G_portal_gate --- G_vent_pad
  G_portal_gate --- G_grout_shed
  G_grout_shed --- G_camp_crossway
  G_camp_crossway --- G_camp_tent
  G_vent_pad --- G_observation_post
  G_vent_pad --- G_register_shed
  G_register_shed --- G_medical_lane
  G_power_skid --- G_medical_lane
  G_medical_lane --- G_first_aid_room
  G_medical_lane --- G_decon_mat
  G_power_skid --- G_ambulance_bay
  G_ambulance_bay --- G_decon_mat
  G_ambulance_bay --- G_tool_return_shed
  G_power_skid --- G_camp_east_lane
  G_camp_tent --- G_camp_east_lane
  G_camp_tent --- G_assess_lane
  G_assess_lane --- G_assess_office
  G_camp_east_lane --- G_assess_office
  G_camp_east_lane --- G_layby_nook
  G_grout_shed --- G_archive_cabinet
  G_archive_cabinet --- G_access_road
  G_access_road --- G_outroad_near
  G_outroad_near --- G_outroad_far
  G_outroad_far --- G_hospital_gate
  G_outroad_near --- G_spoil_yard
  G_portal_gate --- G_adit_track
  G_adit_track --- G_face_one_entry
  G_face_one_entry --- G_breast_one
  G_face_one_entry --- G_muck_heap_one
  G_breast_one --- G_lining_bench
  G_breast_one --- G_breakthrough_point
  G_breakthrough_point --- G_trapped_pocket
  G_breakthrough_point --- G_final_lining_seg
  G_adit_track --- G_adit_bend
  G_adit_bend --- G_face_two_entry
  G_face_two_entry --- G_breast_two
  G_face_two_entry --- G_muck_heap_two
  G_breast_two --- G_steel_rack
  G_breast_two --- G_upper_bench
  G_upper_bench --- G_breakthrough_point
  G_upper_bench --- G_invert_arc
  G_adit_bend --- G_relief_gallery
  G_relief_gallery --- G_stretcher_lane
  G_stretcher_lane --- G_shaft_bottom
  G_shaft_bottom --- G_shaft_bottom_exit
  G_shaft_bottom --- G_cage_lower_landing
  G_guard_post --- G_shaft_collar
  G_shaft_collar --- G_cage_landing
  G_shaft_collar --- G_winch_house
  G_cage_landing --- G_vent_bore
  G_vent_bore --- G_vent_silencer
  G_shaft_collar --- G_decon_mat
  G_breast_one --- G_trapped_pocket
  G_cage_landing --- G_shaft_mid
  G_shaft_mid --- G_cage_lower_landing
```

## Round 2

The already fully published area map is reused; this round adds no Graph. Passage conditions are checked against the actual component/passage/cage states.

## Round 3

The already fully published area map is reused; this round adds no Graph. Passage conditions are checked against the actual component/passage/cage states.

## Round 4

The already fully published area map is reused; this round adds no Graph. Passage conditions are checked against the actual component/passage/cage states.

## Round 5

The already fully published area map is reused; this round adds no Graph. Passage conditions are checked against the actual component/passage/cage states.
