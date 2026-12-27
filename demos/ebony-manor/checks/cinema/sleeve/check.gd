extends SceneTree
## --headless --audio-driver Dummy --resolution 2560x1440 --windowed --path game --script <本文件路径>
const Table = preload("res://cinema/evidence.gd")
const Sleeve = preload("res://cinema/episodes/sleeve.gd")
const Laundry = preload("res://cinema/episodes/sleeve/laundry.gd")
const Cuff = preload("res://cinema/episodes/sleeve/cuff.gd")
const Lang = preload("res://locale/language.gd")
var table := Table.new()
var prop := Sleeve.new(table)
var cast := Node3D.new()
var lens := Camera3D.new()
var data: Dictionary
var errors := 0
var poses := {}


func _initialize():
	_run.call_deferred()


func _check(value: bool, reason: String):
	if not value:
		if errors < 12:
			printerr("FAIL ", reason)
		errors += 1


func _project(p: Vector3) -> Vector2:
	var screen := lens.get_viewport().get_visible_rect().size
	var uv := lens.unproject_position(p) / screen
	uv.y = .5 + (uv.y - .5) * maxf(1., 2.18 * screen.y / screen.x)
	return uv


func _frame(index: int, f: int) -> Array:
	var cut: Dictionary = data.cuts[index]
	var seconds := (float(cut.start) + f) / 30.
	var ok := prop.compose({"lens":lens},cast,null,data.scenes[cut.scene],cut,index,seconds)
	_check(ok and not cast.visible and table._active == "packet" and prop.visible, "摄影台状态")
	_check(not table.get_node("packet").visible, "原纸封未收起")
	_check(prop._laundry.visible == (index == 77) and prop._jacket.visible == (index == 81), "两件衣服同时出镜")
	var mark := prop._ink.is_visible_in_tree()
	_check(mark == (index == 81 and f >= 84), "落款显隐异常 %d" % f)
	var frame := Rect2(.036,.064,.928,.827)
	if index == 77:
		if f <= 65:
			var stain := _project(prop.to_global(Laundry.STAIN))
			_check(frame.has_point(stain), "红斑出画 %d %s" % [f,stain])
		if f >= 72:
			var coin := _project(prop._coin.global_position)
			_check(frame.has_point(coin), "银币出画 %d %s" % [f,coin])
			_check(prop._coin.position.y >= Laundry.REST.y-.0001, "银币穿过桌面")
		if f >= 145:
			var grip := prop._laundry.get_node("Flatiron/EbonyGrip") as Node3D
			var point := _project(grip.to_global(Vector3.UP*.35))
			_check(frame.has_point(point), "熨斗柄出画 %d %s" % [f,point])
	else:
		var sheet := prop._jacket.get_node("HalfSheet") as Node3D
		var corner := _project(sheet.to_global(Cuff.CORNER))
		if f <= 90:
			_check(frame.has_point(corner), "纸角出画 %d %s" % [f,corner])
		var ink := prop._ink
		_check(ink.get_child_count() == 1 and ink.get_child(0).text == "Vera", "落款之外的文字")
		for x in [-.18,.18]:
			for z in [-.091,.091]:
				var p := ink.to_global(Vector3(x,0,z))
				var ray := prop._cuff.to_local(p)
				if f < 84:
					_check(ray.z < 0., "纸未充分遮挡")
				if f >= 92:
					_check(ray.z > .0 and frame.has_point(_project(p)), "签字未露全 %d %s" % [f,ray])
	return [lens.global_transform, lens.fov, prop._coin.transform if index == 77 else prop._cuff.transform, mark]


func _check_voice(cut: Dictionary):
	# 两条录音的最后一个连续有声段都是名字。核对起音和实际揭示时的发声状态。
	for mode in [1, 2]:
		Lang.audio_mode = mode
		var mouth := Lang.mouth(cut)
		var lead := int(cut.lead)
		var last := mouth.rstrip("0")
		var onset := lead + last.rfind("0") + 1
		_check(mouth.length() == int(cut.length if mode == 1 else cut.length_en), "声轨长度异常 %d" % mode)
		_check(onset == (84 if mode == 1 else 79), "签名起音已变 %d / %d" % [mode, onset])
		_check(onset <= Sleeve.SIGN and Sleeve.SIGN + 8 < lead + last.length(), "签名未在念名期间露全 %d" % mode)
	Lang.audio_mode = 0
	var effects: Array = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/music/foley.json"))
	var rustle := false
	for effect in effects:
		if effect.name == "motifs/sleeve" and int(effect.start) == int(cut.start) + 80:
			rustle = true
	_check(rustle, "抽袖拟音与动作错位")


func _run():
	if DisplayServer.get_name() != "headless":
		quit(2)
		return
	root.add_child(lens)
	root.add_child(cast)
	root.add_child(table)
	root.add_child(prop)
	data = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	_check(data.cuts[77].id == "02_027" and data.cuts[79].id == "02_029" and data.cuts[81].id == "02_031", "台词已变")
	_check_voice(data.cuts[81])
	_check(not Sleeve.active(77,-1./30.) and not Sleeve.active(77,162./30.), "衬衫切点")
	_check(not Sleeve.active(81,31./30.) and not Sleeve.active(81,140./30.), "外套切点")
	for i in [76,78,79,80,82]:
		_check(not Sleeve.active(i,2.), "不应占用问话与插话")
	var original := lens.transform
	for index in [77,81]:
		var start := 0 if index == 77 else 32
		var end := 162 if index == 77 else 140
		var cut: Dictionary = data.cuts[index]
		_check(int(cut.duration) >= end, "专场被台词切断")
		for f in range(int(cut.duration)):
			if f >= start and f < end:
				poses[Vector2i(index,f)] = _frame(index,f)
			else:
				var ok := prop.compose({"lens":lens},cast,null,data.scenes[cut.scene],cut,index,(cut.start + f) / 30.)
				_check(not ok and not prop.visible and not table.visible, "专场占用人物镜头 %d / %d" % [index, f])
		prop.conceal()
		_check(not prop.visible and not table.visible and not lens.environment, "退出后仍占用布景")
		_check(lens.transform.is_equal_approx(original), "退出后镜头未复位")
	for key in [Vector2i(81,139),Vector2i(77,72),Vector2i(81,83),Vector2i(77,0)]:
		_check(_frame(key.x,key.y) == poses[key], "交叉跳转异常")
	var keys := poses.keys()
	keys.reverse()
	for key in keys:
		_check(_frame(key.x,key.y) == poses[key], "倒放异常 %s" % key)
	prop.conceal()
	table.show_insert("packet",.5,1.,{"lens":lens})
	_check(table.get_node("packet").is_visible_in_tree(), "后续纸封被隐藏")
	table.conceal()
	print("EBONY_SLEEVE frames=", poses.size(), " errors=", errors)
	prop.free()
	cast.free()
	table.free()
	lens.free()
	quit(int(errors != 0))
