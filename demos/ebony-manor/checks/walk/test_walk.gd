extends SceneTree
## Run with --headless from an isolated "game" project; see checks/walk/README.md.

const Floor = preload("res://walk/floor.gd")
const Pilot = preload("res://walk/pilot.gd")
const Layout = preload("res://walk/layout.gd")
const START: Vector2 = Layout.START
const EAST := Vector2(4.835, 0.145)
const DESK := Vector2(3.32, .844)
const LUGGAGE := Vector2(3.82, -1.73)
const WINDOW := Vector2(-4.02, 2.82)
const FIRE := Vector2(.21, -2.58)
const CORNER := Vector2(4.78, 4.08)

var floor_plan := Floor.new()
var pilot := Pilot.new()
var failures := 0
var longest_route := 0
var steps := 0
var targets := 0
var largest_detour := 0.0


func _initialize() -> void:
	var t0 := Time.get_ticks_usec()
	var first := floor_plan.path(START, EAST)
	print(
		"Visibility graph build + first path ",
		(Time.get_ticks_usec() - t0) / 1000.0,
		" ms; ",
		floor_plan._graph.get_point_count(),
		" nodes"
	)
	_check(first.size() > 1, "The east route should turn around furniture")
	_check(floor_plan.free_at(START), "Obstructed spawn")
	_check(floor_plan.path(START, START).is_empty(), "Moving to own position")
	_check(floor_plan.path(START, Vector2(NAN, 1)).is_empty(), "Invalid target accepted")
	_check(not floor_plan.free_at(Vector2(NAN, 0.0)), "Invalid position accepted")
	_check(not floor_plan.segment(START, EAST), "Desk shortcut")
	_check(not floor_plan.segment(Vector2(2.24, 1.729), Vector2(4.8, .241)), "Desk clips")
	_check(floor_plan.segment(START, FIRE), "Straight passage to fireplace")
	_check(
		floor_plan.floor_height(START) > 0.017 and floor_plan.floor_height(CORNER) < .005,
		"Surface heights"
	)
	for b in Layout.BOXES + Layout.ROUND:
		_check(not floor_plan.free_at(Vector2(b[0], b[1])), "Traversable fixture %s" % [b])
	var stop := _audit(START, DESK, false)
	_check(
		absf(stop.distance_to(DESK) - (.535 + Layout.RADIUS)) < .00002,
		"Snapping to wrong boundary: %s" % stop
	)
	var sweep := floor_plan.slide(Vector2(2.24, 1.729), Vector2(2.56, -1.488))
	_check(
		(
			floor_plan.segment(Vector2(2.24, 1.729), sweep)
			and sweep.distance_to(Vector2(4.8, .241)) > .1
		),
		"Sweep pierced the desk"
	)
	for s in [-1., 1.]:
		var p := Vector2(s * 3.0, 3.868)
		var q := floor_plan.slide(p, Vector2(.22 * s, 1.0))
		_check(
			(
				absf(q.y - (Layout.ROOM.end.y - Layout.RADIUS)) < .00006
				and absf(q.x - s * 3.22) < .00006
			),
			"Slide tangential component lost %s" % q
		)
		_check(
			floor_plan.slide(q, Vector2(0, 1)).distance_to(q) < .00006, "Unstable cutaway boundary"
		)
	for endpoint in floor_plan._graph.get_point_ids():
		_audit(START, floor_plan._graph.get_point_position(endpoint), true)
	for a in [START, FIRE, WINDOW, EAST, LUGGAGE, CORNER, Vector2(-1.62, .82), Vector2(2.54, 1.82)]:
		for b in [FIRE, WINDOW, EAST, LUGGAGE, CORNER, START]:
			_audit(a, b, true)
	_check_pilot()
	_check_reversal()
	var samples := _cover_grid()
	_randomized(samples)
	print(
		"Grid reachable ",
		samples.size(),
		"; routes ",
		targets,
		"; max bends ",
		longest_route,
		"; max detour ",
		largest_detour,
		" m; sliding steps ",
		steps
	)
	print("Failed checks ", failures)
	quit(0 if failures == 0 else 1)


func _check(ok: bool, reason: String) -> void:
	if not ok:
		failures += 1
		if failures < 9:
			push_error(reason)


func _audit(a: Vector2, b: Vector2, exact: bool) -> Vector2:
	var way := floor_plan.path(a, b)
	var last := a
	var total := 0.0
	targets += 1
	longest_route = maxi(longest_route, way.size() - 1)
	for p in way:
		_check(floor_plan.free_at(p), "Blocked waypoint %s" % p)
		_check(floor_plan.segment(last, p), "Blocked leg %s -> %s" % [last, p])
		_check(floor_plan.segment(p, last), "Asymmetric leg %s -> %s" % [p, last])
		_check(last.distance_to(p) > .000001, "Duplicate waypoint")
		total += last.distance_to(p)
		last = p
	if exact:
		_check(last.distance_to(b) < .00002, "Unreachable %s -> %s, stopped at %s" % [a, b, last])
	largest_detour = maxf(largest_detour, total - a.distance_to(last))
	return last


