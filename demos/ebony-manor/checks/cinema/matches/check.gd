extends SceneTree
## 使用独立 APPDATA、LOCALAPPDATA 和 --headless --audio-driver Dummy --path game --script <本文件绝对路径>。
const Matches = preload("res://cinema/episodes/matches.gd")
const Box = preload("res://cinema/episodes/matches/box.gd")
const Cast = preload("res://actors/cast.gd")
const Table = preload("res://cinema/evidence.gd")
var table := Table.new()
var prop := Matches.new(table)
var cast := Cast.new()
var lens := Camera3D.new()
var failures := 0


func _initialize():
	call_deferred("_run")


func check(ok: bool, why: String):
	if not ok:
		if failures < 10:
			printerr("FAIL ", why)
		failures += 1


func _check_grip():
	# 合指后形态键为零，直接量两个指腹到木梗轴线的距离，排除只让手的原点跟随。
	var skin := prop._cole._skin
	var nearest := Vector2(INF, INF)
	for vertex in skin.mesh.surface_get_arrays(0)[Mesh.ARRAY_VERTEX]:
		var p := prop._match.to_local(skin.to_global(vertex))
		if p.x < .49 or p.x > .70:
			continue
		var side := int(p.x < Box.GRIP)
		nearest[side] = minf(nearest[side], Vector2(p.y, p.z).length())
	check(nearest.x < .027 and nearest.y < .027, "指腹未接触木梗 " + str(nearest))


func _sample(index: int, frame: int) -> Array:
	var start := 995 + index * 107
	check(prop.compose({"lens":lens}, cast, null, {}, {"start":start}, index, (start + frame) / 30.), "接管镜头")
	check(prop.is_visible_in_tree() and not cast.visible and not table._set.draft.visible, "摄影台")
	var stick := prop._match
	var box := prop._box
	var grip := prop._cole
	var f := frame + (36 if index == 40 else (120 if index == 14 else 0))
	var tip := box.to_local(stick.global_position)
	var head := stick.get_node("Head") as MeshInstance3D
	check(head.is_visible_in_tree() and not head.material_override.emission_enabled, "火柴头应始终未燃")
	check(lens.is_position_in_frustum(stick.global_position), "火柴头出画 %d" % f)
	if f <= 42:
		check(tip.distance_to(Box.OFFER) < .00005, "尚未接稳就离开盒面")
	if f < 34:
		check(grip._skin.get_blend_shape_value(0) > .99, "科尔提前合指")
	if f >= 39:
		check(grip._skin.get_blend_shape_value(0) < .001, "科尔松手")
		check(grip.position.distance_to(Vector3.RIGHT * Box.GRIP) < .0001, "指腹脱离木梗")
	if f in [40, 55, 75, 91, 118, 145]:
		_check_grip()
	var flecks := []
	for piece in box._flecks:
		if piece.is_visible_in_tree():
			flecks.append(piece.transform)
	if f < 75 or f >= 84:
		check(flecks.is_empty(), "细屑时点 %d" % f)
	if f in range(75, 81):
		check(not flecks.is_empty(), "漏了划响时的粉屑 %d" % f)
		check(absf(tip.y - Box.CONTACT.y) < .0001, "划歪")
		# 直接从药头网格量到火柴盒的距离。
		var front := INF
		for vertex in head.mesh.surface_get_arrays(0)[Mesh.ARRAY_VERTEX]:
			front = minf(front, box.to_local(head.to_global(vertex)).z)
		check(absf(front - Box.FACE) < .001, "药头离开擦纸 %.6f" % front)
		if f == 75:
			check(absf(tip.x - Box.CONTACT.x) < .0001, "划响对齐")
		if f == 80:
			check(tip.x > .24, "未划至右边")
	if f >= 113:
		check(not box.visible and not prop._roy.is_visible_in_tree(), "未收盒")
	return [lens.transform, box.transform, stick.transform, grip.transform, flecks,
		prop._roy._skin.get_blend_shape_value(0), grip._skin.get_blend_shape_value(0)]


func _run():
	if DisplayServer.get_name() != "headless":
		quit(2)
		return
	root.add_child(lens)
	root.add_child(cast)
	root.add_child(table)
	root.add_child(prop)
	cast.add_actor("detective")
	cast.add_actor("writer")
	for other in [6, 8, 13, 15, 39, 41]:
		check(not Matches.active(other, 0.), "越界")
	var before := lens.transform
	var poses := []
	for frame in 120:
		poses.append(_sample(7, frame))
	check(prop.find_children("*", "Light3D", true, false).is_empty(), "不应有火光")
	for frame in 75:
		var hold := _sample(14, frame)
		check(hold[2] == poses.back()[2] and hold[3] == poses.back()[3], "切回未燃火柴变位")
	for frame in range(83, -1, -1):
		if frame in [83, 39, 1]:
			prop.conceal()
			check(not prop.visible and not table.visible, "切出后未收景")
			check(before.is_equal_approx(lens.transform) and not lens.environment, "机位未归还")
		var recall := _sample(40, frame)
		var original: Array = poses[36 + frame]
		for i in 4:
			check(recall[i].is_equal_approx(original[i]), "回忆动作不一致 %d" % frame)
		check(recall.slice(4) == original.slice(4), "回忆粉屑或指间动作不一致 %d" % frame)
	prop.conceal()
	table.show_insert("draft", 0., 0., {"lens":lens})
	check(table._set.draft.is_visible_in_tree(), "原摄影台未复原")
	table.conceal()
	print("EBONY_MATCHES frames=279 errors=", failures)
	prop.free()
	table.free()
	cast.free()
	lens.free()
	quit(int(failures != 0))
