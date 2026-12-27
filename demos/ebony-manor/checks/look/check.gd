extends SceneTree
## 在隔离目录中运行 Godot --headless --audio-driver Dummy --script check.gd。
## 保持 actors/{artist,wardrobe,face/finish}.gd 和 art/people 下三位主演的绑定文件原有相对路径。
const Stylist = preload("res://actors/artist.gd")


func _initialize() -> void:
	for id in ["detective", "pianist", "butler"]:
		if not _check(id):
			quit(1)
			return
	quit()


func _check(id: String) -> bool:
	var doc := GLTFDocument.new()
	var state := GLTFState.new()
	var result := doc.append_from_file("res://art/people/" + id + "_rig.glb", state)
	assert(result == OK, id)
	var model := doc.generate_scene(state)
	var parts := model.find_children("*", "MeshInstance3D", true, false)
	var keep := []  # 保持材质引用至删除模型，避免无渲染后端提前释放覆盖材质。
	var layers := 0
	var vertex_count := 0
	var wraps := 0
	var heads := 0
	var cards := 0
	var pad := 0
	Stylist.dress(model, id)
	for part: MeshInstance3D in parts:
		for surface in part.mesh.get_surface_count():
			var mat := part.get_active_material(surface)
			keep.append(mat)
			if mat.resource_name.ends_with("_opacity"):
				assert(mat.transparency == BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR)
				cards += 1
			if not mat is ShaderMaterial:
				continue
			if mat.resource_name.ends_with("_head"):
				assert(mat.get_shader_parameter("pigment") is Texture2D)
				assert(part.find_blend_shape_by_name("blink") >= 0)
				heads += 1
				continue
			if mat.resource_name == "pearl":
				continue
			var positions: Texture2D = mat.get_shader_parameter("cut_positions")
			var vertices: PackedVector3Array = part.mesh.surface_get_arrays(surface)[Mesh.ARRAY_VERTEX]
			assert(positions.get_width() == 256)
			assert(positions.get_height() == ceili(vertices.size() / 256.0))
			vertex_count += vertices.size()
			if mat.get_shader_parameter("cloth") == Stylist.Wardrobe.Cloth.PIQUE:
				for v in vertices:
					var p := (v - Vector3(.129, 1.573, -.123)) / Vector3(.073, .039, .069)
					if absf(p.length() - 1.) < .00002:
						assert(mat.resource_name == "Marcella")
						pad += 1
			if mat.get_shader_parameter("from_atlas"):
				assert(mat.get_shader_parameter("garment") is Texture2D)
				assert(mat.get_shader_parameter("folds") is Texture2D)
			if mat.get_shader_parameter("scarf"):
				assert(id == "detective" and part.name.begins_with("ChestWrap"))
				wraps += 1
			layers += 1
	assert(heads == 1 and cards == 1)
	assert(wraps == (1 if id == "detective" else 0))
	assert(pad == (208 if id == "butler" else 0))
	assert(layers == {"pianist": 7, "detective": 21, "butler": 11}[id])
	print(id, "  裁片 ", layers, "  定位顶点 ", vertex_count, "  后领 ", wraps)
	model.free()
	return true
