extends SceneTree
## 在隔离的发行进程内反复跑楼梯、贴墙转身、斜穿门洞、接近演员并从磁盘续看。
const Visitor = preload("res://explore/visitor.gd")
const Lens = preload("res://camera/lens.gd")
const Reading = preload("res://main/reading.gd")
const Timeline = preload("res://world/timeline.gd")
const STARTS = [
	[3.49, -.4, false], [2.61, -.78, false], [4.38, -.78, false], [3.49, -4.86, false],
	[5.45, -3., false], [3.49, -3.95, false], [3.49, -.95, true], [3.49, -3.98, true],
	[2.5, -4.49, true], [4.47, -4.45, true], [5.49, -1.55, true], [5.49, -4.84, true],
	[.86, -4.93, true], [-7.45, -4.66, true], [-8.42, -2.62, true]
]

var visitor = Visitor.new()
var path = visitor.path
var other = Visitor.new().path
var clock = Timeline.new()
var reader = Reading.new()
var rng := RandomNumberGenerator.new()
var rig
var stage
var frame: Dictionary
var frames := 0
var switches := 0
var saved := 0
var restored := 0
var failures := 0


func _initialize():
	call_deferred("_run")


func _run():
	# 绝不在玩家真实的续看目录里写入。
	var work := OS.get_environment("EBONY_WORK").replace("\\", "/")
	if not work.get_file().begins_with("roam-") or not OS.get_user_data_dir().begins_with(work + "/User/"):
		push_error("请使用 checks/windows.ps1 -Check roam 启动隔离检查")
		quit(1)
		return
	stage = Lens.Level.new()
	root.add_child(stage)
	stage.add_child(stage.lights)
	stage.lights.install(Sky.new())
	stage.add_child(stage.weather)
	stage.add_child(stage.salon)
	rig = Lens.new(root, stage)
	visitor.place(stage, rig, "hall")
	reader.load_user(rig, clock)
	rng.seed = 141219
	frame = clock.at(0.)
	_stairs()
	_turns()
	_wander()
	print("WALK frames=", frames, " floors=", switches, " restored=", restored, " saves=", saved)
	frame = clock.at(0.)
	_doors()
	_people()
	_from_each_room()
	_busy_spots()
	print("EBONY_ROAM frames=", frames, " failures=", failures)
	quit(int(failures > 0))


func _check(ok: bool, reason: String):
	if not ok:
		failures += 1
		if failures <= 8:
			print("FAIL ", reason, " 帧 ", frames, " 时刻 ", frame.time, " 位置 ", path.eye)


func _place(p: Vector2, upper := false):
	var room: String = stage.locate(p.x, p.y)
	if upper:
		room = "salon" if p.x < -8.499 else "landing"
	path.start(stage, Vector3(p.x, 0., p.y), room)
	rig.walk_eye(path.eye, path.area)
	_check(path._point.distance_to(p) < .002, "落点偏移")


func _restore():
	other.start(stage, path.eye, path.area)
	restored += 1
	_check(other.eye == path.eye and other.area == path.area and other._up == path._up, "恢复到错误楼层")


func _disk():
	var point := {
		"time": frame.time, "speed": 3, "direction": 1, "rig": rig.remember(), "running": false, "roaming": true
	}
	if not reader.save_latest(point):
		_check(false, "不能写入续看位置")
		return
	var fresh = Reading.new()
	fresh.load_user(rig, clock)
	_check(fresh.latest == point and rig.restore(fresh.latest.rig), "不能读回续看位置")
	var new_visitor = Visitor.new()
	new_visitor.enter(stage, rig)
	_check(new_visitor.path.eye == path.eye and new_visitor.path.area == path.area, "续看后位置改变")
	saved += 1


func _move(dir: Vector2, dt: float, fast := true) -> float:
	var before: Vector3 = path.eye
	var was_up: bool = path._up
	rig.yaw = rng.randf_range(-PI, PI)
	visitor.advance(rig, frame, dt, dir.normalized().rotated(rig.yaw), 0., fast)
	frames += 1
	var step := Vector2(before.x, before.z).distance_to(path._point)
	_check(absf(before.y - path.eye.y) <= step + .003, "高度突变，起点 " + str(before))
	_check(step <= dt * (4.5 if fast else 2.25) + .008, "超过最大步长")
	if path._up != was_up:
		switches += 1
		_check(
			minf(before.z, path.eye.z) <= -.72 and maxf(before.z, path.eye.z) >= -1.01
			and maxf(before.x, path.eye.x) >= 2.21 and minf(before.x, path.eye.x) <= 4.77,
			"在主梯入口以外换层"
		)
	var field = path._gallery if path._up else path._ground
	_check(path.eye.is_finite() and field.sample(path._point) >= path.RADIUS, "越过通行边界")
	if frames % 23 == 0:
		_restore()
	return step


