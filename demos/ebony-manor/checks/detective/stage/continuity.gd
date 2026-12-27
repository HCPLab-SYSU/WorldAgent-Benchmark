extends SceneTree
## Headless movement / eye line / cut checks without a case or a server.
const Blocking = preload("res://detective/stage/blocking.gd")
const Navigation = preload("res://detective/stage/navigation.gd")
const Photography = preload("res://detective/stage/photography.gd")
const Gait = preload("res://actors/hero/gait.gd")
const Routes = preload("res://world/routes.gd")
var failures := 0
var steps := 0


class FlatFloor extends Navigation:
	func _estate_gap(_point: Vector2) -> float:
		return 10.


func _initialize() -> void:
	_gaze()
	_framing()
	for fps in [24, 60, 120]:
		_reverse(fps)
		for role in ["detective", "pianist", "writer"]:
			_stride(role, fps)
	print("STAGE_CONTINUITY failures ", failures)
	quit(1 if failures else 0)


func _expect(ok: bool, message: String) -> void:
	if not ok:
		if failures < 8:
			printerr(message)
		failures += 1


func _room() -> Blocking:
	var block := Blocking.new()
	block.venue = FlatFloor.new()
	block.venue.area = Rect2(-10., -10., 20., 20.)
	block.room = "H"
	block.tracks.detective = Blocking.Track.new(Vector2.ZERO, 0., "active")
	return block


func _gaze() -> void:
	var block := _room()
	var hero: Blocking.Track = block.tracks.detective
	block.tracks.butler = Blocking.Track.new(Vector2(1., 1.4), PI, "active")
	block.tracks.pianist = Blocking.Track.new(Vector2(-1., 1.4), PI, "active")
	var a := {"speaker":"butler", "exterior":true}
	var b := {"speaker":"pianist", "exterior":true}
	var idle := block.aim("detective", {})
	block.line(a, Vector3.INF, 0.)
	_expect(block.aim("detective", a).is_equal_approx(idle), "snap entering dialogue")
	block.seconds = .32
	_expect(block.aim("detective", a).is_equal_approx(block.eyes("butler")), "lost speaker")
	_expect(not block._subject("pianist", "").is_finite(), "bystander tracking")
	hero.walk = .2599
	var slow := block.aim("detective", a)
	hero.walk = .2601
	_expect(block.aim("detective", a).distance_to(slow) < .002, "walk threshold snap")
	hero.walk = 0.
	block.line(b, Vector3.INF, 0.)
	block.seconds += .12
	var midway := block.aim("detective", b)
	_expect(midway.x > -.95 and midway.x < .95, "missing handoff")
	block.line(a, Vector3.INF, 0.)
	_expect(block.aim("detective", a).is_equal_approx(midway), "rapid cut lost pose")
	block.seconds += .35
	hero.yaw = PI
	_expect(block.aim("detective", a).z < 0., "head turned backwards")


func _reverse(fps: int) -> void:
	var block := _room()
	var hero: Blocking.Track = block.tracks.detective
	hero.speed = 2.72
	hero.path.append(Vector2(0., -2.))
	block.tick(1. / fps, Vector2.ZERO, 0., false)
	_expect(hero.point.is_zero_approx() and absf(hero.yaw) > .01, "path reversed momentum")
	for i in 3 * fps:
		block.tick(1. / fps, Vector2.ZERO, 0., false)
	_expect(hero.point.distance_to(Vector2(0., -2.)) < .032, "retarget failed")


func _stride(role: String, fps: int) -> void:
	var block := _room()
	var actor := Blocking.Track.new(Vector2.ZERO, 0., "active")
	steps = 0
	block.footstep.connect(func(_role, _position): steps += 1)
	var offset: float = Routes.GAIT[role].x / TAU
	var cycle: float = Routes.GAIT[role].y
	if role == "detective":
		offset = Gait.REST_PHASE
		cycle = Gait.STRIDE * Gait.MODEL_SCALE
	for i in 12 * fps:
		block._advance_stride(role, actor, 1.63 / fps)
		var count := floori(2. * (offset + actor.distance / cycle)) - floori(2. * offset)
		_expect(steps == count, role + " footfall drift at " + str(actor.distance))


func _framing() -> void:
	var crossing := Photography._look_room(.001) - Photography._look_room(-.001)
	_expect(absf(crossing) < .003, "camera jumped at centre")
	var block := _room()
	var peer := Blocking.Track.new(Vector2(.3, 1.3), PI, "active")
	peer.path.append(Vector2(0., 1.3))
	block.tracks.butler = peer
	block.speaker = "detective"
	block.partner = "butler"
	var lens := Photography.new()
	lens._block = block
	lens.line({"shot":"over"}, {})
	var ray := Vector2(sin(lens._axis), cos(lens._axis))
	for mark in [peer.point, peer.path[-1]]:
		_expect(lens._pair_penalty(Vector2.ZERO, mark, ray) < 1., "shoulder obscures face")
	var axis := lens._axis
	lens.line({"shot":"over"}, {})
	_expect(is_equal_approx(lens._axis, axis), "repeated cut changed side")
	lens.camera.free()
