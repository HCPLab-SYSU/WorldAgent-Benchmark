extends RefCounted
## 费恩离席。只拍走廊这一侧，不进他的房间。脚步和门从同一段时间求值。
const Lens = preload("res://cinema/lens.gd")
const Marks = preload("res://cinema/blocking/marks.gd")
const Steps = preload("res://cinema/blocking/lunge.gd")
const Papers = preload("res://cinema/evidence/papers.gd")
const Workshop = preload("res://cinema/evidence/workshop.gd")
const ARRIVE := Vector3(21.055, .015, 27.303)
const INSIDE := Vector3(21.16, .006, 28.765)
const WALK := {"marks":[Vector3(21.055, .015, 23.17)], "slots":[ARRIVE]}
const ENTER := {"marks":[ARRIVE], "slots":[INSIDE]}
const CUE := {"shot":"enter", "speaker":"merchant", "action":"still"}
const TURN := .59
const PALM := Vector3(.245, .767, .145)
var _lens := Lens.new()
var _packet: Node3D
var _start := 0.


func conceal() -> void:
	if is_instance_valid(_packet):
		_packet.hide()


func compose(rig, cast, acting, _scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	if index not in [212, 213] or cut.shot != "view:merchant":
		return false
	_start = (float(cut.start) - (132. if index == 213 else 0.)) / 30.
	var t := seconds - _start
	cast.show()
	for id in cast.nodes:
		cast.nodes[id].visible = id == "merchant"
	var actor: Node3D = cast.nodes.merchant
	var driver = cast.drivers.merchant
	var motion := _walk(actor, t)
	var back := smoothstep(2.61, 3.59, t) * (1. - smoothstep(4.47, 5.26, t))
	var knob := smoothstep(4.64, 5.27, t) * (1. - smoothstep(6.37, 6.96, t))
	var home := smoothstep(7.81, 8.94, t)
	var glance := .02 + 2.03 * back + 2.69 * home
	var target := actor.position + Vector3.BACK.rotated(Vector3.UP, glance)
	target.y = 1.487 + .14 * back - .55 * knob - .29 * home
	acting.apply("merchant", {
		"seconds":seconds, "local":t + .4, "duration":11.5, "speech":0., "mouth":0.,
		"status":"active", "mood":"low", "action":"still", "target":target,
		"walk":motion.walk, "distance":motion.distance, "turn":motion.turn
	})
	Steps.plant(driver, motion)
	_protect(driver, t)
	cast.silhouettes.merchant.place(false, false)
	_camera(rig, actor.position, index, t)
	return true


func _walk(actor: Node3D, t: float) -> Dictionary:
	var motion: Dictionary
	if t < 6.7:
		motion = Marks.travel(WALK, CUE, actor, 0, t + .36, 4.54)
		var glance := smoothstep(2.56, 3.51, t)
		actor.rotation.y = TURN * glance
		motion.end_yaw = TURN
		motion.turn = .69 * sin(PI * glance)
	else:
		motion = Marks.travel(ENTER, CUE, actor, 0, (t - 6.7) / 1.24, 2.34)
		var ahead := smoothstep(6.7, 7.34, t)
		var turn := smoothstep(7.88, 8.79, t)
		motion.start_yaw = TURN
		motion.end_yaw = 1.81
		actor.rotation.y = lerpf(TURN, motion.heading, ahead) + (1.81 - motion.heading) * turn
		motion.turn = -.66 * sin(PI * ahead) + .83 * sin(PI * turn)
	return motion


# 现有双扇门按离门槛的距离开合。以手拉门的进度驱动开度，手离开时门仍留出肩宽。
func _depth(t: float) -> float:
	var pull := clampf((t - 5.77) / .87, 0., 1.) - clampf((t - 9.37) / 1.05, 0., 1.)
	return 1.9 - .563 * pull


func frame(base_frame: Dictionary, seconds: float) -> Dictionary:
	var result := base_frame.duplicate()
	var depth := _depth(seconds - _start)
	result.poses = {"merchant":{"x":21., "z":28. - depth, "status":"active"}}
	return result


func _protect(driver, t: float) -> void:
	var sk: Skeleton3D = driver._sk
	if not is_instance_valid(_packet):
		_packet = Node3D.new()
		_packet.name = "RecordSleeve"
		Papers.sleeve(Workshop.new(), _packet, false)
		sk.add_child(_packet)
		for mesh in _packet.find_children("*", "MeshInstance3D", true, false):
			mesh.set_layer_mask_value(8, true)
	_packet.show()
	var chest := sk.get_bone_global_pose(driver._chest)
	# 右手缝在衣袋里。把封套的右下角夹在这条胳膊与衣襟之间，左掌压住封口。
	var axis := Basis(Vector3.UP, -.59) * Basis(Vector3.RIGHT, PI * .5 - .095)
	_packet.transform = chest * Transform3D(axis.scaled(Vector3.ONE * .1), Vector3(-.094, .115, .223))
	var palm := chest * Vector3(-.115, .135, .309)
	var reach := smoothstep(4.92, 5.77, t) * (1. - smoothstep(6.64, 7.39, t))
	var shut := smoothstep(8.8, 9.37, t) * (1. - smoothstep(10.42, 10.92, t))
	var slide := (1. - smoothstep(.83, 1.9, _depth(t))) * .98206
	var grip := .267 if t > 8. else -.282 + .017 * smoothstep(.292, .52, slide)
	var knob := Vector3(21.101 + slide, 1.16, 28. + grip)
	var extend := reach + shut
	palm = palm.lerp(sk.to_local(knob), extend)
	palm += chest.basis * Vector3(.065, .04, .074) * sin(PI * extend)
	if t > 6.64:
		palm += chest.basis * axis.y * .115 * sin(PI * sqrt(extend))
	_arm(driver, chest, palm)


func _arm(driver, chest: Transform3D, palm: Vector3) -> void:
	var sk: Skeleton3D = driver._sk
	var arm: int = driver._arm[1]
	var elbow: int = driver._forearm[1]
	var shoulder := chest * sk.get_bone_rest(arm).origin
	var upper := sk.get_bone_rest(elbow).origin
	var lower := PALM - sk.get_bone_global_rest(elbow).origin
	var axis := shoulder.direction_to(palm)
	var reach := minf(shoulder.distance_to(palm), upper.length() + lower.length() - .0001)
	var along := (upper.length_squared() - lower.length_squared() + reach ** 2) / (2. * reach)
	var bend := (chest.basis * Vector3(.96, -.92, .39)).slide(axis).normalized()
	var joint := shoulder + axis * along + bend * sqrt(maxf(0., upper.length_squared() - along ** 2))
	var a := Quaternion(upper.normalized(), shoulder.direction_to(joint))
	var b := Quaternion(lower.normalized(), joint.direction_to(shoulder + axis * reach))
	sk.set_bone_pose_rotation(arm, chest.basis.get_rotation_quaternion().inverse() * a)
	sk.set_bone_pose_rotation(elbow, a.inverse() * b)


func _camera(rig, at: Vector3, index: int, t: float) -> void:
	rig.mode = "film"
	rig.eyes = false
	rig.close = false
	rig.subject = ""
	rig.prop = ""
	if index == 212:
		# 走廊尽头没有退路，摄影机先向后退，再让到一旁，接住他回望的侧脸。
		var shift := smoothstep(1.36, 3.69, t)
		var lead := maxf(0., 27.48 - at.z)
		var ease := maxf(0., .61 - absf(lead - 1.84))
		var eye := Vector3(21.57 + .45 * shift, 1.38 + .18 * shift, at.z + minf(1.84, lead) - ease * ease / 2.44)
		var aim := Vector3(21.01, 1.217 + .207 * shift, at.z - .117 * shift)
		_lens._place(rig, "rear", eye, aim, 1.36 - .49 * shift)
	else:
		var hold := smoothstep(5.35, 9.72, t)
		var eye := Vector3(22.01 - .54 * hold, 1.476, 25.33 + .26 * hold)
		var aim := Vector3(21.16, 1.168 - .107 * hold, 27.47 + .52 * hold)
		_lens._place(rig, "rear", eye, aim, 1.83 + .32 * hold)
	rig.context = true
