# Ark_004: Sandsea Echo Station

- Case ID: `Ark_004`
- Title: Sandsea Echo Station
- Rounds: 5
- Difficulties: Easy, Hard, Extreme
- The three Initials' Item and Logic are all empty; all difficulties share the per-round Graph. Easy presets, per round, the Type, Item and atomic Logic first needed that round; Hard presets only Type and Item; Extreme constructs them itself. Background objects' initial states are listed under the corresponding A, and construction is not a story action.

## 1. All Inputs in Order

The following is read straight through in Round order, to check that characters, places, facts, foreshadowing and the outcome stay consistent.

### 1.1 Round 1

> # Round 1: Signal Lost in the Sandstorm
>
> The Sandsea Relay Station on the edge of Sargon relays supply messages for Rhodes Island. The outer yard holds the storehouse, the dispatch shed, the repair bench, the aerial pad, the east and west measurement pads, the power room and the reserve yard; inside the fort, the telegraph room connects to the cipher room, the cooling room and the archive room. The north depot front leads to the central repair and measurement area, while the south side forms a separate loop through the reserve yard and the power room; behind the entry hall inside the fort, the signal and service corridors run through every room, and the outer-yard edge is enclosed by windbreak wall footings and drifted sand. The aerial is dead; Engineer Reed keeps watch at the repair bench, Gravel on the east pad and Moon on the west pad each watch a meter. Warehouse Keeper Haze and Courier Stack are in the storehouse, and Radio Operator String is in the telegraph room. The unreleased replacement capacitor in the storehouse is the only qualified spare on hand.
>
> Reed walks over to the aerial and inspects it, records the burnt-coil diagnosis in the device record, and then cuts its power. Gravel and Moon agree to read their own grounding measurements at the same instant; both readings must be kept. String sees the sand wall closing in through the observation window and also records this weather warning in the station ledger.
>
> Only after the diagnosis and both readings are complete does String authorize the repair, and on that basis Haze releases the capacitor. Stack takes the capacitor and brings it to the repair bench, leaving the handover until the next lull in the wind. At this moment the capacitor is still in Stack's hands and the aerial is still unpowered. Reed repeats that energizing before the new capacitor is installed or the aerial is grounded will burn out the device; this physical constraint does not disappear just because communications have been restored.

### 1.2 Round 2

> # Round 2: Hearing Only One's Own Echo
>
> The wind eases a little, and Stack hands the capacitor on the repair bench to Reed. Reed takes it and installs it into the aerial; from then on the capacitor stays inside the device and is no longer stock that can be freely collected. The test battery in the power room has never powered this aerial before; this time Moon goes to the power room to start the test and confirm the reading. Once the test begins, the very next action must complete the reading confirmation, with no other action in between, so that the brief load window is not wasted.
>
> Gravel hurries from the east pad to the aerial pad to complete grounding; Moon goes to the power room to inspect the west switch, and Reed is responsible for the east switch. Both switches were originally open and must be closed at the same instant to avoid feeding only one side. After grounding, installation, the battery test and both switches are done, Reed releases the aerial's maintenance isolation and then connects working power. Energizing only wakes the local device; it does not mean the far end has received any message.
>
> String stays in the telegraph room and uses the received test echo to fill in a new pulse record, stating that the local loop is connected. The aerial still has no direction alignment, and neither the cipher room nor the archive room holds any formal order.

### 1.3 Round 3

