extends RefCounted

## A per-actor film track. The distance and pose at time t are independent of
## the order of requests, the displayed frame rate and the playback direction.
const Routes = preload("res://world/routes.gd")
const TURN_WINDOW := 60.

class Leg:
	var start: float
	var finish: float
	var source: String
	var target: String
	var depart: bool
	var arrive: bool
	var odometer: float
	var length := 0.0
	var points := PackedVector2Array()
	var offsets := PackedFloat64Array()

	func _init(begin: float, end: float, a: String, b: String, first: bool, last: bool,
			total: float, controls: Array) -> void:
		start = begin
		finish = end
		source = a
		target = b
		depart = first
		arrive = last
		odometer = total
		# Fillet inner corners within the control polygon, preserving exact endpoints.
		var raw := PackedVector2Array()
		for p in controls:
			if raw.is_empty() or raw[-1].distance_squared_to(p) > 1.0e-8:
				raw.append(p)
		_push(raw[0])
		for i in range(1, raw.size() - 1):
			var corner := raw[i]
			var radius := minf(0.72, 0.44 * minf(
				corner.distance_to(raw[i-1]), corner.distance_to(raw[i+1])))
			var incoming := corner.move_toward(raw[i-1], radius)
			var outgoing := corner.move_toward(raw[i+1], radius)
			for k in range(9):
				var u := k / 8.0
				_push(incoming.lerp(corner, u).lerp(corner.lerp(outgoing, u), u))
		_push(raw[-1])

	func _push(p: Vector2) -> void:
		if not points.is_empty():
			var delta := points[-1].distance_to(p)
			if delta < 0.000001:
				return
			length += delta
		points.append(p)
		offsets.append(length)

	func at(s: float) -> Vector2:
		if s <= 0.0:
			return points[0]
		if s >= length:
			return points[-1]
		var index := offsets.bsearch(s)
		return points[index-1].lerp(points[index],
			inverse_lerp(offsets[index-1], offsets[index], s))

	# Integrate a trapezoidal speed curve, ramping only when leaving or
	# reaching a real stop. Intermediate cells preserve a continuous stride.
	# Return (travelled distance on this leg, gait weight).
	func travel(t: float) -> Vector2:
		var span := finish - start
		var ramp := minf(span * 0.15, 190.0)
		var acceleration := ramp if depart else 0.0
		var braking := ramp if arrive else 0.0
		var elapsed := t - start
		var run := span - (acceleration + braking) * 0.5
		if elapsed < acceleration:
			return Vector2(length * elapsed * elapsed / (2 * acceleration * run), elapsed / acceleration)
		if elapsed > span - braking:
			var remaining := span - elapsed
			return Vector2(length * (1 - remaining * remaining / (2 * braking * run)), remaining / braking)
		return Vector2(length * (elapsed - acceleration * 0.5) / run, 1)


var _who: String
var _home: String
var _stride_radians: float
var _legs: Array[Leg] = []
var _starts := PackedFloat64Array()
var _attack: float
var _contact: Vector2


func _init(who: String, home: String, rows: Array, attack: float) -> void:
	_who = who
	_home = home
	_stride_radians = TAU / Routes.GAIT[who].y
	_attack = attack
	_contact = Routes.standing("detective", "c3_1").move_toward(Routes.standing("writer", "c3_1"), 0.98)
	var distance := 0.0
	for index in rows.size():
		var row: Array = rows[index]
		var first: bool = index == 0 or rows[index-1][4] != row[4]
		var last: bool = index == rows.size() - 1 or rows[index+1][4] != row[4]
		var source: String = row[2]
		var target: String = row[3]
		var a := Routes.standing(who, source) if first else Vector2(Routes.ANCHORS[source])
		var b := Routes.standing(who, target) if last else Vector2(Routes.ANCHORS[target])
		# Close the distance for the recorded confrontation, without
		# altering any cell, timestamps, status, or published travel segment.
		var previous: float = 0.0 if index == 0 else rows[index-1][1]
		if who == "writer" and source == "c3_1" and first and attack >= 0 \
				and row[0] > attack and attack - 660 > previous:
			var approach := Leg.new(attack-660, attack-105, source, source, true, true, distance, [a, _contact])
			_starts.append(approach.start)
			_legs.append(approach)
			distance += approach.length
			a = _contact
		var leg := Leg.new(row[0], row[1], source, target, first, last, distance,
			Routes.controls(who, source, target, first, last, a, b))
		_starts.append(leg.start)
		_legs.append(leg)
		distance += leg.length


