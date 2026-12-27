extends Node3D
## 放映专用的眼神光。由当前骨架和机位直接求值，倒放、跳章、换发言人都不积累亮度。
const ACTOR_MASK := 1 << 7
const FILL := .085
const BLACKOUT_FILL := .265
const TRAY := ["Tray_Nickel", "Tray_gold"]
const JACKET := ["Tailoring", "Adornments"]
const LAPEL = preload("res://cinema/lighting/lapel.gdshader")
var _pool: Array[SpotLight3D] = []
var _flags := {}
var _lapel: ShaderMaterial


func update(camera: Camera3D, scene: Dictionary, cast, frame: Dictionary) -> void:
	if scene.place in ["court", "gate"] or not cast.is_visible_in_tree():
		conceal()
		return
	var count := 0
	var tray: Node3D
	var jacket: Node3D
	for id in scene.actors:
		var actor: Node3D = cast.nodes[id]
		if not actor.visible:
			continue
		if id == "butler":
			tray = actor
		if id == "writer":
			jacket = actor
		var attention = cast.attention[id]
		var sk: Skeleton3D = attention._sk
		var neck := sk.global_transform * sk.get_bone_global_pose(attention._neck)
		# 眼睛在头颈关节上方约 14 厘米。人物倒下时让补光随肩线渐隐。
		var weight := smoothstep(.66, 1.22, neck.origin.y - actor.global_position.y)
		if weight <= .001:
			continue
		var front := actor.global_basis.z.normalized()
		var eye := neck.origin + Vector3.UP * .14 + front * .095
		var toward := eye.direction_to(camera.global_position)
		var offset := Vector3(toward.x, 0., toward.z).normalized() + front * .52
		var lamp := _panel(count)
		count += 1
		lamp.global_position = eye + offset.normalized() * .86 + Vector3.UP * .18
		lamp.look_at(eye)
		lamp.light_color = Color("ffebda") if frame.powered else Color("d1dff8")
		lamp.light_energy = weight * (FILL if frame.powered else BLACKOUT_FILL)
		lamp.show()
	for i in range(count, _pool.size()):
		_pool[i].hide()
	_flag("tray", tray, TRAY)
	_flag("jacket", jacket, JACKET)


func _panel(index: int) -> SpotLight3D:
	if index == _pool.size():
		var lamp := SpotLight3D.new()
		lamp.light_cull_mask = ACTOR_MASK
		lamp.light_specular = .035
		lamp.light_indirect_energy = 0.
		lamp.light_volumetric_fog_energy = 0.
		lamp.light_bake_mode = Light3D.BAKE_DISABLED
		lamp.spot_range = 1.49
		lamp.spot_attenuation = .62
		lamp.spot_angle = 30.
		lamp.spot_angle_attenuation = .82
		add_child(lamp)
		_pool.append(lamp)
	return _pool[index]


# 遮住第八层近景灯在银盘和作家驳头上的直射。保留第一层的房间光和摄影机可见性。
# 只覆盖银盘和作家的贴边，不改共享衣饰、夹克面料、手部及杯子上的釉面。
func _flag(key: String, actor: Node3D, parts: Array) -> void:
	if _flags.has(key):
		if _flags[key].actor == actor and is_instance_valid(actor):
			return
		_restore(key)
	if not actor:
		return
	var entries := []
	for part in parts:
		var mesh := actor.find_child(part, true, false) as MeshInstance3D
		if not mesh or not mesh.get_layer_mask_value(8):
			continue
		var entry := {"mesh":mesh}
		_bounce(mesh, false)
		var finish: Material = null
		if part == "Adornments":
			if not _lapel:
				_lapel = ShaderMaterial.new()
				_lapel.shader = LAPEL
			finish = _lapel
		elif part == "Tray_Nickel":
			var metal := mesh.get_active_material(0) as StandardMaterial3D
			if metal:
				var satin := metal.duplicate() as StandardMaterial3D
				satin.roughness = .54
				satin.metallic = .60
				satin.metallic_specular = .31
				finish = satin
		if finish:
			entry.previous = mesh.get_surface_override_material(0)
			entry.finish = finish
			mesh.set_surface_override_material(0, finish)
		entries.append(entry)
	_flags[key] = {"actor":actor, "entries":entries}


# Godot 4.5 根据当前可见层解除软光配对。先按旧层移出，再以新层登记。
# 在同一次制帧内完成，避免切到道具特写时把从未配对的灯从计数中减掉。
static func _bounce(mesh: MeshInstance3D, enabled: bool):
	var drawn := mesh.visible
	if drawn:
		mesh.hide()
	mesh.set_layer_mask_value(8, enabled)
	if drawn:
		mesh.show()


func _restore(key: String) -> void:
	for entry in _flags[key].entries:
		if not is_instance_valid(entry.mesh):
			continue
		var mesh: MeshInstance3D = entry.mesh
		_bounce(mesh, true)
		if entry.has("finish") and mesh.get_surface_override_material(0) == entry.finish:
			mesh.set_surface_override_material(0, entry.previous)
	_flags.erase(key)


func conceal() -> void:
	for lamp in _pool:
		lamp.hide()
	for key in _flags.keys():
		_restore(key)


func _exit_tree() -> void:
	conceal()
