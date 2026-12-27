# Isolated validation only. Never loaded by the game.
extends SceneTree

func _initialize() -> void:
	call_deferred("_check")

func _check() -> void:
	var args = OS.get_cmdline_user_args()
	if args.size() != 1:
		push_error("Expected the absolute path to delivery/asset.glb")
		quit(2)
		return
	var loader = GLTFDocument.new()
	var state = GLTFState.new()
	var result = loader.append_from_file(args[0], state)
	if result != OK:
		push_error("append_from_file failed: %s" % error_string(result))
		quit(3)
		return
	var combined = loader.generate_scene(state)
	if not is_instance_valid(combined):
		quit(4)
		return
	var stack: Array[Node] = [combined]
	var count: int = 0
	var mats: int = 0
	var triangles: int = 0
	var bad: int = 0
	var bounds: AABB
	while not stack.is_empty():
		var node = stack.pop_back()
		if node is Camera3D or node is Light3D:
			bad += 1
		if node is MeshInstance3D:
			var mi = node as MeshInstance3D
			if not count: bounds = mi.get_aabb()
			else: bounds = bounds.merge(mi.get_aabb())
			count += 1
			mats += mi.mesh.get_surface_count()
			for k in range(mi.mesh.get_surface_count()):
				var surface = mi.mesh.surface_get_arrays(k)
				var idx = surface[Mesh.ARRAY_INDEX]
				triangles += idx.size() / 3
				if surface[Mesh.ARRAY_TANGENT] == null:
					bad += 1
		for c in node.get_children():
			stack.append(c)
	print("03-range Godot GLTFDocument: nodes=", count, " surfaces=", mats, " triangles=", triangles, " bounds=", bounds)
	combined.free()
	if count != 1 or mats < 1 or triangles < 1 or bad > 0:
		quit(5)
	else:
		quit(0)
