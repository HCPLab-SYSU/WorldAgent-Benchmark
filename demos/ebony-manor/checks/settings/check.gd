extends SceneTree
## 用 runner.ps1 的 CPU 模式在独立目录验证状态、点击、键盘、旧档迁移和显示回退。
const Lang = preload("res://locale/language.gd")
const Display = preload("res://main/display.gd")
const Progress = preload("res://cinema/progress.gd")
var app
var checks := 0
var failed := 0


func _initialize():
	call_deferred("_run")


func _verify(ok: bool, msg: String):
	checks += 1
	if not ok:
		failed += 1
		printerr("FAIL ", msg)


func _isolated() -> bool:
	var base := OS.get_environment("EBONY_WORK").replace("\\", "/").to_lower()
	return DisplayServer.get_name() == "headless" and AudioServer.get_driver_name() == "Dummy" \
		and not base.is_empty() and OS.get_user_data_dir().replace("\\", "/").to_lower().begins_with(base + "/user/") \
		and OS.get_environment("LOCALAPPDATA").replace("\\", "/").to_lower() == base + "/local" \
		and not FileAccess.file_exists("user://display.ini") and not FileAccess.file_exists(Progress.FILE)


func _wait():
	app.panel.queue_redraw()
	await process_frame
	await process_frame


func _key(key: Key, alt := false, shift := false):
	var event := InputEventKey.new()
	event.keycode = key
	event.pressed = true
	event.alt_pressed = alt
	event.shift_pressed = shift
	app._input(event)
	event.pressed = false
	app._input(event)
	await _wait()


func _button(p: Vector2, pressed: bool):
	var event := InputEventMouseButton.new()
	event.position = p
	event.pressed = pressed
	event.button_index = MOUSE_BUTTON_LEFT
	app._input(event)


func _move(p: Vector2):
	var event := InputEventMouseMotion.new()
	event.position = p
	event.relative = p - app.panel.cursor
	app._input(event)


func _click(code: String):
	await _wait()
	for hit in app.panel.hits:
		if hit[1] != code:
			continue
		var p: Vector2 = hit[0].get_center()
		if app.panel.action_at(p) != code:
			continue
		_move(p)
		_button(p, true)
		_button(p, false)
		await _wait()
		return
	_verify(false, "未找到按钮 " + code)


func _drag(id: String, amount: float):
	var track: Rect2 = app.options.view.sliders.get(id, Rect2())
	_verify(track.has_area(), "缺少滑块 " + id)
	var end := Vector2(track.position.x + amount * track.size.x, track.get_center().y)
	_button(track.get_center(), true)
	_move(end)
	_button(end, false)
	await _wait()


func _saved() -> ConfigFile:
	var ini := ConfigFile.new()
	_verify(ini.load("user://display.ini") == OK and not app.prefs.failed, "设置未写入")
	return ini


