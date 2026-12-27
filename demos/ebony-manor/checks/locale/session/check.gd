extends SceneTree
## 由 run.ps1 依次启动三个游戏进程，只有本次验收的临时用户目录会跨进程保留。
const Lang = preload("res://locale/language.gd")
const DISPLAY := "user://display.ini"
const STORY := "user://screening-v1.cfg"
const OBSERVE := "user://reading.bin"
const RESUME := 8.25  # 第二幅空镜途中关窗，重开后不能落在首句对白。
var game
var film
var failures := 0
var checks := 0
var lines := {}


func _initialize():
	call_deferred("_run")


func _check(ok: bool, message: String):
	checks += 1
	if not ok:
		failures += 1
		printerr("FAIL ", message)


func _isolated() -> bool:
	var user := OS.get_user_data_dir().replace("\\", "/").to_lower()
	var app := OS.get_environment("APPDATA").replace("\\", "/").to_lower()
	var local := OS.get_environment("LOCALAPPDATA").replace("\\", "/").to_lower()
	return DisplayServer.get_name() == "headless" and AudioServer.get_driver_name() == "Dummy" \
		and user.begins_with(app + "/") and app.ends_with("/user") \
		and app.get_base_dir().get_file().begins_with("ebonysession-") \
		and local == app.get_base_dir() + "/local"


func _run():
	var args := OS.get_cmdline_user_args()
	if not _isolated() or args.size() != 1 or args[0] not in ["cold", "resume", "invalid"]:
		printerr("请使用 checks/locale/session/run.ps1 分配独立存档目录。")
		quit(2)
		return
	var phase := args[0]
	if phase == "cold":
		for file in [DISPLAY, STORY, OBSERVE]:
			_check(not FileAccess.file_exists(file), "已有用户文件 " + file)
	elif phase == "invalid":
		var cfg := ConfigFile.new()
		_check(cfg.load(DISPLAY) == OK, "读取临时设置失败")
		cfg.set_value("language", "interface", "fr")
		cfg.set_value("language", "voice", "2")
		_check(cfg.save(DISPLAY) == OK, "写入非法设置失败")
	game = load("res://main/game.tscn").instantiate()
	root.add_child(game)
	for tick in 1000:
		if game.screen != "loading":
			break
		await process_frame
	game.set_process(false)
	_check(game.screen == "menu", "主菜单未就绪")
	film = game.feature
	for cut in film.data.cuts:
		if cut.id != "":
			lines[cut.id] = cut
	if phase == "resume":
		_check(Lang.en and Lang.audio_mode == 1 and not Lang.english_voice(), "重开时英字中配丢失")
		_check(film.resume_time == RESUME and not film.voiced and not film.captions, "关窗未保存片位和开关")
		await _session()
	else:
		_check(Lang.en and Lang.audio_mode == 2 and Lang.english_voice(), "默认英文或无效配置回退失败")
		if phase == "cold":
			await _cold()
		else:
			_check(not game.reading.latest.is_empty() and film.resume_time > 0., "语言值异常导致存档丢失")
	game.notification(Node.NOTIFICATION_WM_CLOSE_REQUEST)
	_check(game.quitting, "关闭通知未被接受")
	print("EBONY_SESSION ", "PASS" if failures == 0 else "FAIL", " ", phase, " checks=", checks, " failures=", failures)


func _click(code: String):
	game.panel.queue_redraw()
	await process_frame
	await process_frame
	for hit in game.panel.hits:
		if hit[1] != code:
			continue
		var click := InputEventMouseButton.new()
		click.button_index = MOUSE_BUTTON_LEFT
		click.position = hit[0].get_center()
		_check(game.panel.action_at(click.position) == code, "按钮遮挡 " + code)
		for pressed in [true, false]:
			click.pressed = pressed
			game._input(click)
		return
	_check(false, "没有按钮 " + code)


func _key(code: Key):
	var event := InputEventKey.new()
	event.keycode = code
	event.pressed = true
	game._input(event)


func _menu_duration():
	var detail: String = game.panel.cover.options(game)[0][2]
	var expected := "Echoes in the Snow   ·   32:53" if Lang.en else "《雪夜回响》   ·   自动放映 32:53"
	_check(detail == expected, "菜单片长或语言不符 " + detail)
	for scale in [1., 1.6]:
		var width: float = game.panel.sans.get_string_size(detail, HORIZONTAL_ALIGNMENT_LEFT, -1, roundi(17. * scale)).x
		_check(width < 276. * scale, "片长文字挤到菜单两侧装饰 " + detail)


