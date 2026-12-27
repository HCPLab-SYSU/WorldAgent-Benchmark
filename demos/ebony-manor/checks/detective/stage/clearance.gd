extends SceneTree
## The actual baked floor and detective-only prop footprints, with synthetic
## public room changes. No case process, renderer captures or game saves.
const Blocking = preload("res://detective/stage/blocking.gd")
const Navigation = preload("res://detective/stage/navigation.gd")
const Venues = preload("res://detective/stage/venues.gd")
const Arrangement = preload("res://detective/scenery/arrangement.gd")
const Map = preload("res://detective/floorplan.gd")

var failures := 0
var edges := 0
var samples := 0
var steps := 0
var block := Blocking.new()


class Flat extends Navigation:
	func _estate_gap(_p: Vector2) -> float:
		return 1.


func _initialize():
	call_deferred("_run")


func check(condition: bool, note: String):
	if condition:
		return
	if failures < 12:
		printerr("CLEARANCE ", note)
	failures += 1


func _run():
	var stage := {"directory": {}}
	var data = JSON.parse_string(FileAccess.get_file_as_string("res://art/estate/manor.json"))
	for room in data.directory:
		var bounds := Rect2(room.x - room.w * .5, room.z - room.d * .5, room.w, room.d)
		stage.directory[room.id] = {"rect": bounds}
	block.setup(stage)
	for edge in ["HB", "KB", "CI"]:
		_pivot(edge)
	block.footstep.connect(func(role, _position):
		if role == "detective":
			steps += 1
	)
	for room in Venues.ROOMS:
		var set_piece := Arrangement.new()
		set_piece.setup(room)
		for link in Map.LINKS:
			if room in link:
				_entry(link.replace(room, ""), room, set_piece.obstacles)
		set_piece.free()
	check(edges == 32, "missing threshold")
	check(steps > 0, "missing footfalls")
	_corner_cases()
	print("CLEARANCE rooms=", Venues.ROOMS.size(), " entries=", edges, " samples=", samples,
		" steps=", steps, " failures=", failures)
	quit(1 if failures else 0)


func _pivot(edge: String):
	var room: String = edge[1]
	var frame := {"room":room,"revision":2,"actors":Venues.HEADS.get(room,{}).keys(),
		"history":[{"action":"move:"+room}]}
	block.room = edge[0]
	block.install(frame, {"room":edge[0],"revision":1}, [], deg_to_rad(37.))
	for i in 85:
		block.tick(1./30., Vector2.ZERO, 0., false)
	for q in 16:
		for i in 17:
			block.tick(.052, Vector2.from_angle(q * TAU / 16.), 0., false)
	var hero: Blocking.Track = block.tracks.detective
	var p := hero.point
	hero.speed = 2.72
	hero.yaw = 0.
	for i in 46:
		block.tick(1./60., Vector2.UP, 0., true)
		if i == 0:
			check(hero.point.is_equal_approx(p) and absf(hero.yaw) > .05, edge + " pivot")
	check(hero.speed > 1., edge + " resume")
	check(not block.venue.case_hit(hero.point, hero.yaw).is_finite(), edge + " failed to clear case")
	var origin := hero.point
	var exit := Vector2.LEFT if room == "I" else Vector2.DOWN
	for i in 120:
		_move(1./60., exit, edge)
	var travel := hero.point.distance_to(origin)
	print("PIVOT ", edge, " exit=", exit, " from=", origin, " to=", hero.point, " travelled=", travel)
	check(travel > .3, edge + " trapped between actor and furniture")


func _entry(source: String, room: String, props: Array):
	edges += 1
	var edge := source + room
	var frame := {"room":room,"run_id":"audit","revision":2,"campaign":true,"time":50,
		"actors":Venues.HEADS.get(room, {}).keys(), "history":[{"action":"move:"+room}]}
	var original := frame.duplicate(true)
	block.room = source
	block.install(frame, {"run_id":"audit","revision":1,"room":source}, props, 0.)
	var hero: Blocking.Track = block.tracks.detective
	var origin := hero.point
	var door := Venues.floor_point(Venues.door(room, source))
	check(origin.distance_to(door) <= 1.5, edge + " skipped threshold")
	check(block.venue.clear(origin), edge + " obstructed entry")
	check(not block.venue.case_hit(origin, hero.yaw).is_finite(), edge + " obstructed case")
	for i in 96:
		_move(1. / 30., Vector2.ZERO, edge)
	check(hero.distance > .24, edge + " no entry walk")
	for i in 12:
		var axis := Vector2.from_angle(TAU * i / 12.)
		for j in 16:
			_move(1. / 12.5, axis, edge)
	check(frame == original, edge + " modified public state")


func _move(dt: float, axis: Vector2, edge: String):
	var hero: Blocking.Track = block.tracks.detective
	var p := hero.point
	var yaw := hero.yaw
	block.tick(dt, axis, 0., true)
	check(p.distance_to(hero.point) <= 2.72 * dt + .0001, edge + " jump")
	check(block.venue.clear(hero.point), edge + " occupied " + str(hero.point))
	check(not block.venue.case_hit(hero.point, hero.yaw).is_finite(), edge + " case " + str(hero.point))
	check(not block.venue.turn_contact(p, yaw, angle_difference(yaw, hero.yaw)).is_finite(), edge + " pivot")
	samples += 1


func _corner_cases():
	var nav := Flat.new()
	nav.stage = {"directory":{"hall":{"rect":Rect2(-3., -3., 6., 6.)}}}
	nav.install("H", [Vector3(-.285, .333, .06)])
	check(nav.clear(Vector2.ZERO), "torso beside prop")
	check(nav.case_hit(Vector2.ZERO, 0.).is_finite(), "loaded side ignored")
	check(not nav.case_hit(Vector2.ZERO, PI).is_finite(), "free side falsely blocked")
	check(nav.turn_contact(Vector2.ZERO, -PI * .5, PI).is_finite(), "pivot crossed prop")
	var start := Vector2(-2., .33)
	var goal := Vector2(2., .33)
	var route := nav.path(start, goal)
	check(route.size() > 1 and route[-1].is_equal_approx(goal), "detour lost goal")
	var cursor := start
	for end in route:
		check(nav._line(cursor, end), "corner cut")
		cursor = end
	# Block the whole passage and then move the bystanders away. A stale
	# dynamic mask must neither permit a partial path nor erase furniture.
	for z in [-2., -1., 0., 1., 2.]:
		nav.people.append(Vector3(.9, z, Navigation.GAP))
	check(nav.path(start, goal).is_empty(), "unreachable goal accepted")
	nav.people.clear()
	route = nav.path(start, goal)
	check(route.size() > 1 and route[-1].is_equal_approx(goal), "stale blockers")
	check(not nav.clear(Vector2(-.285, .333)), "static prop erased")
