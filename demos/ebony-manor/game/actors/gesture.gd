extends RefCounted
## 会客室三人的台词动作。放映与跟随从不调用这里。
## 在步态之后、视线求解之前叠加，头部仍能跟住谈话对象。
var _role: String
var _sk: Skeleton3D
var _torso: int
var _upper: int
var _elbow: int
var _case: int
var _incline := Vector3.ZERO
var _arm := Vector3.ZERO
var _incline_speed := Vector3.ZERO
var _arm_speed := Vector3.ZERO
var _bend := 0.
var _bend_speed := 0.


func _init(role: String, model: Node3D):
	_role = role
	_sk = model.find_children("*", "Skeleton3D", true, false)[0]
	var detective := role == "detective"
	_torso = _sk.find_bone("Spine" if detective else "Chest")
	_upper = _sk.find_bone("LSleeve" if detective else "ArmL")
	_elbow = _sk.find_bone("LCuff" if detective else "ElbowL")
	_case = _sk.find_bone("Case") if detective else -1


func reset():
	_incline = Vector3.ZERO
	_arm = Vector3.ZERO
	_incline_speed = Vector3.ZERO
	_arm_speed = Vector3.ZERO
	_bend = 0.
	_bend_speed = 0.


static func _beat(t: float, peak: float, hold: float, end: float) -> float:
	return smoothstep(0., peak, t) * (1. - smoothstep(hold, end, t))


func _turn(joint: int, angle: Vector3):
	var base := _sk.get_bone_pose_rotation(joint)
	_sk.set_bone_pose_rotation(joint, base * Quaternion.from_euler(angle))


func apply(active: bool, speaker: bool, line: String, t: float, duration: float, dt: float) -> void:
	# 试走暂停时侦探保留上一姿态，两位客人则根据同一时刻重算站姿。
	if dt <= 0. and _role == "detective":
		return
	var incline := Vector3.ZERO
	var arm := Vector3.ZERO
	var bend := 0.
	if active:
		var release := smoothstep(0., .36, duration - t)
		var phrase := _beat(t, .37, .79, 1.42) * release
		var reply := _beat(t - 1.16, .28, .64, 1.32) * release
		# 长句尾声再接一拍。只在第二拍结束后起势，按实际语言时长收手。
		var closing := smoothstep(3.75, 4.5, duration) * _beat(t - duration + 1.27, .34, .49, 1.17)
		reply += .46 * closing
		var pause := _beat(t - .44, .35, .53, 1.12) * release + .35 * closing
		var attentive := smoothstep(0., .39, t) * release
		match _role:
			"detective":
				if speaker:
					# 反问时先带起前臂，说到箱子时只向提箱一侧侧身。
					var lift := phrase + .59 * reply
					if line == "heavy":
						lift *= .34
					elif line == "rest":
						lift *= .81
					incline = Vector3(.044 * phrase, -.075 * lift, .031 * reply)
					if line == "heavy":
						incline += Vector3(.034, -.117, .095) * phrase
					arm = Vector3(-.221, -.18, .089) * lift
					bend = 1.157 * (_beat(t - .079, .328, .788, 1.33) * release + .53 * reply)
					if line == "heavy":
						bend *= .34
				else:
					incline = Vector3(.044 * pause + .013 * attentive, .025 * pause, -.016 * pause)
			"butler":
				# 盘、杯和右手共用胸骨。只绕局部竖轴转动，左手请客人选茶。
				if speaker:
					var offer := phrase + .41 * reply
					if line != "butler":
						offer = .36 * phrase + .81 * reply
					incline.y = .082 * offer - .052 * reply
					arm = Vector3(-.194, -.235, .096) * offer
					bend = 1.061 * offer
				else:
					incline.y = -.052 * pause
			"pianist":
				# 握着手袋的手腕随胸廓移动。三拍逐次减轻，到休止处收住。
				if speaker:
					var waltz := 0.
					if line in ["pianist", "rhythm", "finale"]:
						for k in 3:
							waltz += (1. - .21 * k) * _beat(t - .98 - .383 * k, .13, .167, .382)
					incline = Vector3(
						.058 * phrase + .036 * waltz * release - .027 * reply,
						-.116 * phrase + .087 * reply,
						.052 * phrase - .044 * reply
					)
				else:
					incline = Vector3(.057 * pause, .054 * attentive, .029 * pause)
	# 跳过台词、换人和离开时沿着上一帧的实际姿势回收，避免肘部跳变。
	# 临界阻尼保留换句时的角速度。躯干先转，肩随后，前臂最后到位。
	var torso_delta := _incline - incline
	var torso_response := _incline_speed + 26. * torso_delta
	var torso_decay := exp(-26. * dt)
	_incline = incline + (torso_delta + torso_response * dt) * torso_decay
	_incline_speed = (_incline_speed - 26. * torso_response * dt) * torso_decay
	var arm_delta := _arm - arm
	var arm_response := _arm_speed + 21. * arm_delta
	var arm_decay := exp(-21. * dt)
	_arm = arm + (arm_delta + arm_response * dt) * arm_decay
	_arm_speed = (_arm_speed - 21. * arm_response * dt) * arm_decay
	var offset := _bend - bend
	var response := _bend_speed + 16. * offset
	var decay := exp(-16. * dt)
	_bend = bend + (offset + response * dt) * decay
	_bend_speed = (_bend_speed - 16. * response * dt) * decay
	if _incline.length_squared() > .00000001:
		_turn(_torso, _incline)
		if _case >= 0:
			_turn(_case, Vector3(-_incline.x, 0., -_incline.z))
	if _arm.length_squared() > .00000001:
		_turn(_upper, _arm)
	if _bend > .0001:
		_turn(_elbow, Vector3(-_bend, 0., 0.))
