extends SceneTree
## 两种入口分别使用空白目录下的 User、Local 作为 APPDATA、LOCALAPPDATA。
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/transitions/check.gd
## 再加 -- --close-loading，验证在最后一位宾客入场时关窗。
var game
var issues := PackedStringArray()


func _initialize():
	call_deferred("_run")


func _isolated() -> bool:
	var app := OS.get_environment("APPDATA").replace("\\", "/").to_lower()
	var local := OS.get_environment("LOCALAPPDATA").replace("\\", "/").to_lower()
	var path := OS.get_user_data_dir().replace("\\", "/").to_lower()
	return DisplayServer.get_name() == "headless" and AudioServer.get_driver_name() == "Dummy" \
		and app.ends_with("/user") and local == app.get_base_dir() + "/local" \
		and path.begins_with(app + "/") and not FileAccess.file_exists("user://display.ini") \
		and not FileAccess.file_exists("user://reading.bin") and not FileAccess.file_exists("user://screening-v1.cfg")


func _check(ok: bool, reason: String):
	if not ok:
		issues.append(reason)
		printerr("FAIL ", reason)


func _keys(sequence: Array):
	for key in sequence:
		var event := InputEventKey.new()
		event.keycode = key
		event.pressed = true
		root.push_input(event, true)


# 通过正片 seek 检查跨专场及倒带的实际分派，尤其是标为 talk 的信件特写。
func _cuts(film):
	var picture = film.picture
	var episodes = picture.episodes
	for i: int in [15, 16, 17, 24, 25, 26, 27, 28, 36, 41, 184, 245, 25, 15, 27, 17]:
		var cut: Dictionary = film.data.cuts[i]
		film.seek((cut.start + cut.duration * .5) / 30.)
		var label := "转入第 %d 镜 " % i
		var letter := i in [24, 25, 184]
		var insert := letter or i == 36
		var discovery := i in [15, 16, 245]
		_check(film.index == i and picture.rig.lens.current, label + "未接管相机")
		_check(game.stage.visible != insert and picture.table.visible == insert, label + "摄影台与实景")
		_check(game.cast.visible == (not insert and i not in [27, 41]), label + "演员显隐")
		_check(episodes.letter.visible == letter and episodes.discovery.visible == discovery
			and episodes.dinner.visible == (i == 27), label + "专场残留")
		if letter:
			_check(episodes.letter._post.visible == (i != 184)
				and episodes.letter._lock.visible == (i == 184), label + "来信与锁具")
		if discovery:
			_check(game.cast.nodes.doctor.visible == (i != 245)
				and game.cast.nodes.merchant.visible == (i == 245), label + "发现现场串戏")
		if insert or i in [27, 41]:
			for lamp in picture.light.get_children():
				_check(not lamp.visible, label + "补光残留")
		if i == 17:
			var count := 0
			for lamp in picture.light.get_children():
				if lamp.visible:
					count += 1
			_check(count == 4 and game.cast.nodes.writer.visible, label + "报信时科尔应在场，四人补光应恢复")


func _switch():
	var film = game.feature
	var watching := AudioServer.bus_count
	for mode in ["cinema", "wander", "observe", "salon"]:
		game.act(mode)
		await process_frame
		var before: Dictionary = game.viewpoint()
		var screen: String = game.screen
		# 同帧连续操作，菜单和放映界面之间不给重绘间隔。
		_keys([KEY_ESCAPE, KEY_ENTER, KEY_P, KEY_DOWN, KEY_M, KEY_M, KEY_J])
		_check(game.screen == "story" and film.notes and film.manual, mode + " 未进入逐句手记")
		_check(AudioServer.bus_count == watching + 2 and is_instance_valid(film.mix._speech), mode + " 未接通放映声音")
		_keys([KEY_ESCAPE, KEY_END, KEY_SPACE])
		_check(film.playing and film.seconds == 0., mode + " 片尾重播未返回片头")
		_keys([KEY_ESCAPE, KEY_ESCAPE])
		_check(game.screen == screen and game.viewpoint() == before, mode + " 重播后未恢复原镜头")
		_check(game.rig.lens.current and AudioServer.bus_count == watching and not is_instance_valid(film.mix._speech),
			mode + " 重播后镜头或音频未释放")
		if screen == "watch":
			var director: bool = game.reel.film
			_keys([KEY_C])
			_check(game.reel.film != director, mode + " 未切换全知放映")
			_keys([KEY_C, KEY_K, KEY_4])
			_check(game.screen == "story" and film.excerpt != Vector2.ZERO, mode + " 未进入局部重演")
			_keys([KEY_END])
			_check(game.screen == "watch" and not game.links_open and AudioServer.bus_count == watching,
				mode + " 全知与局部重演切换失败")
		await process_frame
		_keys([KEY_ESCAPE])
		_check(game.screen == "menu", mode + " 未回到菜单")
	game.act("story")
	_cuts(film)
	film.seek(0.)
	_keys([KEY_DOWN, KEY_DOWN, KEY_P])
	await process_frame
	_check(game.screen == "story" and film.playing and film.seconds > .1, "关窗前正片未开始播放")


func _run():
	if not _isolated():
		printerr("请用 --headless --audio-driver Dummy 和空白测试目录下的 User、Local 子目录。")
		quit(2)
		return
	var initial_buses := AudioServer.bus_count
	game = load("res://main/game.tscn").instantiate()
	root.add_child(game)
	var loading := "--close-loading" in OS.get_cmdline_user_args()
	for tick in 1200:
		if game.screen != "loading" or (loading and game.cast.nodes.size() == game.recording.order.size()):
			break
		await process_frame
	if loading:
		_check(game.screen == "loading" and game.progress < 1. and game.cast.nodes.size() == game.recording.order.size(),
			"错过加载关窗时机")
	elif game.screen == "menu":
		await _switch()
	else:
		_check(false, "未进入主菜单")
	var progress: float = game.progress
	var position: float = game.feature.seconds
	game.notification(Node.NOTIFICATION_WM_CLOSE_REQUEST)
	game.notification(Node.NOTIFICATION_WM_CLOSE_REQUEST)
	_keys([KEY_ESCAPE, KEY_ENTER, KEY_M])
	# 退出会留出短暂的音频回收时间。此前等待 process_frame 的加载协程不能再调用已释放的声音对象。
	for tick in 2:
		await process_frame
	_check(game.quitting and AudioServer.bus_count == initial_buses, "关窗后音频总线未释放")
	if loading:
		_check(game.screen == "loading" and game.progress == progress, "关窗后仍在推进加载")
	else:
		_check(game.screen == "menu" and not game.feature.playing and game.feature.resume_time == position,
			"正片退出未保存位置或仍在响应操作")
	print("EBONY_TRANSITIONS ", "loading" if loading else "playback", " ", "PASS" if issues.is_empty() else "FAIL")
	if not issues.is_empty():
		quit(1)
