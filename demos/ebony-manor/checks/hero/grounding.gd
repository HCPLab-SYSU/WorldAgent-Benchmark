extends SceneTree
## 用游戏实际绑骨读世界空间鞋位。每次只装一个角色，不加载庄园，不访问存档。
const Gait = preload("res://actors/hero/gait.gd")
const Player = preload("res://actors/company/player.gd")
const Attention = preload("res://actors/attention.gd")
const Props = preload("res://manor/props.gd")
const Routes = preload("res://world/routes.gd")
const Acting = preload("res://cinema/performance.gd")
var failed := false
var actor: Node3D
var role: String
var eyes: Attention
var driver
var shoes := PackedInt32Array()
var worst_line := 0.
var worst_turn := 0.
var worst_restart := 0.


func _initialize():
	_run.call_deferred()


func _expect(ok: bool, message: String):
	if not ok:
		push_error(role + " / " + message)
		failed = true


func _run():
	for id in Routes.GAIT:
		role = id
		actor = Node3D.new()
		root.add_child(actor)
		var model := Props.open("res://art/people/%s_rig.glb" % role)
		actor.add_child(model)
		if model.find_children("*", "Skeleton3D", true, false).size() != 1:
			_expect(false, "missing skeleton")
			actor.free()
			continue
		eyes = Attention.new(model, role)
		if role == "detective":
			actor.scale = Vector3.ONE * Gait.MODEL_SCALE
			driver = Gait.new(model)
			shoes = PackedInt32Array([eyes._sk.find_bone("RShoe"), eyes._sk.find_bone("LShoe")])
			_restart()
		else:
			driver = Player.new(role, model)
			shoes = PackedInt32Array([eyes._sk.find_bone("ShoeR"), eyes._sk.find_bone("ShoeL")])
		_straight()
		_turn(1.)
		_turn(-1.)
		driver = null
		eyes = null
		actor.free()
	print("EBONY_GROUNDING ", "FAIL" if failed else "PASS", " roles=", Routes.GAIT.size(),
		" max_stance_m=", worst_line, " max_pivot_m=", worst_turn, " max_resume_limit_m=", worst_restart)
	quit(int(failed))


func _pose(phase: float, walk: float, yaw: float, turn: float):
	actor.rotation.y = yaw
	var sample := {"status":"active", "phase":phase, "walk":walk, "yaw":yaw, "turn":turn}
	var poses := {}
	poses[role] = sample
	eyes.replay(driver, {"time": 1000., "poses": poses}, {}, {}, -1.)
	eyes._sk.force_update_all_bone_transforms()


func _shoe(i: int) -> Transform3D:
	return eyes._sk.global_transform * eyes._sk.get_bone_global_pose(shoes[i])


func _straight():
	var stride: float = Routes.GAIT[role].y
	var drift := 0.
	for i in 2:
		# 按观察时间线原有的米制标尺，只量每只鞋平踏的中段。
		var base := .5 * (i if role == "detective" else 1 - i)
		var anchor := Vector3.ZERO
		for n in 25:
			var cycle := base + .125 + .01 * n
			actor.position.z = cycle * stride
			_pose(TAU * cycle, 1., 0., 0.)
			var here := _shoe(i).origin
			if n == 0:
				anchor = here
			drift = maxf(drift, anchor.distance_to(here))
	_expect(drift < .0005, "slip while planted / %f" % drift)
	worst_line = maxf(worst_line, drift)
	# 侦探篇和放映沿用现场模型步幅，半周期落一次脚，不随观察轨道变化。
	var physical := Gait.STRIDE * Gait.MODEL_SCALE if role == "detective" else stride
	var span := Acting.walk_phase(role, 9. + physical * .5) - Acting.walk_phase(role, 9.)
	_expect(absf(span - PI) < .00001, "footstep period")
	actor.position = Vector3.ZERO


func _turn(direction: float):
	_pose(0., 0., 0., 0.)
	var base := Vector2(_shoe(0).origin.y, _shoe(1).origin.y)
	var raised := Vector2.ZERO
	var anchored := [false, false]
	var anchors := [Vector3.ZERO, Vector3.ZERO]
	var holds := Vector2i.ZERO
	var drift := 0.
	var gap := 0.
	var tray_tilt := 0.
	var first := _shoe(0)
	for n in 241:
		var yaw := wrapf(direction * TAU * n / 240., -PI, PI)
		_pose(0., 0., yaw, 1.35 * direction)
		if n == 0:
			first = _shoe(0)
		var lift := Vector2(_shoe(0).origin.y, _shoe(1).origin.y) - base
		gap = maxf(gap, absf(minf(lift.x, lift.y)))
		if role == "butler":
			var chest := eyes._sk.get_bone_global_pose(eyes._chest)
			tray_tilt = maxf(tray_tilt, chest.basis.y.angle_to(Vector3.UP))
		for i in 2:
			raised[i] = maxf(raised[i], lift[i])
			if lift[i] > .0001 or lift[1-i] < .003:
				anchored[i] = false
				continue
			# 前掌点同时约束鞋位和朝向。仅检查脚踝会漏掉站在原地打转的鞋。
			var toe := _shoe(i) * Vector3(0., -.08, .15)
			if not anchored[i]:
				anchors[i] = toe
				anchored[i] = true
			else:
				holds[i] += 1
				drift = maxf(drift, toe.distance_to(anchors[i]))
	_expect(minf(raised.x, raised.y) > .012, "one foot never lifted")
	_expect(mini(holds.x, holds.y) > 45, "insufficient support samples")
	_expect(gap < .0005, "unloaded both feet")
	_expect(tray_tilt < .002, "tray rolled during a turn")
	_expect(drift < .0005, "slip during a turn / %f" % drift)
	worst_turn = maxf(worst_turn, drift)
	_pose(1., .9, .9, -.31)
	_pose(0., 0., 0., 1.35 * direction)
	_expect(first.is_equal_approx(_shoe(0)), "pose depends on seek order")


func _restart():
	# 在不同刹停阶段短按前进，取第二次按下后趋近零的第一小步，区分姿态跳变与真正位移。
	for hz in [30., 60., 144.]:
		var dt: float = 1. / hz
		for metres in [.32, .68, 1.4, 1.76]:
			for hold in [.08, .149, .23, .28]:
				driver.reset()
				var remaining: float = metres
				while remaining > 0.:
					var d := minf(remaining, 1.45 * dt)
					driver.update(d, 1.45, dt)
					remaining -= d
				for frame in int(hold / dt):
					driver.update(0., 0., dt)
				eyes._sk.force_update_all_bone_transforms()
				var before := [_shoe(0).origin, _shoe(1).origin]
				driver.update(.0000145, 1.45, .00001)
				eyes._sk.force_update_all_bone_transforms()
				for i in 2:
					worst_restart = maxf(worst_restart, _shoe(i).origin.distance_to(before[i]))
	_expect(worst_restart < .0005, "step snapped on interrupted stop")
