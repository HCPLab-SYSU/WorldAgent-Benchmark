extends RefCounted
## 睁眼时露西已在走近。罗伊只抬手示意。她顺着手势回头，撤手，再退回楼梯旁。
const Sets = preload("res://cinema/sets.gd")
const Marks = preload("res://cinema/blocking/marks.gd")
const Lunge = preload("res://cinema/blocking/lunge.gd")
# 东廊门洞 x=6.5、宽 2.14 米。指向靠近镜头这一侧的门框内沿。
const DOOR := Vector3(6.5, 1.42, .90)
const CASE := Vector3(.185, .012, -.386)
# 罗伊原外套左手中指尖，和袖口同绑在 LCuff。
const FINGER := Vector3(.299852, .746579, .017449)
const CLOSE := Vector3(-.044, 0., .052)
const FIRST_LOOK := Vector3(-.59, 1.41, .27)
# 空手裁片左手掌心相对于肘骨的偏移。
const PALM := Vector3(-.011, -.286, .046)


static func _steps(lucy: Node3D, progress: float) -> Dictionary:
	var path := {"marks":[Sets.SETS.hall.slots[2]], "slots":[CLOSE]}
	var cue := {"shot":"enter", "action":"look", "speaker":"maid"}
	return Marks.travel(path, cue, lucy, 0, progress * .54, .76)


static func position_maid(cast, index: int, local: float, motion: Array) -> void:
	if index not in [226, 227]:
		return
	# 退步仍面向罗伊，倒取前行步态，支撑脚由 Lunge.plant 钉在同一排落点上。
	var retreat := (local - 1.47) / 1.40 if index == 227 else 0.
	motion[2] = _steps(cast.nodes.maid, 1. - retreat)


static func _eyes(cast, t: float) -> Vector3:
	if t < .0001:
		return FIRST_LOOK
	var gait = cast.gait
	var rig: Skeleton3D = gait._sk
	var look := rig.global_transform * rig.get_bone_global_pose(gait._head) * Vector3(0., .149, .116)
	return FIRST_LOOK.lerp(look, smoothstep(0., .38, t))


# 手套整只绑在前臂。先使上臂往前送，再让肘到指尖的射线对准门或箱底。
static func _point(gait, target: Vector3, weight: float) -> void:
	var sk: Skeleton3D = gait._sk
	var arm: int = gait._l_shoulder
	var elbow: int = gait._l_forearm
	var from := sk.get_bone_global_pose(arm).origin
	var aim := sk.to_local(target)
	var upper := sk.get_bone_rest(elbow).origin
	var lower := FINGER - sk.get_bone_global_rest(elbow).origin
	var axis := from.direction_to(aim)
	var side := Vector3(-.34 if target == DOOR else .23, -.46, 0.).slide(axis)
	var bend := (axis + side).normalized()
	var lift := Quaternion(upper.normalized(), bend)
	var direction := (from + bend * upper.length()).direction_to(aim)
	var wrist := Quaternion(lower.normalized(), direction)
	var chest := sk.get_bone_global_pose(gait._spine).basis.get_rotation_quaternion()
	var rest := sk.get_bone_pose_rotation(arm)
	sk.set_bone_pose_rotation(arm, rest.slerp(chest.inverse() * lift, weight))
	rest = sk.get_bone_pose_rotation(elbow)
	sk.set_bone_pose_rotation(elbow, rest.slerp(lift.inverse() * wrist, weight))


static func _roy(cast, index: int, t: float) -> void:
	var gait = cast.gait
	var sk: Skeleton3D = gait._sk
	var target := DOOR
	var weight := 1.
	match index:
		227:
			weight = smoothstep(0., .35, t)
			_point(gait, DOOR, smoothstep(.02, .57, t) * (1. - smoothstep(1.40, 2.43, t)))
		232:
			# 等马丁说完「走远了」才肯将视线从门上移开。
			var eye := sk.to_global(sk.get_bone_global_pose(gait._head).origin + Vector3.UP * .128)
			target = eye + (DOOR - eye).slerp(CASE - eye, smoothstep(1.73, 2.87, t))
		234, 236:
			# 伤势和呼吸由 Injury 连续驱动。这里只叠加指向与视线。
			target = CASE
			if index == 234:
				var reach := smoothstep(.12, 1.08, t) * (1. - smoothstep(2.77, 4.21, t))
				_point(gait, CASE + Vector3(.05, .041, .07), reach)
			else:
				target = CASE.lerp(Vector3(.67, 1.69, .19), smoothstep(.52, 2.24, t))
				weight = 1. - smoothstep(3.1, 3.87, t)
		_:
			if index < 228 or index > 231:
				return
	var head := sk.get_bone_global_pose(gait._head)
	var axis := sk.to_local(target) - head.origin - Vector3.UP * .128
	var pitch := atan2(-axis.y, Vector2(axis.x, axis.z).length()) - .048
	var yaw := atan2(axis.x, axis.z) - .123
	var gaze := Quaternion.from_euler(Vector3(minf(.88, pitch), yaw, -.036))
	var chest := sk.get_bone_global_pose(gait._spine).basis.get_rotation_quaternion()
	var rest := sk.get_bone_pose_rotation(gait._head)
	sk.set_bone_pose_rotation(gait._head, rest.slerp(chest.inverse() * gaze, weight))
	cast.silhouettes.detective.place(false, false)


