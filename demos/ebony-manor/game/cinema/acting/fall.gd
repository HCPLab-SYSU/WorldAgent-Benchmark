extends RefCounted
## 侧景失衡。使用原驱动的最终仰卧姿态，保持离场时的骨骼、模型与拾取范围。
const END := 1.45
const CONTACT := .95
var _rig: Skeleton3D
var _model: Node3D
var _root: int
var _chest: int
var _neck: int
var _arm: int
var _elbow: int
var _legs: Array[PackedInt32Array] = []
var _fallen: Transform3D
var _rotations: Array[Quaternion] = []
var _positions := PackedVector3Array()


func _init(driver) -> void:
	_rig = driver._sk
	_model = driver._model
	_root = _rig.find_bone("Pelvis")
	_chest = _rig.find_bone("Chest")
	_neck = _rig.find_bone("Neck")
	_arm = _rig.find_bone("ArmL")
	_elbow = _rig.find_bone("ElbowL")
	for side in ["L", "R"]:
		var leg := PackedInt32Array()
		for part in ["Thigh", "Knee", "Shoe", "Heel", "Toe"]:
			leg.append(_rig.find_bone(part + side))
		_legs.append(leg)
	# 仅在首次登台时采样一次。调用方紧接着按照当前时间摆回站姿。
	driver.apply({"status": "dead"}, 0.)
	_fallen = _model.transform
	for i in _rig.get_bone_count():
		_rotations.append(_rig.get_bone_pose_rotation(i))
		_positions.append(_rig.get_bone_pose_position(i))


func _flex(joint: int, angle: float) -> void:
	var rotation := _rig.get_bone_pose_rotation(joint)
	_rig.set_bone_pose_rotation(joint, rotation * Quaternion(Vector3.RIGHT, angle))


func _floor_height(basis: Basis) -> float:
	var low := INF
	for leg in _legs:
		for index in [leg[3], leg[4]]:
			low = minf(low, (basis * _rig.get_bone_global_pose(index).origin).y)
	return -low


func sample(t: float) -> void:
	if t <= 0. or t >= END:
		return
	var settle := smoothstep(.51, 1.28, t)
	var roll := pow(smoothstep(.09, CONTACT, t), 1.47)
	var flex := smoothstep(.0, .44, t) * (1. - smoothstep(.49, .97, t))
	var brace := smoothstep(.04, .28, t) * (1. - smoothstep(.58, 1.17, t))
	var collapse := smoothstep(.0, .88, t)
	var relax := smoothstep(.82, 1.19, t)
	for i in _rig.get_bone_count():
		var weight := settle if i == _neck or i == _arm or i == _elbow else collapse
		# 整矩阵插值再分解会让骨骼缩放累积浮点误差，倒放时须保持原比例。
		var rotation := _rig.get_bone_pose_rotation(i)
		if rotation != _rotations[i]:
			_rig.set_bone_pose_rotation(i, rotation.slerp(_rotations[i], weight))
		var position := _rig.get_bone_pose_position(i)
		if position != _positions[i]:
			_rig.set_bone_pose_position(i, position.lerp(_positions[i], weight))
	# 先屈膝、护住前胸，接着胸背和头部顺次着地。缝于衣袋的右臂不单独解算。
	_flex(_arm, -.64 * brace)
	_flex(_elbow, -.87 * brace)
	_flex(_chest, .171 * flex + .092 * brace)
	_flex(_neck, .19 * brace)
	for leg in _legs:
		_flex(leg[0], -.51 * flex)
		_flex(leg[1], 1.03 * flex)
		_flex(leg[2], -.52 * flex + .31 * flex * roll)
	var spin := Basis(Vector3.RIGHT, -PI * .5 * roll)
	var pivot := _rig.get_bone_global_pose(_root).origin
	var position := _model.transform * pivot
	position.z -= (.21 * flex + .056 * brace) * smoothstep(.17, .46, t)
	var origin := position - spin * pivot
	# 鞋跟先支撑身体，接近地面时将支点交给髋和肩胛，最后完全回到原模型坐标。
	var heel := _floor_height(spin) + .002 + .011 * roll
	var support := _fallen.origin.y - (spin * pivot).y
	origin.y = maxf(heel, support)
	origin.y += .018 * smoothstep(CONTACT, 1.035, t) * (1. - smoothstep(1.035, 1.19, t))
	origin = origin.lerp(_fallen.origin, relax)
	_model.transform = Transform3D(spin, origin)