func _cold():
	_menu_duration()
	await _click("language")
	_check(not Lang.en and Lang.english_voice(), "切换界面时保留英文配音")
	_menu_duration()
	await _click("language")
	_check(Lang.en and Lang.english_voice(), "主菜单切回英文")
	_menu_duration()
	# 地图、续看和跟随提示共用建筑目录里的中文原名，并非所有名称都写在界面源码中。
	var cjk := RegEx.create_from_string("[一-鿿]")
	for room in game.stage.directory.keys() + ["garden", "landing", "all", "estates"]:
		var label := Lang.text(game.stage.label(room))
		_check(not label.is_empty() and cjk.search(label) == null, "未翻译的地点 " + room + " " + label)
	_check(Lang.text(game.stage.label("hall")) == "Great Hall", "大厅名称与剧情不符")
	await _click("settings")
	_check(game.sheet == "settings", "进入设置")
	await _click("options/2")
	await _click("voice_lang/0")
	await _click("ui_lang/0")
	_check(not Lang.en and not Lang.english_voice(), "设置切中文")
	await _click("voice_lang/1")
	_check(Lang.audio_mode == 1, "设置锁定中文配音")
	await _click("ui_lang/1")
	_check(Lang.en and not Lang.english_voice(), "设置英字中配")
	_key(KEY_ESCAPE)
	await _click("story")
	_check(game.screen == "story" and film.playing, "开启正片")
	_space("track")
	film.seek(RESUME)
	_space("avenue")
	_key(KEY_V)
	_key(KEY_C)


func _switch(code: Key):
	var position: float = film.seconds
	var state := [film.index, film.playing, film.manual, film.waiting, film.notes, film.panel, film.captions, film.voiced]
	var english: bool = Lang.en
	var voice: int = Lang.audio_mode
	_key(code)
	_check(film.seconds == position and state == [film.index, film.playing, film.manual, film.waiting, film.notes, film.panel, film.captions, film.voiced],
		"切换改变播放状态 %s %s %s" % [OS.get_keycode_string(code), film.cut.id, state])
	_check(Lang.en == (not english if code == KEY_F6 else english) and Lang.audio_mode == ((voice + 1) % 3 if code == KEY_F7 else voice),
		"切换误改另一项偏好 " + OS.get_keycode_string(code))


func _session():
	await _click("story_continue")
	_check(game.screen == "story" and film.seconds == RESUME and film.playing, "菜单继续剧情")
	_space("avenue")
	_switch(KEY_F6)
	_switch(KEY_F7)
	_space("avenue")
	var reply: Dictionary = lines["01_051"]
	film.seek((reply.start + reply.lead + 15.) / 30.)
	_check(not film.mix._speech.playing, "配音已关闭，切换时突然发声")
	_key(KEY_C)
	_key(KEY_V)
	await _spaces()
	var line: Dictionary = lines["08_009"]
	await _waiting(line)
	await _wait_without_subtitles()
	# 四种字幕与声音组合都走实际按键，不直接写语言状态。
	for ui_en in [true, false]:
		for voice_en in [false, true]:
			if Lang.en != ui_en:
				_switch(KEY_F6)
			for step in 3:
				if Lang.audio_mode == (2 if voice_en else 1):
					break
				_switch(KEY_F7)
			_check(Lang.en == ui_en and Lang.english_voice() == voice_en, "异语配对")
			_captions(ui_en, voice_en)
			_door(ui_en, voice_en)
	_paused()
	await _chapters()
	await _replay()


func _space(track: String):
	_check(film.index == -1 and film.cut.get("space") == track, "空镜轨道错误 " + track)
	var ui: Dictionary = film.ui()
	for key in ["card", "stamp", "subtitle", "speaker", "role", "actor", "left", "right"]:
		_check(ui.get(key, "") == "", "空镜残留 %s %s" % [track, key])
	_check(not film.mix._speech.playing and not film.mix._surface.playing, "空镜残留人声或唱针声 " + track)
	_check(not game.cast.is_visible_in_tree(), "空镜残留演员 " + track)


func _spaces():
	# 从片尾实际点击重播，然后从章名前的空镜正常走到第一个演出帧。
	var tracks := {0:"track", 3:"engine_smoke", 4:"blue_table", 5:"morning_table"}
	for english in [false, true]:
		if Lang.en != english:
			_switch(KEY_F6)
		_key(KEY_END)
		await _click("story/restart")
		_check(film.seconds == 0. and film.playing and film.notebook.known(0.).is_empty(), "重播未回到片头")
		_space("track")
		for chapter in tracks:
			var entry: Dictionary = film.data.chapters[chapter]
			_key(KEY_TAB)
			await _click("story/chapter/%d" % chapter)
			_check(film.playing and not film.panel and film.seconds == entry.start and film.ui().chapter == chapter,
				"空镜章首定位 " + entry.title)
			_space(tracks[chapter])
			var first: Dictionary = film.data.cuts[int(entry.index)]
			film.seek((first.start - 1.) / 30.)
			_space("lacquer" if chapter == 0 else tracks[chapter])
			film.advance(1. / 30.)
			_check(film.index == entry.index and film.ui().chapter == chapter and film.ui().card == first.card,
				"空镜未衔接演出 " + entry.title)
		# 从相邻的表演段倒回空镜，再走到尾帧，检查前后两边的署名及语音是否收起。
		for shot in film.data.spaces:
			film.seek((shot.start + shot.duration) / 30.)
			film.seek(shot.start / 30.)
			_space(shot.space)
			film.seek((shot.start + shot.duration - 1.) / 30.)
			_space(shot.space)
	_switch(KEY_F6)


