extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/rime/check.gd
const Rime = preload("res://cinema/views/rime.gd")
const Grounds = preload("res://cinema/views/grounds.gd")
var failures: Array[String] = []


func _initialize() -> void:
	_run.call_deferred()


# 从实际发行的建筑网格提取玻璃材质 33 的顶点，按毫米比较扇窗和拱顶的分段。
func _glass() -> Dictionary:
	var manifest: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://art/estate/manor.json"))
	var block: Dictionary = manifest.assets.filter(func(m): return m.id == "estates")[0]
	var data := FileAccess.get_file_as_bytes("res://art/estate/estates.bin")
	var raw := data.decompress(block.size, FileAccess.COMPRESSION_GZIP)
	var offset := 0
	var glass := {}
	for part in block.parts:
		var n := int(part.vertices)
		var vertices := raw.slice(offset, offset + 12 * n).to_vector3_array()
		for i in n:
			if raw[offset + n * 24 + i * 4 + 3] == 33:
				glass[Vector3i((vertices[i] * 1000.).round())] = true
		offset += 36 * n + 4 * int(part.indexCount)
	return glass


func _run() -> void:
	var glass := _glass()
	var rime := Rime.new()
	root.add_child(rime)
	var verified := {}
	for key: String in Rime.WINDOWS:
		rime.sample(key, .4, 125.5)
		var active := rime._active
		if not active.is_visible_in_tree() or rime.get_children().filter(func(w): return w.visible).size() != 1:
			failures.append("未独立显示 " + key)
		var shot: Array = Grounds.SHOTS[key]
		for t in [0., .5, 1.]:
			var eye: Vector3 = shot[1].lerp(shot[2], t)
			var aim: Vector3 = shot[3].lerp(shot[4], t)
			var plane := Plane(active.global_basis.z, active.global_position)
			var hit = plane.intersects_ray(eye, (aim - eye).normalized())
			if hit == null or not active.get_aabb().grow(.01).has_point(active.to_local(hit)):
				failures.append("视轴离窗 " + key)
		var arrays := active.mesh.surface_get_arrays(0)
		var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
		var uv: PackedVector2Array = arrays[Mesh.ARRAY_TEX_UV]
		for i in vertices.size():
			if uv[i].x > 3.5:
				continue
			var p := active.to_global(vertices[i] - Vector3.BACK * Rime.BIAS)
			var mm := Vector3i((p * 1000.).round())
			if not glass.has(mm):
				failures.append("玻璃错位 %s %s" % [key, mm])
			verified[mm] = true
		rime.sample("", 1., 125.8)
		if rime.visible or rime._active != null:
			failures.append("切出仍可见 " + key)
		rime.sample(key, .4, 125.5)
		if active != rime._active or rime._ice.get_shader_parameter("seconds") != 125.5:
			failures.append("重入未还原 " + key)
	rime.conceal()
	rime.free()
	for issue in failures:
		push_error(issue)
	print("霜窗 5 个镜头，检查 %d 个玻璃顶点，%d 项异常" % [verified.size(), failures.size()])
	quit(0 if failures.is_empty() else 1)