> # Round 3: An Order That Must Not Be Opened
>
> Early in the morning, String finally receives the northern convoy's supply request and writes the received content into a separate record. The request says the convoy will approach along the old salt road and has not yet promised an arrival time. Based on the request, String drafts a supply dispatch order in the cipher room, then seals the order into a sealed packet. After sealing, the body and the seal must stay as they are, and archiving must not rewrite them either.
>
> There is one untuned beacon on each of the east and west pads; Gravel and Moon tune their own beacons at the same time. Reed waits until both tunings are complete before aligning the aerial's direction, and String waits until the direction is reliable and the order is sealed before sending the sealed packet's content. Sending the telegram leaves a sent record, but the paper sealed packet is still kept by String, and the far end's reply must wait for later.
>
> The aerial needs cooling to run continuously. The radiator in the cooling room goes from stopped to working in automatic mode and keeps a real overlap with this round's sealed packet from drafting to sending; only after sending is complete does Reed end the cooling. The radiator's start and stop are two distinct instants, and a single already-cooled entry will not do.

### 1.4 Round 4

> # Round 4: An Expired Reply
>
> The telegraph room first spits out an old receipt whose date belongs to the previous shipment. String recognizes its expired identity and stores it in quarantine so it does not mix into this round's record. The new receipt that arrives afterward carries this round's sealed-packet verification mark; only after the old one is quarantined and this order has actually been sent does String verify the new one. Once the new one passes verification, he registers in the station ledger that the convoy has confirmed the dispatch.
>
> The power room sends over two more depleted reserve batteries; the east and west groups each have their own casing and number. Gravel and Moon return to the power room, each collect their own group's battery, and carry it to a charging spot in the reserve yard to set down. The two agree to start charging their own battery at the same time, then each finishes charging, and both groups must reach reserve-ready status at the same instant.
>
> Only after the valid receipt is registered and both reserve groups are ready does Reed write the relay recovery into the station ledger. The temporary feeder is still supplying power and the aerial keeps working; the sealed packet's seal and body are unchanged. This round stops at the early morning when the new receipt is indeed valid, both reserve batteries are separate and sufficient, and the recovery record has been signed, without declaring the handover complete in advance.

### 1.5 Round 5

> # Round 5: Handing the Station Back to the Night Watch
>
> In the afternoon the sand wall recedes, and official power can take over from the temporary feeder. Reed first disconnects the temporary feeder that is still working, and only then connects the main power. Gravel and Moon return to the east and west beacons respectively, perform the final check on their own beacon, and leave a pass record at the same instant. After String confirms the convoy accepts the dispatch, he archives the original sealed packet, keeping its body, seal, send record and the link to the valid receipt.
>
> An unused spare joint is still left on the repair bench; it is only counted in this round. Stack puts the joint away from the bench, returns to the storehouse, and hands it back to Haze in person. Only after main power takes over, both beacons pass the final check, the original is archived and the spare is returned does String sign the station handover. The Echo Station keeps communicating, the temporary feeder is disconnected, the old receipt is still quarantined, and the two reserve batteries each stand by.

## Cross-Round Notes

Cross-round chains E001 follows the aerial repair, E004 follows station records, E006 follows the capacitor handover, E011 follows the original sealed packet; the same object is not rebuilt when the Round changes. P005 covers all Rounds' movement and transport with same-ID fragments, while other process constraints are still checked only by their own explicit P.

E032 separately lists the release of maintenance isolation, and E001.4 checks only the subsequent energizing; E033 separately lists the west-switch on-site inspection. E034 and E035 check the actual arrival of the old and new receipts respectively; receipt-carrier presets do not replace reception, and the old item's quarantine followed by the new item's arrival is expressed by TM002 as temporal order rather than causality. Each round's custody, record preservation, early confirmation and closing state are checked by the corresponding P fragments, and the passing of a certain E does not presume that it stays that way afterward.

Personnel-movement breakdown: both explicit and implicit cross-work-point movements are split into arrival Es and serve as causal prerequisites for the on-site operation E; an existing arrival E is reused, and someone already on site does not get a fabricated movement. An arrival E may bind multiple walk triggers, but must not reuse the same trigger as the subsequent operation. A carried item moves along the holder chain, with no separate cell-by-cell event; P005 continues to check the path, and on-site operation Ps continue to check actual on-site presence before the operation, neither replacing the arrival E and CA.
