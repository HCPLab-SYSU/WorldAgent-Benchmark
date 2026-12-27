extends SceneTree
## 在空白 User、Local 下用 --headless --audio-driver Dummy 运行。只给本进程的主场景投递输入。
var game
var checks := 0
var failures := 0


func _initialize():
	call_deferred("_run")


func _check(ok: bool, label: String):
	checks += 1
	if not ok:
		failures += 1
		printerr("FAIL ", label)


func _key(code: Key, alt := false):
	var event := InputEventKey.new()
	event.keycode = code
	event.alt_pressed = alt
	event.pressed = true
	game._input(event)


func _move(pos: Vector2):
	var event := InputEventMouseMotion.new()
	event.position = pos
	game._input(event)


func _mouse(pos: Vector2, pressed: bool, button := MOUSE_BUTTON_LEFT):
	var event := InputEventMouseButton.new()
	event.position = pos
	event.button_index = button
	event.pressed = pressed
	game._input(event)


func _draw():
	game.panel.queue_redraw()
	await process_frame
	await process_frame


func _tick():
	game._process(1. / 30.)
	await _draw()


func _track() -> Rect2:
	game.panel.overlay.clock.show(game.time)
	await _draw()
	var track: Rect2 = game.panel.track
	_check(track.size.x > 10., "时间轴未展开")
	return track


func _stale_drag():
	game.act("observe")
	var track := await _track()
	var mid := track.get_center()
	_mouse(mid, true)
	var t: float = game.reel.position
	_check(game.keys.scrubbing() and absf(t - game.reel.limit * .5) < .1, "拖动开始")
	_key(KEY_H)
	await _draw()
	_check(not game.keys.scrubbing() and not game.show_hud, "隐藏界面须终止时间轴拖动")
	_move(mid + Vector2(30., 0.))
	_mouse(mid, false)
	_check(game.reel.position == t, "收起时间轴后拖动仍改变了案件时刻 %s -> %s" % [t, game.reel.position])
	_key(KEY_H)


func _links():
	game.act("cinema")
	await _tick()
	await _tick()
	_key(KEY_H)
	await _tick()
	var at: float = game.reel.position
	_key(KEY_K)
	await _tick()
	var found := false
	for hit in game.panel.hits:
		if hit[1] == "reenact/0":
			found = true
	_check(game.links_open and found, "隐藏界面时按 K 打开了不可见的列表")
	_check(game.reel.position == at, "重演列表没有暂停全知时钟")
	var before: Dictionary = game.viewpoint()
	_key(KEY_LEFT)
	_check(game.viewpoint() == before, "列表中的方向键误跳时间")
	_mouse(Vector2(800., 400.), true, MOUSE_BUTTON_WHEEL_UP)
	_mouse(Vector2(800., 400.), false, MOUSE_BUTTON_WHEEL_UP)
	_check(game.viewpoint() == before, "滚轮穿过列表改变全知镜头")
	_key(KEY_ESCAPE)
	await _tick()
	_check(not game.links_open and game.reel.film and game.reel.position > at, "撤销重演后失去全知镜头或播速")


func _click_links():
	game.act("observe")
	game.seek(77. * 3600.)
	game.act("person/writer")
	_key(KEY_2)
	await _tick()
	var before: Dictionary = game.viewpoint()
	_key(KEY_K)
	_key(KEY_TAB)
	_check(not game.links_open and game.sheet == "atlas" and game.viewpoint() == before, "从重演列表切至地图")
	_key(KEY_ESCAPE)
	_key(KEY_K)
	var track := await _track()
	_mouse(track.get_center() + Vector2(143., 0.), true)
	_mouse(track.get_center() + Vector2(143., 0.), false)
	_check(not game.links_open and game.viewpoint() == before, "点选列表外时间轴时提交了定位")
	_key(KEY_K)
	await _draw()
	for hit in game.panel.hits:
		if hit[1] == "reenact/1":
			var pos: Vector2 = hit[0].get_center()
			_key(KEY_ESCAPE)
			# 尚未重绘时，残留的命中框不能启动重演。
			_mouse(pos, true)
			_mouse(pos, false)
			_check(game.screen == "watch" and not game.links_open, "关闭列表后误入重演")
			break
	_key(KEY_K)
	_key(KEY_KP_2)
	_check(game.screen == "story" and game.feature.playing and game.feature.scene.get("key") == "attack"
		and game.feature.excerpt == game.ReplayLinks.interval(game.feature.data, 1),
		"数字小键盘选段")
	_key(KEY_ESCAPE)
	_check(game.screen == "watch" and game.viewpoint() == before, "重演退出未还原近景")


func _jump():
	for code in [KEY_HOME, KEY_END, KEY_LEFT, KEY_RIGHT]:
		game.act("cinema")
		game.seek(81. * 3600., false)
		await _tick()
		var before: Dictionary = game.viewpoint()
		_key(code)
		_check(game.reel.position != before.time and not game.reel.running, "快捷跳转 %d" % code)
		if code in [KEY_HOME, KEY_END]:
			_key(code)
		_key(KEY_LEFT, true)
		_check(game.viewpoint() == before, "快捷跳转未恢复放映位置与构图 %d" % code)
	game.act("observe")
	game.seek(54. * 3600.)
	game.act("person/writer")
	_key(KEY_1)
	_key(KEY_SPACE)
	await _tick()
	var before: Dictionary = game.viewpoint()
	var track := await _track()
	_mouse(track.get_center(), true)
	for delta in [53., 42., 143., -32.]:
		_move(track.get_center() + Vector2(delta, 0.))
	_mouse(track.get_center() - Vector2(32., 0.), false)
	_check(game.reel.position != before.time and not game.reel.running, "拖动未暂停")
	_key(KEY_LEFT, true)
	_check(game.viewpoint() == before, "一次完整拖动应返回按下前的随身视角和播放状态")


func _run():
	var user := OS.get_user_data_dir().replace("\\", "/").to_lower()
	var app := OS.get_environment("APPDATA").replace("\\", "/").to_lower()
	var local := OS.get_environment("LOCALAPPDATA").replace("\\", "/").to_lower()
	if DisplayServer.get_name() != "headless" or AudioServer.get_driver_name() != "Dummy" \
			or not app.ends_with("/user") or local != app.get_base_dir() + "/local" \
			or not user.begins_with(app + "/") or FileAccess.file_exists("user://reading.bin"):
		printerr("请使用 --headless --audio-driver Dummy 和空白测试目录下的 User、Local。")
		quit(2)
		return
	root.size = root.content_scale_size
	game = load("res://main/game.tscn").instantiate()
	root.add_child(game)
	for i in 1200:
		if game.screen != "loading":
			break
		await process_frame
	if game.screen != "menu":
		printerr("主场景加载失败")
		quit(1)
		return
	game.set_process(false)
	await _stale_drag()
	await _jump()
	await _links()
	await _click_links()
	game.queue_free()
	for i in 4:
		await process_frame
	print("EBONY_WATCH_INPUT checks=", checks, " failures=", failures)
	quit(int(failures > 0))
