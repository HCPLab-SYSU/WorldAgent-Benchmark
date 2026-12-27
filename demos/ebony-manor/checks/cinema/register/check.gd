extends SceneTree
## 用独立 APPDATA、LOCALAPPDATA 和 --headless --audio-driver Dummy --path game --script <本文件绝对路径>。
const Register = preload("res://cinema/episodes/register.gd")
const Leaf = preload("res://cinema/episodes/register/leaves.gd")
const Cast = preload("res://actors/cast.gd")
const Table = preload("res://cinema/evidence.gd")
const Lang = preload("res://locale/language.gd")
var table := Table.new()
var book := Register.new(table)
var cast := Cast.new()
var lens := Camera3D.new()
var data: Dictionary
var failures := 0


func _initialize():
	call_deferred("_run")


func check(condition: bool, reason: String):
	if not condition:
		if failures < 10:
			printerr("FAIL ", reason)
		failures += 1


func _letters(subject: Node3D, expected: String):
	var printed := ""
	for glyph in subject.find_children("*", "Label3D", true, false):
		printed += glyph.text
		for c in glyph.text:
			check(glyph.font.has_char(c.unicode_at(0)), "缺字 " + c)
	check(printed == expected.replace(" ", ""), "出现非原文或遗漏了证词")


func _frame(index: int, f: int) -> Array:
	var cut: Dictionary = data.cuts[index]
	if Lang.english_voice():
		cut = cut.duplicate()
		cut.mouth = Lang.mouth(cut)
		cut.length = cut.length_en
	var time := (float(cut.start) + f) / 30.
	var active := book.compose({"lens":lens}, cast, null, data.scenes[cut.scene], cut, index, time)
	var ledger := index == 120
	var slot := "draft" if ledger else "book"
	check(active and book.is_visible_in_tree() and not cast.visible, "插镜")
	check(table._active == slot and not table._set[slot].visible, "叠放")
	check(book._ledger.visible == ledger and book._novel.visible != ledger, "错页")
	var tip := Vector3.ZERO
	if not ledger:
		var vertices: PackedVector3Array = book._turn.mesh.surface_get_arrays(0)[Mesh.ARRAY_VERTEX]
		tip = vertices[Leaf.NX + (Leaf.NX + 1) * (Leaf.NZ >> 1)]
		if index == 114 or f >= cut.duration - 5:
			check(tip.x < -2.12 and tip.y < .2, "书页未落下")
	if index == 113:
		if f == 100:
			check(tip.x > 1.85 and tip.y > .55, "翻书起点")
		if f == 122:
			check(absf(tip.x) < .18 and tip.y > 2., "书页未翻到正中")
		if f in [100, 122]:
			check(lens.is_position_in_frustum(book.to_global(tip)), "书页动作出画")
	elif index == 114 or f >= 84:
		var subject := book._ledger if ledger else book._novel
		for glyph in subject.find_children("*", "Label3D", true, false):
			var center := lens.unproject_position(glyph.global_position) / root.get_visible_rect().size
			check(Rect2(.08, .22, .84, .49).has_point(center), "文字越界 " + glyph.text)
	else:
		for x in [.799, 1.03]:
			check(lens.is_position_in_frustum(book.to_global(Vector3(x, .29, -.57))), "圈记出画")
		if f <= 48:
			check(not lens.is_position_in_frustum(book.to_global(Vector3(1.19, .29, -.57))), "圈记前抢读")
	return [lens.global_transform, tip]


func _run():
	if DisplayServer.get_name() != "headless":
		quit(2)
		return
	root.add_child(lens)
	root.add_child(cast)
	root.add_child(table)
	root.add_child(book)
	data = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	check(data.fps == 30 and data.cuts[113].duration > 122 and data.cuts[113].start + data.cuts[113].duration == data.cuts[114].start, "翻书时段")
	check(data.cuts[113].id == "03_016" and data.cuts[114].id == "03_017" and data.cuts[120].id == "03_023", "剪辑点")
	check(not Register.active(113, 99. / 30.) and not Register.active(115, 0.), "翻书分界")
	check(not Register.active(119, 0.) and not Register.active(121, 0.), "登记册分界")
	var before := lens.global_transform
	var poses := {}
	for index in [113, 114, 120]:
		for f in range(100 if index == 113 else 0, int(data.cuts[index].duration)):
			poses[Vector2i(index, f)] = _frame(index, f)
			if index == 113 and f > 100:
				check(poses[Vector2i(index, f)][1].x <= poses[Vector2i(index, f - 1)][1].x + .00001, "翻页中途反向")
	var lines: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://locale/en/lines/03.json"))
	_letters(book._novel, "27" + lines["03_017"])
	_letters(book._ledger, "REGISTERNo. 13" + lines["03_023"].get_slice("says, ", 1).trim_suffix("."))
	var reverse := poses.keys()
	reverse.reverse()
	for key in reverse:
		if key.y == 109:
			book.conceal()
			check(not book.visible and not table.visible and table._active == "", "退出")
			check(before.is_equal_approx(lens.global_transform) and not lens.environment and not lens.attributes, "归还摄影机")
		var pose := _frame(key.x, key.y)
		check(pose[0].is_equal_approx(poses[key][0]) and pose[1].is_equal_approx(poses[key][1]), "逆放")
	Lang.en = true
	check(not Lang.line("03_017", "").is_empty(), "英文纸面译文缺失")
	seed(17079)
	reverse.shuffle()
	for key in reverse:
		book.conceal()
		var pose := _frame(key.x, key.y)
		check(pose[0].is_equal_approx(poses[key][0]) and pose[1].is_equal_approx(poses[key][1]), "英语配音跳转")
	book.conceal()
	for slot in ["draft", "book"]:
		table.show_insert(slot, .5, 1., {"lens":lens})
		check(table._set[slot].is_visible_in_tree() and not book.visible, "污染原有物件")
		table.conceal()
	print("EBONY_REGISTER frames=", poses.size(), " errors=", failures)
	book.free()
	cast.free()
	table.free()
	lens.free()
	quit(int(failures != 0))