func _display():
	var d = app.display
	_verify(Display.valid_screen(999, 0) == 0, "不存在的屏幕")
	_verify(Display.fit(Vector2i(3840, 2160), Vector2i(1366, 720)).y <= 648, "窗口超出工作区")
	_verify(Display.fit(Vector2i(1280, 720), Vector2i(1920, 1080)) == Vector2i(1280, 720), "正常窗口被缩小")
	_verify(d.neighbor(d.sizes().front(), -1) == d.sizes().front() and
		d.neighbor(d.sizes().back(), 1) == d.sizes().back(), "窗口分辨率越过边界")
	_verify(d.mode == Window.MODE_FULLSCREEN and app.quality == 1, "无效配置回退")
	_verify(app.video.cap == 60 and app.video.scale == 100 and not app.prefs.invert_y, "损坏的自定义字段")
	_verify(app.volume == .55 and app.music and app.feature.resume_time == 72.5, "旧档读取")
	await _key(KEY_F11)
	_verify(d.mode == 0 and d.previous.is_empty(), "F11 窗口模式")
	await _key(KEY_ENTER, true)
	_verify(d.mode == 3 and app.screen == "menu", "Alt+Enter 误入剧情")
	await _key(KEY_F1)
	await _click("mode/4")
	_verify(d.mode == 4 and not d.previous.is_empty() and d.remaining_ms() > 0, "独占全屏未弹出确认")
	app.prefs.save_user(app)
	_verify(_saved().get_value("display", "mode") == 3, "未确认模式落盘")
	await _key(KEY_F11)
	_verify(d.mode == 4 and not d.previous.is_empty(), "预览期间误切换")
	await _key(KEY_ESCAPE)
	_verify(d.mode == 3 and d.previous.is_empty() and app.sheet == "settings", "Esc 未恢复")
	await _click("mode/0")
	d.deadline = Time.get_ticks_msec() - 1
	app._process(.05)
	_verify(d.mode == 3 and d.previous.is_empty(), "超时未回退")
	await _click("mode/4")
	await _key(KEY_ENTER)
	_verify(d.mode == 4 and _saved().get_value("display", "last_full") == 4, "独占模式未保留")
	await _key(KEY_F11)
	await _click("size/-1")
	_verify(not d.previous.is_empty(), "窗口尺寸无确认")
	await _click("keep")
	_verify(_saved().get_value("display", "window") == d.window_size, "窗口大小未保留")
	await _key(KEY_F11)
	_verify(d.mode == 4, "未记住全屏方式")
	await _click("quality/3")
	await _click("cap/0")
	_verify(app.video.cap == 0 and app.video.target(app, false) == 30, "屏幕刷新率模式仍限制菜单")
	await _click("cap/120")
	app.act("scale/65")
	await _wait()
	_verify(app.panel.hits.all(func(item): return item[1] != "scale/125"), "最低比例仍可向下跳到最高")
	app.act("scale/125")
	await _wait()
	_verify(app.panel.hits.all(func(item): return item[1] != "scale/65"), "最高比例仍可向上跳到最低")
	app.act("quality/3")
	await _click("scale/85")
	_verify(app.video.customized(app.quality) and is_equal_approx(root.scaling_3d_scale, .85), "渲染比例")
	_verify(root.msaa_3d == Viewport.MSAA_2X and root.positional_shadow_atlas_size == 2048, "均衡渲染设置")
	await _key(KEY_TAB)
	await _key(KEY_DOWN)
	await _key(KEY_RIGHT)
	_verify(app.video.aa == 3 and root.msaa_3d == Viewport.MSAA_4X, "方向键调整")
	await _click("shadows/0")
	await _click("fog/2")
	await _click("ao")
	await _click("indirect")
	await _click("meter")
	_verify(not app.stage.lights.environment.ssao_enabled and app.stage.lights.environment.ssil_enabled,
		"独立环境遮蔽与间接光设置")
	_verify(app.video.shadows == 0 and app.video.fog == 2 and app.video.meter, "阴影、雾与帧率")
	await _key(KEY_R)
	_verify(app.video.shadows == 0, "重置未二次确认")
	await _key(KEY_R)
	_verify(not app.video.meter and app.video.shadows == 1 and app.video.scale == 85 and app.video.cap == 120,
		"恢复渲染页修改了其他页")
	await _key(KEY_TAB, false, true)
	_verify(app.options.page == 0, "Shift+Tab")
	await _key(KEY_F3)
	_verify(app.video.meter, "F3")


