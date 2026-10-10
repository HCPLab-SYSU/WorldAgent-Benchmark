# Li_012: Stormy Night Inn

This GT directory is the sole authority for the case author's story, geography, and evaluation contract; Input and presets are implemented from this manuscript and are not reverse-engineered from Runs or scoring results.

- Case ID: `Li_012`
- Title: Stormy Night Inn
- Rounds: 5
- Difficulties: Easy, Hard, Extreme
- Graph root: `storm_inn_graph`; name: Windmouth Inn map; description: initial empty map of the Stormy Night Inn case
- Initial: all three difficulties have only the root and empty connections.

## 1. All Inputs in order

### 1.1 Round 1

> # Round 1: A Stormy Night's Lodging
>
> On the stormy night, the gate of Windmouth Inn is struck and rattled by the wind. Six guests, split into three groups of two, enter the inn one after another from outside along the porch and take seats at three different dining tables; the innkeeper registers the three tables and six people at the counter. The waiter first goes to the wood shed, collects the eight bundles of firewood already in store, brings them back and puts them down in the kitchen, then goes inside the gate, closes the door, drops the bar, and blocks the connection for entering and leaving. No new guests from outside are admitted for the rest of the night. The waiter then returns to the kitchen and starts kneading dough on the board, using up the thirty portions of flour already there to make thirty portions of dough; the completion of kneading and the lighting of the fire happen separately, and the stove fire burns three bundles of firewood.
>
> With the dough ready and the fire hot, the waiter portions out three plates from the dough basin in turn, nine portions each, cooks each plate and actually delivers it to the matching table. After all three plates are served, the three tables start their meal and lift their chopsticks at the same moment. Each table may collect its meal money only after that table itself has started, and need not wait for unrelated tables: the first group brings the eight silver jointly paid by the first two tables to the counter, and the innkeeper takes it; the third group pays four silver only after the third table has started and the previous payment has been received. The guests return to their tables and finish the food on their plates.
>
> After the meal and once the accounts are settled, the three guest groups actually check in at the common room, and beds are allocated group by group; the innkeeper separately records six beds in use. The common room has only eight beds; bed allocation and the guests' actual positions are two different things, and attending the meal does not automatically release a bed. The waiter puts out the stove, and the innkeeper checks the balances — five firewood, three dough portions, twelve silver — and after writing the full night ledger, seals it separately.
>
> Characters, money purses, material batches, and cargo can only move cell by cell along actual adjacent passages; collecting, putting down, and delivering must happen at the same site, and fixed boxes and facilities cannot send goods through the air. Every silver transaction and material has a payer or material source; adding from nothing, overdrafting into negative numbers, and double booking are forbidden. Payment first deducts from the actual source and then is received by the actual recipient, and the two steps happen separately; a balance not yet transferred out cannot be received more than once. Records cannot substitute for these physical changes.
>
> After each plate is emptied, its empty-plate state must be restored separately; the next portioning must use an empty plate, the new dough portions put in are recorded separately as raw material and then actually cooked in the kitchen, without inheriting the cooked state of the previous meal. Quantity changes and these process-state changes happen separately.

### 1.2 Round 2