func _waiting(line: Dictionary):
	var end: float = (line.start + line.duration) / 30.
	film.seek(end - .02)
	_key(KEY_P)
	film.advance(.04)
	_check(film.waiting and not film.playing, "逐句等待")
	_switch(KEY_F6)
	_switch(KEY_F7)
	_key(KEY_J)
	await _redraw()
	_check(film.notes and film.notebook._last_count == film.notebook.known(end).size(), "等待时未解锁本句手记")
	_key(KEY_J)
	_key(KEY_SPACE)
	_check(film.playing and film.seconds == end, "切语言后逐句继续未进入下一段")
	_key(KEY_P)


func _redraw():
	game.panel.queue_redraw()
	await process_frame
	await process_frame


func _wait_without_subtitles():
	_key(KEY_C)
	_key(KEY_P)
	for id in ["01_043", "01_001"]:
		var line: Dictionary = lines[id]
		var end: float = (line.start + line.duration) / 30.
		film.seek(end - .02)
		film.advance(.04)
		_check(film.waiting and not film.captions, "无字幕逐句未暂停 " + id)
		_switch(KEY_F6)
		await _click("story/nextline")
		_check(film.playing and not film.waiting and film.seconds == end, "无字幕逐句未继续 " + id)
	_key(KEY_P)
	_key(KEY_C)


func _captions(ui_en: bool, voice_en: bool):
	# 按两条录音各自的短语起始帧取样。倒序再向前，防止后一短语在回退后残留。
	for id in ["01_051", "08_009"]:
		var line: Dictionary = lines[id]
		var times := [0, 115] if voice_en else [0, 107]
		var words := ["Martin, would you take Father some fresh tea…", " Never mind."] if ui_en else ["马丁，给爸爸换壶热的……", "算了。"]
		if id == "08_009":
			times = [0, 23, 40, 55, 107, 156] if voice_en else [0, 26, 31, 47, 82, 124]
			words = ["Liar!", " That", " blue whale", " was the size of my palm,", " with a notch in its tail.", " It wouldn't fit!"] if ui_en else ["你骗人！", "那条", "蓝鲸", "才巴掌大，", "尾巴还缺了一块，", "哪儿写得下？"]
		for i in range(times.size() - 1, -1, -1):
			var at: float = (line.start + line.lead + times[i]) / 30.
			film.seek(at - 1. / 30.)
			_check(film.ui().subtitle == "".join(words.slice(0, i)), "%s 提前显示第 %d 句" % [id, i])
			film.advance(1. / 30.)
			_check(film.ui().subtitle == "".join(words.slice(0, i + 1)), "%s 第 %d 句未按音轨显字" % [id, i])


func _voice(id: String, voice_en: bool):
	var mix = film.mix
	var key := ("en/" if voice_en else "") + id
	var path := "res://cinema/voice/%s.ogg" % key
	var stream = mix._library._lines.get(path)
	_check(stream != null and mix._speech.stream == stream and mix._line == key and mix._speech.playing, "实际语音不匹配 " + key)
	var cue: Dictionary = film._cue(false)
	_check(cue.voice_length == (film.cut.length_en if voice_en else film.cut.length) / 30., "音轨时长不匹配 " + key)


