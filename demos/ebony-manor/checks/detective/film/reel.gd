extends SceneTree
## Run in isolation with --headless --audio-driver Dummy. No game state, API,
## private answer sheet, default preferences or real voices are accessed.
const Film = preload("res://detective/film/film.gd")
const Kit = preload("res://detective/kit.gd")
const Copy = preload("res://detective/film/script_text.gd")
var failed := 0
var board: Control
var film := Film.new()
var photos := ""


class Stub:
	extends RefCounted
	var replies := []
	var held := false
	var narration_enabled := false
	var ongoing := false

	func play_beat(beat): replies.append(beat)
	func set_paused(value, _reason): held = value
	func pause_beat(value): held = value
	func closeup(): return false
	func narration_available(): return true
	func speaking(): return ongoing
	func set_rate(_speed): pass
	func set_narration(on):
		narration_enabled = on
		return on
	func end_beat(): pass


class Host:
	extends RefCounted
	var prefs := {"text_size":100}
	var feature
	var muted := false

	func act(action):
		if action == "sound":
			muted = not muted


class Desk:
	extends RefCounted
	var game := Host.new()
	var director := Stub.new()
	var soundscape := Stub.new()
	var ui := Kit.new()
	var review := false
	var arg := {}
	var frame := {
		"chronicle": {
			"title":"余温", "phase":"investigation",
			"teaser":"医生写下五个字，楼下就有人去拟讣告。你伸手碰了碰死者的杯子。还是暖的。",
		},
		"room":"H", "time":1, "chapter":1, "actors":["pianist","cook"],
		"last":{"title":"走在前面的钟"}, "run_id":"qa", "revision":0,
	}
	var page := "film"
	var reads := []
	var completions := 0

	func film_done(): completions += 1
	func read_line(i): reads.append(i)
	func format_time(_m): return "18:01"
	func person_name(name): return {"detective":"侦探","pianist":"钢琴家","cook":"厨师"}.get(name, name)
	func room_name(_name): return "大厅"
	func push(id): page = id
	func toast(_s): pass


var d := Desk.new()


func _initialize():
	call_deferred("_run")


func _check(test, note: String):
	if not test:
		failed += 1
		push_error("对白检查  " + note)


func _new_page():
	d.page = "film"
	board = Control.new()
	root.add_child(board)
	d.ui.full(board)
	film.build(d, board)


func _stop():
	film.leave(d)
	board.free()


func _tap(code: Key):
	var press := InputEventKey.new()
	press.keycode = code
	press.pressed = true
	_check(film.key(d, press), "按键未响应 %s" % code)


func _find(current: Node, tag: String) -> Button:
	if current.get_meta("qa", "") == tag and current is Button:
		return current
	for child in current.get_children():
		var b := _find(child, tag)
		if b:
			return b
	return null


func _click(id: String):
	var button := _find(board, "film_" + id)
	_check(button and button.is_visible_in_tree() and not button.disabled, "缺少按钮 " + id)
	if button:
		button.pressed.emit()


func _snapshot(name: String):
	await process_frame
	await process_frame
	if not photos:
		return
	RenderingServer.force_draw(true, .033)
	await process_frame
	_check(root.get_texture().get_image().save_png(photos.path_join(name + ".png")) == OK, name + " 截图")