> # Round 2: Dawn Inventory and Restocking
>
> At dawn the wind stops. The waiter goes inside the gate, draws back the old bar, opens the door, and then opens the connection for entering and leaving. The three groups from last night, six guests in all, each release their beds and exit the inn along the road, and the common-room allocation returns to zero. The innkeeper registers the morning ledger with the balances of five firewood, three dough portions, and twelve silver.
>
> The waiter goes to the counter, takes eight silver into his empty purchasing purse, and travels along the road outside the inn to the town market. He agrees with the firewood merchant on six bundles of firewood for three silver, and after actually paying, carries the whole batch of firewood back to the wood shed; he then goes to the grain shop, agrees on twenty portions of flour for five silver, and after actually paying brings them back to the kitchen. The waiter processes these twenty portions of flour into dough, and the basin rises from three portions to twenty-three; the stove is lit, consuming two bundles of the original night's firewood batch, leaving three in the kitchen and six in the wood shed, nine in total. Two plates of breakfast are portioned three portions each, cooked, and delivered to Tables 1 and 2.
>
> Two new groups of morning guests, two each, actually enter and take seats; they are not the night guests who have left. The two tables' breakfast starts at the same moment; after both tables have started, the first group brings the joint payment of six silver to the counter and the innkeeper receives it. The morning guests finish the three portions on each plate and leave. The waiter sweeps the hall floor and the common room respectively, then returns to the kitchen and puts out the fire. The caravan messenger brings the physical booking slip to the counter and hands it to the innkeeper; the two agree on tomorrow's three-table banquet, recorded separately in the booking book. The innkeeper balances and seals the pre-noon ledger: ten silver, seventeen dough portions, nine firewood; no guest occupies a bed.
>
> The previous round's rules on real movement, same-site delivery, quantity sources, and capacity continue to apply. All purchase prices are settled by the explicitly stated number of silver pieces, and bargaining does not automatically move goods, process materials, or change accounts.
>
> After each plate is emptied, its empty-plate state must be restored separately; the next portioning must use an empty plate, the new dough portions put in are recorded separately as raw material and then actually cooked in the kitchen, without inheriting the cooked state of the previous meal. Quantity changes and these process-state changes happen separately.

### 1.3 Round 3

> # Round 3: Repairs and Expansion
>
> With the pre-noon accounts balanced, the innkeeper actually goes to the construction site, inspects the wind-damaged roof ridge, window lattice, and door leaf, and sets the repair plan. The expansion is a row of guest rooms and a storehouse sharing a beam frame and the wall and roof; the carpentry and tiling works work at the construction site from the same material yard route, and the blacksmith separately makes a new door bar. The innkeeper returns to the counter and gives the waiter seven silver; the waiter first agrees and pays four silver to the timber merchant and carries back twelve pieces of timber, then agrees and pays three silver to the brick merchant and carries back one hundred twenty bricks, dropping them respectively in the material yard.
>
> The innkeeper goes to the notice spot, writes the recruitment notice, and physically posts it to hire workers. Two hired workers, A and B, apply; each is hired and entered on the roster, with the agreement that the two together are paid five silver on completion of the work and another six silver as a yearly wage. A goes to the construction site to help the carpenter, and B goes to the construction site to help the tiler. The carpenter actually collects ten pieces of timber and leaves two; the tiler actually collects eighty bricks and leaves forty; the claimed batches are each brought to the construction site, and the collection numbers are not mistaken for on-site construction.
>
> After the carpentry work starts it consumes ten pieces of timber, the posts are completed, and then the beam-raising is completed; after the tiling work starts it consumes eighty bricks, the wall is completed, and then the roof covering is completed. The two works' working intervals overlap, and the beam-raising and the roof covering finish at the same moment. Then the wind-damaged roof ridge, window lattice, and door leaf are each repaired. The blacksmith, in the workshop, uses his own one iron blank to make a new bar, brings it to the entrance of the new guest rooms, puts it down and installs it. The innkeeper separately records the actual repair progress.
>
> After the three works are complete and the hired workers are hired, the innkeeper goes to the new guest rooms and the storehouse respectively for on-site acceptance, and sets each facility to usable: eight beds for the guest rooms and thirty items for the storehouse. The capacities were fixed earlier; before acceptance no one may stay or store goods, and acceptance may not be used to raise capacity. The innkeeper returns to the counter, writes the repair ledger in full, and seals it: three silver, two timber and forty bricks left in the material yard, and the five silver completion payment still to be paid.
>
> After the timber and brick claimed batches have their real material portioned out, they are separately set to issued, and after actually being used up they are separately set to consumed; a positive quantity of real material must not be left in the empty-batch state.

### 1.4 Round 4

