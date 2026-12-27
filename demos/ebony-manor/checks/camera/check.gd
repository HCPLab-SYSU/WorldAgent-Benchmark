extends SceneTree
## 从仓库根目录启动 Godot --headless --audio-driver Dummy --path game --script ../checks/camera/check.gd
const Operator = preload("res://camera/lens.gd")
const Director = preload("res://camera/director.gd")
const Timeline = preload("res://world/timeline.gd")
var rig
var recording = Timeline.new()
var failures := 0
var checks := 0


func _initialize():
	call_deferred("_run")


func _check(ok: bool, note: String):
	checks += 1
	if not ok:
		failures += 1
		printerr("FAIL ", note)


func _roundtrip(label: String):
	var saved: Dictionary = rig.remember()
	var decoded: Dictionary = bytes_to_var(var_to_bytes(saved))
	rig.walk()
	_check(not rig.valid_snapshot(rig.remember()), "试走不能作为观察存档")
	_check(rig.restore(decoded) and rig.remember() == saved, "存取 " + label)


func _flight(label: String):
	var before: Dictionary = rig.remember()
	rig.begin_flight()
	rig.rotate(Vector2(300, 90))
	rig.zoom(-5.)
	rig.steer(2., Vector2.LEFT, 1., true)
	_check(rig.mode == "fly" and rig.subject == "" and rig.prop == "", "飞行 " + label)
	_roundtrip("飞行中 " + label)
	rig.begin_flight()
	_check(rig.remember() == before, "退出飞行 " + label)


func _roam():
	var start = recording.at(0.)
	rig.follow("gardener", start, true)
	rig.switch_eyes(start)
	rig.rotate(Vector2(58, -77))
	rig.update_follow(start)
	var before: Dictionary = rig.remember()
	rig.walk_eye(Vector3(-14., 5.5, -2.), "salon")
	rig.rotate(Vector2(108, -99))
	rig.zoom(-7.)
	var look := Vector3(rig.yaw, rig.tilt, rig.span)
	for area in ["landing", "hall", "gate", "garden", "courtyard"]:
		var point := Vector3(-4., 5.5, -4.91)
		rig.walk_eye(point, area)
		_check(rig.room == area and rig.anchor == point and rig._eye == point, "同步漫游区域 " + area)
		_check(Vector3(rig.yaw, rig.tilt, rig.span) == look, "保留漫游朝向 " + area)
		_roundtrip("漫游 " + area)
	rig.begin_flight()
	_check(rig.remember() == before, "结束漫游恢复随身镜头")
	rig.switch_eyes(start)
	_check(rig.close and not rig.eyes, "漫游前的近景可恢复")


func _follow():
	var start = recording.at(0.)
	for id in recording.order:
		rig.follow(id, start)
		_roundtrip(id)
		rig.switch_eyes(start)
		rig.rotate(Vector2(300, -140))
		rig.update_follow(start)
		_flight(id)
	rig.follow("writer", start)
	rig.rotate(Vector2(-147, 54))
	rig.zoom(-3.)
	rig.update_follow(start)
	var normal := Vector3(rig.yaw, rig.tilt, rig.span)
	rig.switch_eyes(start)
	rig.switch_framing(start)
	_check(not rig.eyes and rig.close, "随身直接切近景")
	rig.rotate(Vector2(170, 12))
	rig.zoom(-2.)
	rig.update_follow(start)
	var portrait: Dictionary = rig.remember()
	rig.switch_eyes(start)
	rig.switch_eyes(start)
	_check(portrait == rig.remember(), "近景和随身往返")
	rig.switch_framing(start)
	_check(not rig.close and Vector3(rig.yaw, rig.tilt, rig.span) == normal, "恢复原跟随角度和画幅")
	rig.switch_framing(start)
	_check(portrait == rig.remember(), "恢复原近景角度和画幅")
	rig.lens.size = 58.
	var close_view: Dictionary = rig.apply()
	_check(close_view.inside and close_view.portrait, "近景加载人物两侧的走廊墙面")
	_check(is_equal_approx(rig.lens.size, rig.span), "近景剖切不受前一房间画幅影响")
	var head: float = rig.anchor.y
	rig.zoom(4.)
	rig.update_follow(start)
	_check(rig.close and rig.anchor.y < head, "从脸部退向半身时降低取景点")
	rig.zoom(100.)
	rig.update_follow(start)
	_check(not rig.close and rig.span == 27., "滚轮拉远")
	var wide_view: Dictionary = rig.apply()
	_check(not wide_view.inside and not wide_view.portrait, "全景恢复房间剖切")
	rig.zoom(-100.)
	rig.update_follow(start)
	_check(rig.close and is_equal_approx(rig.span, .29), "滚轮推近")
	_roundtrip("滚轮近景")
	rig.restore(portrait)
	rig.begin_flight()
	var later = recording.at(89. * 3600.)
	rig.begin_flight()
	rig.update_follow(later)
	_check(rig.room == "merchant" and rig.close, "离开飞行后跟上新时刻")
	rig.update_follow(recording.at(recording.duration))
	_check(rig.room == "estates" and not rig.close and not rig.eyes, "离场改为外景")
	_roundtrip("离场")
	rig.update_follow(start)
	_check(rig.remember() == portrait, "拖回离场前恢复构图")
	rig.switch_eyes(start)
	rig.detach()
	_check(rig.mode == "explore" and rig.radius == 0. and rig.span == portrait.span, "随身释放镜头")
	_roundtrip("释放镜头")

	var moment: float = recording.event_time("merchant_death_unseen")
	var prev = recording.at(moment - 1.)
	var after = recording.at(moment)
	for personal in [false, true]:
		rig.follow("merchant", prev, true)
		if personal:
			rig.switch_eyes(prev)
		var before: Dictionary = rig.remember()
		rig.update_follow(after)
		rig.switch_eyes(after)
		rig.switch_framing(after)
		_check(not rig.eyes and not rig.close and rig.radius == 0. and rig.span >= 2.5, "倒地保留全身")
		_roundtrip("倒地")
		rig.update_follow(prev)
		_check(rig.remember() == before, "倒放恢复倒地前的取景")


