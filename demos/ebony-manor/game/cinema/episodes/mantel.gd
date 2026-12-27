extends Node3D
## 剧情里的两座壁炉钟共用落地钟的案件时间。退出放映时归还原网格。
const Clockwork = preload("res://manor/clockwork.gd")
# tools/art/baseline/hearth/mantel.py 中两根针的共轴点与原始方向。
const HUB := Vector3(0., 1.646, .37)
const MINUTE := .583
const HOUR := 2.17
var _clocks: Array[Dictionary] = []
var _last := -INF


func settle(stage: Node3D, elapsed: float) -> void:
	if _last == elapsed:
		return
	if _clocks.is_empty():
		for model: MeshInstance3D in stage.find_children("*chimneypiece", "MeshInstance3D", true, false):
			_bind(model)
	_last = elapsed
	var wall := Clockwork.START + elapsed
	for clock in _clocks:
		_turn(clock.minute, MINUTE, wall, 3600.)
		_turn(clock.hour, HOUR, wall, 43200.)


func restore() -> void:
	for clock in _clocks:
		if is_instance_valid(clock.model):
			clock.model.mesh = clock.native
			clock.minute.free()
			clock.hour.free()
	_clocks.clear()
	_last = -INF


func _exit_tree() -> void:
	restore()


static func _turn(hand: Node3D, rest: float, wall: float, period: float) -> void:
	var rotation := Basis(Vector3.BACK, PI * .5 - rest - fposmod(wall, period) * TAU / period)
	hand.transform = Transform3D(rotation, HUB - rotation * HUB)


# 指针和底座共用一层玛瑙。把原三角面按用途拆开，保留法线、材质与其他雕饰。
func _bind(model: MeshInstance3D) -> void:
	var native := model.mesh as ArrayMesh
	for slot in native.get_surface_count():
		var material := native.surface_get_material(slot)
		if material.resource_name != "Mantel · agate":
			continue
		var arrays := native.surface_get_arrays(slot)
		var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
		var indices: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
		var parts := [PackedInt32Array(), PackedInt32Array(), PackedInt32Array()]
		var minute_axis := Vector2.from_angle(MINUTE)
		for i in range(0, indices.size(), 3):
			var delta := vertices[indices[i]] - HUB
			var group := 0
			if absf(delta.z) < .002 and delta.length() < .09:
				group = 1 if absf(minute_axis.cross(Vector2(delta.x, delta.y))) < .004 else 2
			parts[group].append_array(indices.slice(i, i + 3))
		if parts[1].size() != 36 or parts[2].size() != 36:
			push_warning("壁炉钟的表针网格已变动，保留原模型。")
			return
		var body := native.duplicate() as ArrayMesh
		body.surface_remove(slot)
		arrays[Mesh.ARRAY_INDEX] = parts[0]
		body.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
		body.surface_set_material(body.get_surface_count() - 1, material)
		model.mesh = body
		var clock := {"model":model, "native":native}
		for id in ["minute", "hour"]:
			var hand := MeshInstance3D.new()
			hand.name = id
			var mesh := ArrayMesh.new()
			arrays[Mesh.ARRAY_INDEX] = parts[1 if id == "minute" else 2]
			mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
			mesh.surface_set_material(0, material)
			hand.mesh = mesh
			model.add_child(hand)
			clock[id] = hand
		_clocks.append(clock)
		return
