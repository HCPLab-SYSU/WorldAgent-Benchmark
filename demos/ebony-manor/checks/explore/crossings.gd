extends SceneTree
## 由 tools/explore/bake.py 在临时工程运行。逐段送入镜头相对移动，检查双向通行和实际高度。
const Walk = preload("res://explore/promenade.gd")
var walker = Walk.new()
var restored = Walk.new()
var directory := {}
var seen := {}
var failures := 0
var frames := 0


func locate(x: float, z: float) -> String:
	for id in directory:
		var r: Dictionary = directory[id]
		if id != "salon" and r.h > 0 and r.rect.has_point(Vector2(x, z)):
			return id
	return "courtyard" if z < -6. else ("gate" if abs(x) < 6.5 and z < 20. else "garden")


func _check(test: bool, msg: String):
	if not test:
		printerr(msg)
		failures += 1


func _go(target: Vector2, fast: bool) -> bool:
	for i in 1600:
		var pos := Vector2(walker.eye.x, walker.eye.z)
		var diff := target - pos
		if diff.length() < .009:
			return true
		var prev: Vector3 = walker.eye
		var yaw := .62
		var dt := minf(1. / (23. if fast else 60.), diff.length() / (4.5 if fast else 2.25))
		walker.advance(dt, diff.normalized().rotated(yaw), yaw, fast)
		frames += 1
		seen[walker.area] = true
		restored.start(self, walker.eye, walker.area)
		if restored.eye != walker.eye or restored.area != walker.area:
			_check(false, "恢复后移位 %s %s -> %s %s" % [walker.area, walker.eye, restored.area, restored.eye])
			return false
		if prev.distance_to(walker.eye) < .00001 or absf(prev.y - walker.eye.y) > .21:
			break
	_check(false, "阻塞或高差异常 %s -> %s" % [walker.eye, target])
	return false


func _route(stops: Array):
	walker.start(self, Vector3.ZERO, "hall")
	for p in stops:
		if not _go(Vector2(p[0], p[1]), true):
			return
	if walker.area == "salon":
		_check(absf(walker.eye.y - 5.48) < .005, "会客室高度不符")
	stops.pop_back()
	stops.reverse()
	stops.append([0., 0.])
	for p in stops:
		if not _go(Vector2(p[0], p[1]), false):
			return
	_check(absf(walker.eye.y - 1.6) < .005, "下楼后高度不符")


func _cross_doors(assets: Array):
	var doors := {}
	for block in assets:
		for part in block.parts:
			if part.kind == "door":
				var p := Vector2(part.anchor[0], part.anchor[2]).snapped(Vector2(.001, .001))
				doors[p] = Vector2.RIGHT if int(part.side) % 2 else Vector2.DOWN
	for p: Vector2 in doors:
		var axis: Vector2 = doors[p]
		var a := p - axis * .55
		var b := p + axis * .55
		walker.start(self, Vector3(a.x, 0, a.y), locate(a.x, a.y))
		_check(_go(b, true) and _go(a, false), "门洞无法往返 " + str(p))
	print("Doors ", doors.size(), " x 2")


func _check_clearance_edges():
	# 同一扇楼梯入口，左边缘上层图的净距不足，首层仍是开敞地坪。
	for fps in [23., 60., 120.]:
		walker.start(self, Vector3(2.44, 1.6, -.8), "landing")
		for i in ceili(.12 * fps):
			walker.advance(1. / fps, Vector2.LEFT, 0., false)
		_check(walker.eye.x < 2.21 and walker.area == "hall" and absf(walker.eye.y - 1.6) < .005,
			"梯脚侧向退回受阻，帧率 %s，位置 %s" % [fps, walker.eye])
		# 沿倒地演员腰腿之间的空隙直行，不能陷进旧的分离圆弧。
		walker.start(self, Vector3(0., 1.6, .255), "hall")
		walker.neighbors({"fallen": {"x": 1., "z": 0., "yaw": 0., "status": "dead"}})
		for i in ceili(.2 * fps):
			walker.advance(1. / fps, Vector2.RIGHT, 0., true)
		_check(absf(walker.eye.x - (1. - Walk.BODY_GAP)) < .001 and absf(walker.eye.z - .255) < .001,
			"倒地演员侧面净距异常，帧率 %s，位置 %s" % [fps, walker.eye])
	for was_up in [false, true]:
		_check(absf(Walk.flight_split(-4.03, was_up) - Walk.LANDING_SPLIT) < .007,
			"梯段与平台的飞行判层不连续")
	# 两个落点均可站立，但直线穿过大厅陈设。测试前确保没有前一段的演员。
	walker.start(self, Vector3(-2.72, 0., -4.), "hall")
	var beyond := Vector2(-1.48, -4.)
	_check(walker._ground.sample(beyond) >= Walk.RADIUS and
		not walker._clear_retreat(walker._ground, walker._point, beyond), "近身避让穿过陈设")


