extends RefCounted
## 父节点维护走位、朝向与房间可见性。肢体姿势只依赖当前帧和记录时刻。
const Leg = preload("leg.gd")
const Routes = preload("res://world/routes.gd")
# 前倾、袖摆幅度、视线转角和角色节拍偏移。
const MANNER := {
	"butler": Vector4(.008,.39,.183,1.033), "cook": Vector4(.05,.54,.22,2.41),
	"doctor": Vector4(.016,0,.194,3.6), "gardener": Vector4(.09,.35,.264,5.09),
	"hunter": Vector4(.067,0,.239,1.86), "maid": Vector4(.015,0,.242,6.7),
	"merchant": Vector4(-.027,.251,.218,.44), "nurse": Vector4(.024,.59,.207,4.083),
	"old_lady": Vector4(.044,0,.195,7.31), "pianist": Vector4(-.012,0,.153,.937),
	"writer": Vector4(.01,.855,.235,3.1), "host": Vector4(0,0,0,0),
}
# 站姿偏重一侧、肩线转角、步行时的上身幅度、摆臂滞后相位。
# 正 X 为角色左侧。执物侧的肩部约束由服装绑定决定。
const BALANCE := {
	"butler": Vector4(.38, -.021, .34, .15),
	"cook": Vector4(.33, .083, .65, .24),
	"doctor": Vector4(-.43, -.086, .69, .21),
	"gardener": Vector4(.42, .058, 1.13, .34),
	"hunter": Vector4(-.48, .107, 1.04, .22),
	"maid": Vector4(-.16, -.042, .45, .20),
	"merchant": Vector4(-.56, -.125, .87, .40),
	"nurse": Vector4(.19, .033, .75, .12),
	"old_lady": Vector4.ZERO,
	"pianist": Vector4(.41, .108, .53, .18),
	"writer": Vector4(-.36, -.056, .96, .19),
	"host": Vector4.ZERO,
}

var _role: String
var _model: Node3D
var _sk: Skeleton3D
var _pelvis: int
var _chest: int
var _head: int
var _legs: Array[Leg] = []
var _arm: Array[int] = []
var _forearm: Array[int] = []
var _mark: Vector3
var _rest: Vector3
var _height: float
var _scale := 1.
var _posture: Vector4
var _gown: bool
var _attack := -1.


func _init(id: String, model: Node3D) -> void:
	_role = id
	_model = model
	_posture = MANNER[id]
	var skeletons := model.find_children("*", "Skeleton3D", true, false)
	if skeletons.size() != 1:
		push_error("Missing company rig: " + id)
		return
	_sk = skeletons[0] as Skeleton3D
	_pelvis = _sk.find_bone("Pelvis")
	_chest = _sk.find_bone("Chest")
	_head = _sk.find_bone("Neck")
	_rest = _sk.get_bone_global_rest(_pelvis).origin
	var chest := _sk.get_bone_global_rest(_chest).origin
	_height = (chest.y - _rest.y)/(.60-.515)
	_mark = _rest - Vector3.UP * (_height*.515)
	if id == "pianist":
		_scale = 1.752/_height
		_fit_petticoat(model)
	elif id == "butler":
		_scale = 1.856/_height
	_gown = id in ["pianist", "maid", "old_lady", "nurse", "cook"]
	var knee_length := id in ["doctor", "maid", "nurse", "cook", "gardener"]
	var length: float = Routes.GAIT[id].y / _scale
	for side in ["R", "L"]:
		_legs.append(Leg.new(_sk, side, _height, length, _gown, knee_length, id == "butler"))
		_arm.append(_sk.find_bone("Arm"+side))
		_forearm.append(_sk.find_bone("Elbow"+side))
	_standing()


# 原舞裙由旋转曲面生成，导出器把最低一圈也封成了实心圆盘，抬脚会切过鞋面。
# 将这层内衬接到膝上，仍与裙身共边并封住视线。原裙摆、滚边、骨权均不动。
static func _fit_petticoat(model: Node3D) -> void:
	const RING := 120
	const LINING := 15 * RING
	for node in model.find_children("skirt*", "MeshInstance3D", true, false):
		var cloth := node as MeshInstance3D
		var source := cloth.mesh
		if not source or source.get_surface_count() != 1 or source.get_blend_shape_count() != 0:
			continue
		var material := source.surface_get_material(0)
		if not material or material.resource_name != "Ruby satin":
			continue
		var arrays := source.surface_get_arrays(0)
		var points: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
		var indices: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
		if points.size() != 37 * RING:
			return
		# 仅对原版的 120 针裙身生效。核对两圈位置，避免对重排过的模型误改。
		for i in RING:
			var upper := points[i + LINING]
			if points[i].y > .11 or upper.y < .58 or upper.y > .61:
				return
		var count := 0
		for i in range(0, indices.size(), 3):
			if indices[i] < RING and indices[i+1] < RING and indices[i+2] < RING:
				for j in range(i, i + 3):
					indices[j] += LINING
				count += 1
		if count != RING - 2:
			return
		arrays[Mesh.ARRAY_INDEX] = indices
		var fitted := ArrayMesh.new()
		fitted.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
		fitted.surface_set_material(0, material)
		var previous := cloth.get_surface_override_material(0)
		cloth.mesh = fitted
		if previous:
			cloth.set_surface_override_material(0, previous)
		return


