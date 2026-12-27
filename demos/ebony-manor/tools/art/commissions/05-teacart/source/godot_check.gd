extends SceneTree

func _initialize() -> void:
	var state := GLTFState.new()
	var doc := GLTFDocument.new()
	var args := OS.get_cmdline_user_args()
	if args.size() != 1:
		printerr("Expected one GLB path")
		quit(1)
		return
	var err := doc.append_from_file(args[0], state)
	if err != OK:
		printerr("GLTF append error: ", err)
		quit(2)
		return
	var model := doc.generate_scene(state)
	if model == null:
		printerr("GLTF generated no scene")
		quit(3)
		return
	var nodes := model.find_children("*","MeshInstance3D",true,false)
	var surface_count := 0
	var triangles := 0
	var overall := AABB()
	var meshes_seen := 0
	for n in nodes:
		var mi := n as MeshInstance3D
		if mi.mesh != null:
			if meshes_seen == 0:
				overall = mi.transform * mi.get_aabb()
			else:
				overall = overall.merge(mi.transform * mi.get_aabb())
			meshes_seen += 1
			surface_count += mi.mesh.get_surface_count()
			for i in mi.mesh.get_surface_count():
				var arr := mi.mesh.surface_get_arrays(i)
				triangles += arr[Mesh.ARRAY_INDEX].size() / 3
	print("GLB_OK meshes=", meshes_seen, " surfaces=", surface_count," triangles=", triangles, " bounds=",overall)
	model.free()
	quit(0 if (meshes_seen > 0 and triangles > 0 and absf(overall.position.y) < 0.00001) else 4)
