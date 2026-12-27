extends RefCounted
## 科尔供述中的敲门。沿用费恩回房时的后廊、门槛和双扇门。
const Lens = preload("res://cinema/lens.gd")
const Marks = preload("res://cinema/blocking/marks.gd")
const Steps = preload("res://cinema/blocking/lunge.gd")
const STOP := Vector3(21.045, .015, 27.341)
const WALK := {"marks":[Vector3(20.94, .015, 24.91)], "slots":[STOP]}
const CUE := {"shot":"enter", "speaker":"writer", "action":"still"}
const KNOCKS := [68, 79]
const PALM := Vector3(-.246, .795, .087)
var _lens := Lens.new()
var _start := -INF


func conceal() -> void:
	_start = -INF


func compose(rig, cast, acting, scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	if index not in [391, 392] or cut.shot != "view:merchant":
		return false
	_start = float(scene.start) / 30.
	var t := seconds - _start
	var actor: Node3D = cast.nodes.writer
	cast.show()
	for id in cast.nodes:
		cast.nodes[id].visible = id == "writer"
	var motion := Marks.travel(WALK, CUE, actor, 0, t + .19, 2.16)
	var pivot := smoothstep(1.16, 1.74, t)
	actor.rotation.y = lerpf(motion.heading, -.184, pivot)
	motion.end_yaw = -.184
	motion.turn = -.21 * sin(PI * pivot)
	# 先看敲击点，收手之后把耳朵送到门缝旁。报出罗伊的名字后才看向开启的门。
	var ear := smoothstep(2.76, 3.29, t) * (1. - smoothstep(3.61, 4.19, t))
	var opening := smoothstep(5.89, 6.61, t)
	var listen := smoothstep(1.33, 2.08, t) * (1. - smoothstep(2.63, 3.3, t))
	var target := Vector3(20.98 - .24 * listen - .36 * ear, 1.61 - .197 * listen - .14 * ear, 28. + opening)
	var local: float = seconds - (cut.start + cut.lead) / 30.
	# 此句虽随供述收在画外音轨，内容是当时隔门的直接呼喊。复用原声的唇形包络。
	var talking := index == 392
	acting.apply("writer", {
		"seconds":seconds, "local":local if talking else t - 3.4, "duration":3.33,
		"speech":float(cut.length) / 30. if talking else 0., "mouth":_mouth(cut.mouth, local),
		"status":"active", "mood":"afraid", "action":"still", "target":target,
		"walk":motion.walk, "distance":motion.distance, "turn":motion.turn
	})
	# 放映专用驱动在科尔第一次入镜时才建立。
	var driver = acting._writer
	Steps.plant(driver, motion)
	var sk: Skeleton3D = driver._sk
	var chest: int = driver._chest
	var neck: int = driver._head
	var lean := .192 * ear + .079 * smoothstep(3.33, 3.8, t) * (1. - smoothstep(5.53, 6.23, t))
	sk.set_bone_pose_rotation(chest, sk.get_bone_pose_rotation(chest) * Quaternion(Vector3.RIGHT, lean))
	sk.set_bone_pose_rotation(neck, sk.get_bone_pose_rotation(neck) * Quaternion.from_euler(Vector3(-.69 * lean, -.15 * ear, .167 * ear)))
	_knock(driver, t)
	cast.silhouettes.writer.place(false, false)
	_camera(rig, actor.position, index, t)
	return true


func frame(base_frame: Dictionary, seconds: float) -> Dictionary:
	if not is_finite(_start):
		return base_frame
	# 走廊里不触碰把手。等报完名字，门才由里面略微拉开，下一镜切进卧房。
	var gap := clampf((seconds - _start - 6.04) / .84, 0., 1.)
	if gap == 0.:
		return base_frame
	var result := base_frame.duplicate()
	result.poses = {"merchant":{"x":21., "z":28. + 1.9 - .566 * gap, "status":"active"}}
	return result


func _mouth(envelope: String, t: float) -> float:
	var f := t * 30.
	var i := floori(f)
	if i < 0 or i >= envelope.length():
		return 0.
	var a := float(envelope.unicode_at(i) - 48)
	var b := float(envelope.unicode_at(mini(i + 1, envelope.length() - 1)) - 48)
	return lerpf(a, b, f - i) / 9.


func _knock(driver, t: float) -> void:
	var lift := smoothstep(1.61, 2.09, t) * (1. - smoothstep(2.81, 3.36, t))
	if lift <= 0.:
		return
	var touch := 0.
	for f in KNOCKS:
		var dt: float = t - f / 30.
		touch += smoothstep(-.128, 0., dt) * (1. - smoothstep(0., .137, dt))
	var sk: Skeleton3D = driver._sk
	var arm: int = driver._arm[0]
	var elbow: int = driver._forearm[0]
	var chest := sk.get_bone_global_pose(driver._chest)
	var shoulder := chest * sk.get_bone_rest(arm).origin
	var upper := sk.get_bone_rest(elbow).origin
	var lower := PALM - sk.get_bone_global_rest(elbow).origin
	var palm := sk.to_local(Vector3(20.716, 1.434 - .019 * touch, 27.731 + .109 * touch))
	var axis := shoulder.direction_to(palm)
	var reach := minf(shoulder.distance_to(palm), upper.length() + lower.length() - .0001)
	var along := (upper.length_squared() - lower.length_squared() + reach * reach) / (2. * reach)
	var bend := (chest.basis * Vector3(-.48, -1., .05)).slide(axis).normalized()
	var joint := shoulder + axis * along + bend * sqrt(maxf(0., upper.length_squared() - along * along))
	var a := Quaternion(upper.normalized(), shoulder.direction_to(joint))
	var b := Quaternion(lower.normalized(), joint.direction_to(shoulder + axis * reach))
	var local := chest.basis.get_rotation_quaternion().inverse() * a
	sk.set_bone_pose_rotation(arm, sk.get_bone_pose_rotation(arm).slerp(local, lift))
	sk.set_bone_pose_rotation(elbow, sk.get_bone_pose_rotation(elbow).slerp(a.inverse() * b, lift))


func _camera(rig, at: Vector3, index: int, t: float) -> void:
	rig.mode = "film"
	rig.eyes = false
	rig.close = false
	rig.subject = ""
	rig.prop = ""
	if index == 391:
		# 先从费恩回房的机位看同一扇门。跟到科尔右后方，留出门板和抬手的位置。
		var advance := smoothstep(.12, 2.52, t)
		var eye := Vector3(20.16 - .168 * advance, 1.39 + .135 * advance, 23.47 + 2.66 * advance)
		var aim := Vector3(21.01, 1.28 + .125 * advance, at.z + .477 - .22 * advance)
		_lens._place(rig, "rear", eye, aim, 1.93 - .983 * advance)
	else:
		var pull := smoothstep(4.76, 6.73, t)
		var eye := Vector3(19.93 + .052 * pull, 1.585 - .109 * pull, 27.57 - 1.057 * pull)
		var aim := Vector3(21., 1.529 - .116 * pull, 27.533 + .053 * pull)
		_lens._place(rig, "rear", eye, aim, .617 + .369 * pull)
	rig.context = true
