extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/goodnight/check.gd
## 从正式摄影走位取样，量脚底、演员净距和最后可见帧的画外余量。
const Photography = preload("res://cinema/photography.gd")
const Cast = preload("res://actors/cast.gd")
const Walk = preload("res://explore/promenade.gd")
var film: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
var cast := Cast.new()
var photo := Photography.new()
var issues := {}
var floor_field: Walk.Field
var viewport := SubViewport.new()


func _initialize():
	_run.call_deferred()


func _check(ok: bool, key: String, value):
	if not ok and not issues.has(key):
		issues[key] = value


func _sample(index: int, local: float):
	var cut: Dictionary = film.cuts[index]
	var duration: float = cut.duration / 30.
	photo._people(cast, film.scenes[cut.scene], cut, index, cut.start / 30. + local, local, duration, local / duration)
	photo.rig.apply()


func _joint(name: String) -> Vector3:
	var sk: Skeleton3D = cast.drivers.maid._sk
	return sk.global_transform * sk.get_bone_global_pose(sk.find_bone(name)).origin


func _edge(p: Vector3) -> float:
	# 包围盒覆盖头饰、手臂和裙摆，前后跨出的鞋另按骨骼量。
	var lens: Camera3D = photo.rig.lens
	var edge := INF
	var slope := tan(deg_to_rad(lens.fov * .5)) * Vector2(viewport.size).aspect()
	for x in [-.36, .36]:
		for z in [-.36, .36]:
			for y in [0., 1.81]:
				var point := lens.to_local(p + Vector3(x, y, z))
				edge = minf(edge, point.x + point.z * slope)
	for bone in ["HeelL", "HeelR", "ToeL", "ToeR"]:
		var shoe := lens.to_local(_joint(bone))
		edge = minf(edge, shoe.x + shoe.z * slope - .10)
	return edge


func _walk():
	var maid: Node3D = cast.nodes.maid
	_sample(85, film.cuts[85].duration / 30.)
	_check(maid.visible, "道谢时在场", 85)
	var start := maid.transform
	var prev := start
	var left := _joint("ShoeL")
	var right := _joint("ShoeR")
	var slip := 0.
	var clearance := INF
	var gap := INF
	var hidden := -1
	var edge := -INF
	var mid := Transform3D.IDENTITY
	var angle := 0.
	var feet := [0., 0.]
	for f in int(film.cuts[86].duration) * 2:
		_sample(86, f / 60.)
		if not maid.visible:
			if hidden < 0:
				hidden = f
			continue
		_check(hidden < 0, "退场后返场", f)
		if f == 0:
			_check(start.is_equal_approx(maid.transform), "接话跳变", maid.transform)
		if f == 71:
			mid = maid.transform
		var p := maid.position
		edge = _edge(p)
		clearance = minf(clearance, floor_field.sample(Vector2(p.x, p.z)))
		for id in ["detective", "merchant"]:
			gap = minf(gap, p.distance_to(cast.nodes[id].position))
		var a := _joint("ShoeL")
		var b := _joint("ShoeR")
		slip = maxf(slip, minf(a.distance_to(left), b.distance_to(right)))
		feet[0] = maxf(feet[0], _joint("HeelL").y)
		feet[1] = maxf(feet[1], _joint("HeelR").y)
		var sole := minf(minf(_joint("HeelL").y, _joint("HeelR").y), minf(_joint("ToeL").y, _joint("ToeR").y))
		_check(sole > -.012 and sole < .025, "鞋底离地", [f, sole])
		angle = maxf(angle, prev.basis.z.angle_to(maid.basis.z))
		var stride := p - prev.origin
		_check(stride.length() < .03, "步速过快", [f, stride])
		if f >= 55:
			_check(stride.dot(maid.basis.z) > .005, "停步或倒退", f)
		left = a
		right = b
		prev = maid.transform
	_check(hidden > 100, "离场时刻", hidden)
	_check(edge > .02, "隐藏前仍在画内", edge)
	_check(gap > .9 and clearance > .36, "走位净距", [gap, clearance])
	_check(slip < .004 and minf(feet[0], feet[1]) > .035, "支撑脚滑动或未迈步", [slip, feet])
	_check(angle < .085 and start.basis.z.angle_to(prev.basis.z) > .9, "转向异常", angle)
	print("退场帧（60 Hz）", hidden, " 画外余量 ", edge, " 单帧支撑脚位移 ", slip,
		" 人距 ", gap, " 布景净距 ", clearance, " 最大单帧转角 ", angle)
	return mid


func _run():
	var file := FileAccess.open(Walk.DATA, FileAccess.READ)
	floor_field = Walk.Field.new(file)
	file.close()
	viewport.size = Vector2i(2560, 1440)
	root.add_child(viewport)
	viewport.add_child(cast)
	for id in film.scenes[7].actors:
		cast.add_actor(id)
	photo.rig = Photography.Operator.new(viewport, null)
	photo.acting = Photography.Acting.new(cast)
	var previous := {}
	for i in range(83, 94):
		photo._previous[i] = previous
		if film.cuts[i].speaker != "":
			previous = film.cuts[i]
	_check(film.cuts[84].peer == "maid", "道晚安对象", film.cuts[84].peer)
	var mid: Transform3D = _walk()
	viewport.size = Vector2i(5120, 1440)
	_sample(86, 3.)
	var wide_edge := _edge(cast.nodes.maid.position)
	_check(cast.nodes.maid.visible and wide_edge > .02, "超宽屏隐藏前余量", wide_edge)
	viewport.size = Vector2i(2560, 1440)
	var pair := []
	for i in range(87, 94):
		for t in [0., film.cuts[i].duration / 60., film.cuts[i].duration / 30. - .001]:
			_sample(i, t)
			_check(not cast.nodes.maid.visible, "已离场者重现", [i, t])
			if i == 91:
				continue
			var camera: Camera3D = photo.rig.lens
			var framing := [camera.transform, camera.fov]
			if pair.is_empty():
				pair = framing
			_check(pair == framing, "双人对话机位跳动", [i, t])
			for id in ["detective", "merchant"]:
				var uv := camera.unproject_position(cast.nodes[id].position + Vector3.UP * 1.62) / Vector2(viewport.size)
				_check(uv.x > .12 and uv.x < .88 and uv.y > .08 and uv.y < .5, "双人构图", [i, id, uv])
	_sample(86, 71. / 60.)
	_check(cast.nodes.maid.visible and cast.nodes.maid.transform == mid, "倒回走位不一致", 86)
	print("EBONY_GOODNIGHT failures=", issues.size(), " ", issues)
	photo.acting.reset()
	viewport.free()
	quit(int(not issues.is_empty()))
