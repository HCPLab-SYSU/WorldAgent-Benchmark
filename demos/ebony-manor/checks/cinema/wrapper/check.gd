extends SceneTree
## --headless --audio-driver Dummy --path game --script <本文件绝对路径>
const Wrapper = preload("res://cinema/episodes/wrapper.gd")
const Table = preload("res://cinema/evidence.gd")
var table := Table.new()
var prop := Wrapper.new(table)
var cast := Node3D.new()
var lens := Camera3D.new()
var failures := 0


func _initialize():
	call_deferred("_run")


func _check(ok: bool, why: String):
	if not ok:
		if failures < 10:
			printerr("FAIL ", why)
		failures += 1


func _marks(index: int):
	var words := ""
	for mark: Label3D in prop.find_children("*", "Label3D", true, false):
		words += mark.text
		for c in mark.text:
			_check(mark.font.has_char(c.unicode_at(0)), "缺字 " + c)
		var size := mark.font.get_string_size(mark.text, HORIZONTAL_ALIGNMENT_CENTER, -1, mark.font_size)
		for corner in [Vector2(-1,-1), Vector2(1,-1), Vector2(1,1), Vector2(-1,1)]:
			var xy: Vector2 = size * corner * mark.pixel_size * .5
			var point := mark.to_global(Vector3(xy.x,xy.y,0.))
			var uv := lens.unproject_position(point) / lens.get_viewport().get_visible_rect().size
			if (index == 111) == (mark.text == "BOOKSHOP"):
				_check(Rect2(.055,.07,.89,.70).has_point(uv), "印字越界 " + mark.text + str(uv))
			elif index == 111:
				_check(uv.x > 1., "提前露出护封书名 " + str(uv))
	_check(words == "BOOKSHOPWinter GardenWinter Garden", "印字与层数")


func _layers():
	var outer := prop.get_node("Outer") as Node3D
	var inner := prop.get_node("Inner") as Node3D
	var surface: MeshInstance3D = inner.get_child(0)
	var data := surface.mesh.surface_get_arrays(0)
	var normals: PackedVector3Array = data[Mesh.ARRAY_NORMAL]
	var vertices: PackedVector3Array = data[Mesh.ARRAY_VERTEX]
	var gap := INF
	for i in vertices.size():
		_check(normals[i].y > 0., "护封法线反向")
		var p := outer.to_local(inner.to_global(vertices[i]))
		if Rect2(-.94,0.,3.45,2.25).has_point(Vector2(p.x,p.z)):
			gap = minf(gap, p.y - prop._fold(p.x,p.z,false).y)
	_check(gap > .002 and gap < .032, "护封相交或悬空 " + str(gap))
	var heel := inner.to_local(prop._weight.global_position)
	_check(absf(heel.y - prop._fold(heel.x,heel.z,true).y) < .0001, "镇纸底面未贴内层")


func _run():
	var movie: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	var view := SubViewport.new()
	root.add_child(view)
	for node in [table, prop, cast, lens]:
		view.add_child(node)
	var before := lens.transform
	var angle := lens.fov
	_check(movie.cuts[111].sfx == "thud" and movie.cuts[112].id == "03_015", "剪辑点")
	for index in movie.cuts.size():
		_check(Wrapper.active(index, 0.) == (index in [111,112]), "镜号 %d" % index)
	for size in [Vector2i(1600,900), Vector2i(1200,900), Vector2i(2100,900)]:
		view.size = size
		var poses := {}
		for index in [111,112,377,112,111,379]:
			var cut: Dictionary = movie.cuts[index]
			var on: bool = index in [111,112]
			for frame in [0, cut.duration - 1]:
				var seconds: float = (cut.start + frame) / 30.
				var shown := prop.compose({"lens":lens}, cast, null, movie.scenes[cut.scene], cut, index, seconds)
				_check(on == shown and prop.visible == on and table.visible == on, "插镜切换")
				if not on:
					_check(before.is_equal_approx(lens.transform) and is_equal_approx(lens.fov,angle)
						and not lens.attributes and not lens.environment, "相机归还")
					table.show_insert("weight", 0., seconds, {"lens":lens})
					_check(table._set.weight.is_visible_in_tree() and table._set.weight.position == Vector3.ZERO,
						"原镇纸未复原")
					table.conceal()
					cast.show()
					continue
				_check(prop._weight.is_visible_in_tree() and not table._set.weight.visible and not cast.visible,
					"漏拍或重叠")
				_marks(index)
				if poses.has(index):
					_check(lens.global_transform.is_equal_approx(poses[index]), "倒放失配")
				poses[index] = lens.global_transform
	_layers()
	view.free()
	print("EBONY_WRAPPER errors=", failures)
	quit(int(failures != 0))
