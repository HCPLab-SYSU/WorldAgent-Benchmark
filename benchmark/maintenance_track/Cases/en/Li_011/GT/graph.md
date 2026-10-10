# Li_011: Graph breakdown

- Graph root: `weaving_order_graph`; name: Great Weaving Order map; description: initial empty map of the Great Weaving Order case; `asset_path`: `null`
- Regional boundaries: the market is bounded by the west cargo wall / east market gate, the weaving workshop by the north wall / yard drain / south cargo lane, the dye yard by the dye drains and the east/west cargo gates, and the wharf by the bank lane and river-section exit. A berth cell contains the merchant ship and the same-cell bank-side loading point; actors can reach the bank side along land connections, and only ships can use waterways. Unlisted Connections may not be crossed by visual adjacency; enclosed entities have no crossing edge.
- Initial Graph: all three difficulties contain only the above Graph root, with no first-level block, second-level cell or Connection preset

## Round 1
This Round establishes the two first-level blocks Silk Market and Weaving Workshop and the first batch of second-level cells; all three difficulties use the same Round Graph.

| first-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this Round |
| --- | --- | --- | --- | --- | --- | --- |
| `silk_market` | `weaving_order_graph` | SILK MARKET | Market where raw silk is bought | `1` | `null` | `silk_shop_a`, `silk_shop_b`, `market_street`, `porter_guild`, `sample_desk`, `market_gate`, `market_west_wall` |
| `weaving_hall` | `weaving_order_graph` | weaving workshop | weaving workshop work area | `1` | `null` | `workshop_gate`, `store_room`, `reeling_bench`, `warp_bench`, `loom_row`, `courier_alley`, `counting_room`, `gate_inner`, `stock_aisle`, `reel_aisle`, `hall_north_wall`, `loom_bay_a`, `loom_bay_b` |

