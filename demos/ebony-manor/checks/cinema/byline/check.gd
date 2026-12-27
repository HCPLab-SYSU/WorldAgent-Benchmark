extends SceneTree
## --headless --audio-driver Dummy --path game --script <本文件绝对路径>
const Byline = preload("res://cinema/episodes/byline.gd")
const Table = preload("res://cinema/evidence.gd")
var table := Table.new()
var proof := Byline.new(table)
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


func _print_area(index: int):
	var ink := ""
	var visible_text := ""
	for label: Label3D in proof.find_children("*", "Label3D", true, false):
		ink += label.text
		for c in label.text:
			_check(label.font.has_char(c.unicode_at(0)), "缺字 " + c)
		var lower := label.text in ["Last line by", "Cole"]
		var reading := lower == (index == 415)
		if reading:
			visible_text += label.text
			_check(label.is_visible_in_tree(), "漏印 " + label.text)
		# 用整行字框四角测越界，尤其避免在较窄的画面边缘看见下一栏。
		var size := label.font.get_string_size(label.text, HORIZONTAL_ALIGNMENT_CENTER, -1, label.font_size)
		for corner in [Vector2(-1, -1), Vector2(1, -1), Vector2(1, 1), Vector2(-1, 1)]:
			var p: Vector2 = size * corner * label.pixel_size * .5
			var point := label.to_global(Vector3(p.x, p.y, 0.))
			var uv := lens.unproject_position(point) / lens.get_viewport().get_visible_rect().size
			if reading:
				_check(Rect2(.10, .09, .8, .63 if lower else .78).has_point(uv), "字框越界 " + label.text + str(uv))
			else:
				_check(uv.y > 1. if lower else uv.y < 0., "串栏 " + label.text + str(uv))
	_check(ink == "Winter GardenByVeraLast line byCole", "署名页文字")
	_check(visible_text == ("Last line byCole" if index == 415 else "Winter GardenByVera"), "署名次序")


func _run():
	if DisplayServer.get_name() != "headless":
		quit(2)
		return
	var movie: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	var view := SubViewport.new()
	root.add_child(view)
	for node in [table, proof, cast, lens]:
		view.add_child(node)
	var before := lens.transform
	var angle := lens.fov
	var sheet: Node3D
	_check(movie.cuts[412].shot == "prop:draft" and movie.cuts[412].id == "08_090" and movie.cuts[413].text.ends_with("《冬园》。作者，薇拉。"), "作者剪辑点")
	_check(movie.cuts[414].text == "还有一行。" and movie.cuts[415].text == "末句，科尔。", "末句剪辑点")
	for index in movie.cuts.size():
		_check(Byline.active(index, 0.) == (index in [412, 415]), "侵入其他镜头 %d" % index)
	for size in [Vector2i(1600, 900), Vector2i(1200, 900), Vector2i(2100, 900)]:
		view.size = size
		var poses := {}
		for index in [412, 413, 414, 415, 416, 415, 412, 125]:
			var cut: Dictionary = movie.cuts[index]
			var on: bool = index in [412, 415]
			for frame in [0, cut.duration - 1]:
				var seconds: float = (cut.start + frame) / 30.
				var shown := proof.compose({"lens":lens}, cast, null, movie.scenes[cut.scene], cut, index, seconds)
				_check(on == shown and proof.visible == on and table.visible == on, "插镜切换")
				if not on:
					_check(before.is_equal_approx(lens.transform) and is_equal_approx(lens.fov, angle)
						and not lens.attributes and not lens.environment, "相机归还")
					cast.show()
					continue
				if not sheet:
					sheet = proof._sheet
				_check(sheet == proof._sheet and not cast.visible and not table._set.draft.visible, "原稿或演员叠放")
				_print_area(index)
				if poses.has(index):
					_check(lens.global_transform.is_equal_approx(poses[index]), "定机位或倒放失配")
				poses[index] = lens.global_transform
	table.show_insert("draft", 0., 0., {"lens":lens})
	_check(table._set.draft.is_visible_in_tree() and not proof.visible, "第三章原稿未复原")
	table.conceal()
	view.free()
	print("EBONY_BYLINE errors=", failures)
	quit(int(failures != 0))
