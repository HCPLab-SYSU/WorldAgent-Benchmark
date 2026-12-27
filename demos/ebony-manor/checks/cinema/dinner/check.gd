extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/dinner/check.gd
const Estate = preload("res://manor/estate.gd")
const Rig = preload("res://camera/lens.gd")
const Dinner = preload("res://cinema/episodes/dinner.gd")
const Banquet = Dinner.Banquet
var stage := Estate.new()
var dinner := Dinner.new()
var rig: Rig
var story: Dictionary
var supper: int
var last: int
var issues := {}
var room := TriangleMesh.new()
var seats: Array[Vector3] = []


# 只数桌边区域里的餐垫、靠背绒面和酒面，排除餐边柜、酒车上的备用器皿。
func _inventory(mesh: ArrayMesh, count: int) -> void:
	var data := mesh.surface_get_arrays(0)
	var points: PackedVector3Array = data[Mesh.ARRAY_VERTEX]
	var palette: PackedByteArray = data[Mesh.ARRAY_CUSTOM0]
	var found := Vector3i.ZERO
	for i in points.size():
		var p := points[i] - Banquet.CENTER
		if absf(p.z) > 1.5 or absf(p.x) > 3.1:
			continue
		match palette.decode_u32(i * 4):
			0xff494830: found.x += 1
			0xff2c1a74: found.y += 1
			0xff382164: found.z += 1
	_check(found == Vector3i(4, 92, 16) * count, "餐垫、椅背、杯中酒", [count, found])


func _initialize() -> void:
	_run.call_deferred()


func _check(ok: bool, label: String, value) -> void:
	if not ok and not issues.has(label):
		issues[label] = value


func _expose(f: int) -> Transform3D:
	var cut: Dictionary = story.cuts[supper]
	var ok := dinner.compose(rig, stage, story.scenes[cut.scene], cut, supper, (cut.start + f) / 30.)
	_check(ok and dinner.visible, "餐桌入镜", f)
	var view := rig.apply()
	if f in [0, 82, last]:
		view.inside = true
		stage.reveal(rig.lens, {"time":43200., "powered":true, "storm":true, "poses":{}}, view)
		_check(stage.present.has("dining"), "餐厅实景", f)
	return rig.lens.global_transform


func _run() -> void:
	story = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	supper = story.scenes[2].index
	last = int(story.cuts[supper].duration) - 1
	_check(story.scenes[2].key == "supper" and story.cuts[supper].id == "01_055"
		and story.cuts[supper].text.contains("十三副餐具") and last >= 82, "晚餐场首镜", supper)
	var viewport := SubViewport.new()
	viewport.size = Vector2i(1600, 900)
	root.add_child(viewport)
	viewport.add_child(stage)
	viewport.add_child(dinner)
	stage.begin()
	for info in stage.record.assets:
		if info.id == "dining":
			stage.install(info)
	rig = Rig.new(viewport, stage)
	await process_frame
	var object := Banquet.furniture(stage)
	var saved := object.mesh
	_inventory(saved, 8)
	_expose(0)
	_check(object.mesh != saved, "原网格仍在使用", "")
	_inventory(object.mesh, 13)
	var faces := PackedVector3Array()
	for part in stage.sections.dining.parts:
		if part.kind == "objects" or part.kind == "high":
			faces.append_array(part.view.mesh.get_faces())
	room.create_from_faces(faces)
	var a := object.mesh.surface_get_arrays(0)
	var points: PackedVector3Array = a[Mesh.ARRAY_VERTEX]
	var palette: PackedByteArray = a[Mesh.ARRAY_CUSTOM0]
	# 逐席数镶蓝宝石的餐巾扣。实测相机到每枚扣子的射线是否被遮挡。
	for i in points.size():
		if absf(points[i].y - .933) < .006 and palette.decode_u32(i * 4) == 0xff684621:
			var known := false
			for seat in seats:
				if seat.distance_to(points[i]) < .04:
					known = true
					break
			if not known:
				seats.append(points[i])
	_check(seats.size() == 13, "餐巾扣数量", seats.size())
	var head := Banquet.CENTER + Vector3(Banquet.HEAD, .937, 0.)
	var cup := head + Vector3(-.177, .081, -.183)
	var crest := head + Vector3(.637, .118, 0.)
	_check(object.mesh.surface_get_material(0) == saved.surface_get_material(0), "房间材质", "")
	for size in [Vector2i(1600, 900), Vector2i(1200, 900), Vector2i(2100, 900)]:
		viewport.size = size
		await process_frame
		var previous := []
		for f in int(story.cuts[supper].duration):
			var pose := _expose(f)
			previous.append(pose)
			var targets: Array = seats if f < 82 else [head, cup, crest]
			for target: Vector3 in targets:
				var uv := rig.lens.unproject_position(target) / Vector2(size)
				var within := Rect2(.035, .10, .93, .72).has_point(uv)
				_check(within and not rig.lens.is_position_behind(target), "取景", [size, f, target, uv])
				var hit := room.intersect_segment(pose.origin, target)
				var clear: bool = hit.is_empty() or hit.position.distance_to(target) < .055
				_check(clear, "遮挡", [f, target, hit])
		for f in [last, 81, 82, 0, (82 + last) >> 1]:
			dinner.conceal()
			_check(object.mesh == saved, "归还原网格", f)
			_check(_expose(f).is_equal_approx(previous[f]), "跳转复位", f)
	_check(not dinner.compose(rig, stage, {}, story.cuts[supper + 1], supper + 1, story.cuts[supper + 1].start / 30.), "离开", "")
	_check(object.mesh == saved and not dinner.visible, "切镜后清理", "")
	print("DINNER seats=", seats.size(), " issues=", issues)
	quit(0 if issues.is_empty() else 1)
