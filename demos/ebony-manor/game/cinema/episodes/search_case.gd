extends Node3D
## 第五章，马丁在大厅查看摔开的提箱。摄影台的分米模型放回实景时换算成米。
const Care = preload("res://cinema/blocking/care.gd")
const Lining = preload("res://cinema/episodes/lining.gd")
const Objects = preload("res://cinema/evidence/objects.gd")
const Workshop = preload("res://cinema/evidence/workshop.gd")
# 空手版管家左手中指尖，取自 Tailoring 手套的绑定坐标。
const TIP := Vector3(.434, .799, -.1378)
var _box: Node3D
var _parts := {}
var _butler: Node3D
var _sk: Skeleton3D
var _before := []
var _facing := 0.


func _ready() -> void:
	hide()


func _build(cast) -> void:
	var w := Workshop.new()
	_box = w.group(self, "OpenCase", Care.CASE)
	Objects.new().build(w, _box, "case")
	Lining.install(w, _box, cast)
	_box.get_node("Shellac").hide()
	_box.scale = Vector3.ONE * .1
	_box.rotation.y = -.19
	for part in _box.find_children("*", "MeshInstance3D", true, false):
		part.set_layer_mask_value(8, true)
	# 原箱壳、包角和提梁分别是刚性网格，共用 Case 关节。只收起这些，保留握柄的手套。
	for part in cast.nodes.detective.find_children("*", "MeshInstance3D", true, false):
		if not part.skin:
			continue
		var data: Array = part.mesh.surface_get_arrays(0)
		var bind: int = data[Mesh.ARRAY_BONES][0]
		if part.skin.get_bind_bone(bind) == cast.gait._case:
			_parts[part] = part.visible
	_butler = cast.nodes.butler
	_sk = cast.drivers.butler._sk


func conceal() -> void:
	if not visible:
		return
	hide()
	for part in _parts:
		if is_instance_valid(part):
			part.visible = _parts[part]
	if not _before.is_empty() and is_instance_valid(_sk):
		_butler.rotation.y = _facing
		for j in _before.size():
			_sk.set_bone_pose(j, _before[j])
	_before.clear()


func present(_rig, cast, _scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	if index < 226 or index > 237 or index in [233, 235]:
		conceal()
		return false
	if not _box:
		_build(cast)
	if not visible:
		for part in _parts:
			part.hide()
		show()
	# 对话机每帧重排站位和骨架。切出或暂停退出时只归还最后一次叠加前的姿势。
	_before.clear()
	if index in [232, 234, 236]:
		var f := seconds * 30. - float(cut.start)
		_inspect(cast.drivers.butler, index, f)
		cast.silhouettes.butler.place(false, false)
	return true


func _inspect(body, index: int, f: float) -> void:
	# 「走远了」之后才俯身。先看罗伊的手，摸到提带；特写回来才松手。
	var turn := 1.
	var crouch := 1.
	var probe := 0.
	var withdraw := 0.
	var pause := 0.
	var sweep := 0.
	var nod := 0.
	match index:
		232:
			turn = smoothstep(43., 73., f)
			crouch = smoothstep(53., 98., f)
		234:
			pause = smoothstep(4., 23., f) * (1. - smoothstep(33., 52., f))
			probe = smoothstep(43., 93., f)
			sweep = smoothstep(89., 122., f)
		236:
			withdraw = smoothstep(5., 34., f)
			probe = 1. - withdraw
			sweep = 1. - smoothstep(2., 21., f)
			crouch = 1. - smoothstep(24., 69., f)
			turn = 1. - smoothstep(33., 72., f)
			# 目光先和罗伊接上，只点一下头。停在原位等他开口。
			nod = smoothstep(76., 87., f) - smoothstep(89., 105., f)
	if turn <= 0. and nod <= 0.:
		return
	_facing = _butler.rotation.y
	for j in _sk.get_bone_count():
		_before.append(_sk.get_bone_pose(j))
	if nod > 0.:
		var look := _sk.get_bone_pose_rotation(body._head)
		_sk.set_bone_pose_rotation(body._head, look * Quaternion(Vector3.RIGHT, .29 * nod))
		return
	_butler.rotation.y = lerp_angle(_facing, -2.21, turn)
	var hip := _sk.get_bone_global_pose(body._pelvis)
	hip.origin += Vector3(.022, -.452 - .069 * probe, -.032) * crouch
	hip.basis = hip.basis.slerp(Basis.from_euler(Vector3(.42, -.26, .017)), crouch)
	_sk.set_bone_pose(body._pelvis, hip)
	for leg in body._legs:
		leg.moving(hip, 0., 0.)
	var bend := 1.433 + .165 * probe - .176 * withdraw - .053 * pause
	var lean := Basis.from_euler(Vector3(bend, -.34, .022))
	var base := _sk.get_bone_pose_rotation(body._chest)
	var chest := (hip.basis.inverse() * lean).get_rotation_quaternion()
	_sk.set_bone_pose_rotation(body._chest, base.slerp(chest, crouch))
	var pitch := .44 - .723 * crouch - .278 * probe - .18 * withdraw - .18 * pause
	var head := Quaternion.from_euler(Vector3(pitch, .36 * withdraw + .29 * pause, .01))
	_mix(body._head, head, turn)
	_mix(body._forearm[0], Quaternion(Vector3.RIGHT, -1.68), crouch)
	var point := Vector3(1.54, .599, 1.674).lerp(Vector3(.34, .532, .43), probe)
	point += Vector3(.18, 1.04, .34) * withdraw + Vector3(.08, .41, .13) * pause
	point += Vector3(.555, .179, .37) * sweep + Vector3.UP * .166 * sin(PI * probe)
	_reach(body, _sk.to_local(_box.to_global(point)), crouch)


func _mix(joint: int, rotation: Quaternion, weight: float) -> void:
	var start := _sk.get_bone_pose_rotation(joint)
	_sk.set_bone_pose_rotation(joint, start.slerp(rotation, weight))


func _reach(body, point: Vector3, weight: float) -> void:
	# 前臂与手套同绑肘骨。用肩至肘、肘至指尖两段原长求肘窝，手指才会跟随衬布。
	var arm: int = body._arm[1]
	var forearm: int = body._forearm[1]
	var upper := _sk.get_bone_rest(forearm).origin
	var lower := TIP - _sk.get_bone_global_rest(forearm).origin
	var shoulder := _sk.get_bone_global_pose(arm).origin
	var axis := shoulder.direction_to(point)
	var span := minf(shoulder.distance_to(point), upper.length() + lower.length() - .0002)
	var along := (upper.length_squared() - lower.length_squared() + span * span) / (2. * span)
	var height := sqrt(maxf(0., upper.length_squared() - along * along))
	var pole := Vector3(.54, -.1, -1.).slide(axis).normalized()
	var elbow := shoulder + along * axis + height * pole
	var sleeve := Quaternion(upper.normalized(), shoulder.direction_to(elbow))
	var glove := Quaternion(lower.normalized(), elbow.direction_to(point))
	var torso := _sk.get_bone_global_pose(body._chest).basis.get_rotation_quaternion()
	_mix(arm, torso.inverse() * sleeve, weight)
	_mix(forearm, sleeve.inverse() * glove, weight)