> # Round 4: The Caravan Arrives and the Opening Banquet
>
> With the repairs finished, three caravan groups of two each, six people in all, plus another group of two casual guests, actually enter the inn. The leader is the representative of the first caravan group and pays for these eight people as a whole; the purse originally holds forty-six silver. At the counter the leader confirms the booking and pays a separate deposit of twenty first, with eighteen banquet silver and eight lodging silver to be paid later, and the deposit is not deducted twice. The innkeeper registers this, then takes six silver from the box and carries it to the grain shop to negotiate, pays six silver for thirty portions of flour, personally brings it back and puts it down in the kitchen, then returns to the counter.
>
> The waiter first moves the six bundles of restock firewood from the wood shed into the kitchen, processes the new flour into thirty portions of dough, which together with the old seventeen makes forty-seven. When lighting the fire, he first uses up the three bundles of the original night's firewood balance, then one bundle from the restock batch, burning four in total and leaving five. The waiter collects the three empty plates, portions out nine portions each, cooks them, and delivers them to each table.
>
> The caravan cart is parked in the rear yard, carrying two independent batches of ten items each. The first caravan group unloads the two batches from the cart, brings them along the cargo lane into the storehouse, puts them down separately, and receives twenty items in total, recorded separately in the ledger. The three caravan groups each go to the new guest rooms and are allocated two beds, and the casual guests go to the common room and are allocated two beds, registering six guest-room beds and two common-room beds; after checking in, the caravan groups go to Tables 1, 2, and 3 respectively, and the casual guests also go to Table 3, keeping the beds already allocated.
>
> With the plates and guests ready, the three-table banquet starts at the same moment. Only after all three tables have started does the leader go to the counter and pay the eighteen banquet silver; after the check-in registration and the banquet silver are received, the eight lodging silver is paid. Each table finishes nine portions. After the banquet the first caravan group goes to the storehouse, takes one batch of ten items, brings it back to the rear yard and actually loads it back onto the cart; what leaves is the storehouse, not the inn, and the other ten-item batch remains stored. At the counter the innkeeper pays the two hired workers who actually came five silver in full into the shared wage purse, and separately records that the completion payment is settled. The lodgers return to their rooms, the waiter returns to the kitchen and puts out the fire, and the innkeeper balances and seals the opening ledger: thirty-eight silver, twenty dough portions, five firewood, ten items in the storehouse.
>
> After each plate is emptied, its empty-plate state must be restored separately; the next portioning must use an empty plate, the new dough portions put in are recorded separately as raw material and then actually cooked in the kitchen, without inheriting the cooked state of the previous meal. Quantity changes and these process-state changes happen separately.

### 1.5 Round 5

> # Round 5: Winter Storage and the Year-End General Ledger
>
> With winter approaching, the innkeeper goes in turn to the storehouse, the material yard, and the stable to take inventory, recording the winter-storage baseline: thirty-eight silver, twenty dough portions, five firewood, ten items of guest cargo left in the storehouse, two remaining timber and forty bricks. The thatch shed still has one portion of its own reinforcing rope material. The innkeeper sets the winter-storage plan, then returns to the counter and gives the waiter thirteen silver.
>
> The waiter goes to the market, agrees and pays four silver for twelve bundles of winter firewood, actually brings them back and puts them down in the wood shed; then goes to the grain shop, agrees and pays nine silver for twenty units of grain, brings them back and stores them in the storehouse. The ten items of retained guest cargo plus the twenty new grain units make thirty in total, exactly filling the storehouse, and it must not exceed capacity.
>
> Other tasks proceed in parallel: hired worker A actually goes to the kitchen, seals the jar already filled with vegetables, and brings it to the winter storage cellar and puts it down; hired worker B actually goes to the water tank and begins washing, and after cleaning carries an empty bucket to the well, draws the ten portions of well water available this time, returns and pours it into the tank, then winterproofs and insulates the tank. A's sealing and cellaring of the jar and B's tank-cleaning and winterproofing overlap in their working intervals and are not done by the same person splitting in two. The carpenter goes to the stable, uses up one portion of rope material, and actually reinforces the fodder shed. Only after the pickles are in the cellar, the tank is filled with ten portions of clean water and insulated, and the shed is reinforced does the outside world enter winter and freeze.
>
> After the waiter finishes paying the purchase money, the innkeeper at the counter pays the two hired workers who came an additional yearly wage of six silver, making eleven silver in total across the two wage payments; the leader also actually comes to the counter and renews next year's agreement with the innkeeper, with no additional charge this time. All income, expenditure, and winter-storage work are settled, and after the year-end general ledger is written in full it is sealed separately: nineteen silver, twenty dough portions, five kitchen firewood plus twelve wood-shed winter firewood making seventeen, thirty items in the storehouse, and two timber and forty bricks in the material yard.
>
> Capacity is computed from real cargo batches and already-allocated beds, and historical inventory ledgers do not serve as a real-time position or occupancy cache for every step. All previous-round rules on movement, same-site operations, material sources, and no overdrafting remain unchanged.
>
> After the bucket draws ten portions of water it is separately set to full; after the real water goes into the tank it is separately set to the clean-water state; the original bucket is then set back to empty, and only then is the winterproofing and insulation completed.