func _escape():
	for i in 16:
		other.start(stage, path.eye, path.area)
		other.neighbors(frame.poses)
		other.advance(1. / 30., Vector2.from_angle(i * TAU / 16.), 0., true)
		if other._point.distance_to(path._point) > .01:
			return
	_check(false, "各方向均无法离开")


func _reach(target: Vector2, fast := true):
	for i in 350:
		var v: Vector2 = target - path._point
		if v.length() < .003:
			return
		var dt := minf(v.length() / (4.5 if fast else 2.25), rng.randf_range(.009, .063))
		if _move(v, dt, fast) < .0001:
			break
	_check(false, "未能到达 " + str(target))


func _stairs():
	_place(Vector2(3.1, .06))
	for i in 90:
		var x := rng.randf_range(2.87, 4.09)
		_reach(Vector2(x, -1.7))
		_reach(Vector2(6.98 - x, -.4))
		_reach(Vector2(x, -4.79))
		if i % 3 == 0:
			for p in [Vector2(5.47, -4.8), Vector2(5.55, -1.52), Vector2(5.42, -5.02)]:
				_reach(p)
		else:
			for p in [Vector2(-7.32, -4.97), Vector2(-7.18, -2.59), Vector2(-9.88, -2.61),
					Vector2(-7.31, -2.63), Vector2(-7.12, -4.93)]:
				_reach(p)
		_reach(Vector2(6.98 - x, -4.84))
		_reach(Vector2(x, .02), i % 2 == 0)
		if i % 10 == 0:
			_disk()
	# 同一平面坐标在桥上、楼下应分别可存取。
	for p in [Vector2(3.49, -.9), Vector2(3.49, -4.91), Vector2(5.52, -2.5), Vector2(-2., -4.95), Vector2(.7, -5.)]:
		for high in [true, false]:
			_place(p, high)
			_disk()


func _turns():
	for a in STARTS:
		for i in 96:
			_place(Vector2(a[0], a[1]), a[2])
			var dir := Vector2.from_angle(TAU * (i + .4) / 96.)
			var dt: float = [1. / 60., 1. / 23., .12][i % 3]
			for j in ceili(.85 / dt):
				if _move(dir, dt) < .0001:
					_escape()
					break
			_restore()
			for j in ceili(.55 / dt):
				if _move(-dir, dt) < .0001:
					_escape()
					break
			if i == 36:
				_disk()


func _wander():
	_place(Vector2(3.47, -2.67), true)
	for k in 3200:
		if k % 5 == 0:
			frame = clock.at(rng.randf_range(0., clock.duration))
		var dt := rng.randf_range(.008, .055)
		var dir := Vector2.from_angle(rng.randf_range(0., TAU))
		for j in rng.randi_range(7, 37):
			if _move(dir, dt) < .0001:
				_escape()
				break
			if frames % 3000 == 0:
				_disk()
	_disk()


func _from_each_room():
	# 从玩家地图实际给出的落点出发。在各个时段分别跨房、转身、贴边与重载。
	var before := frames
	var starts := 0
	var exits := 0
	var moments = [0., clock.event_time("lights_off"), clock.event_time("storm_off"), clock.duration]
	rng.seed = 120621
	for id: String in visitor.SPOTS:
		for t: float in moments:
			frame = clock.at(t)
			visitor.place(stage, rig, id, frame.poses)
			_check(path.area == id, "地图落点不在指定区域 " + id)
			_restore()
			_escape()
			starts += 1
			for turn in 48:
				var fast := turn % 3 == 0
				var dt: float = [1. / 60., 1. / 30., .12, 1. / 24.][turn % 4]
				var direction := Vector2.from_angle(rng.randf_range(-PI, PI))
				var area: String = path.area
				for i in ceili(.46 / dt):
					if _move(direction, dt, fast) < .0001:
						_escape()
						break
				if path.area != area:
					exits += 1
				if turn == 23:
					# 当场拖动时间轴后，应能从变动的演员身边走开。
					frame = clock.at(rng.randf_range(0., clock.duration))
					_escape()
			_disk()
	_check(starts == 88 and exits > 0, "未覆盖全部地图落点与时段")
	print("MAP starts=", starts, " shifts=", exits, " frames=", frames - before)