func _gallery():
	# 斜俯视的焦点可位于回廊挑空处。打开地图后轻移一下不能直接掉到首层。
	rig.preset("landing")
	var height: float = rig.anchor.y
	rig.steer(1. / 60., Vector2.RIGHT, 0., false)
	_check(rig.room == "landing" and rig.anchor.y == height, "回廊键盘平移丢层")
	rig.preset("landing")
	rig.pan(Vector2(5., 3.))
	_check(rig.room == "landing" and rig.anchor.y == height, "回廊鼠标平移丢层")
	rig.preset("salon")
	height = rig.anchor.y
	for point in [Vector2(-8.42, -2.6), Vector2(-7.4, -4.9), Vector2(5.5, -4.9), Vector2(5.5, -2.)]:
		rig.anchor.x = point.x
		rig.anchor.z = point.y
		rig._cross()
		_check(rig.room == "landing" and rig.anchor.y == height, "会客室经西侧折返到东廊 " + str(point))
	rig.anchor.x = -10.
	rig.anchor.z = -2.6
	rig._cross()
	_check(rig.room == "salon" and rig.anchor.y == height, "回廊返回会客室")
	rig.preset("landing")
	rig.anchor.z = -13.
	rig._cross()
	_check(rig.room == "courtyard", "后庭误判为回廊")
	for area in ["salon", "landing"]:
		rig.preset(area)
		rig.begin_flight()
		var eye: Vector3 = rig.anchor
		_check(rig.room == area, "从二层开始飞行 " + area)
		rig.steer(3., Vector2.ZERO, 1., true)
		_check(rig.room == "estates", "飞过屋顶未显示外景 " + area)
		_roundtrip("屋顶上空 " + area)
		rig._eye = eye
		rig._fly()
		_check(rig.room == area, "下降未重新进入 " + area)
		rig.begin_flight()


func _bad_data():
	rig.follow("writer", recording.at(0.), true)
	rig.begin_flight()
	var good: Dictionary = rig.remember()
	for field in good:
		var missing := good.duplicate(true)
		missing.erase(field)
		_check(not rig.restore(missing), "缺失字段 " + field)
	for patch in [
		{"lens": null}, {"mode": "walk"}, {"room": "unknown"}, {"anchor": Vector3.INF},
		{"span": INF}, {"radius": -1.}, {"yaw": NAN}, {"tilt": 7.}, {"eyes": 1},
		{"context": null}, {"_before_flight": good}, {"_head_turn": Vector2(0., NAN)}
	]:
		_check(not rig.restore(good.merged(patch, true)), "拒绝错误镜头 " + str(patch.keys()))
	for patch in [{"subject": "bad"}, {"prop": "bad"}, {"_follow": {}}, {"_eye": Vector3.INF}]:
		var bad := good.duplicate(true)
		bad._before_flight.merge(patch, true)
		_check(not rig.restore(bad), "拒绝错误返回镜头 " + str(patch.keys()))
	var corrupt := good.duplicate(true)
	corrupt._before_flight._follow.normal.x = NAN
	_check(not rig.restore(corrupt) and rig.remember() == good, "拒绝嵌套非有限值且不影响现有镜头")


func _run():
	var stage = Operator.Level.new()
	root.add_child(stage)
	# 使用真实建筑清单中的陈设位置，不必解压网格、加载材质和演员。
	stage.add_child(stage.lights)
	stage.lights.install(Sky.new())
	stage.add_child(stage.weather)
	stage.add_child(stage.salon)
	for asset in stage.record.assets:
		for part in asset.parts:
			if part.kind != "prop":
				continue
			var item := Node3D.new()
			stage.add_child(item)
			item.position = Vector3(part.anchor[0], part.anchor[1], part.anchor[2])
			item.rotation.y = part.angle
			stage.props[part.slug] = item
	rig = Operator.new(root, stage)
	for id in stage.directory.keys() + ["all", "landing", "garden", "estates"]:
		rig.preset(id)
		rig.rotate(Vector2(188, 37))
		rig.zoom(-2.)
		_flight(id)
	for slug in Operator.LensBook.ITEMS:
		rig.orbit_prop(slug)
		_check(rig.prop == slug, "陈设 " + slug)
		_flight(slug)
	rig.preset("gate")
	rig.zoom(99.)
	rig.anchor = Vector3(0., 1., 0.)
	rig._cross()
	rig.apply()
	_check(rig.room == "hall" and rig.lens.far > rig.radius, "从远景平移进大厅，焦点不能被远裁面截掉")
	var director = Director.new()
	for shot in Director.REELS:
		var t: float = (shot[0] + shot[1]) * 1800.
		rig.preset("hall")
		rig.mode = "film"
		director.select(t)
		director.compose(rig, recording.at(t))
		rig.apply()
		_roundtrip("导演 " + shot[3])
		rig.detach()
		_flight("放映接管 " + shot[3])
	_follow()
	_roam()
	_gallery()
	_bad_data()
	print("EBONY_CAMERA checks=", checks, " failures=", failures)
	quit(int(failures > 0))