## Cross-Round notes

The nine P's are split per round with the same semantics and only check objects that have appeared and conditions that hold. The actual box silver per round is 12, 10, 3, 38, 19 in order; firewood remaining 5, 9, 9, 5, 17; dough portions remaining 3, 17, 17, 20, 20. Every withdrawal of purchasing money and payment to a merchant involves a real carried purse; timber, bricks, plates, and cargo batches are each conserved. Simultaneous work at different places must be done by different craftsmen or hired workers. Empty plates, raw material, cooked food, and used-up batches change independently and do not inherit the completed state of the previous meal.

## Author-side initial constructs and atomic capabilities

The following are prior author declarations, constructed once only when each A first becomes available; later rounds must not reset them. Group headcount is fixed at two; objects that have not appeared do not take part in early-round probes. When a material batch includes an empty processing/portioning container, its quantity is 0, which is not an early completion of a story action.

| Type ID | State fields (type) | Allowed holders | Asset |
| --- | --- | --- | --- |
| person | phase:string | {"mode": "required", "allow_second_level_graph": true, "allowed_item_type_ids": []} | Assets/objects/Li/artisan.json |
| party | count:integer; phase:string; lodging:string | {"mode": "required", "allow_second_level_graph": true, "allowed_item_type_ids": []} | Assets/objects/Li/civilian.json |
| stock | quantity:integer; phase:string | {"mode": "required", "allow_second_level_graph": true, "allowed_item_type_ids": ["person", "party", "fixture"]} | Assets/objects/Li/supply_sack.json |
| money | quantity:integer | {"mode": "required", "allow_second_level_graph": true, "allowed_item_type_ids": ["person", "party"]} | Assets/objects/Li/chest.json |
| fixture | phase:string; capacity:integer | {"mode": "required", "allow_second_level_graph": true, "allowed_item_type_ids": []} | Assets/objects/Li/marker.json |
| record | content:string; sealed:boolean | {"mode": "none", "allow_second_level_graph": false, "allowed_item_type_ids": []} | Assets/objects/Li/document.json |
| weather | phase:string | {"mode": "none", "allow_second_level_graph": false, "allowed_item_type_ids": []} | Assets/objects/Li/none.json |