func _door(ui_en: bool, voice_en: bool):
	for id in ["01_001", "04_025", "07_028", "08_024"]:
		var line: Dictionary = lines[id]
		var first: bool = id == "01_001"
		film.seek((line.start + line.lead + 15.) / 30.)
		var ui: Dictionary = film.ui()
		if first:
			var name := "Voice behind the door" if ui_en else "门后的声音"
			_check(ui.speaker == name and ui.role == name, "首章署名提前泄露身份")
		else:
			_check(ui.speaker == ("Victor" if ui_en else "维克多") and ui.role == Lang.text("留声机录音"),
				"复听缺少录音署名 " + id)
		_check(ui.left == "" and ui.right == "", "录音不应出现现场立绘 " + id)
		_check(ui.subtitle == ("Martin, take the tea away. Leave me alone a while." if ui_en else "马丁，把茶端下去吧。让我一个人待一会儿。"), "门后对白 " + id)
		_voice("01_001", voice_en)
		var mix = film.mix
		var bus := AudioServer.get_bus_index(mix._buses[1])
		_check(mix._speech.bus == mix._buses[1] and mix._surface.playing == (not first), "唱针噪声 " + id)
		for effect in 3:
			_check(AudioServer.is_bus_effect_enabled(bus, effect) == (first if effect == 2 else not first), "隔门或唱片滤波 " + id)
	var vera: Dictionary = lines["04_090"]
	film.seek((vera.start + vera.lead + 5.) / 30.)
	var credit: Dictionary = film.ui()
	_check(credit.speaker == ("Vera" if ui_en else "薇拉") and credit.role == Lang.text("留声机录音")
		and credit.left == "" and credit.right == "", "薇拉只应以唱片署名出现")
	_voice(vera.voice, voice_en)


func _paused():
	var line: Dictionary = lines["01_051"]
	film.seek((line.start + line.lead + 110.) / 30.)
	_check(not film.ui().subtitle.ends_with("算了。"), "英语未到改口")
	_switch(KEY_F7)
	_voice(line.id, false)
	_check(film.ui().subtitle.ends_with("算了。"), "切回随动中文后字幕没跟随配音")
	_key(KEY_SPACE)
	_switch(KEY_F6)
	film.advance(.15)
	_check(not film.playing and not film.mix._speech.playing and film.mix._line == "", "暂停切换后仍保留旧语音")
	_key(KEY_SPACE)
	_voice(line.id, true)
	_check(film.ui().subtitle.ends_with("tea…"), "英语改口提前")
	_switch(KEY_F7)
	_voice(line.id, false)
	_check(film.ui().subtitle.ends_with("Never mind."), "异语配音切换没更新断句")


func _chapters():
	_key(KEY_J)
	_switch(KEY_F6)
	_key(KEY_J)
	_check(film.playing, "收起手记未恢复播放")
	_key(KEY_TAB)
	_switch(KEY_F6)
	_switch(KEY_F7)
	await _click("story/chapter/7")
	_check(film.playing and not film.panel and film.seconds == film.data.chapters[7].start, "选章未跳到第八章")
	var line: Dictionary = lines["08_009"]
	var end: float = (line.start + line.duration) / 30.
	film.seek(end)
	_key(KEY_SPACE)
	_key(KEY_J)
	await _redraw()
	var count: int = film.notebook._last_count
	_check(film.notebook.known(end).back().id == line.id, "句末未解锁蓝鲸手记")
	_switch(KEY_F6)
	await _redraw()
	_check(film.notebook._last_count == count, "切语言影响手记披露")
	_key(KEY_J)
	_check(not film.playing, "暂停时收起手记突然播放")
	film.seek(end - 1. / 30.)
	_key(KEY_J)
	await _redraw()
	_check(film.notebook._last_count == count - 1, "倒回一帧后未收回蓝鲸手记")
	_key(KEY_J)
	_key(KEY_TAB)
	await _click("story/chapter/1")
	_check(film.playing and film.seconds == film.data.chapters[1].start and film.notebook.known(film.seconds).size() < count, "选回第二章")
	_key(KEY_ESCAPE)


func _replay():
	await _click("explore")
	await _click("observe")
	game.seek(123456.)
	game.act("room/hall")
	_key(KEY_ESCAPE)
	await _click("resume")
	var view: Dictionary = game.viewpoint()
	var progress: float = film.resume_time
	var story := FileAccess.get_file_as_bytes(STORY)
	var observation := FileAccess.get_file_as_bytes(OBSERVE)
	_check(game.screen == "watch" and view.time == 123456. and not story.is_empty() and not observation.is_empty(), "观察和正片存档未就绪")
	for key in [KEY_1, KEY_2, KEY_3, KEY_4]:
		_key(KEY_K)
		_key(key)
		_check(game.screen == "story" and film.ui().linked, "重演入口")
		_key(KEY_J)
		_key(KEY_TAB)
		_check(not film.notes and not film.panel, "重演误开手记或选章")
		_switch(KEY_F6)
		_switch(KEY_F7)
		if key in [KEY_1, KEY_3]:
			_key(KEY_ESCAPE)
		else:
			film.seek(film.excerpt.y - .02)
			film.advance(.04)
		_check(game.screen == "watch" and game.viewpoint() == view, "重演改变原观察机位或时间")
		_check(film.resume_time == progress and FileAccess.get_file_as_bytes(STORY) == story, "重演改写正片进度")
		_check(FileAccess.get_file_as_bytes(OBSERVE) == observation, "重演改写观察存档")
