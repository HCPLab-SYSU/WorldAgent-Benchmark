extends SceneTree
## 在独立的 Godot 工程复制 game/actors 和 art/people 下的绑定模型，使用 --headless 运行。
const Artist = preload("res://actors/artist.gd")
const Fabric = preload("res://actors/ensemble_fabric.gd")


func _initialize() -> void:
	for id in Fabric.JACKETS:
		if not _fit(id):
			quit(1)
			return
	quit()


func _fit(id: String) -> bool:
	var doc := GLTFDocument.new()
	var state := GLTFState.new()
	var result := doc.append_from_file("res://art/people/" + id + "_rig.glb", state)
	assert(result == OK)
	var model := doc.generate_scene(state)
	var keep := []
	var layers := 0
	var portraits := 0
	var swatches: Dictionary = Fabric.TRIMS.get(id, {})
	Artist.dress(model, id)
	for part: MeshInstance3D in model.find_children("*", "MeshInstance3D", true, false):
		for i in part.mesh.get_surface_count():
			var original := part.mesh.surface_get_material(i) as StandardMaterial3D
			var active := part.get_active_material(i)
			keep.append(active)
			var tag := original.resource_name
			if tag.ends_with("_head"):
				assert(active.get_shader_parameter("pigment") == original.albedo_texture)
				assert(active.get_shader_parameter("sitter") == Artist.PORTRAITS[tag])
				portraits += 1
			elif part.name.begins_with("Tailoring") and (tag == "Material_0" or swatches.has(tag)):
				assert(active is ShaderMaterial)
				var points: Texture2D = active.get_shader_parameter("cut_positions")
				assert(points.get_width() * points.get_height() >= part.mesh.surface_get_array_len(i))
				if tag == "Material_0":
					assert(active.get_shader_parameter("style") == Fabric.JACKETS[id])
					assert(active.get_shader_parameter("pigment") == original.albedo_texture)
					assert(active.get_shader_parameter("folds") == original.normal_texture)
					assert(active.get_shader_parameter("finish_map") == original.roughness_texture)
				else:
					assert(active.get_shader_parameter("style") == swatches[tag])
				layers += 1
			else:
				assert(active == original)
				if tag.ends_with("_opacity"):
					assert(active.transparency == BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR)
	assert(layers == 1 + swatches.size())
	assert(portraits == (0 if id == "old_lady" else 1))
	print(id, "  布料 ", layers, "  肖像 ", portraits)
	model.free()
	return true