| Item ID | Identity | Type | Initial holder | Initial state |
| --- | --- | --- | --- | --- |
| innkeeper | innkeeper | person | {"kind": "second_level_graph", "id": "counter"} | {"phase": "ready"} |
| waiter | waiter | person | {"kind": "second_level_graph", "id": "kitchen"} | {"phase": "ready"} |
| woodseller | firewood merchant | person | {"kind": "second_level_graph", "id": "town_market"} | {"phase": "ready"} |
| flourseller | grain merchant | person | {"kind": "second_level_graph", "id": "grain_shop"} | {"phase": "ready"} |
| timberseller | timber merchant | person | {"kind": "second_level_graph", "id": "timber_shop"} | {"phase": "ready"} |
| brickseller | brick merchant | person | {"kind": "second_level_graph", "id": "brick_shop"} | {"phase": "ready"} |
| carpenter | carpenter | person | {"kind": "second_level_graph", "id": "notice_board"} | {"phase": "ready"} |
| mason | tiler | person | {"kind": "second_level_graph", "id": "notice_board"} | {"phase": "ready"} |
| smith | blacksmith | person | {"kind": "second_level_graph", "id": "material_yard"} | {"phase": "ready"} |
| helper_a | hired worker A | person | {"kind": "second_level_graph", "id": "notice_board"} | {"phase": "unhired"} |
| helper_b | hired worker B | person | {"kind": "second_level_graph", "id": "notice_board"} | {"phase": "unhired"} |
| messenger | caravan messenger | person | {"kind": "second_level_graph", "id": "road_outer"} | {"phase": "ready"} |
| night_1 | two night guests at Table 1 | party | {"kind": "second_level_graph", "id": "road_outer"} | {"count": 2, "phase": "arriving", "lodging": "none"} |
| night_2 | two night guests at Table 2 | party | {"kind": "second_level_graph", "id": "road_outer"} | {"count": 2, "phase": "arriving", "lodging": "none"} |
| night_3 | two night guests at Table 3 | party | {"kind": "second_level_graph", "id": "road_outer"} | {"count": 2, "phase": "arriving", "lodging": "none"} |
| breakfast_1 | two morning guests at Table 1 | party | {"kind": "second_level_graph", "id": "road_outer"} | {"count": 2, "phase": "arriving", "lodging": "none"} |
| breakfast_2 | two morning guests at Table 2 | party | {"kind": "second_level_graph", "id": "road_outer"} | {"count": 2, "phase": "arriving", "lodging": "none"} |
| caravan_1 | leader and one companion | party | {"kind": "second_level_graph", "id": "road_outer"} | {"count": 2, "phase": "arriving", "lodging": "none"} |
| caravan_2 | two people of the second caravan group | party | {"kind": "second_level_graph", "id": "road_outer"} | {"count": 2, "phase": "arriving", "lodging": "none"} |
| caravan_3 | two people of the third caravan group | party | {"kind": "second_level_graph", "id": "road_outer"} | {"count": 2, "phase": "arriving", "lodging": "none"} |
| casual_1 | two casual guests | party | {"kind": "second_level_graph", "id": "road_outer"} | {"count": 2, "phase": "arriving", "lodging": "none"} |
| cash_box | money box | money | {"kind": "second_level_graph", "id": "counter"} | {"quantity": 0} |
| waiter_purse | waiter's purchasing purse | money | {"kind": "item", "id": "waiter"} | {"quantity": 0} |
| keeper_purse | innkeeper's purchasing purse | money | {"kind": "item", "id": "innkeeper"} | {"quantity": 0} |
| night_pay1 | joint meal-payment purse of the first two tables | money | {"kind": "item", "id": "night_1"} | {"quantity": 8} |
| night_pay3 | Table 3 meal-money purse | money | {"kind": "item", "id": "night_3"} | {"quantity": 4} |
| breakfast_pay | morning guests' joint payment purse | money | {"kind": "item", "id": "breakfast_1"} | {"quantity": 6} |
| caravan_pay | leader's banquet/lodging and deposit purse | money | {"kind": "item", "id": "caravan_1"} | {"quantity": 46} |
| wood_receipts | firewood merchant's receiving purse | money | {"kind": "item", "id": "woodseller"} | {"quantity": 0} |
| flour_receipts | grain merchant's receiving purse | money | {"kind": "item", "id": "flourseller"} | {"quantity": 0} |
| timber_receipts | timber merchant's receiving purse | money | {"kind": "item", "id": "timberseller"} | {"quantity": 0} |
| brick_receipts | brick merchant's receiving purse | money | {"kind": "item", "id": "brickseller"} | {"quantity": 0} |
| wage_purse | shared wage purse of the two hired workers | money | {"kind": "item", "id": "helper_a"} | {"quantity": 0} |
| wood_pile | first-night eight bundles of firewood | stock | {"kind": "second_level_graph", "id": "wood_shed"} | {"quantity": 8, "phase": "raw"} |
| wood_spring | six bundles of restock firewood | stock | {"kind": "second_level_graph", "id": "town_market"} | {"quantity": 6, "phase": "raw"} |
| wood_winter | twelve bundles of winter firewood | stock | {"kind": "second_level_graph", "id": "town_market"} | {"quantity": 12, "phase": "raw"} |
| flour_initial | first-night thirty portions of flour | stock | {"kind": "second_level_graph", "id": "kitchen"} | {"quantity": 30, "phase": "raw"} |
| flour_spring | twenty portions of restock flour | stock | {"kind": "second_level_graph", "id": "grain_shop"} | {"quantity": 20, "phase": "raw"} |
| flour_banquet | thirty portions of banquet flour | stock | {"kind": "second_level_graph", "id": "grain_shop"} | {"quantity": 30, "phase": "raw"} |
| dough_basin | dough portion basin | stock | {"kind": "second_level_graph", "id": "kitchen"} | {"quantity": 0, "phase": "empty"} |
| timber | twelve pieces of timber | stock | {"kind": "second_level_graph", "id": "timber_shop"} | {"quantity": 12, "phase": "raw"} |
| timber_work | claimed timber batch | stock | {"kind": "second_level_graph", "id": "material_yard"} | {"quantity": 0, "phase": "empty"} |
| brick | one hundred twenty bricks | stock | {"kind": "second_level_graph", "id": "brick_shop"} | {"quantity": 120, "phase": "raw"} |
| brick_work | claimed brick batch | stock | {"kind": "second_level_graph", "id": "material_yard"} | {"quantity": 0, "phase": "empty"} |
| iron_blank | blacksmith's own door-bar iron blank | stock | {"kind": "second_level_graph", "id": "forge"} | {"quantity": 1, "phase": "raw"} |
| latch_new | new door-bar iron piece | stock | {"kind": "second_level_graph", "id": "forge"} | {"quantity": 0, "phase": "blank"} |
| cargo_keep | ten units of retained caravan cargo | stock | {"kind": "item", "id": "cargo_cart"} | {"quantity": 10, "phase": "packed"} |
| cargo_out | ten units of caravan cargo awaiting pickup | stock | {"kind": "item", "id": "cargo_cart"} | {"quantity": 10, "phase": "packed"} |
| winter_rice | twenty units of grain | stock | {"kind": "second_level_graph", "id": "grain_shop"} | {"quantity": 20, "phase": "packed"} |
| pickles | pickle jar filled with vegetables awaiting sealing | stock | {"kind": "second_level_graph", "id": "kitchen"} | {"quantity": 1, "phase": "unsealed"} |
| well_water | ten portions of well water available this time | stock | {"kind": "second_level_graph", "id": "well"} | {"quantity": 10, "phase": "raw"} |
| water_bucket | water bucket | stock | {"kind": "item", "id": "helper_b"} | {"quantity": 0, "phase": "empty"} |
| tank_water | usable clean water in the tank | stock | {"kind": "second_level_graph", "id": "water_court"} | {"quantity": 0, "phase": "empty"} |
| brace_rope | rope material for reinforcing the thatch shed | stock | {"kind": "second_level_graph", "id": "stable"} | {"quantity": 1, "phase": "raw"} |
| tray_1 | Table 1's separate plate | stock | {"kind": "second_level_graph", "id": "kitchen"} | {"quantity": 0, "phase": "empty"} |
| tray_2 | Table 2's separate plate | stock | {"kind": "second_level_graph", "id": "kitchen"} | {"quantity": 0, "phase": "empty"} |
| tray_3 | Table 3's separate plate | stock | {"kind": "second_level_graph", "id": "kitchen"} | {"quantity": 0, "phase": "empty"} |
| cargo_cart | caravan cart parked in the rear yard | fixture | {"kind": "second_level_graph", "id": "rear_yard"} | {"phase": "parked", "capacity": 30} |
| booking_post | physical booking slip brought by the messenger | stock | {"kind": "item", "id": "messenger"} | {"quantity": 1, "phase": "written"} |
| hire_notice | recruitment notice paper | stock | {"kind": "item", "id": "innkeeper"} | {"quantity": 1, "phase": "blank"} |
| door | inn door leaf | fixture | {"kind": "second_level_graph", "id": "inn_gate"} | {"phase": "open", "capacity": 0} |
| bar | inn's old door bar | fixture | {"kind": "second_level_graph", "id": "inn_gate"} | {"phase": "open", "capacity": 0} |
| stove | stove | fixture | {"kind": "second_level_graph", "id": "kitchen"} | {"phase": "cold", "capacity": 0} |
| kneading | dough-kneading process entity | fixture | {"kind": "second_level_graph", "id": "kitchen"} | {"phase": "idle", "capacity": 0} |
| common_bed | common-room beds | fixture | {"kind": "second_level_graph", "id": "common_room"} | {"phase": "ready", "capacity": 8} |
| guest_room | new guest-room beds | fixture | {"kind": "second_level_graph", "id": "guest_wing"} | {"phase": "unfinished", "capacity": 8} |
| warehouse | storehouse facility | fixture | {"kind": "second_level_graph", "id": "storehouse"} | {"phase": "unfinished", "capacity": 30} |
| frame | shared beam frame of the row of guest-and-cargo rooms | fixture | {"kind": "second_level_graph", "id": "build_site"} | {"phase": "unbuilt", "capacity": 0} |
| roof | shared wall and roof of the row of guest-and-cargo rooms | fixture | {"kind": "second_level_graph", "id": "build_site"} | {"phase": "unbuilt", "capacity": 0} |
| old_roof | wind-damaged roof ridge | fixture | {"kind": "second_level_graph", "id": "build_site"} | {"phase": "damaged", "capacity": 0} |
| old_window | wind-damaged window lattice | fixture | {"kind": "second_level_graph", "id": "build_site"} | {"phase": "damaged", "capacity": 0} |
| old_panel | door leaf awaiting repair | fixture | {"kind": "second_level_graph", "id": "build_site"} | {"phase": "damaged", "capacity": 0} |
| hall_floor | hall floor slab | fixture | {"kind": "second_level_graph", "id": "dining_hall"} | {"phase": "dirty", "capacity": 0} |
| common_floor | common-room floor slab | fixture | {"kind": "second_level_graph", "id": "common_room"} | {"phase": "dirty", "capacity": 0} |
| water_tank | water tank to be cleaned and winterproofed | fixture | {"kind": "second_level_graph", "id": "water_court"} | {"phase": "dirty", "capacity": 0} |
| fodder_shed | fodder shed | fixture | {"kind": "second_level_graph", "id": "stable"} | {"phase": "weak", "capacity": 0} |
| table_1 | Table 1 | fixture | {"kind": "second_level_graph", "id": "table1"} | {"phase": "idle", "capacity": 0} |
| table_2 | Table 2 | fixture | {"kind": "second_level_graph", "id": "table2"} | {"phase": "idle", "capacity": 0} |
| table_3 | Table 3 | fixture | {"kind": "second_level_graph", "id": "table3"} | {"phase": "idle", "capacity": 0} |
| guest_book | bed allocation book | record | null | {"content": "unregistered", "sealed": false} |
| night_book | sealed night ledger | record | null | {"content": "unregistered", "sealed": false} |
| morning_book | morning ledger | record | null | {"content": "unregistered", "sealed": false} |
| noon_book | pre-noon settlement | record | null | {"content": "unregistered", "sealed": false} |
| repair_book | repair progress and settlement | record | null | {"content": "unregistered", "sealed": false} |
| worker_roster | hired worker roster | record | null | {"content": "unregistered", "sealed": false} |
| booking | booking slip and next-year contract record | record | null | {"content": "unregistered", "sealed": false} |
| opening_book | opening settlement | record | null | {"content": "unregistered", "sealed": false} |
| winter_book | winter-storage inventory | record | null | {"content": "unregistered", "sealed": false} |
| annual_book | year-end general ledger | record | null | {"content": "unregistered", "sealed": false} |
| storm | external wind force | weather | null | {"phase": "storm"} |
| season | external winter weather | weather | null | {"phase": "before_freeze"} |

