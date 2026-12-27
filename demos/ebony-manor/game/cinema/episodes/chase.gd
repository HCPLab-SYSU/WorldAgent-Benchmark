extends Node3D
## 最后三镜共用一条时间连续的路。镜头换向不重开步态，跑出画框后也不在路上刹车。
const Plant = preload("res://cinema/blocking/lunge.gd")
const Routes = preload("res://world/routes.gd")
const Walk = preload("res://explore/promenade.gd")
const WRITER := "writer"
const EXIT := 40.61
const START := Vector2(-.57, 12.24)
const RAMP := .8
const SPEED := 2.18
const STEP := .659
static var _snow: Walk.Field

var tracks := preload("chase/prints.gd").new()
var _visibility := {}
var _writer: Node3D
var _entrance: Transform3D
var _model: Transform3D
var _skeleton: Skeleton3D
var _pose: Array[Transform3D] = []


func _ready():
	add_child(tracks)
	hide()


func conceal():
	for node in _visibility:
		if is_instance_valid(node):
			node.visible = _visibility[node]
	_visibility.clear()
	if is_instance_valid(_writer):
		_writer.transform = _entrance
		_writer.get_child(0).transform = _model
		for bone in _pose.size():
			_skeleton.set_bone_pose(bone, _pose[bone])
	_pose.clear()
	_skeleton = null
	_writer = null
	hide()


