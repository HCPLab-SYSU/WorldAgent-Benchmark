extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/winter_trail/check.gd
const Cast = preload("res://actors/cast.gd")
const Acting = preload("res://cinema/performance.gd")
const Lens = preload("res://camera/lens.gd")
const Trail = preload("res://cinema/episodes/winter_trail.gd")
const Drift = Trail.Drift
var film: Dictionary
var scene: Dictionary
var cast := Cast.new()
var acting := Acting.new(cast)
var trail := Trail.new()
var rig: Lens
var problems := {}
var samples := 0


func _initialize():
	_run.call_deferred()


func _check(ok: bool, reason: String):
	if not ok:
		problems[reason] = true


func _sample(index: int, frame: int) -> Array:
	var row: Dictionary = film.cuts[index]
	var time: float = (row.start + frame) / 30.
	_check(trail.compose(rig, cast, acting, scene, row, index, time), "场次漏接")
	rig.apply()
	var result := [rig.lens.transform, rig.lens.fov]
	for id in scene.actors:
		var actor: Node3D = cast.nodes[id]
		result.append(actor.transform)
		var sk: Skeleton3D = cast.attention[id]._sk
		for bone in sk.get_bone_count():
			result.append(sk.get_bone_global_pose(bone))
		result.append(cast.attention[id].gaze)
	samples += 1
	return result


func _project(p: Vector3) -> Vector2:
	return rig.lens.unproject_position(p) / root.get_visible_rect().size


func _head(id: String) -> Vector3:
	var eyes = cast.attention[id]
	return eyes._sk.global_transform * eyes._sk.get_bone_global_pose(eyes._neck).origin + Vector3.UP * .12


func _check_snow():
	var vertices: PackedVector3Array = trail._snow.mesh.surface_get_arrays(0)[Mesh.ARRAY_VERTEX]
	var toe := 0
	var heel := 0
	var outside := 0
	for p in vertices:
		if absf(p.x) > 1.45 or p.y > Drift.LEVEL - .02:
			continue
		if p.z > Trail.Mailbox.SITE.z and p.z < 27.:
			outside += 1
		var z := p.z - Drift.FIRST.z
		if z < -.03 and z > -.13:
			toe += 1
		if z > .05 and z < .15:
			heel += 1
	_check(toe > heel and heel > 20, "前掌应较宽并朝北")
	_check(outside == 0, "信箱以外出现凹痕")


func _run():
	film = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	for item in film.scenes:
		if item.key == "prints":
			scene = item
	var first := int(scene.index)
	var coat: Dictionary = film.scenes[int(film.cuts[first].scene) - 1]
	var morning: Array = film.spaces.filter(func(s): return s.before == coat.index)
	_check(morning.size() == 1 and morning[0].space == "morning_table" and morning[0].start == 35880
		and morning[0].start + morning[0].duration == coat.start, "第六章应从清晨空席接到大厅")
	var frost: Array = film.spaces.filter(func(s): return s.before == first + 8)
	var last: Dictionary = film.cuts[first + 7]
	_check(frost.size() == 1 and frost[0].space == "frost" and frost[0].start == last.start + last.duration,
		"足迹末帧应接窗霜空镜")
	_check(coat.key == "coat" and coat.place == "hall" and coat.index == film.chapters[5].index, "第六章应先回大厅")
	_check(film.cuts[first - 1].id == "06_015" and film.cuts[first].shot == "view:trail", "湿外套与足迹未衔接")
	_check(film.cuts[first + 7].shot == "hold" and film.cuts[first + 8].scene != film.cuts[first].scene, "雪地段落边界")
	root.size = Vector2i(2560, 1440)
	root.add_child(cast)
	root.add_child(trail)
	_check_snow()
	rig = Lens.new(root, null)
	for id in scene.actors:
		cast.add_actor(id)
	var expected := {}
	var old := {}
	var biggest := 0.
	var clearance := INF
	var start_y := 0.
	var bend_y := 0.
	for i in range(first, first + 8):
		var cut: Dictionary = film.cuts[i]
		for f in int(cut.duration):
			var pose := _sample(i, f)
			if f == 21:
				expected[i] = pose
			var t: float = (cut.start + f - scene.start) / 30.
			_check(Trail.detail(cut, t) == (t >= 11.78 and i <= first + 3), "足迹特写与立绘时段错位")
			var left := 0.
			for id in scene.actors:
				var head := _head(id)
				var face := _project(head)
				if t >= 5.9 and (t < 11.78 or i >= first + 4):
					_check(face.x > .2 and face.x < .8 and face.y > .064 and face.y < .72, id + " 头部出画")
					_check(face.x > left + .069, "人物面部相互遮挡")
					left = face.x
				if old.has(id):
					biggest = maxf(biggest, old[id].distance_to(head))
				old[id] = head
				for n in Drift.COUNT:
					clearance = minf(clearance, cast.nodes[id].position.distance_to(Drift.center(n)))
			if cut.id == "06_001" and f == 0:
				start_y = _head("detective").y
			if cut.id == "06_001" and f == 104:
				bend_y = _head("detective").y
			if cut.id == "06_002":
				var shoe := _project(Drift.center(1))
				_check(shoe.x > .2 and shoe.x < .8 and shoe.y > .08 and shoe.y < .76, "关键鞋印出画")
			if cut.id == "06_001" and f == 28:
				var sk: Skeleton3D = cast.attention.gardener._sk
				var elbow := sk.global_transform * sk.get_bone_global_pose(sk.find_bone("ElbowR"))
				var hand := elbow * Vector3(-.105, -.418, -.012)
				var ray := elbow.origin.direction_to(hand)
				var at := elbow.origin + ray * ((Drift.LEVEL - elbow.origin.y) / ray.y)
				_check(at.distance_to(Drift.center(1)) < .05, "指向与鞋印不符")
			if cut.id == "06_003" and f >= 170:
				var box := _project(Trail.Mailbox.SITE + Vector3.UP * 1.42)
				var shoe := _project(Drift.FIRST)
				_check(box.x > .2 and box.x < .8 and box.y > .015, "信箱出画")
				_check(shoe.x > .2 and shoe.x < .8 and shoe.y < .73, "起点出画")
	for i in range(first + 7, first - 1, -1):
		_check(expected[i] == _sample(i, 21), "倒放姿态漂移 " + str(i))
	_check(start_y - bend_y > .17, "辨认时未俯身")
	_check(biggest < .09, "人物换位突跳")
	_check(clearance > .325, "踩进鞋印")
	_check(trail.visible and trail._snow.visible, "雪面丢失")
	trail.conceal()
	_check(not trail.is_visible_in_tree(), "换场后积雪仍可见")
	print("雪地辨认 %d 帧，最大头部位移 %.4f，俯身 %.3f 米，距鞋印 %.3f 米，问题 " % [
		samples, biggest, start_y - bend_y, clearance], problems.keys())
	acting.reset()
	trail.free()
	cast.free()
	quit(int(not problems.is_empty()))
