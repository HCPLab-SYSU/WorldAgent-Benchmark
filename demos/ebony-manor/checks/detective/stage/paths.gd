extends SceneTree
## Isolated audit of continuous movement on all published logical edge pairs.
const Blocking = preload("res://detective/stage/blocking.gd")
const Venues = preload("res://detective/stage/venues.gd")
const EDGES := ["HS","HB","HR","HM","HG","HD","HC","BK","KD","RY","YW","WG","CI","CA","CT","CM"]
var errors := 0


func _initialize():
	call_deferred("_check")


func _check() -> void:
	var level := {"directory":{}}
	var info = JSON.parse_string(FileAccess.get_file_as_string("res://art/estate/manor.json"))
	for scene in info.directory:
		var bounds := Rect2(scene.x - scene.w / 2., scene.z - scene.d / 2., scene.w, scene.d)
		level.directory[scene.id] = {"rect":bounds}
	var block := Blocking.new()
	block.setup(level)
	var edges := []
	for edge in EDGES:
		edges.append(edge)
		edges.append(edge[1]+edge[0])
	var observed := 0
	for edge in edges:
		var previous := {"revision":1, "room":edge[0]}
		block.room = edge[0]
		var key: String = edge[1]
		var roles: Array = Venues.HEADS.get(key, {}).keys()
		var frame := {"room":key, "actors":roles, "revision":2, "history":[{"action":"move:" + key}]}
		block.install(frame, previous, [], deg_to_rad(37.))
		var old := block.point("detective")
		var distance := .0
		for i in 85:
			block.tick(1./30., Vector2.ZERO, 0., false)
			var at := block.point("detective")
			check(at.is_finite() and old.distance_to(at) <= .093, "bad step " + edge)
			check(block.venue.clear(Vector2(at.x, at.z)), "arrival collision " + edge)
			distance += old.distance_to(at)
			old = at
		if distance > .24:
			observed += 1
		else:
			print("SHORT ", edge, " ", distance)
		# Exercise wall sliding, settlement and room bounds in every direction.
		for q in 16:
			var axis := Vector2.from_angle(q * TAU / 16.)
			for i in 17:
				block.tick(.052, axis, 0., false)
				var p: Vector2 = block.tracks.detective.point
				check(block.venue.clear(p), "walk collision " + edge)
		# Reverse a sprint at a clear mark. The actor should turn in place
		# before translating, then resume moving on the new heading.
		var hero: Blocking.Track = block.tracks.detective
		hero.speed = 2.72
		hero.yaw = 0.
		var pivot := hero.point
		block.tick(1./60., Vector2.UP, 0., true)
		check(hero.point.is_equal_approx(pivot), "backwards sprint " + edge)
		check(absf(hero.yaw) > .05, "failed to pivot " + edge)
		for i in 45:
			block.tick(1./60., Vector2.UP, 0., true)
		check(hero.speed > 1., "failed to resume " + edge)
	check(observed == edges.size(), "missing arrivals")
	print("moving arrivals ", observed, "/", edges.size(), " failures ", errors)
	quit(1 if errors else 0)


func check(ok: bool, msg: String):
	if not ok:
		if errors < 10:
			printerr(msg)
		errors += 1