func set_attack_time(seconds: float) -> void:
	_attack = seconds


func _standing() -> void:
	_model.transform = Transform3D(Basis.IDENTITY.scaled(Vector3.ONE*_scale), -_mark*_scale)


func apply(pose: Dictionary, seconds: float) -> void:
	if not is_instance_valid(_sk):
		return
	_model.visible = pose.get("status", "active") != "out"
	# 商人的记录在死亡后生命值仍可能为正，主人从开场起就保持倒地。
	if pose.get("status", "active") == "dead":
		_fallen()
		return
	_standing()
	var q := float(pose.get("phase", 0.))
	var walk := smoothstep(0., 1., float(pose.get("walk", 0.)))
	var accel := float(pose.get("accel", 0.))
	var turn := clampf(float(pose.get("turn", 0.)) / 1.35, -1., 1.)
	var rush: bool = pose.get("status", "") in ["hunting", "fleeing"]
	var beat := seconds / 470. * (1. + .021 * _posture.w) + _posture.w
	var breath := sin(beat * 1.762)
	var slow := sin(beat * .499)
	var sway := walk * sin(q)
	var twist := walk * cos(q)
	var idle := 1. - walk
	var manner: Vector4 = BALANCE[_role]
	var rocking := manner.z
	var elapsed := seconds - _attack if _role == "writer" and _attack >= 0. else -INF
	# 进入既有的对峙走位后收起闲姿。出手、格挡和回落都只由当前时刻求值。
	var focus := smoothstep(-460., -102., elapsed) * (1. - smoothstep(281., 570., elapsed))
	var rest := idle * (1. - focus) * sin(.656 * beat + .472 * sin(.951 * beat))
	var support := idle * (1. - focus) * manner.x + .57 * rocking * rest
	var pivot := turn * idle * (1. - focus)
	# 迈步由路程驱动，原地换脚由朝向驱动。角色之间错开起脚侧，正负 π 交界保持连续。
	var pivot_cycle := (float(pose.get("yaw", 0.)) * Leg.TURN_CYCLES + _posture.w) / TAU
	var pivot_weight := smoothstep(0., .81, absf(turn)) * idle * idle * (1. - focus)
	var transfer := pivot_weight * sin(TAU * pivot_cycle)
	support = support * (1. - pivot_weight) + .87 * transfer
	var pos := _rest
	# 侧向重心压在当前支撑腿上。加速前屈，刹停屈膝。
	pos.x += _height * (.014 * sway + .017 * support + .006 * turn * walk)
	pos.y -= _height * walk * ((.0095 + .004 * cos(2. * q)) if _gown else (.0185 + .008 * cos(2. * q)))
	pos.y -= _height * (.003 * absf(support) + .005 * absf(pivot) + .007 * absf(accel))
	pos.z += _height * (.013 * accel + .004 * walk)
	var hip_angle := Vector3(0., -.078 * twist - .042 * pivot, .033 * sway + .025 * support)
	# 左脚伸出时同侧髋在前，右肩先行，前臂随后跟上。抱持物品的角色缩小摆幅。
	var trunk := Vector3(
		.008 * breath + .65 * _posture.x + walk * (.108 if rush else .04),
		(.078 + .093 * rocking) * twist + .021 * idle * slow,
		-.073 * rocking * sway - .053 * support)
	trunk += Vector3(.031, .062, -.022) * rest * rocking
	trunk.y += manner.y * idle * (1. - focus) + (.087 + .114 * rocking) * turn
	trunk.x += (.041 + .046 * rocking) * accel
	trunk.z -= rocking * (.052 * walk + .02) * turn
	if pose.get("status", "") == "fleeing":
		trunk.x += .065 * walk
		trunk.z += .023 * sway
	var gaze := Vector3(.009 * breath + .036 * sin(.72 * beat) + _posture.x * .5,
		idle * _posture.z * (.65 * sin(beat * .928) + .35 * cos(beat * .321)) - .059 * twist,
		.025 * sway + .026 * idle * cos(beat * .75))
	var tension := 0.
	var strike := 0.
	if elapsed >= 0. and elapsed < 320.:
		# 先压低重心蓄力，再由髋带肩前送，前臂最后伸直。回收时肘先松、重心后复位。
		tension = smoothstep(0., 36., elapsed) * (1. - smoothstep(116., 292., elapsed))
		strike = smoothstep(18., 68., elapsed) * (1. - smoothstep(90., 221., elapsed))
		var drive := smoothstep(9., 55., elapsed) * (1. - smoothstep(91., 243., elapsed))
		var settle := smoothstep(99., 174., elapsed) * (1. - smoothstep(184., 320., elapsed))
		pos += Vector3(.027 * drive - .013 * tension, -.021 * tension - .012 * settle,
			.067 * drive - .013 * tension)
		hip_angle.y += .093 * drive - .035 * tension
		trunk.x += .25 * drive - .036 * tension + .054 * settle
		trunk.y += .288 * drive - .067 * tension - .044 * settle
		trunk.z += .03 * tension - .058 * drive
		gaze.y -= .174 * strike
		gaze.x += .04 * tension - .102 * strike
	var hip := Quaternion.from_euler(hip_angle)
	var chest := Quaternion.from_euler(trunk)
	if _role == "butler":
		# 托盘、杯子和右手同绑胸骨。在父骨局部空间抵消骨盆俯仰与侧倾，只保留水平转向。
		var yaw := -.031 * twist + .068 * turn + .014 * rest + manner.y * idle
		chest = hip.inverse() * Quaternion(Vector3.UP, yaw)
	_sk.set_bone_pose_position(_pelvis, pos)
	_sk.set_bone_pose_rotation(_pelvis, hip)
	_sk.set_bone_pose_rotation(_chest, chest)
	_sk.set_bone_pose_rotation(_head, Quaternion.from_euler(gaze))
	var pelvis := Transform3D(Basis(hip), pos)
	var swing := walk * cos(q - manner.w)
	var follow := walk * cos(q - manner.w - .39)
	for k in 2:
		var side := -1. if k == 0 else 1.
		var band := _posture.y * (1.26 if rush else 1.)
		if k == 0 and _role in ["merchant", "butler", "cook"]:
			band = 0.
		if k == 0 and _role == "gardener":
			band *= .57
		if k == 1 and _role == "writer":
			band = .089
		var shoulder := Vector3(
			.053 * walk + .365 * side * swing + .009 * breath + .097 * rest * side,
			-.094 * turn,
			side * (.049 * walk + .009 * slow + .044 * absf(rest) + .057 * absf(turn))) * band
		shoulder.x += band * (.105 * accel - .137 * turn * side)
		var pronation := 0.
		var sleeve := -band * (.145 * walk - .093 * follow * side + .016 * (1. + breath)
			+ .117 * absf(rest) + .095 * absf(accel))
		if pose.get("status", "") == "fleeing":
			sleeve -= .36 * band * walk
			shoulder.x += .108 * side * band * swing
		if k == 0:
			shoulder.x += .115 * tension - 1.586 * strike
			shoulder.z -= .176 * tension - .138 * strike
			sleeve += .84 * strike - 1.21 * tension
			pronation = .915 * strike
		elif _role == "writer":
			shoulder.x += .365 * strike
			shoulder.z += .189 * tension
			sleeve -= .385 * tension
		_sk.set_bone_pose_rotation(_arm[k], Quaternion.from_euler(shoulder))
		_sk.set_bone_pose_rotation(_forearm[k], Quaternion(Vector3.RIGHT, sleeve) * Quaternion(Vector3.UP, pronation))
		_legs[k].moving(pelvis, q / TAU, walk, pivot, accel, pivot_cycle, pivot_weight)