func _doors():
	var doors := {}
	for block in stage.record.assets:
		for part in block.parts:
			if part.kind == "door":
				var p := Vector2(part.anchor[0], part.anchor[2]).snapped(Vector2(.001, .001))
				doors[p] = Vector2.RIGHT if int(part.side) % 2 else Vector2.DOWN
	var attempts := 0
	for p: Vector2 in doors:
		var axis: Vector2 = doors[p]
		for side in [-1, 1]:
			for offset in [-.21, .21, -.08, .08]:
				var start: Vector2 = p + axis * .55 * side + axis.orthogonal() * offset
				_place(start)
				for i in 10:
					if _move(p - start, 1. / 30.) < .0001:
						break
				_check((path._point - p).dot(axis) * side < -.23, "斜穿门洞失败 " + str(p))
				attempts += 1
	_check(not doors.is_empty(), "未装载首层门洞")
	print("DOORS count=", doors.size(), " attempts=", attempts)


func _people():
	var contacts := 0
	var overlaps := 0
	for t in [0., 600., 1800., 3600., 7200., 12000., 36000., 64000., 124000., 224000., 355000., clock.duration]:
		frame = clock.at(t)
		for pose in frame.poses.values():
			if pose.status == "out":
				continue
			var center := Vector2(pose.x, pose.z)
			if path._ground.sample(center) >= path.RADIUS:
				_place(center)
				_escape()
				overlaps += 1
			for i in 16:
				var dir := Vector2.from_angle(i * TAU / 16.)
				var p := center - .86 * dir
				if path._ground.sample(p) < path.RADIUS:
					continue
				_place(p)
				for j in 10:
					if _move(dir, 1. / 60.) < .0001:
						break
				var near: Vector2 = path._point
				_check(near.distance_to(center) >= .458, "穿过演员")
				_escape()
				for j in 5:
					_move(-dir, 1. / 60.)
				_check(near.distance_to(path._point) > .01, "遇到演员无法后退")
				contacts += 1
	_check(contacts > 0 and overlaps > 0, "缺少近身样本")
	print("PEOPLE approaches=", contacts, " overlaps=", overlaps)


func _busy_spots():
	# 这些时刻有人经过地图的预设落点。直接进入步行和从空中落地都要原地避让。
	var moments := {
		"gate": 87360., "vestibule": 92880., "shed": 74880., "hall": 98640., "study": 98880.,
		"kitchen": 64920., "dining": 77880., "corridor": 61200., "doctor": 81240.,
		"rear": 302520., "writer": 327720.
	}
	for id in moments:
		frame = clock.at(moments[id])
		var spot: Vector4 = visitor.SPOTS[id]
		var at := Vector2(spot.x, spot.y)
		_place(at)
		_disk()  # 续看须精确恢复相机，即使此刻恰好有演员经过。
		visitor.enter(stage, rig, frame.poses)
		var landed: Vector3 = path.eye
		visitor.place(stage, rig, id, frame.poses)
		_check(path.eye == landed and rig.room == id, "落地和地图落点不一致 " + id)
		_check(path._point != at and path._point.distance_to(at) < 1., "未在原地附近避让 " + id)
		for pose in frame.poses.values():
			if pose.status != "out":
				_check(path._point.distance_to(Vector2(pose.x, pose.z)) >= .459, "落在人身上 " + id)
		_restore()
		_escape()
	# 餐厅的女佣站在家具旁。斜着贴边走，家具的切向修正不能把视点挤回她身上。
	frame = clock.at(46800.)
	var maid := Vector2(frame.poses.maid.x, frame.poses.maid.z)
	var start := maid + Vector2.from_angle(PI / 8.) * .461
	var before := frames
	for dt in [1. / 60., 1. / 30., .12]:
		for i in 16:
			_place(start)
			_move(Vector2.from_angle(TAU * i / 16.), dt)
			_check(path._point.distance_to(maid) >= .459, "贴墙挤入女佣的站位")
			_escape()
	print("BUSY landings=", moments.size(), " slides=", frames - before)