static func apply(cast, id: String, index: int, local: float) -> void:
	if id == "detective" and index >= 227 and index <= 236:
		_roy(cast, index, local)
		return
	if id != "maid" or index not in [225, 226, 227]:
		return
	var move := local if index == 227 else -1.
	var glance := smoothstep(.42, .97, move) * (1. - smoothstep(1.31, 2.04, move))
	var t := local if index != 227 else 3. + local
	var lean := smoothstep(-1.16, -.09, t) * (1. - smoothstep(1.15, 1.93, move))
	if lean <= 0.:
		return
	var body = cast.drivers.maid
	var sk: Skeleton3D = body._sk
	var torso := sk.get_bone_pose_rotation(body._chest)
	var shoulder := Quaternion.from_euler(Vector3(.345 + .036 * sin(3.7 * t), -.245 + 1.15 * glance, -.028))
	sk.set_bone_pose_rotation(body._chest, torso.slerp(shoulder, lean))
	var neck := sk.get_bone_global_pose(body._head)
	var target := sk.to_local(_eyes(cast, t)) - neck.origin - Vector3.UP * .129
	var tilt := atan2(-target.y, Vector2(target.x, target.z).length()) + .025
	var yaw := atan2(target.x, target.z) - .076
	var gaze := Quaternion.from_euler(Vector3(tilt, yaw, -.07 + .037 * sin(t * 2.6)))
	# 转到肩侧，脚还没动。颈部只承担躯干转向之外的部分。
	gaze = gaze.slerp(Quaternion.from_euler(Vector3(.04, 2.06, -.014)), glance)
	var parent := sk.get_bone_global_pose(body._chest).basis.get_rotation_quaternion()
	var head := sk.get_bone_pose_rotation(body._head)
	sk.set_bone_pose_rotation(body._head, head.slerp(parent.inverse() * gaze, lean))
	cast.silhouettes.maid.place(false, false)


# 袖口和空手裁片的上臂一起抬起，肩线内侧留给胸骨。
static func sleeve(data: Array, binds: Dictionary) -> void:
	var points: PackedVector3Array = data[Mesh.ARRAY_VERTEX]
	var bones: PackedInt32Array = data[Mesh.ARRAY_BONES]
	var weights: PackedFloat32Array = data[Mesh.ARRAY_WEIGHTS]
	for i in points.size():
		var p := points[i]
		if p.x < .113 or p.y < 1.099 or p.y > 1.364 or p.z > .086:
			continue
		var w := smoothstep(.113, .169, p.x) * (1. - smoothstep(1.224, 1.364, p.y))
		bones[4 * i] = binds.Chest
		bones[4 * i + 1] = binds.ArmL
		weights[4 * i] = 1. - w
		weights[4 * i + 1] = w
		weights[4 * i + 2] = 0.
		weights[4 * i + 3] = 0.
	data[Mesh.ARRAY_BONES] = bones
	data[Mesh.ARRAY_WEIGHTS] = weights