func _fallen() -> void:
	# 这两处记录没有目击的跌倒过程。按各自服装后缘、后脑、手肘与鞋跟校准支撑点。
	var turned := Basis(Vector3.RIGHT, -PI * .5).scaled(Vector3.ONE * _scale)
	var merchant := _role == "merchant"
	var center := Vector3(0., _height * .089 * _scale, _height * .51 * _scale)
	_model.transform = Transform3D(turned, center - turned * _mark)
	_sk.set_bone_pose_position(_pelvis, _rest)
	_sk.set_bone_pose_rotation(_pelvis, Quaternion.IDENTITY)
	var chest := Vector3(-.0383, -.049, -.034) if merchant else Vector3(-.0439, .004, .025)
	var neck := Vector3(-.4513, .59, -.105) if merchant else Vector3(-.2932, -.45, -.05)
	_sk.set_bone_pose_rotation(_chest, Quaternion.from_euler(chest))
	_sk.set_bone_pose_rotation(_head, Quaternion.from_euler(neck))
	# 右手缝在衣袋上。左臂分别收于身侧或摊开，避免仰卧时前臂悬空。
	var arm := Vector3(.311, .051, .129) if merchant else Vector3(.204, .14, .397)
	var elbow := Vector3(.2373, -.04, .071) if merchant else Vector3(.2192, .06, .192)
	_sk.set_bone_pose_rotation(_arm[0], Quaternion.IDENTITY)
	_sk.set_bone_pose_rotation(_forearm[0], Quaternion.IDENTITY)
	_sk.set_bone_pose_rotation(_arm[1], Quaternion.from_euler(arm))
	_sk.set_bone_pose_rotation(_forearm[1], Quaternion.from_euler(elbow))
	for leg in _legs:
		leg.fallen(merchant)
