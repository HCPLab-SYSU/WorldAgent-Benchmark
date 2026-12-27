extends SceneTree
## 独立运行。用真实时间线、房间名录和档案画布验证回退、翻页与跳转。
const Trails = preload("res://world/trails.gd")
const Cast = preload("res://actors/cast.gd")
const BOX := Rect2(20., 20., 1070., 607.)
var recording = preload("res://world/timeline.gd").new()
var stage = preload("res://manor/estate.gd").new()
var canvas = preload("res://ui/engraving.gd").new()
var page = preload("res://ui/trails.gd").new()
var rig := {"subject": "writer"}
var reel := {"position": 0.}
var cast := {"LABELS": Cast.LABELS}
var visit := []
var failures := 0


func visit_moment(seconds, role):
	visit = [seconds, role]


func expect(ok: bool, label: String):
	if not ok:
		failures += 1
		push_error(label)


func _initialize():
	call_deferred("run")


func check_tracks():
	var n := 0
	for id in recording.order:
		var rows = recording.tracks[id]
		var view := Trails.read(recording, id, recording.duration)
		var start = recording.at(0.).poses[id]
		expect(view.origin == Vector2(start.x, start.z), id + " 起点")
		for row in rows:
			if row[0] > recording.duration:
				continue
			n += 1
			var seg = view.segments[rows.find(row)]
			var end := minf(row[1], recording.duration)
			expect(seg.start == row[0] and seg.end == end and seg.complete == (row[1] <= end), id + " 时段")
			for i in seg.path.size():
				var t := minf(row[0] + i * Trails.STEP, end)
				var pose = recording.at(t).poses[id]
				expect(seg.path[i] == Vector2(pose.x, pose.z), id + " 路径偏离")
			expect(seg.path.size() == ceili((end - row[0]) / Trails.STEP) + 1, id + " 采样数量")
		var zero := Trails.read(recording, id, 0.)
		expect(zero.segments.is_empty() and zero.origin == zero.point, id + " 开场")
	print("Checked %d roles, %d visible segments" % [recording.order.size(), n])


func _draw():
	canvas.hits.clear()
	canvas.draw_rect(BOX.grow(20.), canvas.INK)
	page.draw(canvas, self, BOX)


func refresh(t: float):
	reel.position = t
	canvas.queue_redraw()
	await process_frame
	await process_frame


func hit(code: String) -> bool:
	for h in canvas.hits:
		if h[1] == "trail/" + code and canvas.action_at(h[0].get_center()) == h[1]:
			return true
	return false


func run():
	check_tracks()
	stage.lights.install(Sky.new())
	root.add_child(canvas)
	canvas.configure()
	canvas.draw.connect(_draw)
	for id in recording.order:
		canvas.take(id)
	page.open(self)
	await refresh(recording.duration)
	for id in recording.order:
		expect(hit("role/" + id), "人物入口 " + id)
	expect(page._view.status == "out" and not hit("now"), "离场后不能跟随空镜头")
	expect(hit("older") and not hit("newer") and hit("mid/39"), "最新一页")
	var snapshot: Dictionary = page._view
	page.act(self, "older")
	await refresh(recording.duration)
	expect(is_same(page._view, snapshot), "翻页不应重算轨迹")
	expect(hit("newer") and hit("start/32") and not hit("start/39"), "第二页")
	page.act(self, "newer")
	await refresh(43800.0)
	expect(page._view.status != "out" and hit("now"), "回退后恢复在场")
	expect(hit("start/0") and not hit("mid/0") and not hit("older"), "恰好出发")
	await refresh(44123.75)
	var seg = page._view.segments[0]
	expect(not seg.complete and seg.end == reel.position and seg.path[-1] == page._view.point, "在途截断")
	expect(not seg.has("target") and not seg.has("finish") and not hit("start/1"), "隐藏未到达地点与时间")
	page.act(self, "mid/0")
	expect(visit == [(43800. + reel.position) * .5, "writer"], "仅取已行进区间的中点")
	page.act(self, "start/0")
	expect(visit == [43800., "writer"], "回到出发")
	await refresh(46800.)
	expect(page._view.segments[0].complete and not page._view.segments[1].complete, "同刻到达与再出发")
	await refresh(43799.99)
	visit = []
	page.act(self, "start/0")
	expect(visit.is_empty() and not hit("start/0"), "回退后拒绝过期入口")
	page.act(self, "role/gardener")
	await refresh(recording.duration)
	expect(page._view.segments.size() == 23 and not page._view.segments[-1].complete, "截除片尾以后的计划")
	page.act(self, "role/host")
	await refresh(recording.duration)
	expect(page._view.status == "dead" and page._view.segments.is_empty() and hit("home"), "无移动人物")
	canvas.free()
	stage.lights.free()
	stage.salon.free()
	stage.weather.free()
	stage.free()
	if failures == 0:
		print("Trails OK")
	quit(0 if failures == 0 else 1)