# 先由空手表演写入自然垂手，再沿肩、肘、掌两段原长求解。镜头里没有额外的手模型。
static func hands(cast, cut: Dictionary, seconds: float) -> void:
	if int(cut.scene) != 18 or not cast.nodes.has("detective"):
		return
	var t := seconds - float(cut.start) / 30.
	if cut.id == "05_030":
		# 只张一次嘴，没有音节。按本句片长收气，下一镜切黑。
		var u := clampf(t * 30. / float(cut.duration), 0., 1.)
		var breath := smoothstep(.26, .69, u) * (1. - smoothstep(.74, 1., u))
		var gait = cast.gait
		var neck: Quaternion = gait._sk.get_bone_pose_rotation(gait._head)
		gait._sk.set_bone_pose_rotation(gait._head, neck * Quaternion(Vector3.RIGHT, -.118 * breath))
		var eyes = cast.attention.detective
		eyes.closure = maxf(eyes.closure, .63 * smoothstep(.68, 1., u))
		cast.faces.detective.update(seconds, .52 * breath, "worried", eyes)
		return
	var move := -1.
	if cut.shot == "view:hall":
		t -= float(cut.duration) / 30.
	elif cut.id == "05_021":
		move = t
		t += 3.
	elif cut.id == "05_020":
		t = minf(3., t)
	else:
		return
	var weight := smoothstep(-1., -.13, t) * (1. - smoothstep(.85, 1.55, move))
	if weight <= 0.:
		return
	var body = cast.drivers.maid
	var sk: Skeleton3D = body._sk
	var arm: int = body._arm[1]
	var elbow: int = body._forearm[1]
	var shoulder := sk.get_bone_global_pose(arm).origin
	var upper := sk.get_bone_rest(elbow).origin
	var withdraw := smoothstep(.81, 1.49, move)
	var offset := Vector3(.19 + .026 * sin(3.1 * t), -.073 + .015 * sin(4.1 * t), .029)
	offset += Vector3(.195, -.26, .143) * withdraw
	var target := sk.to_local(_eyes(cast, t) + offset)
	var axis := shoulder.direction_to(target)
	var reach := clampf(shoulder.distance_to(target), .08, upper.length() + PALM.length() - .004)
	var along := (upper.length_squared() - PALM.length_squared() + reach * reach) / (2. * reach)
	var pole := Vector3(.21, -1., 0.).slide(axis).normalized()
	var bend := axis * along + pole * sqrt(maxf(0., upper.length_squared() - along * along))
	var lift := Quaternion(upper.normalized(), bend.normalized())
	var lower := (axis * reach - bend).normalized()
	var forearm := Quaternion(PALM.normalized(), lower)
	var parent := sk.get_bone_global_pose(body._chest).basis.get_rotation_quaternion()
	sk.set_bone_pose_rotation(arm, Quaternion.IDENTITY.slerp(parent.inverse() * lift, weight))
	var rest := sk.get_bone_pose_rotation(elbow)
	sk.set_bone_pose_rotation(elbow, rest.slerp(lift.inverse() * forearm, weight))


static func wake(lens, rig, cast, acting, scene: Dictionary, cut: Dictionary, seconds: float, u: float) -> void:
	var hall: Dictionary = Sets.SETS.hall
	var people := [cast.nodes.detective, cast.nodes.butler, cast.nodes.maid]
	var lucy: Node3D = people[2]
	people[0].position = hall.slots[0]
	people[1].position = hall.marks[1]
	var t := (u - 1.) * float(cut.duration) / 30.
	var motion := _steps(lucy, (t + 2.63) / 2.06)
	var sight := Marks.face(scene, hall, cut, {}, people, 2, motion, 0.)
	acting.apply("maid", {
		"seconds":seconds, "local":t - 5. / 30., "duration":3., "speech":0., "mouth":0.,
		"status":"active", "mood":"shock", "action":"flinch", "target":sight,
		"walk":motion.walk, "distance":motion.distance, "turn":motion.turn
	})
	Lunge.plant(cast.drivers.maid, motion)
	apply(cast, "maid", 225, t)
	var lift := smoothstep(.12, .90, u)
	var eye := Vector3(-.711, .552 + .825 * lift, .278 + .047 * sin(TAU * u) * (1. - lift))
	var aim := lucy.position + Vector3(-.095 - .12 * lift, .81 + .585 * lift, .108)
	var focus := .3 + .7 * smoothstep(.4, .9, u)
	lens._place(rig, "hall", eye, eye.lerp(aim, focus), (1.36 - .71 * lift) * focus)


static func compose(lens, rig, _cast, index: int, local: float) -> bool:
	if index not in [226, 227, 232, 234, 236, 237]:
		return false
	rig.mode = "film"
	rig.eyes = false
	rig.close = false
	rig.subject = ""
	rig.prop = ""
	match index:
		226:
			lens._place(rig, "hall", Vector3(-.672, 1.44, 2.04), Vector3(-.449, 1.343, .196), .82)
		227:
			var release := smoothstep(.93, 2.68, local)
			var aim := Vector3(-.404 - .11 * release, 1.29 + .072 * release, .26)
			lens._place(rig, "hall", Vector3(-.05, 1.544, 2.68), aim, 1.14)
		232, 234, 236:
			# 在同一侧看手、箱沿和两张脸。抽手后才跟着马丁抬高视线。
			var rise := smoothstep(.72, 2.5, local) if index == 236 else 0.
			var aim := Vector3(-.092, .851 + .51 * rise, -.057)
			lens._place(rig, "hall", Vector3(-.39, 1.724 + .13 * rise, 3.15), aim, 2.03 - .74 * rise)
		237:
			lens._place(rig, "hall", Vector3(.55, 1.696, 1.96), Vector3(-.733, 1.572, .32), .65)
	return true
