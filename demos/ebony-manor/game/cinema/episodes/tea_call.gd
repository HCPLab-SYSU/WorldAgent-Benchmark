extends RefCounted
## 西廊的三次叩门。声音来自门的另一侧，镜头始终留在马丁这一边。
const Lens = preload("res://cinema/lens.gd")
const Steps = preload("res://cinema/blocking/lunge.gd")
const Marks = preload("res://cinema/blocking/marks.gd")
const STOP := Vector3(-8.965, .015, .024)
const TURN := .52
const REPLY := 5.6
const HITS := [.04, .32, .96]
static var _lens := Lens.new()


static func compose(rig, cast, acting, _scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	if index not in [10, 12, 13, 57, 383]:
		return false
	var t := seconds - float(cut.start) / 30.
	var u := smoothstep(0., float(cut.duration) / 30., t)
	var actor: Node3D = cast.nodes.butler
	cast.show()
	for id in cast.nodes:
		cast.nodes[id].visible = id == "butler"
	var driver = cast.drivers.butler
	var listening := index in [12, 13]
	# 以拟音起点和门内第一句的起点为两段表演的零点，回忆重用同一次抬脚。
	var beat := t - float(cut.offset) / 30.
	var reply := REPLY + t if index == 13 else t * REPLY * 30. / float(cut.duration)
	var motion := _walk(actor, listening, reply if listening else beat)
	var glance := _look(reply) if listening else Vector2(.67 * smoothstep(-1.26, -.58, beat), 1.29)
	var sight := Vector3.FORWARD.rotated(Vector3.UP, glance.x)
	var target := actor.position + sight
	target.y = glance.y
	acting.apply("butler", {
		"seconds":seconds, "local":reply + .6 if listening else beat + 2.,
		"duration":9., "speech":0., "mouth":0., "status":"active",
		"mood":"think" if listening else "calm", "action":"still",
		"walk":motion.walk, "distance":motion.distance, "turn":motion.turn, "target":target
	})
	Steps.plant(driver, motion)
	var sk: Skeleton3D = driver._sk
	# 先把重心交给支撑脚。收脚后压住呼吸和肩线，直到隔门的嘱咐说完。
	var hold := 1. - smoothstep(REPLY, REPLY + .22, reply) if listening else smoothstep(-.53, -.4, beat)
	if hold > 0.:
		_steady(driver, hold)
	if listening:
		# 听见自己的名字才侧耳。第二句话落下，垂眼确认托盘，再把视线送回走廊。
		var listen := smoothstep(.36, 1.03, reply) * (1. - smoothstep(3.45, 4.75, reply))
		var neck: int = driver._head
		sk.set_bone_pose_rotation(neck, sk.get_bone_pose_rotation(neck) * Quaternion(Vector3.BACK, -.12 * listen))
	elif beat >= -.4 and beat < 1.58:
		_knock(driver, beat)
	# 肩和肘的相对角取自左手套、盘沿的绑定点，右手与茶盘原本就共用胸骨。
	sk.set_bone_pose_rotation(driver._arm[1], Quaternion.from_euler(Vector3(-.9672, .0238, -.4449)))
	sk.set_bone_pose_rotation(driver._forearm[1], Quaternion.from_euler(Vector3(-.535, -.835, -.658)))
	cast.silhouettes.butler.place(false, false)
	_frame(rig, index, u, actor.position)
	return true


static func _look(t: float) -> Vector2:
	var answer := smoothstep(.36, .79, t)
	var down := smoothstep(1.54, 2.31, t) * (1. - smoothstep(2.64, 3.48, t))
	var leave := smoothstep(REPLY - .44, REPLY + .61, t)
	var yaw := lerpf(1.12 + .19 * answer - 1.68 * down, .035, leave)
	return Vector2(yaw, 1.48 + .21 * answer - .77 * down - .31 * sin(PI * leave))


static func _walk(actor: Node3D, listening: bool, time: float) -> Dictionary:
	# 入镜时已在行走，停在右脚；茶具插镜间转向门扇。离开时先松肩，外脚迈开。
	var start := STOP if listening else STOP + Vector3.BACK * 1.055
	var end := STOP + Vector3.FORWARD * 2.15 if listening else STOP
	var span := 2.37 if listening else 1.35
	var elapsed := time - REPLY - .24 if listening else time + 1.75
	var setup := {"marks":[start], "slots":[end]}
	var cue := {"action":"still", "shot":"enter", "speaker":"butler"}
	# 沿用交谈场面的半步起停和落脚相位。
	var motion := Marks.travel(setup, cue, actor, 0, elapsed, span + .22)
	actor.rotation.y = PI
	if listening:
		var turn := smoothstep(REPLY + .24, REPLY + 1.06, time)
		actor.rotation.y += TURN * (1. - turn)
		motion.start_yaw = PI + TURN
		motion.turn = -.57 * sin(PI * turn)
	return motion


static func _steady(driver, hold: float) -> void:
	var sk: Skeleton3D = driver._sk
	var pelvis := sk.get_bone_global_pose(driver._pelvis)
	pelvis.origin = pelvis.origin.lerp(driver._rest, hold)
	pelvis.basis = pelvis.basis.slerp(Basis.IDENTITY, hold)
	sk.set_bone_pose_position(driver._pelvis, pelvis.origin)
	sk.set_bone_pose_rotation(driver._pelvis, pelvis.basis.get_rotation_quaternion())
	var yaw := sk.get_bone_global_pose(driver._chest).basis.get_euler().y
	var level := Quaternion(Vector3.UP, lerpf(yaw, -.021, hold))
	sk.set_bone_pose_rotation(driver._chest, pelvis.basis.get_rotation_quaternion().inverse() * level)
	for leg in driver._legs:
		leg.moving(pelvis, 0., 0.)


static func _knock(driver, t: float) -> void:
	# 与 score/foley.py 同步。第二下只弹开半程，长停顿后第三下压住门板再落地。
	var raised := smoothstep(-.4, -.06, t) * (1. - smoothstep(1.13, 1.58, t))
	var reach := smoothstep(-.112, HITS[0], t) - .62 * smoothstep(HITS[0], .18, t)
	reach += .62 * smoothstep(.18, HITS[1], t) - smoothstep(HITS[1], .54, t)
	reach += smoothstep(.73, HITS[2], t) - smoothstep(HITS[2] + .085, 1.32, t)
	var sk: Skeleton3D = driver._sk
	var pelvis := sk.get_bone_global_pose(driver._pelvis)
	pelvis.origin += Vector3(-.096, -.008, -.015) * raised
	sk.set_bone_pose_position(driver._pelvis, pelvis.origin)
	driver._legs[0].moving(pelvis, 0., 0.)
	var leg = driver._legs[1]
	# 门下部嵌板表面位于 x = -9.411；斜抬时靴跟在踝点以西约十厘米。
	var goal := Vector3(-9.169 - .1389 * reach, .308 + .021 * reach, .321 + .065 * reach)
	var ankle: Vector3 = leg._ankle.lerp(driver._mark + (goal - STOP).rotated(Vector3.UP, PI) / driver._scale, raised)
	var hip: Vector3 = pelvis * leg._hip_offset
	var axis := hip.direction_to(ankle)
	var length := hip.distance_to(ankle)
	var along: float = (leg._upper ** 2 - leg._lower ** 2 + length ** 2) / (2. * length)
	var bend := Vector3(.095 - .49 * raised, 0., 1.).slide(axis).normalized()
	var knee := hip + axis * along + bend * sqrt(maxf(0., leg._upper ** 2 - along ** 2))
	var thigh := Quaternion(leg._thigh_axis, hip.direction_to(knee))
	var calf := Quaternion(leg._calf_axis, knee.direction_to(ankle))
	var shoe := Quaternion.from_euler(Vector3(.43, -1., 0.) * raised)
	sk.set_bone_pose_rotation(leg._thigh, pelvis.basis.get_rotation_quaternion().inverse() * thigh)
	sk.set_bone_pose_rotation(leg._knee, thigh.inverse() * calf)
	sk.set_bone_pose_rotation(leg._shoe, calf.inverse() * shoe)
	sk.set_bone_pose_position(leg._shoe, calf.inverse() * (ankle - knee))


static func _frame(rig, index: int, u: float, at: Vector3) -> void:
	rig.mode = "film"
	rig.eyes = false
	rig.close = false
	rig.subject = ""
	rig.prop = ""
	var eye: Vector3
	var aim: Vector3
	var height: float
	match index:
		10:
			# 先听到叩门声，只让观众看见双手端着的茶。第二章再补上鞋跟的近景。
			eye = Vector3(-6.94 - .28 * u, 1.59 + .06 * u, 1.18 + .54 * at.z)
			aim = Vector3(-9.01, 1.40 - .046 * u, at.z - .15)
			height = 1.34 - .24 * u
		12:
			eye = Vector3(-8.41 - .33 * u, 1.657, -1.61 + .33 * u)
			aim = Vector3(-9.144, 1.528 + .092 * u, -.051)
			height = .846 - .257 * u
		13:
			eye = Vector3(-7.19, 1.36, 1.52 - .185 * u)
			aim = Vector3(-9.03, 1.113, -.047 + .043 * at.z)
			height = 1.92 + .29 * u
		57:
			eye = Vector3(-8.567 - .17 * u, .284, 1.33 - .16 * u)
			aim = Vector3(-9.181, .26, .298)
			height = .682 - .132 * u
		383:
			eye = Vector3(-8.788, .47 - .17 * u, 1.48 - .26 * u)
			aim = Vector3(-9.263, .264, .314)
			height = .48 + .23 * u
	_lens._place(rig, "west", eye, aim, height)