func _run():
	if DisplayServer.get_name() != "headless":
		photos = OS.get_environment("EBONY_WORK")
		if not photos or not await load(get_script().resource_path.get_base_dir().path_join("../../cinema/window.gd").simplify_path()).prepare(self):
			quit(2)
			return
	root.content_scale_size = Vector2i(1600, 900)
	if DisplayServer.get_name() == "headless":
		root.size = root.content_scale_size
		var corpus := OS.get_environment("EBONY_CAPTION_CORPUS")
		if corpus:
			await _corpus(corpus)
			return
	var lines := [
		{"speaker":"narrator", "text":"大厅深处有人把一个音弹了两遍。第二遍轻得几乎没压下琴键。", "exterior":true},
		{"speaker":"pianist","text":"父亲给我垫的。现在腿够长了，可抽走它，我的脚就把踏板踩得太重。","mood":"sad","shot":"two"},
		{"speaker":"detective","text":"门口那张请我看钟的纸，是你写的？","mood":"soft","shot":"over"},
		{"speaker":"pianist","text":"我听见过五下钟。可那会儿我还在弹最后一支曲子，谱上明明没到五点。","mood":"guarded","piano":"black"},
		{"speaker":"narrator","text":"“他在书房。请您进来之前看看钟。我不知道今晚还能信哪一个。”","shot":"detail"},
	]
	var original := lines.duplicate(true)
	d.arg = {"opening":true, "index":-1, "lines":lines}
	_new_page()
	film.tick(d, 1.)
	_check(film.card and d.reads.is_empty() and d.director.replies.is_empty(), "题卡抢先播放正文")
	await _snapshot("slate")
	_click("next")
	film.tick(d, 10.)
	_check(film.index == 0 and d.reads == [0], "逐句播放意外前进")
	_check(film._print.portrait_pair.is_empty(), "外景留有立绘")
	await _snapshot("exterior")
	_tap(KEY_SPACE)
	film.tick(d, .85)
	_check(film._print.portrait_pair.right != null and film._print.portrait_pair.left != null, "双方立绘")
	_check(film.beat.participants == ["detective","pianist"], "场外角色误入演出")
	_check(film.beat.duration > 3. and film.beat == d.soundscape.replies[-1], "演出时长未同步")
	await _snapshot("speech")
	_tap(KEY_P)
	film.tick(d, 5.)
	_check(d.director.held and d.soundscape.held and film.paused, "暂停没有同时作用于音画")
	_click("audio")
	_check(d.game.muted, "声音开关未作用于游戏")
	_tap(KEY_M)
	_check(not d.game.muted, "静音键未解除静音")
	var old_size: int = film._print.body_size
	d.game.prefs.text_size = 130
	film.tick(d, .1)
	_check(film._print.body_size > old_size, "暂停中字幕设置未刷新")
	d.game.prefs.text_size = 100
	film.tick(d, .1)
	_tap(KEY_L)
	_check(film.in_log and _find(board,"film_seek_1") and _find(board,"film_seek_2") == null, "手记漏句或泄露了未读台词")
	await _snapshot("transcript")
	_tap(KEY_ESCAPE)
	_check(film.paused and not film.in_log and d.director.held, "退出手记丢失暂停状态")
	await process_frame
	_tap(KEY_L)
	_click("seek_0")
	_check(film.index == 0 and film.furthest == 1 and d.reads == [0,1], "回读覆盖了进度")
	_tap(KEY_RIGHT)
	_tap(KEY_RIGHT)
	_check(film.index == 2 and d.reads == [0,1,2] and not d.director.held, "回读后前进")
	_tap(KEY_LEFT)
	_tap(KEY_J)
	_check(d.page == "journal", "无法打开案卷")
	_stop()
	_new_page()
	_check(film.furthest == 2 and film.index == 1 and d.reads == [0,1,2], "从案卷返回丢失浏览位置")
	_tap(KEY_A)
	_tap(KEY_V)
	_check(film.auto and d.soundscape.narration_enabled, "不能切换朗读或自动")
	_click("speed")
	film.tick(d, film.beat.duration + .1)
	_check(film.index == 2 and is_equal_approx(film.rate, 1.4), "自动翻页/调速")
	_tap(KEY_P)
	film.tick(d, 60.)
	_check(film.index == 2, "暂停中自动翻页")
	_tap(KEY_P)
	d.soundscape.ongoing = true
	film.tick(d, film.beat.duration + .1)
	_check(film.index == 2, "中断朗读")
	d.soundscape.ongoing = false
	film.tick(d, .1)
	_check(film.index == 3 and film._print.portrait_pair.is_empty(), "钢琴特写缺失")
	var sent := d.director.replies.size()
	_click("speed")
	_check(d.director.replies.size() == sent, "调速重复触键")
	_tap(KEY_SPACE)
	_check(film._print.mode == "letter", "字条格式")
	await _snapshot("letter")
	_tap(KEY_ENTER)
	_check(not film.active and d.completions == 1 and d.reads == [0,1,2,3,4,5], "结束与保存位置")
	_check(d.director.replies[-1].is_empty() and not d.soundscape.held, "离场释放")
	_stop()
	d.arg = {"index":1, "lines":lines,"reread":true}
	_new_page()
	_tap(KEY_SPACE)
	_click("skip")
	_check(not film.active and d.completions == 2 and d.reads == [0,1,2,3,4,5], "只读回放写回进度")
	_check(lines == original, "演出改写了原始投影")
	_stop()
	d.arg = {"index":2,"opening":true,"lines":lines}
	d.review = true
	_new_page()
	_check(not film.card and film.index == 2 and film.furthest == 2, "恢复中途位置时错误回到章首")
	_tap(KEY_ESCAPE)
	_check(not film.active and d.reads == [0,1,2,3,4,5], "历史回顾写入了当前进度")
	_stop()
	d.review = false
	d.game.prefs.text_size = 130
	d.arg = {"lines":[{"speaker":"pianist","text":"钟面已经走到了十七点三十七分，侦探合上怀表。".repeat(4),"shot":"two"}]}
	_new_page()
	film.tick(d, .42)
	for row in film._print.rows:
		_check(Copy.width(d.ui.sans, film._print.body_size, row) <= film._print.band.size.x-2.*film._print.inset+.5, "长句越界")
	_check("".join(film._print.rows) == d.arg.lines[0].text and film._print.band.position.y > 380., "社区长句未完整显示")
	await _snapshot("large")
	_stop()
	print("FILM checks failed=", failed, " completions=", d.completions, " captions=", lines.size())
	quit(1 if failed else 0)