| second-level cell ID | Owning first-level block | Name | Description | axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `silk_shop_a` | `silk_market` | Silk Shop A | Silk Shop A, which is bought from first | `(0, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `silk_shop_b` | `silk_market` | Silk Shop B | Silk Shop B, which is bought from later | `(1, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `market_street` | `silk_market` | Market Street | Main street of the market | `(0, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `porter_guild` | `silk_market` | Porter Guild | Guild of pack-carrying porters | `(-1, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `sample_desk` | `silk_market` | Sample Ticket Desk | Desk for signing and exchanging sample tickets | `(1, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `workshop_gate` | `weaving_hall` | Workshop Gate | Main gate of the weaving workshop | `(0, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `store_room` | `weaving_hall` | Storehouse | Workshop Storehouse | `(1, 0)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `reeling_bench` | `weaving_hall` | Reeling Bench | Reeling workstation | `(2, 0)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `warp_bench` | `weaving_hall` | Warping Bench | Warping workstation | `(3, 0)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `loom_row` | `weaving_hall` | Loom Row | Where the six looms are arranged | `(4, 0)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `courier_alley` | `weaving_hall` | Courier Alley | Alley for passing messages | `(1, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `counting_room` | `weaving_hall` | Counting Room | Workshop Counting Room | `(2, -1)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `market_gate` | `silk_market` | East Market Gate | Bounded entrance/exit from Market Street to the weaving workshop | `(2, 0)` | `town` | `["road","boundary"]` | `true / true` | `Assets/terrain/Li/road.json` |
| `market_west_wall` | `silk_market` | West Cargo Wall | Solid outer wall of Shop A and the Porter Guild; cannot be crossed | `(-1, -1)` | `wall` | `["barrier"]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `gate_inner` | `weaving_hall` | Inner Unloading Lane | Hauling road from inside the Workshop Gate to the south storehouse | `(0, 1)` | `town` | `["road"]` | `true / true` | `Assets/terrain/Li/road.json` |
| `stock_aisle` | `weaving_hall` | South Storehouse Passage | Backyard hauling passage that does not pass through the storehouse | `(1, 1)` | `indoor` | `["aisle"]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `reel_aisle` | `weaving_hall` | South Workstation Passage | Continuous hauling passage south of the reeling and warping stations | `(2, 1)` | `indoor` | `["aisle"]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `hall_north_wall` | `weaving_hall` | North Hall Wall | Solid outer wall of the counting room and Loom Bay A | `(3, -2)` | `wall` | `["barrier"]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `loom_bay_a` | `weaving_hall` | Loom Bay A | workstations of Looms One to Three | `(4, -1)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `loom_bay_b` | `weaving_hall` | Loom Bay B | workstations of Looms Four to Six | `(4, 1)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `store_room__workshop_gate` | `store_room` | `workshop_gate` | `path` | store_room to workshop_gate | Internal workshop passage | `[]` | `true / true` |
| `reeling_bench__store_room` | `reeling_bench` | `store_room` | `path` | reeling_bench to store_room | Internal workshop passage | `[]` | `true / true` |
| `reeling_bench__warp_bench` | `reeling_bench` | `warp_bench` | `path` | reeling_bench to warp_bench | Internal workshop passage | `[]` | `true / true` |
| `loom_row__warp_bench` | `loom_row` | `warp_bench` | `path` | loom_row to warp_bench | Internal workshop passage | `[]` | `true / true` |
| `courier_alley__workshop_gate` | `courier_alley` | `workshop_gate` | `path` | courier_alley to workshop_gate | Internal workshop passage | `[]` | `true / true` |
| `counting_room__store_room` | `counting_room` | `store_room` | `path` | counting_room to store_room | Internal workshop passage | `[]` | `true / true` |
| `loom_bay_a__loom_row` | `loom_bay_a` | `loom_row` | `path` | loom_bay_a to loom_row | Internal workshop passage (existing endpoint) | `[]` | `true / true` |
| `loom_bay_b__loom_row` | `loom_bay_b` | `loom_row` | `path` | loom_bay_b to loom_row | Internal workshop passage (existing endpoint) | `[]` | `true / true` |
| `street_to_a` | `market_street` | `silk_shop_a` | `road` | Market Street to Shop A | Shop A street-side branch road | `[]` | `true / true` |
| `street_to_b` | `market_street` | `silk_shop_b` | `road` | Market Street to Shop B | Shop B street-side branch road | `[]` | `true / true` |
| `guild_to_street` | `porter_guild` | `market_street` | `road` | Porter Guild to Market Street | Main supply road; no shortcut toward the cargo wall | `[]` | `true / true` |
| `street_to_samples` | `market_street` | `sample_desk` | `road` | Market Street to the sample ticket desk | East section of Market Street | `[]` | `true / true` |
| `samples_to_b` | `sample_desk` | `silk_shop_b` | `path` | Sample ticket desk to Shop B | Optional branch in front of the shop | `[]` | `true / true` |
| `samples_to_market_gate` | `sample_desk` | `market_gate` | `road` | Sample ticket desk to East Market Gate | Actual road segment before the east exit | `[]` | `true / true` |
| `market_gate_to_workshop` | `market_gate` | `workshop_gate` | `gate` | East Market Gate to Workshop Gate | Boundary gate segment between two adjacent regions | `[]` | `true / true` |
| `gate_to_inner` | `workshop_gate` | `gate_inner` | `path` | Workshop Gate to inner lane | Inner unloading passage | `[]` | `true / true` |
| `inner_to_stock_aisle` | `gate_inner` | `stock_aisle` | `path` | Inner lane to the south storehouse passage | Continuous hauling passage | `[]` | `true / true` |
| `stock_aisle_to_store` | `stock_aisle` | `store_room` | `door` | Storehouse south gate | Storehouse south loading door | `[]` | `true / true` |
| `stock_to_reel_aisle` | `stock_aisle` | `reel_aisle` | `path` | South storehouse lane to the south workstation passage | Continuous walkway that does not pass through the storehouse | `[]` | `true / true` |
| `reel_aisle_to_reel` | `reel_aisle` | `reeling_bench` | `path` | South workstation lane to the reeling bench | Reeling bench south work entrance | `[]` | `true / true` |
| `courier_to_accounts` | `courier_alley` | `counting_room` | `door` | Courier Alley to Counting Room | Workshop internal original-order delivery door | `[]` | `true / true` |
| `accounts_to_reel` | `counting_room` | `reeling_bench` | `door` | Counting room to the reeling bench | Small workshop internal work-link door | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph silk_market ["first-level block: silk market"]
    G_market_gate{{"East Market Gate<br/>market_gate<br/>(2, 0)"}}
    G_market_street{{"Market Street<br/>market_street<br/>(0, 0)"}}
    G_market_west_wall{{"West Cargo Wall<br/>market_west_wall<br/>(-1, -1)"}}
    G_porter_guild{{"Porter Guild<br/>porter_guild<br/>(-1, 0)"}}
    G_sample_desk{{"Sample Ticket Desk<br/>sample_desk<br/>(1, 0)"}}
    G_silk_shop_a{{"Silk Shop A<br/>silk_shop_a<br/>(0, -1)"}}
    G_silk_shop_b{{"Silk Shop B<br/>silk_shop_b<br/>(1, -1)"}}
  end
  subgraph weaving_hall ["first-level block: weaving workshop"]
    G_counting_room{{"Counting Room<br/>counting_room<br/>(2, -1)"}}
    G_courier_alley{{"Courier Alley<br/>courier_alley<br/>(1, -1)"}}
    G_gate_inner{{"Inner Unloading Lane<br/>gate_inner<br/>(0, 1)"}}
    G_hall_north_wall{{"North Hall Wall<br/>hall_north_wall<br/>(3, -2)"}}
    G_loom_bay_a{{"Loom Bay A<br/>loom_bay_a<br/>(4, -1)"}}
    G_loom_bay_b{{"Loom Bay B<br/>loom_bay_b<br/>(4, 1)"}}
    G_loom_row{{"Loom Row<br/>loom_row<br/>(4, 0)"}}
    G_reel_aisle{{"South Workstation Passage<br/>reel_aisle<br/>(2, 1)"}}
    G_reeling_bench{{"Reeling Bench<br/>reeling_bench<br/>(2, 0)"}}
    G_stock_aisle{{"South Storehouse Passage<br/>stock_aisle<br/>(1, 1)"}}
    G_store_room{{"Storehouse<br/>store_room<br/>(1, 0)"}}
    G_warp_bench{{"Warping Bench<br/>warp_bench<br/>(3, 0)"}}
    G_workshop_gate{{"Workshop Gate<br/>workshop_gate<br/>(0, 0)"}}
  end
  G_store_room ---|path| G_workshop_gate
  G_reeling_bench ---|path| G_store_room
  G_reeling_bench ---|path| G_warp_bench
  G_loom_row ---|path| G_warp_bench
  G_courier_alley ---|path| G_workshop_gate
  G_counting_room ---|path| G_store_room
  G_loom_bay_a ---|path| G_loom_row
  G_loom_bay_b ---|path| G_loom_row
  G_market_street ---|road| G_silk_shop_a
  G_market_street ---|road| G_silk_shop_b
  G_porter_guild ---|road| G_market_street
  G_market_street ---|road| G_sample_desk
  G_sample_desk ---|path| G_silk_shop_b
  G_sample_desk ---|road| G_market_gate
  G_market_gate ---|gate| G_workshop_gate
  G_workshop_gate ---|path| G_gate_inner
  G_gate_inner ---|path| G_stock_aisle
  G_stock_aisle ---|door| G_store_room
  G_stock_aisle ---|path| G_reel_aisle
  G_reel_aisle ---|path| G_reeling_bench
  G_courier_alley ---|door| G_counting_room
  G_counting_room ---|door| G_reeling_bench
```

## Round 2
This Round continues to expose the cloth inspection, defect cloth, weighing and backyard roads on the east side of the workshop; the two loom bays were already used for the six-loom inspection in the first Round.

| first-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this Round |
| --- | --- | --- | --- | --- | --- | --- |
| `weaving_hall` | `weaving_order_graph` | weaving workshop | weaving workshop work area | `1` | `null` | `inspect_bench`, `sub_rack`, `hall_yard`, `weigh_post`, `service_walk`, `yard_drain` |

| second-level cell ID | Owning first-level block | Name | Description | axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `inspect_bench` | `weaving_hall` | Cloth inspection bench | Bench for per-bolt cloth inspection | `(5, 0)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `sub_rack` | `weaving_hall` | Defect cloth rack | Defect cloth storage rack | `(5, -1)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `hall_yard` | `weaving_hall` | Workshop Yard | weaving workshop yard | `(3, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `weigh_post` | `weaving_hall` | Weighing Post | Weighing position | `(3, -1)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `service_walk` | `weaving_hall` | Inspection bench south passage | The actual hauling passage outside the cloth inspection bench, forming a loop with the two loom bays | `(5, 1)` | `indoor` | `["aisle"]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `yard_drain` | `weaving_hall` | Workshop Yard Drain | The backyard's south edge is an open drain; one cannot cut across the drain | `(3, 2)` | `ditch` | `["barrier","drain"]` | `true / false` | `Assets/terrain/Li/river.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `inspect_bench__loom_bay_b` | `inspect_bench` | `loom_bay_b` | `path` | inspect_bench to loom_bay_b | Internal workshop passage | `[]` | `true / true` |
| `inspect_bench__sub_rack` | `inspect_bench` | `sub_rack` | `path` | inspect_bench to sub_rack | Internal workshop passage | `[]` | `true / true` |
| `loom_row__hall_yard` | `loom_row` | `hall_yard` | `path` | loom_row to hall_yard | Internal workshop passage (existing endpoint) | `[]` | `true / true` |
| `reel_aisle_to_yard` | `reel_aisle` | `hall_yard` | `path` | South workstation lane to the Workshop Yard | Storehouse-to-backyard segmented passage | `[]` | `true / true` |
| `yard_to_warp` | `hall_yard` | `warp_bench` | `door` | Workshop Yard to the warping bench | Warping room south gate | `[]` | `true / true` |
| `yard_to_bay_b` | `hall_yard` | `loom_bay_b` | `path` | Workshop Yard to Loom Bay B | South continuous hauling road | `[]` | `true / true` |
| `accounts_to_weigh` | `counting_room` | `weigh_post` | `path` | Counting room to the weighing post | North weighing passage | `[]` | `true / true` |
| `weigh_to_warp` | `weigh_post` | `warp_bench` | `path` | Weighing post to the warping bench | North workstation entrance | `[]` | `true / true` |
| `weigh_to_bay_a` | `weigh_post` | `loom_bay_a` | `path` | Weighing post to Loom Bay A | Road inside the North Hall Wall | `[]` | `true / true` |
| `bay_a_to_subrack` | `loom_bay_a` | `sub_rack` | `path` | Loom Bay A to the defect cloth rack | Continuous passage east of Loom Bay A | `[]` | `true / true` |
| `loom_row_to_inspect` | `loom_row` | `inspect_bench` | `path` | Cloth rack to the cloth inspection bench | The central passage leads east to the inspection bench | `[]` | `true / true` |
| `inspect_to_service` | `inspect_bench` | `service_walk` | `path` | Cloth inspection bench to the south passage | Inspection bench south hauling passage | `[]` | `true / true` |
| `bay_b_to_service` | `loom_bay_b` | `service_walk` | `path` | Loom Bay B to the south passage | Forms a real loop with the inspection bench | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph weaving_hall ["first-level block: weaving workshop"]
    G_counting_room{{"Counting Room (existing)<br/>counting_room<br/>(2, -1)"}}
    G_hall_yard{{"Workshop Yard<br/>hall_yard<br/>(3, 1)"}}
    G_inspect_bench{{"Cloth Inspection Bench<br/>inspect_bench<br/>(5, 0)"}}
    G_loom_bay_a{{"Loom Bay A (existing)<br/>loom_bay_a<br/>(4, -1)"}}
    G_loom_bay_b{{"Loom Bay B (existing)<br/>loom_bay_b<br/>(4, 1)"}}
    G_loom_row{{"Loom Row (existing)<br/>loom_row<br/>(4, 0)"}}
    G_reel_aisle{{"South Workstation Passage (existing)<br/>reel_aisle<br/>(2, 1)"}}
    G_service_walk{{"Inspection Bench South Passage<br/>service_walk<br/>(5, 1)"}}
    G_sub_rack{{"Defect Cloth Rack<br/>sub_rack<br/>(5, -1)"}}
    G_warp_bench{{"Warping Bench (existing)<br/>warp_bench<br/>(3, 0)"}}
    G_weigh_post{{"Weighing Post<br/>weigh_post<br/>(3, -1)"}}
    G_yard_drain{{"Workshop Yard Drain<br/>yard_drain<br/>(3, 2)"}}
  end
  G_inspect_bench ---|path| G_loom_bay_b
  G_inspect_bench ---|path| G_sub_rack
  G_loom_row ---|path| G_hall_yard
  G_reel_aisle ---|path| G_hall_yard
  G_hall_yard ---|door| G_warp_bench
  G_hall_yard ---|path| G_loom_bay_b
  G_counting_room ---|path| G_weigh_post
  G_weigh_post ---|path| G_warp_bench
  G_weigh_post ---|path| G_loom_bay_a
  G_loom_bay_a ---|path| G_sub_rack
  G_loom_row ---|path| G_inspect_bench
  G_inspect_bench ---|path| G_service_walk
  G_loom_bay_b ---|path| G_service_walk
```

## Round 3
This Round adds the first-level block Dye-and-Dry Yard and the vat and rack cells.

| first-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this Round |
| --- | --- | --- | --- | --- | --- | --- |
| `dye_yard` | `weaving_order_graph` | Dye-and-dry yard | The hired dye-and-dry yard | `1` | `null` | `dye_vat_row`, `vat_one`, `vat_two`, `dry_rack_row`, `rain_shed`, `rain_lane`, `dye_office`, `sunny_yard`, `dye_entrance`, `rack_west_walk`, `dye_drain`, `dye_east_gate`, `wharf_approach` |
| `weaving_hall` | `weaving_order_graph` | weaving workshop | weaving workshop work area | `1` | `null` | `hall_side_gate`, `south_lane` |

| second-level cell ID | Owning first-level block | Name | Description | axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `dye_vat_row` | `dye_yard` | Vat Row | Where the dye vats are arranged | `(0, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `vat_one` | `dye_yard` | Vat One | Vat One position (capacity 4 bolts) | `(1, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `vat_two` | `dye_yard` | Vat Two | Vat Two position (capacity 4 bolts) | `(1, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `dry_rack_row` | `dye_yard` | Drying Rack Row | Drying racks (capacity 24 bolts) | `(2, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `rain_shed` | `dye_yard` | Rain Shed | Shed that covers and shelters from rain | `(2, -2)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `rain_lane` | `dye_yard` | Rain Shelter Lane | Lane that shelters from rain | `(-1, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `dye_office` | `dye_yard` | Dye Yard Counting Room | Dye yard reconciliation counting room | `(0, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `sunny_yard` | `dye_yard` | Sun Yard | Yard for re-drying | `(1, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `hall_side_gate` | `weaving_hall` | Workshop South Side Gate | Side gate at the south end of the inner unloading lane leading to the dye yard | `(0, 2)` | `town` | `["road","boundary"]` | `true / true` | `Assets/terrain/Li/road.json` |
| `south_lane` | `weaving_hall` | Workshop South Cargo Lane | Actual road segment from the side gate to the dye-yard west lane | `(0, 3)` | `town` | `["road"]` | `true / true` | `Assets/terrain/Li/road.json` |
| `dye_entrance` | `dye_yard` | Dye Yard West Lane Mouth | After entering the dye yard from the workshop south cargo lane, one must still follow the lane to the distribution bench | `(-2, 0)` | `town` | `["road","boundary"]` | `true / true` | `Assets/terrain/Li/road.json` |
| `rack_west_walk` | `dye_yard` | Rack West Walk | Vat Two's transfer passage to the drying racks and the rain shed | `(2, -1)` | `town` | `["road"]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `dye_drain` | `dye_yard` | North Dye Drain | Vat Two and the outer edge of the rain shed are an open drain; one must go around via Rack West Walk | `(1, -2)` | `ditch` | `["barrier","drain"]` | `true / false` | `Assets/terrain/Li/river.json` |
| `dye_east_gate` | `dye_yard` | Dye Yard East Cargo Gate | Cargo gate outside the racks leading to the wharf | `(3, 0)` | `town` | `["road","boundary"]` | `true / true` | `Assets/terrain/Li/road.json` |
| `wharf_approach` | `dye_yard` | Riverside Cargo Road | Actual cargo road from outside the east cargo gate to the wharf | `(4, 0)` | `town` | `["road"]` | `true / true` | `Assets/terrain/Li/road.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `dye_vat_row__vat_one` | `dye_vat_row` | `vat_one` | `path` | dye_vat_row to vat_one | Dye-yard passage | `[]` | `true / true` |
| `dye_vat_row__vat_two` | `dye_vat_row` | `vat_two` | `path` | dye_vat_row to vat_two | Dye-yard passage | `[]` | `true / true` |
| `dry_rack_row__vat_one` | `dry_rack_row` | `vat_one` | `path` | dry_rack_row to vat_one | Dye-yard passage | `[]` | `true / true` |
| `dye_vat_row__rain_lane` | `dye_vat_row` | `rain_lane` | `path` | dye_vat_row to rain_lane | Dye-yard passage | `[]` | `true / true` |
| `dye_office__dye_vat_row` | `dye_office` | `dye_vat_row` | `path` | dye_office to dye_vat_row | Dye-yard passage | `[]` | `true / true` |
| `dry_rack_row__sunny_yard` | `dry_rack_row` | `sunny_yard` | `path` | dry_rack_row to sunny_yard | Dye-yard passage | `[]` | `true / true` |
| `inner_to_side_gate` | `gate_inner` | `hall_side_gate` | `path` | Inner lane to the south side gate | Enter and exit along the west of the storehouse, without crossing the yard drain | `[]` | `true / true` |
| `side_gate_to_lane` | `hall_side_gate` | `south_lane` | `gate` | South side gate to the cargo lane | A solid cargo lane segment outside the gate | `[]` | `true / true` |
| `lane_to_dye_entrance` | `south_lane` | `dye_entrance` | `road` | Workshop South Cargo Lane to dye-yard west entrance | Road segment bordering adjacent regions | `[]` | `true / true` |
| `dye_entrance_to_rain_lane` | `dye_entrance` | `rain_lane` | `road` | Dye-yard west entrance to Rain Shelter Lane | West continuous cargo road | `[]` | `true / true` |
| `vat_two_to_rack_walk` | `vat_two` | `rack_west_walk` | `path` | Vat Two to Rack West Walk | Vat Two's cloth output first passes Rack West Walk | `[]` | `true / true` |
| `rack_walk_to_racks` | `rack_west_walk` | `dry_rack_row` | `path` | Rack West Walk to the drying racks | Access route for salvage onto the racks | `[]` | `true / true` |
| `rack_walk_to_shed` | `rack_west_walk` | `rain_shed` | `path` | Rack West Walk to the rain shed | Rain-shelter passage around the dye drain | `[]` | `true / true` |
| `office_to_sunny` | `dye_office` | `sunny_yard` | `path` | Dye-yard counting room to the sun yard | South working passage | `[]` | `true / true` |
| `racks_to_east_gate` | `dry_rack_row` | `dye_east_gate` | `path` | Drying racks to the east cargo gate | Cargo road for dry cloth outbound | `[]` | `true / true` |
| `east_gate_to_approach` | `dye_east_gate` | `wharf_approach` | `road` | East cargo gate to Riverside Cargo Road | Middle road segment from the dye yard to the wharf | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph weaving_hall ["first-level block: weaving workshop"]
    G_gate_inner{{"Inner Unloading Lane (existing)<br/>gate_inner<br/>(0, 1)"}}
    G_hall_side_gate{{"Workshop South Side Gate<br/>hall_side_gate<br/>(0, 2)"}}
    G_south_lane{{"Workshop South Cargo Lane<br/>south_lane<br/>(0, 3)"}}
  end
  subgraph dye_yard ["first-level block: dye-and-dry yard"]
    G_dry_rack_row{{"Drying Rack Row<br/>dry_rack_row<br/>(2, 0)"}}
    G_dye_drain{{"North Dye Drain<br/>dye_drain<br/>(1, -2)"}}
    G_dye_east_gate{{"Dye Yard East Cargo Gate<br/>dye_east_gate<br/>(3, 0)"}}
    G_dye_entrance{{"Dye Yard West Lane Mouth<br/>dye_entrance<br/>(-2, 0)"}}
    G_dye_office{{"Dye Yard Counting Room<br/>dye_office<br/>(0, 1)"}}
    G_dye_vat_row{{"Vat Row<br/>dye_vat_row<br/>(0, 0)"}}
    G_rack_west_walk{{"Rack West Walk<br/>rack_west_walk<br/>(2, -1)"}}
    G_rain_lane{{"Rain Shelter Lane<br/>rain_lane<br/>(-1, 0)"}}
    G_rain_shed{{"Rain Shed<br/>rain_shed<br/>(2, -2)"}}
    G_sunny_yard{{"Sun Yard<br/>sunny_yard<br/>(1, 1)"}}
    G_vat_one{{"Vat One<br/>vat_one<br/>(1, 0)"}}
    G_vat_two{{"Vat Two<br/>vat_two<br/>(1, -1)"}}
    G_wharf_approach{{"Riverside Cargo Road<br/>wharf_approach<br/>(4, 0)"}}
  end
  G_dye_vat_row ---|path| G_vat_one
  G_dye_vat_row ---|path| G_vat_two
  G_dry_rack_row ---|path| G_vat_one
  G_dye_vat_row ---|path| G_rain_lane
  G_dye_office ---|path| G_dye_vat_row
  G_dry_rack_row ---|path| G_sunny_yard
  G_gate_inner ---|path| G_hall_side_gate
  G_hall_side_gate ---|gate| G_south_lane
  G_south_lane ---|road| G_dye_entrance
  G_dye_entrance ---|road| G_rain_lane
  G_vat_two ---|path| G_rack_west_walk
  G_rack_west_walk ---|path| G_dry_rack_row
  G_rack_west_walk ---|path| G_rain_shed
  G_dye_office ---|path| G_sunny_yard
  G_dry_rack_row ---|path| G_dye_east_gate
  G_dye_east_gate ---|road| G_wharf_approach
```

## Round 4
This Round adds the first-level block Merchant Wharf and the cells for color verification and signing.

| first-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this Round |
| --- | --- | --- | --- | --- | --- | --- |
| `merchant_wharf` | `weaving_order_graph` | Merchant wharf | Wharf where delivery is loaded | `1` | `null` | `wharf_gate`, `berth_ship`, `verify_shed`, `sign_desk`, `return_desk`, `sub_wash`, `quay_walk`, `cargo_ramp`, `river_channel`, `river_exit`, `quay_bank` |

| second-level cell ID | Owning first-level block | Name | Description | axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `wharf_gate` | `merchant_wharf` | Wharf Gate | Main gate of the wharf | `(0, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `berth_ship` | `merchant_wharf` | Merchant Ship Berth | Merchant ship berth | `(3, 0)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `verify_shed` | `merchant_wharf` | Color Verification Shed | Shed for color verification | `(1, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `sign_desk` | `merchant_wharf` | Signing Desk | Bench for signing delivery | `(1, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `return_desk` | `merchant_wharf` | Return Desk | Bench for archiving return slips | `(1, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `sub_wash` | `merchant_wharf` | Wash Yard | Defect-cloth wash yard | `(0, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `quay_walk` | `merchant_wharf` | Bank-Side Cargo Lane | Cargo passage between the color verification shed and the berth | `(2, 0)` | `town` | `["quay","road"]` | `true / true` | `Assets/terrain/Li/road.json` |
| `cargo_ramp` | `merchant_wharf` | North Loading Ramp | North branch from the signing desk to the bank side, bypassing the color verification shed | `(2, -1)` | `town` | `["quay","road"]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `river_channel` | `merchant_wharf` | Departure Channel | Waterway outside the berth for ships; actors cannot walk on water | `(4, 0)` | `river` | `["waterway"]` | `true / true` | `Assets/terrain/Li/river.json` |
| `river_exit` | `merchant_wharf` | River-Section Exit | Boundary waterway where a merchant ship carrying this batch's goods sails out of this region | `(5, 0)` | `river` | `["waterway","boundary"]` | `true / true` | `Assets/terrain/Li/river.json` |
| `quay_bank` | `merchant_wharf` | Off-Berth Deep Water | The deep-water bank edge on the south side of the channel with no jetty | `(4, 1)` | `river` | `["barrier","deep_water"]` | `true / false` | `Assets/terrain/Li/river.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `verify_shed__wharf_gate` | `verify_shed` | `wharf_gate` | `path` | verify_shed to wharf_gate | Wharf passage | `[]` | `true / true` |
| `sign_desk__verify_shed` | `sign_desk` | `verify_shed` | `path` | sign_desk to verify_shed | Wharf passage | `[]` | `true / true` |
| `return_desk__verify_shed` | `return_desk` | `verify_shed` | `path` | return_desk to verify_shed | Wharf passage | `[]` | `true / true` |
| `sub_wash__wharf_gate` | `sub_wash` | `wharf_gate` | `path` | sub_wash to wharf_gate | Wharf passage | `[]` | `true / true` |
| `approach_to_wharf` | `wharf_approach` | `wharf_gate` | `gate` | Riverside Cargo Road to the Wharf Gate | Regional boundary reached by the cargo road | `[]` | `true / true` |
| `verify_to_quay` | `verify_shed` | `quay_walk` | `path` | Color verification shed to the bank lane | Continuous hauling road outside the shed | `[]` | `true / true` |
| `quay_to_berth` | `quay_walk` | `berth_ship` | `path` | Bank lane to the first ship berth | People and carts may reach the same-cell bank side but cannot continue into the channel | `["land"]` | `true / true` |
| `sign_to_ramp` | `sign_desk` | `cargo_ramp` | `path` | Signing desk to the north slope | Bank-side north branch | `[]` | `true / true` |
| `ramp_to_quay` | `cargo_ramp` | `quay_walk` | `path` | North slope to the bank lane | Branch road bypassing the color verification work shed | `[]` | `true / true` |
| `return_to_quay` | `return_desk` | `quay_walk` | `path` | Return Desk to the bank lane | Wharf south branch | `[]` | `true / true` |
| `first_berth_to_channel` | `berth_ship` | `river_channel` | `waterway` | First ship berth to the channel | Only for a merchant ship's actual departure | `["ship_only"]` | `true / true` |
| `channel_to_exit` | `river_channel` | `river_exit` | `waterway` | Channel to the river-section exit | Only for a ship to actually sail out of this region | `["ship_only"]` | `true / true` |

```mermaid
flowchart LR
  subgraph dye_yard ["first-level block: dye-and-dry yard"]
    G_wharf_approach{{"Riverside Cargo Road (existing)<br/>wharf_approach<br/>(4, 0)"}}
  end
  subgraph merchant_wharf ["first-level block: merchant wharf"]
    G_berth_ship{{"Merchant Ship Berth<br/>berth_ship<br/>(3, 0)"}}
    G_cargo_ramp{{"North Loading Ramp<br/>cargo_ramp<br/>(2, -1)"}}
    G_quay_bank{{"Off-Berth Deep Water<br/>quay_bank<br/>(4, 1)"}}
    G_quay_walk{{"Bank-Side Cargo Lane<br/>quay_walk<br/>(2, 0)"}}
    G_return_desk{{"Return Desk<br/>return_desk<br/>(1, 1)"}}
    G_river_channel{{"Departure Channel<br/>river_channel<br/>(4, 0)"}}
    G_river_exit{{"River-Section Exit<br/>river_exit<br/>(5, 0)"}}
    G_sign_desk{{"Signing Desk<br/>sign_desk<br/>(1, -1)"}}
    G_sub_wash{{"Wash Yard<br/>sub_wash<br/>(0, -1)"}}
    G_verify_shed{{"Color Verification Shed<br/>verify_shed<br/>(1, 0)"}}
    G_wharf_gate{{"Wharf Gate<br/>wharf_gate<br/>(0, 0)"}}
  end
  G_verify_shed ---|path| G_wharf_gate
  G_sign_desk ---|path| G_verify_shed
  G_return_desk ---|path| G_verify_shed
  G_sub_wash ---|path| G_wharf_gate
  G_wharf_approach ---|gate| G_wharf_gate
  G_verify_shed ---|path| G_quay_walk
  G_quay_walk ---|path| G_berth_ship
  G_sign_desk ---|path| G_cargo_ramp
  G_cargo_ramp ---|path| G_quay_walk
  G_return_desk ---|path| G_quay_walk
  G_berth_ship ---|waterway| G_river_channel
  G_river_channel ---|waterway| G_river_exit
```

## Round 5
This Round adds the Final-Batch Shed and the workshop closing cells.

| first-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this Round |
| --- | --- | --- | --- | --- | --- | --- |
| `merchant_wharf` | `weaving_order_graph` | Merchant wharf | Wharf where delivery is loaded | `1` | `null` | `final_shed`, `berth_two`, `berth_three`, `north_channel` |
| `weaving_hall` | `weaving_order_graph` | weaving workshop | weaving workshop work area | `1` | `null` | `ledger_room`, `idle_rack`, `receipt_desk`, `east_passage` |

| second-level cell ID | Owning first-level block | Name | Description | axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `final_shed` | `merchant_wharf` | Final-Batch Shed | Shed for final-batch delivery | `(2, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `ledger_room` | `weaving_hall` | Ledger Room | Room where ledgers are archived | `(6, -1)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `idle_rack` | `weaving_hall` | Idle rack | Utensil rack after stopping | `(6, 1)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `receipt_desk` | `weaving_hall` | Receipt Desk | Bench for keeping receipts | `(5, -2)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `berth_two` | `merchant_wharf` | Second Ship Berth | Second merchant ship's independent berth and same-cell bank-side loading point | `(3, -1)` | `river` | `["berth","quay"]` | `true / true` | `Assets/terrain/Li/river.json` |
| `north_channel` | `merchant_wharf` | North Berth Departure Bend | The north waterway actually traversed from the second berth toward the main channel | `(4, -1)` | `river` | `["waterway"]` | `true / true` | `Assets/terrain/Li/river.json` |
| `berth_three` | `merchant_wharf` | Third Ship Berth | Third merchant ship's independent berth and same-cell bank-side loading point | `(3, 1)` | `river` | `["berth","quay"]` | `true / true` | `Assets/terrain/Li/river.json` |
| `east_passage` | `weaving_hall` | East Corridor | Continuous corridor from the east side of the cloth inspection bench to the archive room and the utensil rack | `(6, 0)` | `indoor` | `["aisle"]` | `true / true` | `Assets/terrain/Li/ground.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `berth_ship__final_shed` | `berth_ship` | `final_shed` | `path` | berth_ship to final_shed | Wharf passage (existing endpoint) | `[]` | `true / true` |
| `quay_to_second_berth` | `quay_walk` | `berth_two` | `path` | Bank lane to the second ship berth | Second-batch ship-side loading entrance | `["land"]` | `true / true` |
| `ramp_to_second_berth` | `cargo_ramp` | `berth_two` | `path` | North slope to the second ship berth | North loading branch | `["land"]` | `true / true` |
| `second_berth_to_north_channel` | `berth_two` | `north_channel` | `waterway` | Second ship berth to the North Berth Departure Bend | The second ship leaves the north berth first | `["ship_only"]` | `true / true` |
| `north_channel_to_main` | `north_channel` | `river_channel` | `waterway` | North departure bend to main channel | Turn into the continuous main channel that can leave this river section | `["ship_only"]` | `true / true` |
| `quay_to_final_shed` | `quay_walk` | `final_shed` | `path` | Bank lane to the Final-Batch Shed | Wharf south continuous cargo road | `[]` | `true / true` |
| `final_shed_to_third_berth` | `final_shed` | `berth_three` | `path` | Final-Batch Shed to the third ship berth | Third-batch ship-side loading entrance | `["land"]` | `true / true` |
| `third_berth_to_channel` | `berth_three` | `river_channel` | `waterway` | Third ship berth to the channel | Waterway on which the three ships actually depart | `["ship_only"]` | `true / true` |
| `inspect_to_east_passage` | `inspect_bench` | `east_passage` | `path` | Inspection bench to the East Corridor | Archiving actually reaches the East Corridor along the existing internal workshop roads | `[]` | `true / true` |
| `east_passage_to_ledger` | `east_passage` | `ledger_room` | `door` | East Corridor to the Ledger Room | Room entrance, not directly connected to the counting room across cells | `[]` | `true / true` |
| `subrack_to_ledger` | `sub_rack` | `ledger_room` | `path` | Defect cloth rack to the Ledger Room | North alternative passage | `[]` | `true / true` |
| `bay_a_to_receipt` | `loom_bay_a` | `receipt_desk` | `path` | Loom Bay A to the receipt desk | Follow the north passage cell by cell to the desk | `[]` | `true / true` |
| `subrack_to_receipt` | `sub_rack` | `receipt_desk` | `path` | Defect cloth rack to the receipt desk | The Receipt Desk and the north road form a loop | `[]` | `true / true` |
| `service_to_idle` | `service_walk` | `idle_rack` | `path` | South passage to the utensil rack | Hauling road for returning utensils | `[]` | `true / true` |
| `east_passage_to_idle` | `east_passage` | `idle_rack` | `path` | East Corridor to the utensil rack | South working passage outside the room | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph weaving_hall ["first-level block: weaving workshop"]
    G_east_passage{{"East Corridor<br/>east_passage<br/>(6, 0)"}}
    G_idle_rack{{"Idle Rack<br/>idle_rack<br/>(6, 1)"}}
    G_inspect_bench{{"Cloth Inspection Bench (existing)<br/>inspect_bench<br/>(5, 0)"}}
    G_ledger_room{{"Ledger Room<br/>ledger_room<br/>(6, -1)"}}
    G_loom_bay_a{{"Loom Bay A (existing)<br/>loom_bay_a<br/>(4, -1)"}}
    G_receipt_desk{{"Receipt Desk<br/>receipt_desk<br/>(5, -2)"}}
    G_service_walk{{"Inspection Bench South Passage (existing)<br/>service_walk<br/>(5, 1)"}}
    G_sub_rack{{"Defect Cloth Rack (existing)<br/>sub_rack<br/>(5, -1)"}}
  end
  subgraph merchant_wharf ["first-level block: merchant wharf"]
    G_berth_ship{{"Merchant Ship Berth (existing)<br/>berth_ship<br/>(3, 0)"}}
    G_berth_three{{"Third Ship Berth<br/>berth_three<br/>(3, 1)"}}
    G_berth_two{{"Second Ship Berth<br/>berth_two<br/>(3, -1)"}}
    G_cargo_ramp{{"North Loading Ramp (existing)<br/>cargo_ramp<br/>(2, -1)"}}
    G_final_shed{{"Final-Batch Shed<br/>final_shed<br/>(2, 1)"}}
    G_north_channel{{"North Berth Departure Bend<br/>north_channel<br/>(4, -1)"}}
    G_quay_walk{{"Bank-Side Cargo Lane (existing)<br/>quay_walk<br/>(2, 0)"}}
    G_river_channel{{"Departure Channel (existing)<br/>river_channel<br/>(4, 0)"}}
  end
  G_berth_ship ---|path| G_final_shed
  G_quay_walk ---|path| G_berth_two
  G_cargo_ramp ---|path| G_berth_two
  G_berth_two ---|waterway| G_north_channel
  G_north_channel ---|waterway| G_river_channel
  G_quay_walk ---|path| G_final_shed
  G_final_shed ---|path| G_berth_three
  G_berth_three ---|waterway| G_river_channel
  G_inspect_bench ---|path| G_east_passage
  G_east_passage ---|door| G_ledger_room
  G_sub_rack ---|path| G_ledger_room
  G_loom_bay_a ---|path| G_receipt_desk
  G_sub_rack ---|path| G_receipt_desk
  G_service_walk ---|path| G_idle_rack
  G_east_passage ---|path| G_idle_rack
```