| Logic ID | Single capability | Inputs and single-field write |
| --- | --- | --- |
| step | move one entity along one currently passable adjacent connection | {"inputs": {"actor": {"value_type": "item_ref", "nullable": false, "description": "mover"}, "destination": {"value_type": "second_level_graph_ref", "nullable": false, "description": "adjacent destination"}}, "write": {"target_kind": "item", "target_id": "$actor", "path": "holder", "value": {"kind": "second_level_graph", "id": "$destination"}}} |
| transfer | deliver or collect one whole batch object at the same site | {"inputs": {"actor": {"value_type": "item_ref", "nullable": false, "description": "performer"}, "target": {"value_type": "item_ref", "nullable": false, "description": "unique material batch"}, "holder": {"value_type": "item_ref", "nullable": false, "description": "same-site receiving person or container"}}, "write": {"target_kind": "item", "target_id": "$target", "path": "holder", "value": {"kind": "item", "id": "$holder"}}} |
| put_down | put down one whole batch object at the same site | {"inputs": {"actor": {"value_type": "item_ref", "nullable": false, "description": "performer"}, "target": {"value_type": "item_ref", "nullable": false, "description": "unique material batch"}, "place": {"value_type": "second_level_graph_ref", "nullable": false, "description": "same-site drop point"}}, "write": {"target_kind": "item", "target_id": "$target", "path": "holder", "value": {"kind": "second_level_graph", "id": "$place"}}} |
| observe | count or inspect one target on site | {"inputs": {"actor": {"value_type": "item_ref", "nullable": false, "description": "performer"}, "place": {"value_type": "second_level_graph_ref", "nullable": false, "description": "current site"}, "subject": {"value_type": "string", "nullable": false, "description": "explicit scope checked this time"}}, "write": null} |
| record_entry | record one fact in an unsealed ledger | {"inputs": {"actor": {"value_type": "item_ref", "nullable": false, "description": "recorder"}, "book": {"value_type": "item_ref", "nullable": false, "description": "unique ledger"}, "content": {"value_type": "string", "nullable": false, "description": "retains the accumulated content of past facts"}}, "write": {"target_kind": "item", "target_id": "$book", "path": "state.content", "value": "$content"}} |
| agree | negotiate or contract one specific matter on site | {"inputs": {"actor": {"value_type": "item_ref", "nullable": false, "description": "first party"}, "other": {"value_type": "item_ref", "nullable": false, "description": "same-site second party"}, "terms": {"value_type": "string", "nullable": false, "description": "quantity, unit price, and payment or employment agreement"}}, "write": null} |
| phase | change one process state of one entity | {"inputs": {"actor": {"value_type": "item_ref", "nullable": false, "description": "current performer"}, "target": {"value_type": "item_ref", "nullable": false, "description": "unique target object"}, "value": {"value_type": "string", "nullable": false, "description": "new value of the single field this time"}}, "write": {"target_kind": "item", "target_id": "$target", "path": "state.phase", "value": "$value"}} |
| quantity | change one balance item of one material batch or money purse | {"inputs": {"actor": {"value_type": "item_ref", "nullable": false, "description": "current performer"}, "target": {"value_type": "item_ref", "nullable": false, "description": "unique target object"}, "value": {"value_type": "integer", "nullable": false, "description": "new value of the single field this time"}}, "write": {"target_kind": "item", "target_id": "$target", "path": "state.quantity", "value": "$value"}} |
| lodging | assign or release the bed identity of one guest group | {"inputs": {"actor": {"value_type": "item_ref", "nullable": false, "description": "current performer"}, "target": {"value_type": "item_ref", "nullable": false, "description": "unique target object"}, "value": {"value_type": "string", "nullable": false, "description": "new value of the single field this time"}}, "write": {"target_kind": "item", "target_id": "$target", "path": "state.lodging", "value": "$value"}} |
| seal_book | seal a fully written ledger | {"inputs": {"actor": {"value_type": "item_ref", "nullable": false, "description": "current performer"}, "target": {"value_type": "item_ref", "nullable": false, "description": "unique target object"}}, "write": {"target_kind": "item", "target_id": "$target", "path": "state.sealed", "value": true}} |
| close_gate | close the only entry/exit connection from inside the gate | {"inputs": {"actor": {"value_type": "item_ref", "nullable": false, "description": "waiter already at inn_gate"}}, "write": {"target_kind": "connection", "target_id": "gate_threshold", "path": "state.enterable", "value": false}} |
| open_gate | open the only entry/exit connection from inside the gate | {"inputs": {"actor": {"value_type": "item_ref", "nullable": false, "description": "waiter already at inn_gate"}}, "write": {"target_kind": "connection", "target_id": "gate_threshold", "path": "state.enterable", "value": true}} |
| weather_phase | natural weather phase changes by itself | {"inputs": {"target": {"value_type": "item_ref", "nullable": false, "description": "wind force or season"}, "value": {"value_type": "string", "nullable": false, "description": "actual natural phase"}}, "write": {"target_kind": "item", "target_id": "$target", "path": "state.phase", "value": "$value"}} |
