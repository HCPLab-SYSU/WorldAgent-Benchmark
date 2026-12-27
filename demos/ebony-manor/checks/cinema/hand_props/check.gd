extends SceneTree
## 在独立用户目录用 --headless --audio-driver Dummy --path game --script <本文件绝对路径> 运行。
var failures := 0


func _initialize():
	call_deferred("_run")


func check(condition: bool, reason: String):
	if not condition:
		if failures < 8:
			printerr("FAIL ", reason)
		failures += 1


func _run():
	if DisplayServer.get_name() != "headless":
		quit(2)
		return
	var game = load("res://main/game.tscn").instantiate()
	root.add_child(game)
	for tick in 1200:
		if game.screen != "loading":
			break
		await process_frame
	game.set_process(false)
	var film = game.feature
	film.clean = true
	film.silent = true
	var rig: Skeleton3D = game.cast.drivers.writer._sk
	var part: MeshInstance3D = rig.find_child("Tailoring", true, false)
	var original := part.mesh
	var override := part.get_surface_override_material(0)
	var props = film.picture.hand_props
	var cue: Dictionary = film.data.cuts[378]
	check(cue.action == "shove" and film.data.cuts[379].id == "08_021", "书房冲突位置")
	film.begin(cue.start / 30.)
	var held: Node3D = props._weight
	if not held:
		printerr("从续看进入书房，镇纸未出现")
		game.queue_free()
		quit(1)
		return
	check(part.mesh != original, "缺少握姿")
	var open_hand: PackedVector3Array = original.surface_get_arrays(1)[Mesh.ARRAY_VERTEX]
	var closed_hand: PackedVector3Array = part.mesh.surface_get_arrays(1)[Mesh.ARRAY_VERTEX]
	var moved := 0
	for i in open_hand.size():
		if not open_hand[i].is_equal_approx(closed_hand[i]):
			check(open_hand[i].x < 0. and open_hand[i].y < .87, "改变了左手或腕口")
			moved += 1
	check(moved > 500, "右指未收拢")
	var elbow := rig.find_bone("ElbowR")
	var samples: Array[Transform3D] = []
	var offset := rig.get_bone_global_pose(elbow).affine_inverse() * held.transform
	for direction in [1, -1]:
		for f in int(cue.duration):
			var frame: int = f if direction == 1 else int(cue.duration) - f - 1
			film.seek((cue.start + frame) / 30.)
			check(held.is_visible_in_tree(), "空手 %d" % frame)
			check(held.transform.is_equal_approx(rig.get_bone_global_pose(elbow) * offset), "滑脱 %d" % frame)
			var center := held.to_global(Vector3(0., .302, 0.))
			check(film.picture.rig.lens.is_position_in_frustum(center), "镇纸出画 %d" % frame)
			if direction == 1:
				samples.append(held.global_transform)
			else:
				check(samples[frame].is_equal_approx(held.global_transform), "逆播不一致 %d" % frame)
	for index in [377, 379, 376, 382, 388, 396]:
		film.seek((cue.start + cue.offset) / 30.)
		film.seek(film.data.cuts[index].start / 30.)
		check(not held.visible and part.mesh == original, "串入其他镜头 %d" % index)
		check(part.get_surface_override_material(0) == override, "换装材质丢失")
	film.seek(cue.start / 30.)
	film.leave()
	check(not is_instance_valid(held) and part.mesh == original, "退出未归位")
	film.begin((cue.start - 1.) / 30.)
	var insert: Node3D = film.picture.table.get_node("weight")
	film.seek((cue.start + cue.offset) / 30.)
	check(not insert.is_visible_in_tree() and props._weight.is_visible_in_tree(), "特写与实景重影")
	check(insert.get_child(1).mesh == props._weight.get_child(1).mesh, "未复用铜件")
	check(props._weight.global_transform.is_equal_approx(samples[int(cue.offset)]), "续看与顺播不一致")
	film.leave()
	check(not rig.find_child("Paperweight", true, false) and part.mesh == original, "二次放映残留")
	print("EBONY_HAND_PROPS frames=", samples.size(), " bent=", moved, " errors=", failures)
	game.queue_free()
	await process_frame
	quit(int(failures != 0))