func compose(rig, cast, acting, scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	if index < 408 or index > 410 or int(cut.scene) != 36:
		return false
	# 场次沿用 WH，哈特留在门内。只借科尔的走位，不碰哈特的衣服和骨架。
	if _visibility.is_empty():
		_visibility[cast] = cast.visible
		for node in cast.nodes.values():
			_visibility[node] = node.visible
		_writer = cast.nodes[WRITER]
		_entrance = _writer.transform
		_model = _writer.get_child(0).transform
		_visibility[_writer.get_child(0)] = _writer.get_child(0).visible
		_skeleton = cast.attention[WRITER]._sk
		for bone in _skeleton.get_bone_count():
			_pose.append(_skeleton.get_bone_pose(bone))
	show()
	var t := seconds - float(scene.start) / 30.
	var local := seconds - float(cut.start) / 30.
	_camera(rig, index, local, float(cut.duration) / 30.)
	var lead := _run(t)
	# 书脊、衣摆与后脚完全离开画框后，才一并停掉模型和脚步声。
	for role in cast.nodes:
		cast.nodes[role].visible = role == WRITER and lead.position.z < EXIT
	cast.visible = _writer.visible
	_act(cast, acting, lead, t, seconds)
	if tracks.contacts.is_empty() and rig.stage:
		tracks.prepare(rig.stage)
		_score(acting._writer)
	tracks.project(t)
	return true


func _score(driver):
	# 脚跟落下时，Plant 的迈步相位恰为整数，支撑脚比重心前出半步。
	# 到铺石末端已达匀速，反求落脚时间即可直接跳到任意一帧。
	for n in range(31, 46):
		var tick: float = .5 * RAMP + (float(n) - .5) * STEP / SPEED
		var pose := _run(tick)
		if pose.position.z >= EXIT:
			break
		var leg = driver._legs[(n - 1) % 2]
		var basis := Basis(Vector3.UP, pose.heading)
		var sole: Vector3 = (leg._ankle - driver._mark) * driver._scale + Vector3.BACK * .5 * STEP
		tracks.stamp(WRITER, tick, pose.position + basis * sole, basis, leg, n)


static func _floor(x: float, z: float) -> float:
	if z < 32.:
		return .003
	if not _snow:
		var file := FileAccess.open(Walk.DATA, FileAccess.READ)
		# 与步行共用地形采样，不让近景脚掌在车道转弯处没入雪堤。
		Walk.Field.new(file)
		Walk.Field.new(file)
		_snow = Walk.Field.new(file)
		file.close()
	return maxf(.003, _snow.sample(Vector2(x, z)))


static func _run(t: float) -> Dictionary:
	var age := maxf(0., t)
	var u := clampf(age / RAMP, 0., 1.)
	var pace := smoothstep(0., 1., u)
	# 积分平滑起步曲线，达到目标速度后一直保持到出画。
	var distance: float = SPEED * (RAMP * u * u * u * (1. - .5 * u) + maxf(age - RAMP, 0.))
	var z: float = START.y + distance
	# 与庭园车道的弯道中心线一致。
	var q := clampf((z - 34.) / 18., 0., 1.)
	var x: float = START.x - 4. * smoothstep(0., 1., q)
	var yaw := atan(-24. * q * (1. - q) / 18.)
	var phase: float = distance / STEP + .5
	if phase < 1.:
		phase = 2. * phase - 1.
	var stride: Vector2 = Routes.GAIT[WRITER]
	return {
		"position":Vector3(x, _floor(x, z), z), "heading":yaw, "phase":phase,
		"walk":pace, "distance":(.5 * phase - stride.x / TAU) * stride.y,
		"run":true, "u":distance / (64. * STEP), "progress":distance / (64. * STEP),
		"steps":65, "length":64. * STEP
	}


func _act(cast, acting, run: Dictionary, t: float, seconds: float):
	_writer.position = run.position
	_writer.rotation.y = run.heading
	# 越过门槛才回望，肩膀比眼睛晚半拍收回，脚下始终不停。
	var glance := smoothstep(1.53, 1.87, t) * (1. - smoothstep(2.05, 2.49, t))
	var brace := smoothstep(1.63, 1.98, t) * (1. - smoothstep(2.17, 2.76, t))
	var target := _writer.position + Vector3.UP * 1.49 + _writer.basis.z.rotated(Vector3.UP, 1.15 * glance) * 3.
	acting.apply(WRITER, {
		"seconds":seconds, "local":t, "duration":17., "action":"still", "speech":0., "mouth":0.,
		"status":"fleeing", "mood":"afraid",
		"target":target, "walk":run.walk, "turn":run.heading * .37, "distance":run.distance
	})
	_dash(acting._writer, run, brace)
	Plant.plant(acting._writer, run)
	cast.silhouettes[WRITER].place(false, false)


static func _dash(driver, run: Dictionary, brace: float):
	var sk: Skeleton3D = driver._sk
	var pace: float = run.walk
	var cycle: float = run.phase * PI
	var swing := cos(cycle - .18)
	var compression := .5 + .5 * cos(2. * cycle - .51)
	# 肩线与落地腿反向。蹬地时压低上身，颈部反向补偿以保持视线。
	var lean := .141 + .045 * compression
	var upper := Vector3(lean, .106 * swing + .121 * brace, .029 * sin(cycle))
	sk.set_bone_pose_rotation(driver._chest, sk.get_bone_pose_rotation(driver._chest) * Quaternion.from_euler(upper * pace))
	var level := Vector3(-lean * .67, -.081 * swing, -.024 * sin(cycle))
	sk.set_bone_pose_rotation(driver._head, sk.get_bone_pose_rotation(driver._head) * Quaternion.from_euler(level * pace))
	# 科尔左手夹着手稿，右臂大幅摆动。回望时把手稿朝胸前收紧。
	var right := Vector3(.137 - .642 * swing, -.152, -.125)
	var left := Vector3(.149 + (.265 - .16 * brace) * swing, .073, .122)
	sk.set_bone_pose_rotation(driver._arm[0], Quaternion.from_euler(right * pace))
	sk.set_bone_pose_rotation(driver._arm[1], Quaternion.from_euler(left * pace))
	sk.set_bone_pose_rotation(driver._forearm[0], Quaternion(Vector3.RIGHT, (-1.11 - .16 * cos(cycle - .45)) * pace))
	sk.set_bone_pose_rotation(driver._forearm[1], Quaternion(Vector3.RIGHT, (-.74 - .21 * brace) * pace))


static func _camera(rig, index: int, local: float, duration: float):
	var eye: Vector3
	var aim: Vector3
	var fov: float
	var u := clampf(local / duration, 0., 1.)
	var ease := smoothstep(0., 1., u)
	if index == 408:
		# 从第一步蹬地抬到脸，刚好看清他跨过门槛后那一眼。
		var leader: Vector3 = _run(local).position
		var rise := smoothstep(.32, 1.45, local)
		eye = Vector3(.16 - .39 * ease, .38 + .93 * rise - .31 * ease, leader.z + 4.63 - .61 * ease)
		aim = Vector3(lerpf(leader.x, -.158, rise), .38 + .61 * rise, leader.z - .52)
		fov = 16. + 18. * rise
	elif index == 409:
		# 切到背后，镜头放慢，科尔独自跑进远景。
		eye = Vector3(.09 - .32 * ease, 1.12 + .93 * ease, 13.68 + 16.1 * u - 4.9 * u * u)
		aim = Vector3(-.108 - .29 * ease, .64 + .42 * ease, 19.32 + 17.33 * u)
		fov = 44. - 9. * ease
	else:
		# 弯道留在原位，等脚步远去才俯向唯一一串鞋印。最后近一秒不动。
		var trace := smoothstep(1.56, 3.14, local)
		eye = Vector3(-4.35, 1.08 + .31 * trace, 35.5)
		aim = Vector3(.14 - .94 * trace, .93 - .79 * trace, 36.79)
		fov = 43.
	var back := eye - aim
	var size: Vector2 = rig.lens.get_viewport().get_visible_rect().size
	var span := tan(deg_to_rad(fov * .5)) * (16. / 9.) * size.y / size.x
	rig.mode = "film"
	rig.eyes = false
	rig.close = false
	rig.subject = ""
	rig.prop = ""
	rig.place("gate", aim, rad_to_deg(atan2(back.x, back.z)), rad_to_deg(asin(back.normalized().y)),
		rad_to_deg(2. * atan(span)), back.length())