func _preferences():
	await _click("options/2")
	await _click("sound")
	_verify(app.muted, "静音")
	await _drag("volume", .36)
	await _drag("music_gain", .44)
	await _drag("voice_gain", .77)
	_verify(not app.muted and is_equal_approx(app.volume, .36), "总音量拖动")
	_verify(is_equal_approx(app.sound.music_level, .44) and is_equal_approx(app.feature.mix.music_level, .44)
		and is_equal_approx(app.feature.mix.voice_level, .77), "混音设置")
	await _click("ui_lang/1")
	await _click("voice_lang/1")
	await _click("text/130")
	await _click("captions")
	await _click("voice")
	var data := Progress.load_user(app.feature.duration)
	_verify(Lang.en and not Lang.english_voice() and app.feature.text_size == 130, "语言和字幕大小")
	_verify(data.position == 72.5 and not data.voice and not data.captions, "主菜单设置清除了续看")
	await _click("voice")
	await _click("captions")
	await _click("options/3")
	await _drag("look", .75)
	await _click("invert")
	await _click("fast")
	await _click("away")
	await _click("economy")
	_verify(app.prefs.sensitivity == 160 and app.prefs.invert_y and app.prefs.fast_walk, "视角与快走偏好")
	_verify(not app.prefs.pause_away and not app.video.economy, "后台/节能")
	await _click("options/4")
	await _click("guide/1")
	await _key(KEY_RIGHT)
	_verify(app.options.guide == 2, "指南切页")
	await _key(KEY_ESCAPE)
	var old_size: Vector2i = app.display.window_size
	app.display = Display.new()
	app.prefs = preload("res://main/preferences.gd").new()
	app.video.preset(1)
	app.video.cap = 60
	app.video.meter = false
	app.video.economy = true
	app.quality = 1
	app.prefs.load_user(app)
	_verify(app.video.cap == 120 and app.video.scale == 85 and app.quality == 3, "恢复画质")
	_verify(app.display.mode == 4 and app.display.window_size == old_size, "恢复显示模式")
	_verify(app.prefs.invert_y and app.prefs.fast_walk and app.prefs.sensitivity == 160, "恢复操控")
	_verify(app.prefs.voice_level == 77 and app.prefs.text_size == 130 and app.video.meter, "恢复字幕和混音")
	_verify(not app.video.economy and not app.prefs.pause_away, "恢复后台和节能")
	app.act("settings")
	app.act("options/3")
	app.act("away")
	app.act("economy")
	app.act("close")


func _film():
	app.act("story_continue")
	var f = app.feature
	_verify(f.seconds == 72.5 and f.playing and f.ui().text_size == 130, "续看时间")
	_move(Vector2(200., 30.))
	await _click("story/settings")
	_verify(app.sheet == "settings" and not f.playing and f.suspended and f.mix._paused, "放映中打开设置")
	await _click("aspect/1")
	_verify(root.content_scale_aspect == Window.CONTENT_SCALE_ASPECT_KEEP, "未锁定剧情原画幅")
	await _key(KEY_TAB)
	await _key(KEY_SPACE)
	await _key(KEY_RIGHT)
	app._process(.1)
	_verify(f.seconds == 72.5, "设置穿透进度条")
	app.focus_changed(false)
	app.focus_changed(true)
	_verify(not f.playing and f.suspended, "切回时绕过设置")
	await _key(KEY_ESCAPE)
	_verify(f.playing and not f.suspended and not f.mix._paused and f.seconds == 72.5, "自动放映恢复")
	await _key(KEY_SPACE)
	await _key(KEY_F1)
	await _key(KEY_F1)
	_verify(not f.playing and not f.suspended, "手动暂停被解除")
	await _key(KEY_SPACE)
	for key in [KEY_J, KEY_TAB]:
		await _key(key)
		await _key(KEY_F1)
		await _key(KEY_F7)
		await _key(KEY_ESCAPE)
		_verify(not f.playing and (f.notes if key == KEY_J else f.panel), "手记或章节状态丢失")
		await _key(KEY_ESCAPE)
		_verify(f.playing, "没有从手记或章节恢复")
	app.focus_changed(false)
	app._process(.1)
	_verify(not f.playing and f.suspended and f.seconds == 72.5 and app.sound._muted, "后台暂停")
	app.focus_changed(true)
	_verify(f.playing and not f.suspended and app.sound._muted, "前台恢复时叠加环境音")
	var line := 0
	while f.data.cuts[line].voice == "":
		line += 1
	var cut: Dictionary = f.data.cuts[line]
	f.manual = true
	f.seek((cut.start + cut.duration - 1) / f.FPS)
	f.advance(.08)
	_verify(f.waiting and not f.playing, "逐句停留")
	var seconds: float = f.seconds
	await _key(KEY_F1)
	await _key(KEY_F6)
	await _key(KEY_ESCAPE)
	_verify(f.waiting and not f.playing and f.seconds == seconds, "设置打断逐句停留")
	await _key(KEY_ESCAPE)
	_verify(app.screen == "menu" and root.content_scale_aspect == Window.CONTENT_SCALE_ASPECT_EXPAND, "剧情返回主菜单")


