extends SceneTree
## --headless --audio-driver Dummy --path game --script <本文件绝对路径>
const Lining = preload("res://cinema/episodes/lining.gd")
const Table = preload("res://cinema/evidence.gd")
const Cast = preload("res://actors/cast.gd")
var table := Table.new()
var prop := Lining.new(table)
var cast := Cast.new()
var lens := Camera3D.new()
var movie: Dictionary
var failures := 0


func _initialize():
	call_deferred("_run")


func _check(ok: bool, why: String):
	if not ok:
		if failures < 10:
			printerr("FAIL ", why)
		failures += 1


func _covered(world: Vector3) -> bool:
	var plane := prop._backing
	var origin := plane.to_local(lens.global_position)
	var point := plane.to_local(world)
	return plane.is_visible_in_tree() and plane.get_aabb().intersects_segment(origin, point) != null


func _grip():
	var fist := prop._pull._hand.get_node("Glove") as MeshInstance3D
	var bar := prop._pull._loop.get_node("Grip") as MeshInstance3D
	_check(fist.basis.determinant() < 0., "特写手套未转成左手")
	var clearance := INF
	for v in fist.mesh.surface_get_arrays(0)[Mesh.ARRAY_VERTEX]:
		var point := bar.to_local(fist.to_global(v))
		if absf(point.y) < bar.mesh.height * .5:
			clearance = minf(clearance, Vector2(point.x, point.z).length() - bar.mesh.top_radius)
	_check(clearance >= 0. and clearance < .001, "指腹与提带间隙 %f" % clearance)
	_check(lens.is_position_in_frustum(bar.global_position), "提带出画")


func _sample(index: int, frame: int) -> Array:
	var cut: Dictionary = movie.cuts[index]
	var seconds: float = (cut.start + frame) / 30.
	var on := prop.compose({"lens":lens}, cast, null, movie.scenes[cut.scene], cut, index, seconds)
	_check(on and prop.is_visible_in_tree() and table.visible and not cast.visible, "切换特写")
	_check(not table._set.case.visible, "原箱重叠")
	var disc := prop._case.get_node("Shellac") as Node3D
	var find := index == 235
	_check(prop._pull._hand.is_visible_in_tree() == find, "手套进出")
	if find and frame == 15:
		_grip()
	if not find or frame <= 3 or frame >= 108:
		_check(is_zero_approx(prop._lining.rotation.x), "衬里提前翻开")
		for i in 48:
			var edge := Vector3.BACK.rotated(Vector3.UP, TAU * i / 48.) * 1.502
			_check(_covered(disc.to_global(edge)), "唱片露边 %d/%d" % [index, frame])
	if find and frame >= 43 and frame <= 77:
		for i in 12:
			var edge := Vector3.UP * .012 + Vector3.BACK.rotated(Vector3.UP, TAU * i / 12.) * .42
			var point := disc.to_global(edge)
			var uv := lens.unproject_position(point) / lens.get_viewport().get_visible_rect().size
			_check(not _covered(point) and Rect2(.14, .11, .72, .61).has_point(uv), "片心被挡 %d %s" % [frame, uv])
	# 与唱片最近的是翻板底面。片心、烫金圈、外沿都应留在盖板下方。
	for z in [-1.5, -.42, .42, 1.5]:
		var p := disc.to_global(Vector3(0., .012, z))
		_check(prop._backing.to_local(p).y < prop._backing.get_aabb().position.y, "衬板穿过唱片")
	return [lens.global_transform, prop._lid.transform, prop._lining.transform, prop._pull._loop.transform]


func _run():
	if DisplayServer.get_name() != "headless":
		quit(2)
		return
	var view := SubViewport.new()
	root.add_child(view)
	for node in [table, prop, cast, lens]:
		view.add_child(node)
	cast.add_actor("detective")
	movie = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	_check(movie.cuts[235].shot == "hold" and movie.cuts[235].duration == 111
		and movie.cuts[235].text.is_empty() and movie.cuts[390].vo, "静默夹层或回忆段变动")
	var before := lens.global_transform
	var total := 0
	for n in movie.cuts.size():
		_check(Lining.active(n, 0.) == (n in [224, 233, 235, 389, 390]), "段号 %d" % n)
	for size in [Vector2i(1600, 900), Vector2i(1200, 900), Vector2i(2100, 900)]:
		view.size = size
		for index in [224, 233, 235, 389, 390]:
			var poses := []
			for frame in int(movie.cuts[index].duration):
				poses.append(_sample(index, frame))
				total += 1
			for frame in range(poses.size() - 1, -1, -1):
				_check(_sample(index, frame) == poses[frame], "倒放 %d/%d" % [index, frame])
			prop.conceal()
			_check(not table.visible and not prop.visible and not lens.environment and not lens.attributes
				and before.is_equal_approx(lens.global_transform), "相机归还")
	table.show_insert("case", 0., 0., {"lens":lens})
	_check(table._set.case.get_node("Lining").is_visible_in_tree() and not prop.visible, "西廊原箱未复原")
	table.conceal()
	view.free()
	print("EBONY_LINING frames=", total, " errors=", failures)
	quit(int(failures != 0))
