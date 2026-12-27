extends Node3D
## 书房里的医生和哈特进门后看到的卧房。两次发现都不展示遇害过程。
const Routes = preload("res://world/routes.gd")
const Lens = preload("res://cinema/lens.gd")
const Workshop = preload("res://cinema/evidence/workshop.gd")
const Coat = preload("res://cinema/episodes/exam/coat.gd")
const FLOOR := .018
const DOOR := Vector3(-9.47, 1.63, 0.)
const CLOCK := Vector3(22.77, FLOOR, 31.43)
var _lens := Lens.new()
var _clock: Node3D
var _coat := Coat.new()


func _init() -> void:
	hide()


func conceal() -> void:
	_coat.restore()
	hide()


func _exit_tree() -> void:
	_coat.restore()


func compose(rig, cast, acting, _scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	if index not in [15, 16, 245]:
		conceal()
		return false
	var bedroom := index == 245
	var victim := "merchant" if bedroom else "host"
	show()
	cast.show()
	for id in cast.nodes:
		cast.nodes[id].visible = id == victim or (id == "doctor" and not bedroom)
	# 位置、朝向、鞋跟与头颈的落点和观察模式共用一套记录与卧姿。
	var mark := Routes.standing(victim, "c7_6" if bedroom else "c1_1")
	var actor: Node3D = cast.nodes[victim]
	actor.position = Vector3(mark.x, FLOOR, mark.y)
	actor.rotation.y = Routes.GAIT[victim].x
	acting.apply(victim, {
		"seconds":seconds, "local":0., "duration":1., "speech":0., "mouth":0.,
		"status":"dead", "mood":"calm", "action":"still",
		"walk":0., "distance":0., "turn":0., "target":Vector3.ZERO
	})
	rig.mode = "film"
	rig.eyes = false
	rig.close = false
	rig.subject = ""
	rig.prop = ""
	var local := seconds - float(cut.start) / 30.
	var duration := float(cut.duration) / 30.
	var u := smoothstep(0., duration, local)
	if bedroom:
		_coat.restore()
		if not _clock:
			_clock = _fallen_clock()
		_clock.show()
		# 视线顺着地板从钟面移到人身上。门外进来的人始终在摄影机这一侧。
		_lens._place(rig, "merchant", Vector3(21.33 + .42 * u, 1.92 - .43 * u, 30.63 + .27 * u),
			Vector3(22.98 + .14 * u, .125 + .048 * u, 31.99 + .035 * u), 1.31 - .15 * u)
	else:
		if _clock:
			_clock.hide()
		# 以切换到旁白镜头的时刻为零，换景别时保留医生同一帧的动作。
		var t := local - duration if index == 15 else local
		_doctor(cast, acting, seconds, t)
		if index == 15:
			_lens._place(rig, "study", Vector3(-13.76 - .38 * u, .93 - .19 * u, -.23 - .13 * u),
				Vector3(-14.72 + .055 * u, .61, -2.42), 1.65 - .14 * u)
		else:
			var lift := smoothstep(.18, 2.62, t)
			_lens._place(rig, "study", Vector3(-12.89 - .26 * u, .99 + .37 * lift, -1.34 - .09 * u),
				Vector3(-15.08, .956 + .45 * lift, -2.69 - .102 * lift - .327 * u), 1.31 - .43 * u)
	return true


func _doctor(cast, acting, seconds: float, t: float) -> void:
	var actor: Node3D = cast.nodes.doctor
	actor.position = Vector3(-15.168, FLOOR, -2.901)
	actor.rotation.y = .352
	var down := 1. - smoothstep(.13, 2.51, t)
	var turn := smoothstep(1.73, 3.32, t)
	var driver = cast.drivers.doctor
	var sk: Skeleton3D = driver._sk
	_coat.dress(driver)
	# 先停下来，再抬肩、伸膝，最后才看向门口等候的人。旁白属于罗伊。
	var target := Vector3(-15.27, .23, -2.08).lerp(DOOR, turn)
	acting.apply("doctor", {
		"seconds":seconds, "local":t + 4., "duration":10., "speech":0., "mouth":0.,
		"status":"active", "mood":"low", "action":"still", "target":target,
		"walk":0., "distance":0., "turn":0.
	})
	var pelvis := sk.get_bone_global_pose(driver._pelvis)
	pelvis.origin += Vector3(-.021, -.475, .075) * down
	sk.set_bone_pose_position(driver._pelvis, pelvis.origin)
	for leg in driver._legs:
		leg.moving(pelvis, 0., 0.)
		sk.set_bone_pose_rotation(leg._hem, Quaternion(Vector3.RIGHT, -1.21 * down))
	var bend := 1.091 * (1. - smoothstep(-.14, 2.25, t))
	bend += .041 * smoothstep(-3.41, -2.36, t) * (1. - smoothstep(-1.93, -.52, t))
	var chest: int = driver._chest
	sk.set_bone_pose_rotation(chest, sk.get_bone_pose_rotation(chest) * Quaternion(Vector3.RIGHT, bend))
	var nod := smoothstep(3.75, 4.14, t) * (1. - smoothstep(4.21, 4.97, t))
	var neck: int = driver._head
	sk.set_bone_pose_rotation(neck, sk.get_bone_pose_rotation(neck) * Quaternion(Vector3.RIGHT, .124 * nod - .294 * down))
	# 右手在维克多颈侧停留，松开时先屈肘再起身；左手撑膝，站直时才垂到身侧。
	var release := smoothstep(-.97, .31, t)
	var touch := Vector3(-15.238, .231, -2.068)
	touch += Vector3(-.073, .23, -.164) * release
	var knee := sk.global_transform * sk.get_bone_global_pose(driver._legs[1]._knee).origin
	_arm(driver, 0, touch, 1. - smoothstep(.03, 1.93, t))
	_arm(driver, 1, knee + Vector3(.104, .01, .019), 1. - smoothstep(.68, 2.35, t))
	cast.silhouettes.doctor.place(false, false)


func _arm(driver, side: int, target: Vector3, weight: float) -> void:
	var sk: Skeleton3D = driver._sk
	var arm: int = driver._arm[side]
	var elbow: int = driver._forearm[side]
	var sign := -1. if side == 0 else 1.
	var chest := sk.get_bone_global_pose(driver._chest)
	var shoulder := chest * sk.get_bone_rest(arm).origin
	var upper := sk.get_bone_rest(elbow).origin
	var tip := Vector3(sign * .254, .721, .021)
	var lower := tip - sk.get_bone_global_rest(elbow).origin
	var goal := sk.to_local(target)
	var direction := shoulder.direction_to(goal)
	var distance := clampf(shoulder.distance_to(goal), .134, upper.length() + lower.length() - .0005)
	var along := (upper.length_squared() - lower.length_squared() + distance * distance) / (2. * distance)
	var pole := Vector3(sign * .73, .019, -.93).slide(direction).normalized()
	var joint := shoulder + direction * along + pole * sqrt(maxf(0., upper.length_squared() - along * along))
	var a := Quaternion(upper.normalized(), shoulder.direction_to(joint))
	var b := Quaternion(lower.normalized(), joint.direction_to(shoulder + direction * distance))
	var hang := Quaternion.from_euler(Vector3(.034, 0., sign * .078))
	var rest := Quaternion.from_euler(Vector3(-.177, sign * .062, 0.))
	sk.set_bone_pose_rotation(arm, hang.slerp(chest.basis.get_rotation_quaternion().inverse() * a, weight))
	sk.set_bone_pose_rotation(elbow, rest.slerp(a.inverse() * b, weight))


func _fallen_clock() -> Node3D:
	var w := Workshop.new()
	var dial := w.group(self, "FallenClock", CLOCK)
	dial.scale = Vector3.ONE * .1
	dial.rotation.y = -2.33
	w.disk(dial, "walnut", Vector3.UP * .283, 1.81, .566, 1.71)
	w.ring(dial, "patina", Vector3.UP * .137, 1.78, .071)
	w.ring(dial, "brass", Vector3.UP * .572, 1.636, .103)
	w.disk(dial, "ivory", Vector3.UP * .562, 1.55, .094)
	w.ring(dial, "ink", Vector3.UP * .612, 1.31, .013)
	w.ring(dial, "patina", Vector3.UP * .612, .971, .017)
	for i in 60:
		var angle := -TAU * i / 60.
		var axis := Vector3.FORWARD.rotated(Vector3.UP, angle)
		var major := i % 5 == 0
		var size := Vector3(.061, .013, .24) if major else Vector3(.019, .013, .089)
		w.block(dial, "ink", axis * (1.34 if major else 1.41) + Vector3.UP * .618, size).rotation.y = angle
	for i in 4:
		var axis := Vector3.FORWARD.rotated(Vector3.UP, -PI * .5 * i)
		w.lettering(dial, ["XII", "III", "VI", "IX"][i], axis * 1.113 + Vector3.UP * .626, .184, "39252b", "roman")
	# 十二点三十六分。时针也已走过半格，停表不使用厅里的运行时钟。
	_hand(w, dial, "Hour", .6 / 12., .86, .083, .661)
	_hand(w, dial, "Minute", 36. / 60., 1.38, .052, .709)
	w.disk(dial, "brass", Vector3.UP * .733, .104, .086)
	return dial


func _hand(w: Workshop, dial: Node3D, tag: String, turn: float, length: float, width: float, height: float) -> void:
	var hand := w.group(dial, tag, Vector3.UP * height)
	hand.rotation.y = -TAU * turn
	w.block(hand, "ebony", Vector3.FORWARD * (length - .22) * .5, Vector3(width, .03, length + .22))
	w.ring(hand, "ebony", Vector3.FORWARD * length * .72, width * 1.11, .021)
