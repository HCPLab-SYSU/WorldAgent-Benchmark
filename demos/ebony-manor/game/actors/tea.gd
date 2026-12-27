extends RefCounted
## 托盘与茶具都全权重绑定 Chest。杯心和茶面高度取自 tools/art/refine/butler.py。
const SURFACES := [Vector3(-.342, 1.4047, .172), Vector3(-.180, 1.4047, .172)]
const HALF_SIZE := Vector3(.072, .094, .072)

var _rig: Skeleton3D
var _chest: int
var _inverse_rest: Transform3D
var _steam: Array[MeshInstance3D] = []
var _material := ShaderMaterial.new()


func _init(model: Node3D) -> void:
	_rig = model.find_children("*", "Skeleton3D", true, false)[0]
	_chest = _rig.find_bone("Chest")
	_inverse_rest = _rig.get_bone_global_rest(_chest).affine_inverse()
	_material.shader = preload("res://actors/tea.gdshader")
	_material.set_shader_parameter(&"half_size", HALF_SIZE)
	var box := BoxMesh.new()
	box.size = HALF_SIZE * 2.
	box.material = _material
	for i in SURFACES.size():
		var steam := MeshInstance3D.new()
		steam.name = "TeaSteam%d" % i
		steam.mesh = box
		steam.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		steam.set_instance_shader_parameter(&"phase", i * 2.73)
		steam.hide()
		_rig.add_child(steam)
		_steam.append(steam)


func update(seconds: float) -> void:
	var tray := _rig.get_bone_global_pose(_chest) * _inverse_rest
	_material.set_shader_parameter(&"clock", seconds)
	for i in _steam.size():
		_steam[i].position = tray * SURFACES[i] + Vector3.UP * HALF_SIZE.y
		_steam[i].show()


func hide() -> void:
	for steam in _steam:
		steam.hide()
