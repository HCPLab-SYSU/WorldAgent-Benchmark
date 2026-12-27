extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/overcoat/check.gd
const Cast = preload("res://actors/cast.gd")
const Photography = preload("res://cinema/photography.gd")
const Overcoat = preload("res://cinema/episodes/overcoat.gd")
var cast := Cast.new()
var photo := Photography.new()
var coat := Overcoat.new()
var film: Dictionary
var errors := {}
var dry: Material
var body: MeshInstance3D


func _initialize():
	_run.call_deferred()


func _check(ok: bool, label: String):
	if not ok:
		errors[label] = true


func _sample(n: int, f: int) -> Array:
	var cut: Dictionary = film.cuts[n]
	var scene: Dictionary = film.scenes[cut.scene]
	var t: float = (cut.start + f) / 30.
	photo._people(cast, scene, cut, n, t, f / 30., cut.duration / 30., f / cut.duration)
	photo.carry.update(cast, scene, cut, t)
	coat.present(photo.rig, cast, scene, cut, n, t)
	photo.rig.apply()
	var butler = cast.drivers.butler
	var glove := Overcoat._joint(butler._sk, butler._forearm[1])
	var wrist := glove * Vector3(.446, .966, -.167)
	_check(wrist.distance_to(coat._towel.global_position) < .0001, "毛巾脱离手腕")
	_check((dry == body.get_active_material(0)) == (n == 253), "入厅前后的干湿切换")
	if n == 253:
		_check(not coat._pocket.visible and not coat._thaw._beads[0].visible, "章卡提前出现衣袖")
		return [wrist]
	var writer = cast.drivers.writer
	var arm := Overcoat._joint(writer._sk, writer._forearm[0])
	var finger := arm * Vector3(-.239, .741, .075)
	var palm := arm * Vector3(-.24, .806, .081)
	var welt := coat._pocket.global_transform * Vector3(-.12, .986, .178)
	var water := coat._thaw._beads[0].global_position
	var tips := glove * Vector3(.445, .813, -.158)
	var gap := tips.distance_to(finger)
	if n == 257 and f == 150:
		_check(gap < .14 and gap > .05, "马丁试接，双手仍有间距")
		_check(welt.distance_to(palm) > .20, "护袋动作过早")
	if n == 258 and f in [10, 21, 60]:
		_check(gap > .30 and welt.distance_to(palm) < .04, "科尔的手未及时回到袋口")
	var detail := (n == 257 and f >= 65) or (n == 258 and f < 22)
	if n in [257, 258]:
		_check(is_equal_approx(photo.rig.radius, 1.36) == detail, "特写与字幕切换不同步 %d/%d" % [n, f])
	if detail:
		for pt in [palm, welt, tips]:
			var uv: Vector2 = photo.rig.lens.unproject_position(pt) / root.get_visible_rect().size
			_check(Rect2(.13, .08, .74, .62).has_point(uv), "手或口袋出了字幕上方的画幅 %d/%d %s" % [n, f, uv])
	return [wrist, palm, welt, water, tips, photo.rig.anchor]


func _run():
	root.size = Vector2i(1600, 900)
	film = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	root.add_child(cast)
	root.add_child(coat)
	for id in film.scenes[20].actors:
		cast.add_actor(id)
	body = cast.nodes.writer.find_child("Tailoring", true, false)
	dry = body.get_active_material(0)
	photo.acting = Photography.Acting.new(cast)
	photo.rig = Photography.Operator.new(root, null)
	var last: Array = []
	var saved: Array
	for n in range(253, 263):
		if n > 254:
			photo._previous[n] = film.cuts[n - 1]
		for f in int(film.cuts[n].duration):
			var points := _sample(n, f)
			if last.size() == points.size() and f == 0:
				_check(last[0].distance_to(points[0]) < .025 and last[1].distance_to(points[1]) < .025, "跨句手势跳动 %d" % n)
			if n == 257 and f == 134:
				saved = points
				_check(last[3].y - points[3].y > .028, "袖口水珠没有下落")
			last = points
	coat.conceal()
	_check(body.get_active_material(0) == dry and not coat.visible, "退出后未复原")
	var repeat := _sample(257, 134)
	for k in saved.size():
		_check(saved[k].distance_to(repeat[k]) < .0001, "回拖未复现手势、水珠或构图")
	_sample(253, 12)
	coat.conceal()
	_check(cast.nodes.butler.position.is_equal_approx(coat._mark), "马丁的进场位置未复原")
	photo.carry.reset()
	photo.acting.reset()
	print("overcoat ", errors)
	quit(0 if errors.is_empty() else 1)
