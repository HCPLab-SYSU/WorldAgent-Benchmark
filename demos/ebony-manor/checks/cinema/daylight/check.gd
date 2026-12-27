extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/daylight/check.gd
const Daylight = preload("res://cinema/views/daylight.gd")
const Evidence = preload("res://cinema/evidence.gd")
var failures: Array[String] = []


func _initialize() -> void:
	_run.call_deferred()


func _check(ok: bool, message: String) -> void:
	if not ok:
		failures.append(message)


func _view(start: float, finish: float, u: float, world_time := 0.) -> float:
	var cut := {"dawn": start * 3600., "dusk": finish * 3600., "world_time": world_time,
		"start": 360, "duration": 150}
	return Daylight.sample({}, cut, -1, 12. + 5. * u)


func _lights(table: Evidence) -> Array:
	return [table._key.light_color, table._key.light_energy, table._edge.light_color,
		table._edge.light_energy, table._world.ambient_light_color, table._world.ambient_light_energy]


func _run() -> void:
	var dawn := Daylight.sample({"time": 0}, {}, 0, 0.)
	var noon := _view(12.25, 12.25, .5)
	var night := Daylight.sample({"time": 0}, {}, 27, 180.)
	var dusk := _view(17.6, 17.6, 0.)
	_check(night < dawn and dawn < noon and night < dusk and dusk < noon, "晨、昼、暮、夜")
	_check(is_equal_approx(dawn, _view(6.9, 7. + 4. / 60., 1.)), "开场接钢琴")
	_check(dawn == Daylight.sample({"time": 0}, {}, 380, 1600.), "供述复现开场")
	_check(is_equal_approx(night, _view(19.6, 19.6, .5)), "前夜晚宴")
	_check(_view(23., 1., .5) < dawn, "跨午夜不穿过正午")
	_check(_view(5., 12., -.2) == _view(5., 12., 0.), "镜头起点限幅")
	_check(_view(5., 12., 1.2) == _view(5., 12., 1.), "镜头终点限幅")
	_check(_view(5., 12., .25) < _view(5., 12., .75), "晨光递增")
	_check(_view(12., 20., .25) > _view(12., 20., .75), "暮光递减")
	var oil := Daylight.sample({"time": 171900}, {"world_time": 172800}, 151, 0.)
	_check(is_equal_approx(oil, _view(7.6, 10.6, 0., 172800.)), "停电仍有窗光")
	_check(is_equal_approx(oil, Daylight.sample({"time": 0}, {}, 17, 0.)), "供电不影响天光")
	var thaw := _view(15.6, 15.6, 0., 547200.)
	_check(thaw > _view(15.6, 15.6, 0., 547199.), "雪停后回亮")
	_check(is_equal_approx(thaw, Daylight.sample({"time": 547200}, {}, 405, 0.)), "雪停场次")
	_check(is_equal_approx(_view(17.6, 17.6, 0., 554400.),
		Daylight.sample({"time": 554400}, {}, 411, 0.)), "门灯回望接署名")

	var table := Evidence.new()
	var camera := Camera3D.new()
	root.add_child(table)
	root.add_child(camera)
	var rig := {"lens": camera}
	table.set_daylight(night, false)
	table.show_insert("draft", .5, 0., rig)
	var first := _lights(table)
	_check(camera.environment == table._world and first[0].b > first[0].r, "冷夜直接入镜")
	table.set_daylight(night, true)
	_check(table._key.light_color.r > table._key.light_color.b, "来电时桌灯暖色")
	table.set_daylight(noon, false)
	_check(table._key.light_energy > first[1] and table._edge.light_energy > first[3],
		"无电的白昼仍有主光与轮廓光")
	table.conceal()
	_check(camera.environment == null and camera.attributes == null, "归还现场环境")
	table.set_daylight(night, false)
	table.show_insert("draft", .5, 0., rig)
	_check(_lights(table) == first, "倒带还原摄影台光色")
	table.free()
	camera.free()
	for problem in failures:
		push_error(problem)
	print("daylight dawn=%.3f noon=%.3f dusk=%.3f night=%.3f thaw=%.3f failures=%d" %
		[dawn, noon, dusk, night, thaw, failures.size()])
	quit(0 if failures.is_empty() else 1)
