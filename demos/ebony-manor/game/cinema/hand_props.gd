extends RefCounted
## 书房供述。取物和余悸由前后的镇纸特写衔接，罗伊、费恩两场不用这件道具。
const Objects = preload("res://cinema/evidence/objects.gd")
const Workshop = preload("res://cinema/evidence/workshop.gd")
const Grip = preload("res://cinema/hand_props/grip.gd")
var _part: MeshInstance3D
var _rig: Skeleton3D
var _weight: Node3D
var _open: ArrayMesh
var _closed: ArrayMesh
var _arm: int
var _elbow: int
var _rest: Transform3D
var _upper: Quaternion
var _lower: Quaternion


static func _held(scene: Dictionary, cut: Dictionary) -> bool:
	return scene.place == "study" and cut.action == "shove" and scene.actors == ["writer", "host"]


func clear_unless_needed(scene: Dictionary, cut: Dictionary) -> void:
	if _weight and _weight.visible and not _held(scene, cut):
		_release()


func _prepare(cast, table) -> void:
	_rig = cast.drivers.writer._sk
	_arm = _rig.find_bone("ArmR")
	_elbow = _rig.find_bone("ElbowR")
	_rest = _rig.get_bone_global_rest(_elbow).affine_inverse()
	_part = _rig.find_child("Tailoring", true, false)
	_open = _part.mesh
	_closed = Grip.bend(_open)
	# 摄影台按分米建模。直接借用其网格和材质；从续看跳进本镜时，摄影台可能尚未布置。
	var insert: Node3D = table.get_node_or_null("weight") if table else null
	if insert:
		_weight = insert.duplicate(0)
	else:
		_weight = Node3D.new()
		Objects.new().build(Workshop.new(), _weight, "weight")
	_weight.name = "Paperweight"
	_weight.hide()
	for piece in _weight.get_children():
		piece.set_layer_mask_value(8, true)
	_rig.add_child(_weight)


func _swap(mesh: ArrayMesh) -> void:
	var overrides: Array[Material] = []
	for s in _part.mesh.get_surface_count():
		overrides.append(_part.get_surface_override_material(s))
	_part.mesh = mesh
	for s in overrides.size():
		_part.set_surface_override_material(s, overrides[s])


func update(cast, scene: Dictionary, cut: Dictionary, local: float, table) -> void:
	if not _held(scene, cut):
		return
	if not _weight:
		_prepare(cast, table)
	if not _weight.visible:
		_swap(_closed)
		_weight.show()
	# 取物后前臂先抬起。冲撞时沿用原接触点，退步后屈肘，把铜件留在视线下方。
	_upper = _rig.get_bone_pose_rotation(_arm)
	_lower = _rig.get_bone_pose_rotation(_elbow)
	var hold := 1. - smoothstep(.0, .36, local)
	var recoil := smoothstep(1.02, 1.57, local)
	var settle := smoothstep(1.58, 2.84, local)
	var impact := smoothstep(.29, .57, local) * (1. - smoothstep(.58, .8, local))
	var bend := 1.13 * hold + recoil * (1.22 - .23 * settle)
	_rig.set_bone_pose_rotation(_arm, Quaternion(Vector3.UP, -.055 * impact) * _upper
		* Quaternion(Vector3.RIGHT, -.13 * (hold + recoil)))
	_rig.set_bone_pose_rotation(_elbow, _lower * Quaternion(Vector3.RIGHT, -bend)
		* Quaternion(Vector3.UP, .77 * hold + (.99 - .32 * settle) * recoil))
	var hand := _rig.get_bone_global_pose(_elbow) * _rest
	var axis := Basis(Vector3.RIGHT, -PI * .5).scaled(Vector3.ONE * .1)
	_weight.transform = hand * Transform3D(axis, Grip.CENTER - axis.y * .302)


func _release() -> void:
	_weight.hide()
	_swap(_open)
	_rig.set_bone_pose_rotation(_arm, _upper)
	_rig.set_bone_pose_rotation(_elbow, _lower)


func reset() -> void:
	if is_instance_valid(_weight):
		if _weight.visible:
			_release()
		_weight.free()
	_weight = null
	_open = null
	_closed = null
	_rig = null
	_part = null
