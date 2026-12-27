extends SceneTree
## 从实际启动参数进入正片。每次运行使用新的 EBONY_WORK 及其 User、Local 子目录。
const Lang = preload("res://locale/language.gd")
const STORY := "user://screening-v1.cfg"
const DISPLAY := "user://display.ini"
const RESUME := 1196.25 # 第六章章卡前的空镜。
var issues := PackedStringArray()


func _initialize():
	call_deferred("_run")


func _isolated() -> bool:
	var base := OS.get_environment("EBONY_WORK").replace("\\", "/").simplify_path().to_lower()
	var user := OS.get_environment("APPDATA").replace("\\", "/").simplify_path().to_lower()
	var local := OS.get_environment("LOCALAPPDATA").replace("\\", "/").simplify_path().to_lower()
	var path := OS.get_user_data_dir().replace("\\", "/").simplify_path().to_lower()
	return DisplayServer.get_name() == "headless" and AudioServer.get_driver_name() == "Dummy" \
		and not base.is_empty() and user == base + "/user" and local == base + "/local" \
		and path.begins_with(user + "/") and not FileAccess.file_exists(STORY) \
		and not FileAccess.file_exists(DISPLAY) and not FileAccess.file_exists("user://reading.bin")


func _check(ok: bool, reason: String):
	if not ok:
		issues.append(reason)
		printerr("FAIL ", reason)


func _key(game, code: Key):
	var e := InputEventKey.new()
	e.keycode = code
	e.pressed = true
	game._input(e)


func _run():
	if not _isolated():
		printerr("请分配空白的隔离档案并使用 --headless --audio-driver Dummy。")
		quit(2)
		return
	var options := OS.get_cmdline_user_args()
	var fresh := "--new-profile" in options
	if not fresh:
		var progress := ConfigFile.new()
		progress.set_value("film", "position", RESUME)
		_check(progress.save(STORY) == OK, "建立旧版续看档")
		# 画质、音量或开关被写成其他类型时，仍要保留有效的语言偏好并能听见对白。
		var settings := ConfigFile.new()
		settings.set_value("language", "interface", "en")
		settings.set_value("language", "voice", 1)
		settings.set_value("picture", "quality", [2])
		settings.set_value("audio", "volume", NAN)
		settings.set_value("audio", "music", 1)
		settings.set_value("audio", "mute", "false")
		_check(settings.save(DISPLAY) == OK, "建立异常设置")
	var game = load("res://main/game.tscn").instantiate()
	root.add_child(game)
	game.set_process(false)
	for i in 1200:
		if game.screen != "loading":
			break
		await process_frame
	_check(game.quality == 1 and game.volume == .62 and game.music and not game.muted, "无效值回退")
	_check(Lang.en and Lang.audio_mode == (2 if fresh else 1), "语言偏好")
	var resume := not fresh and "--story" not in options
	if "--story" not in options and "--continue-story" not in options:
		_check(game.screen == "menu", "无入口参数应进入菜单")
		_key(game, KEY_ENTER)
	var film = game.feature
	_check(game.screen == "story" and film.playing, "未自动进入剧情放映")
	if game.screen == "story":
		_check(film.seconds == (RESUME if resume else 0.), "启动片位")
		_check(film.cut.get("space") == ("morning_table" if resume else "track"), "首个空镜")
		_check(film.ui().chapter == (5 if resume else 0), "章节位置")
		if fresh:
			for cut in film.data.cuts:
				if cut.voice.is_empty():
					continue
				film.seek((cut.start + cut.lead + 2.) / film.FPS)
				_check(film.voiced and film.mix._line == "en/" + cut.voice and film.mix._speech.stream != null, "默认英文配音")
				var subtitle: String = film.ui().subtitle
				_check(film.captions and subtitle == Lang.line(cut.id, cut.text) and subtitle != cut.text, "默认英文字幕")
				print("DEFAULT ", film.mix._line, " | ", subtitle)
				break
		film.seek(44.25)
		_key(game, KEY_ESCAPE)
		_key(game, KEY_ENTER)
		_check(game.screen == "story" and film.seconds == 44.25, "退回菜单按回车应接着看")
		_key(game, KEY_END)
		_key(game, KEY_ESCAPE)
		_key(game, KEY_ENTER)
		_check(game.screen == "story" and film.seconds == 0. and film.playing, "完播后仍应能重播")
		film.leave()
	_check(not FileAccess.file_exists("user://reading.bin"), "剧情进入改写了观察档")
	game.queue_free()
	for i in 5:
		await process_frame
	print("EBONY_STARTUP ", "PASS " if issues.is_empty() else "FAIL ", options, " failures=", issues.size())
	quit(int(not issues.is_empty()))