func _observation():
	app.act("observe")
	app.act("play")
	var when: float = app.reel.position
	await _click("settings")
	app._process(.1)
	_verify(app.reel.position == when and app.reel.running, "观察未暂停")
	var volume_db: float = app.sound._layers.music.player.volume_db
	app.act("music_gain/0")
	for i in 15:
		app._process(.1)
	_verify(app.sound._layers.music.player.volume_db < volume_db - 15. and app.reel.position == when, "设置中未更新音乐")
	app.act("music_gain/44")
	await _key(KEY_F1)
	app._process(.1)
	_verify(app.reel.position > when, "观察未恢复")
	app.act("play")
	_verify(app.video.target(app, false) == 120 and app.video.target(app, true) == 15, "静止节能")
	await _key(KEY_TAB)
	await _key(KEY_F1)
	await _key(KEY_ESCAPE)
	_verify(app.sheet == "atlas", "地图丢失")
	await _key(KEY_ESCAPE)
	app.act("reenact")
	await _key(KEY_F1)
	await _key(KEY_ESCAPE)
	_verify(app.links_open, "重演列表丢失")
	app.act("reenact")
	app.act("room/hall")
	app.rig.tilt = .5
	app.rig.yaw = 0.
	app.keys._move = MOUSE_BUTTON_LEFT
	app.keys._start = Vector2.ZERO
	app.keys._previous = Vector2.ZERO
	app.keys._drag_at(app, Vector2(10., 10.))
	_verify(is_equal_approx(app.rig.yaw, -.0848) and is_equal_approx(app.rig.tilt, .572), "灵敏度和反转实际旋转量")
	app.keys.rest()
	app.act("menu")
	app.act("salon")
	var clock: float = app.practice.clock
	await _key(KEY_F1)
	app._process(.1)
	_verify(clock == app.practice.clock, "设置中试走继续前进")
	await _key(KEY_ESCAPE)
	app._process(.1)
	_verify(clock < app.practice.clock, "试走未恢复")


func _run():
	if not _isolated():
		push_error("需要隔离的测试环境")
		quit(2)
		return
	root.size = Vector2i(1600, 900)
	var ini := ConfigFile.new()
	ini.set_value("picture", "quality", 400)
	ini.set_value("picture", "cap", "60")
	ini.set_value("picture", "scale", 123)
	ini.set_value("control", "invert_y", 1)
	ini.set_value("display", "mode", 40)
	ini.set_value("display", "monitor", -50)
	ini.set_value("display", "window", Vector2i(40000, 0))
	ini.set_value("audio", "volume", .55)
	_verify(ini.save("user://display.ini") == OK, "建立旧配置")
	var progress := ConfigFile.new()
	progress.set_value("film", "position", 72.5)
	_verify(progress.save(Progress.FILE) == OK, "建立续看档")
	app = load("res://main/game.tscn").instantiate()
	root.add_child(app)
	while app.screen == "loading":
		await process_frame
	app.set_process(false)
	await _display()
	await _preferences()
	await _film()
	await _observation()
	app.prefs.flush(app, true)
	_verify(not app.prefs.failed and not app.prefs.dirty, "保存失败")
	print("EBONY_SETTINGS checks=%d failures=%d" % [checks, failed])
	if failed:
		printerr("FAIL settings")
	app.finish()