func _initialize():
	var info = JSON.parse_string(FileAccess.get_file_as_string("res://art/estate/manor.json"))
	for r in info.directory:
		r.rect = Rect2(r.x - r.w / 2, r.z - r.d / 2, r.w, r.d)
		directory[r.id] = r
	directory.salon = {"rect": Rect2(-19.499, -5.9, 11, 9)}
	_route([[0, -13], [-21, -13]])
	_route([[-13, 0], [-13, 4.5], [-14.5, 4.5], [-14.5, 18.6], [-11.7, 18.6], [-11.7, 23]])
	_route([[0, 17.5], [8, 17.5], [8, 32], [0, 32]])
	_route([[21, 0], [21, 32], [17.5, 32]])
	_route([[11.3, 0], [11.3, 32]])
	_route([[0, 8], [19.5, 8]])
	_route([[3.49, 0], [3.49, -4.95], [5.5, -4.95], [5.5, -1.5], [5.5, -4.95],
			[-7.26, -4.95], [-7.26, -2.6], [-13.7, -2.6]])
	for id in directory:
		_check(id in seen, "未抵达 " + id)
		var p: Vector2 = directory[id].rect.get_center()
		walker.start(self, Vector3(p.x, 0, p.y), id)
		_check(walker.area == id, "落点越界 " + id + " -> " + walker.area)
	_check("landing" in seen and "garden" in seen, "未经过二层或庭园")
	# 选到共用墙面、落在家具上方或误选另一楼层的点，均须落到指定区域的可行走处。
	for id in ["hall", "east", "dining", "generator", "salon", "landing"]:
		var p := Vector3(-14.5, 0., 21.) if id == "generator" else Vector3(6.5, 0., 3.)
		walker.start(self, p, id)
		var field = walker._gallery if walker._up else walker._ground
		_check(walker.area == id and field.sample(walker._point) >= Walk.RADIUS, "无效地图落点 " + id)
	_cross_doors(info.assets)
	_check_clearance_edges()
	# 相机要让开演员。若定位后演员与相机重叠，必须能退出。
	walker.start(self, Vector3.ZERO, "hall")
	walker.neighbors({"visitor": {"x": 1., "z": 0., "yaw": 0., "status": "active"}})
	walker.advance(.55, Vector2.RIGHT, 0., true)
	_check(absf(walker.eye.x - .54) < .001, "穿过人物")
	walker.neighbors({"visitor": {"x": walker.eye.x, "z": 0., "yaw": 0., "status": "active"}})
	walker.advance(.2, Vector2.LEFT, 0., true)
	_check(walker.eye.x < -.2, "人物挡住退路")
	# 在内廊朝实墙斜向快走，应沿墙滑行，不能穿到东翼房内。
	walker.start(self, Vector3(8, 0, 3), "east")
	walker.advance(.9, Vector2(1, .5), 0., true)
	_check(walker.eye.x < 9.4 and walker.eye.z > 4., "穿墙或贴边卡住")
	# 主梯下的北侧过道不应把人送到楼上。
	walker.start(self, Vector3(0, 0, -4.95), "hall")
	if _go(Vector2(3.49, -4.95), true):
		_check(walker.area == "hall" and walker.eye.y < 1.7, "桥下串层")
	# 正面撞上廊桥栏杆、发电机组或楼梯侧缘时，不能掉到下层或穿过家具。
	walker.start(self, Vector3(-2, 5.48, -4.95), "landing")
	walker.advance(1., Vector2.DOWN, 0., true)
	_check(walker.eye.z < -4.25 and walker.eye.y > 5.4, "越过廊桥栏杆")
	walker.start(self, Vector3(-14.5, 1.6, 18.6), "generator")
	walker.advance(1., Vector2.DOWN, 0., true)
	_check(walker.eye.z < 21., "穿过发电机组")
	walker.start(self, Vector3(3.49, 3., -2.5), "landing")
	walker.advance(.86, Vector2.RIGHT, 0., true)
	_check(walker.eye.x < 4.61 and walker.area == "landing", "越过楼梯扶手")
	# 从主梯左侧斜着跨过第一阶，不能被当成已经走到上层转角。
	for angle in [45., 52., 60.]:
		walker.start(self, Vector3(2.6, 1.6, -.67), "hall")
		for i in 12:
			var h: float = walker.eye.y
			walker.advance(1. / 60., Vector2.UP, deg_to_rad(angle), true)
			_check(absf(walker.eye.y - h) < .1, "楼梯脚误跳至西侧高廊 " + str(walker.eye))
			restored.start(self, walker.eye, walker.area)
			_check(restored.eye.is_equal_approx(walker.eye), "楼梯斜向落点恢复失败")
	print("Promenade ", frames, " frames, ", seen.size(), " areas, ", failures, " failures")
	quit(int(failures > 0))