func _check_pilot() -> void:
	var directions := [Vector2.UP, Vector2.DOWN, Vector2.LEFT, Vector2.RIGHT, Vector2.ONE]
	for angle in [0., PI * .5, PI * .72, -PI, TAU * .125]:
		for axis: Vector2 in directions:
			pilot.reset()
			pilot.navigate(EAST)
			var delta := pilot.update(.125, axis, angle)
			_check(pilot.route.is_empty(), "Keyboard did not override route")
			var direction := axis.normalized().rotated(-angle)
			var gap := absf(angle_difference(PI / 2.0, atan2(direction.x, direction.y)))
			var wait := maxf(0.0, gap - PI / 2.0) / Pilot.TURN_RATE
			var travel := Pilot.WALK * maxf(0.0, .125 - wait)
			_check(absf(delta - travel) < .00001, "Wrong speed after pivot")
			_check(
				absf(angle_difference(PI * .5, pilot.yaw)) <= Pilot.TURN_RATE * .125 + .000001,
				"Yaw snapped"
			)
			var displacement := direction * travel
			_check((pilot.point - START).distance_to(displacement) < .00001, "Wrong camera axes")
	pilot.reset()
	pilot.face(START + Vector2.LEFT)
	var actual := pilot.update(.5, Vector2.ZERO, 0.)
	_check(
		(
			actual == 0.0
			and pilot.point == START
			and absf(angle_difference(pilot.yaw, -PI * .5)) < .00002
		),
		"Stationary turn"
	)
	pilot.reset()
	_check(absf(pilot.update(.1, Vector2.DOWN, 0., true) - Pilot.QUICK * .1) < .00001, "Fast walk")
	for period in [1. / 144., 1. / 60., 1. / 24., .097, .27]:
		pilot.reset()
		for dest in [EAST, WINDOW, LUGGAGE, DESK, FIRE, CORNER]:
			pilot.navigate(dest)
			var previous := pilot.point
			var expected := 0.
			for p in pilot.route:
				expected += previous.distance_to(p)
				previous = p
			var travelled := 0.
			var count := 0
			while not pilot.route.is_empty() and count < 2500:
				var was := pilot.point
				var advance := pilot.update(period, Vector2.ZERO, 1.54)
				travelled += advance
				_check(
					floor_plan.free_at(pilot.point),
					"Target leg went through object %s per %s" % [pilot.point, period]
				)
				_check(advance + 0.00001 >= was.distance_to(pilot.point), "Odometer undercount")
				_check(advance <= Pilot.WALK * period + .00001, "Budget exceeded")
				count += 1
			_check(count < 2500 and pilot.point.distance_to(previous) < .0001, "Pilot stuck")
			_check(absf(travelled - expected) < .0003, "Odometer error")
	pilot.reset()
	_check(
		pilot.point == START and pilot.route.is_empty() and is_equal_approx(pilot.yaw, PI * .5),
		"Reset"
	)


func _check_reversal() -> void:
	# A click and a held key must leave the same stationary turn, including
	# at low frame rates where the pivot and first step share one tick.
	const PIVOT := PI / (2.0 * Pilot.TURN_RATE)
	const FINISH := .57
	var goal := START + Vector2.LEFT * .85
	_check(floor_plan.segment(START, goal), "Reversal test needs an open lane")
	for period in [1. / 144., 1. / 60., 1. / 24., .131, .2, FINISH]:
		for click in [true, false]:
			pilot.reset()
			if click:
				pilot.navigate(goal)
			var clock := 0.0
			var total := 0.0
			while clock < FINISH:
				var dt := minf(FINISH - clock, period)
				var before := pilot.yaw
				var old := pilot.point
				var moved := pilot.update(dt, Vector2.ZERO if click else Vector2.LEFT, 0.)
				total += moved
				clock += dt
				if clock <= PIVOT:
					_check(moved == 0.0 and pilot.point == START, "Moved backwards during pivot")
				if moved > 0.000001:
					var facing := Vector2(sin(pilot.yaw), cos(pilot.yaw))
					_check(facing.dot(pilot.point - old) >= -0.000001, "Stepped before facing target")
				_check(
					absf(angle_difference(before, pilot.yaw)) <= dt * Pilot.TURN_RATE + .000001,
					"Exceeded heading rate during reversal"
				)
				_check(absf(total - maxf(clock - PIVOT, 0.) * Pilot.WALK) < .00001, "Pivot time drift")
			_check(absf(total - START.distance_to(pilot.point)) < .00001, "Counted pivot as a footstep")
	pilot.reset()
	pilot.navigate(goal)
	pilot.update(.04, Vector2.ZERO, 0.)
	var interrupt := pilot.update(.05, Vector2.RIGHT, 0.)
	_check(pilot.route.is_empty() and interrupt > 0., "Keyboard failed to interrupt a turn")


func _cover_grid() -> PackedVector2Array:
	var samples := PackedVector2Array()
	var print_map: bool = "--map" in OS.get_cmdline_user_args()
	var grid := .1 if "--fine" in OS.get_cmdline_user_args() else .2
	for iz in int(9 / grid) + 1:
		var row := ""
		for ix in int(11 / grid) + 1:
			var p := Layout.ROOM.position + Vector2(ix, iz) * grid
			if not floor_plan.free_at(p):
				row += " "
				continue
			var last := _audit(START, p, true)
			row += "." if last.distance_to(p) < .00002 else "!"
			samples.append(p)
		if print_map:
			print(row)
	return samples


func _randomized(samples: PackedVector2Array) -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 322709
	for i in 420:
		var a := samples[rng.randi_range(0, samples.size() - 1)]
		var b := Vector2(rng.randf_range(-6., 6.), rng.randf_range(-5., 5.))
		var q := _audit(a, b, false)
		var miss := q.distance_to(b)
		if miss > .00001:
			for candidate in samples:
				if b.distance_to(candidate) < miss - .00002:
					_check(false, "Projection %s -> %s missed nearer %s" % [b, q, candidate])
					break
		for k in 36:
			var d := Vector2.from_angle(rng.randf_range(-PI, PI)) * rng.randf_range(.004, .24)
			var p := floor_plan.slide(a, d)
			_check(
				floor_plan.segment(a, p) and floor_plan.free_at(p),
				"Slide cut a corner %s -> %s" % [a, p]
			)
			_check(a.distance_to(p) <= d.length() + .00002, "Slide moved too far")
			steps += 1
			a = p
