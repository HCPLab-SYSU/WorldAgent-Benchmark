extends SceneTree
## Geometry only; no estate assets, saves or case service.
const Sight = preload("res://detective/stage/sightlines.gd")
const Lens = preload("res://detective/stage/photography.gd")
const Blocking = preload("res://detective/stage/blocking.gd")
const Navigation = preload("res://detective/stage/navigation.gd")
var failures := 0


class FlatFloor extends Navigation:
	func _estate_gap(_p: Vector2) -> float:
		return 10.


func _check(ok: bool, issue: String) -> void:
	if not ok:
		printerr("SIGHT ", issue)
		failures += 1


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var aim := Vector3(0., 1.58, 0.)
	var eye := Vector3(0., 1.76, 2.21)
	var sight := Sight.new()
	Sight._include(AABB(Vector3(-5., 0., -5.), Vector3(10., 3., 10.)), sight.solids)
	_check(sight.solids.is_empty(), "merged room became solid")
	Sight._include(AABB(Vector3(-.6, 0., .98), Vector3(1.2, .86, .46)), sight.solids)
	_check(not sight.blocked(aim, eye), "desk below sightline")
	Sight._include(AABB(Vector3(-.6, 0., 1.48), Vector3(1.2, 2.17, .29)), sight.solids)
	_check(sight.blocked(aim, eye), "missed cabinet between actor and camera")
	var safe := aim.lerp(eye, sight.reach(aim, eye))
	_check(safe.z > 1.2 and safe.z < 1.4 and not sight.blocked(aim, safe), "push in failed")
	_check(sight.blocked(aim, Vector3(.0, 1.75, 1.83)), "near plane clearance")
	var outside := Sight.new()
	var yard := {"id":"gate", "h":.0, "rect":Rect2(-5., 11., 10., 7.)}
	var porch := {"id":"vestibule", "h":3.8, "rect":Rect2(-6., 6., 12., 4.)}
	outside.install({"sections":{}, "directory":{"gate":yard, "vestibule":porch}}, {"props":{}}, "G")
	var subject := Vector3(0., 1.6, 11.4)
	_check(outside.blocked(subject, Vector3(0., 2., 9.7)), "camera entered vestibule")
	_check(not outside.blocked(subject, Vector3(0., 2., 13.)), "open air rejected")

	var stage := Node3D.new()
	root.add_child(stage)
	var block := Blocking.new()
	block.room = "H"
	block.venue = FlatFloor.new()
	block.venue.area = Rect2(-5., -5., 10., 10.)
	block.speaker = "detective"
	block.tracks.detective = Blocking.Track.new(Vector2.ZERO, 0., "active")
	var lens := Lens.new()
	lens.setup(stage, block)
	var line := {"shot":"close", "duration":3.4}
	lens.line(line, {})
	lens.conversation(line, 0.)
	var initial := lens.camera.position
	var obstacle := AABB(initial - Vector3(.27, .4, .27), Vector3(.54, .8, .54))
	Sight._include(obstacle, lens.sight.solids)
	lens.line(line, {})
	var chosen := lens._axis
	for frame in 35:
		lens.conversation(line, frame * .1)
		_check(not lens.sight.blocked(block.eyes("detective"), lens.camera.position), "lens in furniture")
		_check(lens._axis == chosen, "shot axis wandered")
	_check(not lens._hand_clear(initial - Vector3.BACK * .74, initial), "hand camera clipped cabinet")
	lens.sight.solids.clear()
	block.venue.area = Rect2(-1., -1., 2., 2.)
	lens.line(line, {})
	for frame in 35:
		var view := lens.conversation(line, frame * .1)
		_check(not view.inside, "front wall restored in narrow room")
	stage.free()
	print("SIGHTLINES failures ", failures)
	quit(1 if failures else 0)