func _heading(i: int, s: float) -> float:
	var leg := _legs[i]
	var a := leg.at(s - 0.23)
	var b := leg.at(s + 0.23)
	if not leg.depart and s < 0.23:
		a = _legs[i-1].at(_legs[i-1].length + s - 0.23)
	if not leg.arrive and s + 0.23 > leg.length:
		b = _legs[i+1].at(s + 0.23 - leg.length)
	return atan2(b.x - a.x, b.y - a.y)


func _resting_yaw(cell: String, t: float) -> float:
	var yaw: float = Routes.GAIT[_who].x
	if _who == "writer" and cell == "c7_6":
		var delta := Routes.standing("merchant", cell) - Routes.standing(_who, cell)
		return atan2(delta.x, delta.y)
	if _attack >= 0 and cell == "c3_1":
		var facing := _contact - Routes.standing("detective", cell)
		if _who == "detective":
			var u := minf((t - _attack + 620) / 415, (_attack + 1000 - t) / 450)
			return lerp_angle(yaw, atan2(facing.x, facing.y), smoothstep(0, 1, u))
		if _who == "writer" and t >= _attack - 105 and t <= _attack + 600:
			return atan2(-facing.x, -facing.y)
	return yaw


func _standing_heading(i: int, t: float) -> float:
	var leg: Leg = _legs[i] if i >= 0 else null
	var next: Leg = _legs[i+1] if i+1 < _legs.size() else null
	var arrival := leg.finish if leg != null else 0.
	var departure := next.start if next != null else INF
	var window := minf(285., (departure - arrival) * .5)
	var yaw := _resting_yaw(leg.target if leg != null else _home, t)
	if leg != null and t < arrival + window:
		yaw = lerp_angle(_heading(i, leg.length), yaw, smoothstep(arrival, arrival + window, t))
	if next != null and t > departure - window:
		yaw = lerp_angle(yaw, _heading(i+1, 0), smoothstep(departure - window, departure, t))
	return yaw


func _heading_at(t: float) -> float:
	var i := _starts.bsearch(t, false) - 1
	if i >= 0 and t < _legs[i].finish:
		return _heading(i, _legs[i].travel(t).x)
	return _standing_heading(i, t)


func at(t: float, state: Array) -> Dictionary:
	var i := _starts.bsearch(t, false) - 1
	var leg: Leg = _legs[i] if i >= 0 else null
	var pos: Vector2
	var cell: String
	var walk := 0.0
	var accel := 0.
	var turning := true
	var travelled: float
	var yaw: float
	if leg != null and t < leg.finish:
		var step := leg.travel(t)
		pos = leg.at(step.x)
		cell = leg.source
		walk = step.y
		# 起步和收步各有一次重心转移。过门等连续路段维持匀速。
		if walk < 1.:
			accel = sin(PI * walk) * (1. if t < (leg.start + leg.finish) * .5 else -1.)
		travelled = leg.odometer + step.x
		yaw = _heading(i, step.x)
	else:
		pos = leg.points[-1] if leg != null else Routes.standing(_who, _home)
		cell = leg.target if leg != null else _home
		travelled = leg.odometer + leg.length if leg != null else 0.0
		yaw = _standing_heading(i, t)
		turning = (leg != null and t - leg.finish < 285. + TURN_WINDOW) \
			or (i+1 < _starts.size() and _starts[i+1] - t < 285. + TURN_WINDOW) \
			or (_attack >= 0. and cell == "c3_1" and absf(_attack - t) < 1000. + TURN_WINDOW)
	# 看两侧的实际路线朝向，原地回身也有惯性。分段求角差避免跨过 ±π 时反向。
	var turn := 0.
	if turning and state[0] not in ["dead", "out"]:
		var before := _heading_at(maxf(0., t - TURN_WINDOW))
		var after := _heading_at(t + TURN_WINDOW)
		turn = clampf(angle_difference(before, yaw) + angle_difference(yaw, after), -1.8, 1.8)
	return {"x": pos.x, "z": pos.y, "yaw": yaw, "walk": walk, "turn": turn, "accel": accel,
		"phase": travelled * _stride_radians, "cell": cell, "status": state[0], "hp": int(state[1])}
