extends SceneTree
## 用独立 APPDATA、LOCALAPPDATA 和 --headless --audio-driver Dummy --path game --script <本文件绝对路径>。
const Paper = preload("res://cinema/episodes/paper_cut.gd")
const Whale = preload("res://cinema/evidence/whale.gd")
const Shears = preload("res://cinema/episodes/paper/shears.gd")
const Cast = preload("res://actors/cast.gd")
const Table = preload("res://cinema/evidence.gd")
var table := Table.new()
var prop := Paper.new(table)
var cast := Cast.new()
var lens := Camera3D.new()
var failures := 0
var data: Dictionary


func _initialize():
	call_deferred("_run")


func check(condition: bool, reason: String):
	if not condition:
		if failures < 10:
			printerr("FAIL ", reason)
		failures += 1


func _hits(node: Node3D, origin: Vector3, direction: Vector3) -> bool:
	for part in node.find_children("*", "MeshInstance3D", true, false):
		var faces: PackedVector3Array = part.mesh.get_faces()
		var ray: Vector3 = part.to_local(origin)
		var travel: Vector3 = part.global_basis.inverse() * direction
		for i in range(0, faces.size(), 3):
			if Geometry3D.ray_intersects_triangle(ray, travel, faces[i], faces[i+1], faces[i+2]) != null:
				return true
	return false


func _check_eye(whale: Node3D):
	var hole := whale.to_global(Vector3(Whale.EYE.x, Whale.THICKNESS * .5, Whale.EYE.y))
	var sight := (hole - lens.global_position).normalized()
	check(not _hits(whale, lens.global_position, sight), "针眼不透底")
	for axis in [Vector3.LEFT, Vector3.RIGHT, Vector3.FORWARD, Vector3.BACK]:
		check(_hits(whale, hole + Vector3.UP + axis * .038, Vector3.DOWN), "针眼边缘未闭合")


func _check_shape():
	var whale := prop._original
	# 原有中央分叉仍在，两侧都保留叶尖。另一个剪口只出现在右叶外缘。
	for tip in [Vector3(.336, 1., -.45), Vector3(.91, 1., -.442)]:
		check(_hits(whale, whale.to_global(tip), Vector3.DOWN), "尾鳍叶尖缺失")
	check(not _hits(whale, whale.to_global(Vector3(.65, 1., -.39)), Vector3.DOWN), "中央分叉被堵")
	var center := (Whale.UPPER + Whale.APEX + Whale.LOWER) / 3.
	for point in [Whale.UPPER, Whale.APEX, Whale.LOWER]:
		var probe := whale.to_global(point.lerp(center, .25) + Vector3.UP)
		check(not _hits(whale, probe, Vector3.DOWN), "右侧剪口未剪透")
		check(_hits(prop._scrap, probe, Vector3.DOWN), "角片与剪口形状不符")


func _check_outline(paper: Node3D, eye: Vector3, frame: int):
	# 按摄影台的有效遮幅检查鼻尖、尾鳍和折起的胸鳍，避免只露出针眼也通过。
	var size := root.get_visible_rect().size
	var scope := Vector2(size.x, size.x / Table.ASPECT)
	var bounds := Rect2(lens.unproject_position(eye), Vector2.ZERO)
	for part: MeshInstance3D in paper.find_children("*", "MeshInstance3D", true, false):
		if part.is_visible_in_tree():
			for vertex in part.mesh.get_faces():
				bounds = bounds.expand(lens.unproject_position(part.to_global(vertex)))
	check(Rect2((size - scope) * .5, scope).encloses(bounds), "纸鲸越过遮幅 %d" % frame)
	check(bounds.size.x >= size.x * .45, "纸鲸过小 %d" % frame)


func _sample(frame: int) -> Array:
	var index := 192 if frame < 0 else 193
	var cut: Dictionary = data.cuts[index]
	var seconds := (float(data.cuts[193].start) + frame) / 30.
	var active := prop.compose({"lens":lens}, cast, null, data.scenes[cut.scene], cut, index, seconds)
	check(active and prop.is_visible_in_tree() and not cast.visible, "手部插镜接管")
	check(not prop._original.visible and table._active == "menu", "重复纸片")
	var blade := prop._scissors
	var paper := prop._paper
	check(blade.visible == (frame < 28), "剪刀退场时刻 %d" % frame)
	check(prop._hand.visible == (frame < 55), "手套退场时刻 %d" % frame)
	var eye := paper.to_global(Vector3(Whale.EYE.x, Whale.THICKNESS, Whale.EYE.y))
	if frame < 0:
		check(not lens.is_position_in_frustum(eye), "提早露出鲸鱼")
	if frame in [-43, 4]:
		var point := paper.to_global(Whale.APEX)
		check(lens.is_position_in_frustum(point), "豁口出画")
		for leaf in blade.blades:
			check(leaf.to_global(Vector3.BACK * Shears.TIP).distance_to(point) < .0001, "剪尖偏离")
		var edge := Whale.UPPER if frame < 0 else Whale.LOWER
		check(absf(blade.to_local(paper.to_global(edge)).x) < .0001, "剪刃偏离")
	if frame <= 4:
		var notch := Whale.APEX - Vector3.UP * Whale.THICKNESS * .5
		check(prop._scrap.global_position.distance_to(paper.to_global(notch)) < .0001, "纸屑提前掉落")
	if frame == 4:
		_check_shape()
	if frame in [35, 55, 92]:
		_check_eye(paper)
	if frame == 32:
		check(lens.is_position_in_frustum(prop._hand.to_global(Vector3(-.71, .17, -.125))), "未见托纸的手")
	if frame >= 55:
		check(lens.is_position_in_frustum(eye) and not blade.visible and not prop._hand.visible, "缺少完整纸样")
		_check_outline(paper, eye, frame)
		check(paper.global_transform.is_equal_approx(prop._original.global_transform), "菜单位置")
		check(absf(prop._scrap.position.y + .009) < .0001, "纸屑未落稳")
	return [lens.global_transform, prop._paper.transform, prop._scrap.transform, prop._hand.transform,
		blade.transform, blade.blades[0].transform, blade.blades[1].transform]


func _run():
	if DisplayServer.get_name() != "headless":
		quit(2)
		return
	root.size = Vector2i(1600, 900)
	root.add_child(lens)
	root.add_child(cast)
	root.add_child(table)
	root.add_child(prop)
	cast.add_actor("detective")
	data = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	check(data.cuts[192].id == "04_038" and data.cuts[193].shot == "prop:menu", "剪辑点")
	check(not Paper.active(192, 96. / 30.) and not Paper.active(194, 0.), "跨场")
	var before := lens.global_transform
	var poses := {}
	for f in range(-66, 93):
		poses[f] = _sample(f)
	for f in range(92, -67, -1):
		if f in [42, 1, -37]:
			prop.conceal()
			check(not prop.visible and prop._original.visible and not table.visible, "退出插镜")
			check(before.is_equal_approx(lens.global_transform) and not lens.environment, "机位未归还")
		var pose := _sample(f)
		check(pose[0].is_equal_approx(poses[f][0]) and pose.slice(1) == poses[f].slice(1), "逆放 %d" % f)
	prop.conceal()
	for u in [0., .5, 1.]:
		table.show_insert("menu", u, 1., {"lens":lens})
		check(prop._original.is_visible_in_tree() and not prop.visible, "污染原摄影台")
		_check_eye(prop._original)
	table.conceal()
	print("EBONY_PAPER_CUT frames=", poses.size(), " errors=", failures)
	prop.free()
	cast.free()
	table.free()
	lens.free()
	quit(int(failures != 0))
