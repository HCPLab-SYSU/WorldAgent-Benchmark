extends SceneTree
## 在空白测试目录下把 APPDATA、LOCALAPPDATA 分别设为 User、Local。
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/overlay_input/check.gd
## 从主场景输入入口交叉操作时间条、手记和章节，不让后台播放越过尚未看的证词。
var game
var film
var failures := 0


func _initialize():
	call_deferred("_run")


func _isolated() -> bool:
	var user := OS.get_user_data_dir().replace("\\", "/").to_lower()
	var app := OS.get_environment("APPDATA").replace("\\", "/").to_lower()
	var local := OS.get_environment("LOCALAPPDATA").replace("\\", "/").to_lower()
	return DisplayServer.get_name() == "headless" and AudioServer.get_driver_name() == "Dummy" \
		and app.ends_with("/user") and local == app.get_base_dir() + "/local" \
		and user.begins_with(app + "/") and not FileAccess.file_exists("user://reading.bin") \
		and not FileAccess.file_exists("user://screening-v1.cfg")


func _check(ok: bool, why: String):
	if not ok:
		failures += 1
		printerr("FAIL 第 %.2f 帧 " % (film.seconds * film.FPS), why)


func _key(k: Key):
	var event := InputEventKey.new()
	event.keycode = k
	event.pressed = true
	game._input(event)


func _move(pos: Vector2):
	var event := InputEventMouseMotion.new()
	event.position = pos
	game._input(event)


func _mouse(pos: Vector2, pressed: bool):
	var event := InputEventMouseButton.new()
	event.button_index = MOUSE_BUTTON_LEFT
	event.position = pos
	event.pressed = pressed
	game._input(event)


func _draw_ui():
	game.panel.queue_redraw()
	await process_frame
	await process_frame


func _drag(key: Key, running: bool):
	var label := ("手记" if key == KEY_J else "章节") + ("播放中" if running else "暂停中")
	_key(KEY_HOME)
	if not running:
		_key(KEY_SPACE)
	_move(Vector2(100, 100))
	await _draw_ui()
	var track: Rect2 = film.titles.track
	var start := track.get_center() - Vector2(track.size.x * .45, 0.)
	var end := track.get_center() + Vector2(track.size.x * .495, 0.)
	_check(game.panel.action_at(start) == "story/timeline", label + " 无法命中时间条")
	_mouse(start, true)
	var before: float = film.seconds
	_check(absf(before - film.duration * .05) < .001 and not film.playing, label + " 拖动未定位到全片的 5%")
	_key(key)
	await _draw_ui()
	_check(film.notes if key == KEY_J else film.panel, label + " 未打开")
	var count: int = film.notebook.known(before).size()
	_move(end)
	await _draw_ui()
	_check(film.seconds == before and not film.playing, label + " 移动鼠标仍在拖动")
	if key == KEY_J:
		_check(count > 0 and film.notebook._last_count == count, label + " 提前显示了后续手记")
	_mouse(end, false)
	game._process(.1)
	await _draw_ui()
	_check(film.seconds == before and not film.playing, label + " 松手改变了片位或播放状态")
	_key(KEY_ESCAPE)
	_check(not film.panel and not film.notes and film.playing == running, label + " 关闭未恢复原状态")


func _waiting(use_mode: bool):
	_key(KEY_HOME)
	if not film.manual:
		_key(KEY_P)
	# 第一条笔记在琴声证词结束时解锁，随后先经过楼梯空镜，再接借火。
	var cue: Dictionary = film.data.cuts.filter(func(c): return c.id == "01_043").front()
	var end: float = (cue.start + cue.duration) / film.FPS
	film.seek(end - .05)
	_check(film.notebook.known(film.seconds).is_empty(), "句尾前手记提前解锁")
	game._process(.1)
	_key(KEY_J)
	await _draw_ui()
	_check(film.waiting and film.cut.id == cue.id and film.notebook._last_count == 1, "句尾手记未解锁")
	_key(KEY_J)
	_key(KEY_TAB)
	await _draw_ui()
	_check(film.panel and not film.playing, "逐句等待时章节未暂停")
	var label := "切换自动" if use_mode else "点击播放"
	if use_mode:
		_key(KEY_P)
	else:
		var clicked := false
		for hit in game.panel.hits:
			if hit[1] == "story/play":
				var pos: Vector2 = hit[0].get_center()
				_mouse(pos, true)
				_mouse(pos, false)
				clicked = true
				break
		_check(clicked, "未找到章节底栏的播放按钮")
	var before: float = film.seconds
	_check(not (film.panel and film.playing), label + " 仍在章节面板下播放")
	game._process(.1)
	if film.panel:
		_check(film.seconds == before, label + " 章节遮住了下一句字幕")
		_key(KEY_ESCAPE)
	_check(game.screen == "story" and not film.panel and not film.notes, label + " 未返回剧情")
	_check(film.playing and not film.waiting and film.manual != use_mode, label + " 未按指定模式继续")
	_check(film.index == -1 and film.cut.get("space") == "landing" and film.cut.start == cue.start + cue.duration,
		label + " 未接上楼梯空镜")
	var reply: Dictionary = film.data.cuts.filter(func(c): return c.id == "01_044").front()
	for frame in range(int(reply.start - cue.start - cue.duration)):
		if film.cut.voice != "":
			break
		game._process(1. / film.FPS)
	_check(film.playing and film.cut.id == reply.id and film.manual != use_mode, label + " 空镜后未接上借火")


func _run():
	if not _isolated():
		printerr("请使用 --headless --audio-driver Dummy 和空白测试目录下的 User、Local 用户目录。")
		quit(2)
		return
	game = load("res://main/game.tscn").instantiate()
	root.add_child(game)
	for tick in 1200:
		if game.screen != "loading":
			break
		await process_frame
	if game.screen != "menu" or game.get("feature") == null:
		printerr("未加载到含剧情放映的主菜单，请核对游戏版本。")
		quit(1)
		return
	game.set_process(false)
	film = game.feature
	game.act("story")
	for key in [KEY_J, KEY_TAB]:
		for running in [true, false]:
			await _drag(key, running)
	for use_mode in [true, false]:
		await _waiting(use_mode)
	_key(KEY_END)
	_key(KEY_J)
	await _draw_ui()
	_check(film.notebook._last_count == 71, "片尾手记缺失")
	_key(KEY_J)
	_key(KEY_SPACE)
	_key(KEY_J)
	await _draw_ui()
	_check(film.seconds == 0. and film.notebook._last_count == 0, "重播残留片尾手记")
	_key(KEY_J)
	game.act("menu")
	game.queue_free()
	for tick in 3:
		await process_frame
	print("EBONY_OVERLAY_INPUT ", "PASS" if failures == 0 else "FAIL", " errors=", failures)
	quit(int(failures > 0))