func _corpus(path: String):
	var pages: Array = JSON.parse_string(FileAccess.get_file_as_string(path))
	var spoken := {}
	var keys := {}
	var samples := 0
	var top := 900.
	var longest := 0
	_check(pages.size() > 0, "未取得公开对白")
	for percent in [100, 115, 130]:
		d.game.prefs.text_size = percent
		for f in pages:
			d.frame = f
			var text: Array = f.chronicle.beats
			var original := text.duplicate(true)
			d.arg = {"lines":text, "index":0}
			d.reads.clear()
			d.director.replies.clear()
			d.soundscape.replies.clear()
			_new_page()
			for idx in text.size():
				var p = film._print
				var b: Dictionary = text[idx]
				top = minf(top, p.band.position.y / p.k)
				longest = maxi(longest, p.rows.size())
				_check(film.index == idx and d.reads.back() == idx, "当前句与书签位置不符")
				_check("".join(p.rows).replace(" ", "") == b.text.replace(" ", "").replace("\n", ""), "显示文字不符")
				for row in p.rows:
					var font: Font = p.song if p.mode == "letter" else p.sans
					var width: float = p.band.size.x - p.inset * 2.
					_check(Copy.width(font, p.body_size, row) <= width + .1, "行宽越界")
					_check(not row.left(1) in "。；，：、”’】" and not row.right(1) in "“‘（【", "引号或句读断行 " + row)
				if p.portrait_pair:
					_check(p.portrait_pair.get("left") != null, "缺少侦探立绘")
					if b.speaker != "detective":
						_check(p.portrait_pair.guest == b.speaker and p.portrait_pair.get("right") != null, "缺少证人立绘")
					spoken[b.speaker] = true
				if b.get("piano"):
					keys[b.piano] = true
				samples += 1
				film.tick(d, .28)
				_tap(KEY_RIGHT)
			_check(not film.active and d.reads.back() == text.size(), "未完成阅读")
			_check(d.director.replies.size() == text.size()+1 and d.soundscape.replies.size() == text.size(), "演出与声音调用次数不符")
			_check(text == original, "修改了游戏的原始投影")
			_stop()
			if d.completions % 8 == 0:
				await process_frame
	_check(top > 450., "字幕遮挡上半屏")
	_check(spoken.size() == 12 and keys.size() == 7, "未覆盖完整台词角色和琴曲动作")
	print("CAPTIONS ", "failed" if failed else "passed", " samples=", samples, " segments=", pages.size(), " max_rows=", longest, " upper_y=", top, " roles=", spoken.size(), " cues=", keys.size())
	quit(1 if failed else 0)
