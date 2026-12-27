extends SceneTree
## 在主梯、回廊和桥下从步行切到飞行，移动一帧后再落地。
const Visitor = preload("res://explore/visitor.gd")
const Lens = preload("res://camera/lens.gd")
var visitor := Visitor.new()
var stage := Lens.Level.new()
var rig
var checks := 0
var failures := 0


func _initialize():
	call_deferred("_run")


func _check(ok: bool, note: String):
	checks += 1
	if not ok:
		failures += 1
		printerr("FAIL ", note)


func _take_off(at: Vector2, room: String):
	visitor.path.start(stage, Vector3(at.x, 0., at.y), room)
	rig.walk_eye(visitor.path.eye, visitor.path.area)
	rig.yaw = 0.
	_check(visitor.path._point.is_equal_approx(at) and rig.room == room, "起点偏移 " + str(at))


func _land(at: Vector2, room: String):
	_check(rig.room == room, "飞行楼层 %s 应为 %s，实际为 %s" % [rig.anchor, room, rig.room])
	visitor.enter(stage, rig)
	_check(rig.room == room and Vector2(rig.anchor.x, rig.anchor.z).is_equal_approx(at),
		"落点 %s %s -> %s %s" % [room, at, rig.room, rig.anchor])


func _run():
	root.add_child(stage)
	stage.add_child(stage.lights)
	stage.lights.install(Sky.new())
	stage.add_child(stage.weather)
	stage.add_child(stage.salon)
	rig = Lens.new(root, stage)
	# 下半段、转角、东侧旁廊，外加桥上、桥下和会客室作为对照。
	for at in [
		Vector2(3.49, -.93), Vector2(3.49, -1.67), Vector2(3.49, -2.5), Vector2(3.49, -3.11),
		Vector2(3.49, -4.95), Vector2(5.5, -4.95), Vector2(5.5, -1.5), Vector2(-7.45, -4.66),
		Vector2(-9.84, -2.6)
	]:
		var room := "salon" if at.x < -8.499 else "landing"
		for fps in [30., 60., 120.]:
			_take_off(at, room)
			var before: Vector3 = rig.anchor
			rig.steer(1. / fps, Vector2.UP, 0., false)
			_land(at + Vector2.UP * (3.25 / fps), room)
			_check(absf(rig.anchor.y - before.y) < .12, "落地高差异常 %s -> %s" % [before, rig.anchor])
	for at in [Vector2(3.49, -4.95), Vector2(5.5, -4.95)]:
		_take_off(at, "hall")
		rig.steer(1. / 60., Vector2.UP, 0., false)
		_land(at + Vector2.UP * (3.25 / 60.), "hall")
		# 主动垂直下降要能穿过平台到达首层，随后仍能升回平台。
		_take_off(at, "landing")
		var top: Vector3 = rig.anchor
		for direction in [-1., 1.]:
			for i in 54:
				rig.steer(1. / 60., Vector2.ZERO, direction, false)
			_land(at, "hall" if direction < 0. else "landing")
			_check(is_equal_approx(rig.anchor.y, 1.6 if direction < 0. else top.y), "升降高度异常 " + str(rig.anchor))
	print("EBONY_ESTATE_WALK checks=", checks, " failures=", failures)
	quit(int(failures > 0))
