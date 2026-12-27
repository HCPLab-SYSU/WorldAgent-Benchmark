extends Node
## 正片独立于世界回放。唯一的进度是剪辑秒数，跳时同时还原场次、声音、演员与字幕。
const Lang = preload("res://locale/language.gd")
const Captions = preload("res://cinema/titles/caption.gd")
const Inscriptions = preload("res://cinema/titles/translation.gd")
const Notebook = preload("res://cinema/notebook.gd")
const Titles = preload("res://cinema/titles.gd")
const Photography = preload("res://cinema/photography.gd")
const Mix = preload("res://cinema/mix.gd")
const Blackout = preload("res://cinema/episodes/blackout.gd")
const Progress = preload("res://cinema/progress.gd")
const SAVE := Progress.FILE
const EDITION := "snowfall-1"
const FPS := 30.
var atlas = preload("res://cinema/atlas/interlude.gd").new()
var preview_chapter := -1
var notebook := Notebook.new()
var waiting := false
var manual := false
var titles := Titles.new()
var picture := Photography.new()
var mix := Mix.new()
var footfalls := preload("res://cinema/mixing/footfalls.gd").new()
var text_size := 100
var suspended := false
var _resume_after_hold := false
var data: Dictionary
var starts := PackedInt32Array()
var _spaces := PackedInt32Array()
var seconds := 0.
var duration := 0.
var resume_time := 0.
var chapters_seen := 0
var playing := false
var excerpt := Vector2.ZERO
var captions := true
var voiced := true
var panel := false
var notes := false
var clean := false
var silent := false
var index := -1
var cut: Dictionary
var scene: Dictionary
var _controls := 0.
var _language_tip := 0.
var _drag := false
var _was_playing := false
var _last_save := 0.
var _last_size := Vector2i.ZERO
var _old_cursor: int
var _saved_position := Vector3.ZERO
var _saved_mark := false


func _ready():
	add_child(mix)
	data = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	notebook.prepare(data)
	for line in data.cuts:
		starts.append(int(line.start))
	for view in data.spaces:
		_spaces.append(int(view.start))
	duration = data.frames / FPS
	atlas.setup(self)
	for flag in OS.get_cmdline_user_args():
		if flag.begins_with("--atlas-preview="):
			preview_chapter = clampi(flag.get_slice("=",1).to_int()-1,0,7)
	var progress := Progress.load_user(duration)
	resume_time = progress.get("position", 0.)
	chapters_seen = maxi(progress.get("chapters", 0), atlas.board.rec.completed(resume_time) + 1)
	_last_save = resume_time
	captions = progress.get("captions", true)
	voiced = progress.get("voice", true)


func reenact(interval: Vector2):
	# 借用正片的场次，不碰观察时钟、跟随对象或剧情续看位置。
	excerpt = interval
	begin(interval.x)


func begin(at := 0.):
	var game = get_parent()
	_saved_position = game.cast.position
	_saved_mark = game.marked
	game.reconstruction.reset(game.cast)
	game.sheet = ""
	game.screen = "story"
	game.video.framing(game)
	game._last_watch.clear()
	game.keys.rest()
	game.sound.reset_transport()
	game.sound.set_muted(true)
	_old_cursor = Input.mouse_mode
	titles.dialogue.prepare(data)
	suspended = false
	waiting = false
	manual = false
	_controls = 0.
	_language_tip = 0.
	_drag = false
	panel = false
	notes = false
	playing = true
	picture.begin(game, self)
	if preview_chapter>=0 and excerpt==Vector2.ZERO:
		at = atlas.board.rec.boundary(preview_chapter)-6.
	seek(at)


func leave():
	var game = get_parent()
	if game.screen != "story":
		return
	save()
	atlas.clear()
	titles.dialogue.release()
	playing = false
	suspended = false
	mix.stop()
	picture.finish(game)
	game.cast.position = _saved_position
	if excerpt == Vector2.ZERO and _saved_mark and game.back == "walk":
		game.cast.stand_in_salon()
	game.marked = _saved_mark
	game.sound.reset_transport()
	game.sound.set_muted(game.muted)
	if excerpt != Vector2.ZERO:
		excerpt = Vector2.ZERO
		game.screen = "watch"
		game.cast.show()
		game._last_watch.clear()
	else:
		game.screen = "menu"
		game.panel.cover.focus_story(game)
	game.video.framing(game)
	game.keys.rest()
	game.flash = .48
	Input.mouse_mode = _old_cursor
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	game.panel.queue_redraw()


func save():
	if clean or silent or excerpt != Vector2.ZERO or preview_chapter>=0:
		return
	resume_time = seconds if seconds > .1 and seconds < duration - .05 else 0.
	chapters_seen = maxi(chapters_seen, atlas.board.rec.completed(seconds) + 1)
	_last_save = seconds
	save_preferences()


func save_preferences():
	# 从主菜单或重演修改字幕时，不用临时画面覆盖正片续看时间。
	if clean or silent:
		return
	var config := ConfigFile.new()
	config.set_value("film", "position", resume_time)
	config.set_value("film", "chapters", chapters_seen)
	# 历史档只有绝对秒数。写入剪辑身份，方便后续换版时辨认相同的秒数。
	config.set_value("film", "edition", EDITION)
	config.set_value("film", "frames", int(data.frames))
	config.set_value("film", "fps", int(FPS))
	config.set_value("film", "voice", voiced)
	config.set_value("film", "captions", captions)
	if not Progress.store(config, duration):
		push_warning("未能保存《雪夜回响》进度。")
		get_parent().message("设置未能保存")


func suspend(hold: bool):
	# 设置和失焦共用同一个暂停开关，不借用章节或手记的恢复标志。
	if atlas.active:
		atlas._music.stream_paused=hold
	if suspended == hold:
		return
	suspended = hold
	if hold:
		_end_drag()
		_resume_after_hold = playing
		playing = false
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		save()
	else:
		playing = _resume_after_hold and seconds < duration
		_controls = 2.25
	if not silent:
		mix.sync(_cue(false))
	get_parent().panel.queue_redraw()


func refresh_language() -> void:
	# 切换声道只重定位混音和口型。保留停在句尾的状态与手记可见范围。
	_language_tip = 2. if not (panel or notes or clean) else 0.
	_project(true)


func refresh_framing():
	var game = get_parent()
	game.video.framing(game)
	if game.screen == "story":
		_project(false)


func refresh_audio():
	if not silent and get_parent().screen == "story":
		mix.sync(_cue(false))


func seek(to: float):
	if atlas.active:
		atlas.close(self)
	if not is_finite(to):
		return
	waiting = false
	seconds = clampf(to, excerpt.x, excerpt.y if excerpt != Vector2.ZERO else duration)
	if seconds >= duration:
		playing = false
	_project(true)


func advance(delta: float):
	if suspended:
		return
	if atlas.active:
		atlas.tick(self,delta)
		return
	atlas.tick(self,delta)
	_controls = maxf(0., _controls - delta)
	if _language_tip > 0.:
		_language_tip = maxf(0., _language_tip - delta)
		if _language_tip == 0. and not playing:
			get_parent().panel.queue_redraw()
	var current_size: Vector2i = get_viewport().size
	if not clean and DisplayServer.get_name() != "headless":
		var hidden := playing and _controls <= 0. and not panel and not notes
		var mode := Input.MOUSE_MODE_HIDDEN if hidden else Input.MOUSE_MODE_VISIBLE
		if Input.mouse_mode != mode:
			Input.mouse_mode = mode
	if playing:
		var linked := excerpt != Vector2.ZERO
		var limit := excerpt.y if linked else duration
		# 从重演末句继续时，seek 已把位置夹在片段上界，不再触发同一句等待。
		if linked and seconds >= limit:
			leave()
			return
		var prior = seconds
		seconds = minf(limit, seconds + delta)
		if not linked and atlas.enabled and not clean and (not manual or not cut.voice):
			var chapter = atlas.board.rec.completed(seconds)
			if chapter>=0 and prior < atlas.board.rec.boundary(chapter)-.000001:
				seconds = atlas.board.rec.boundary(chapter)
				atlas.start(self,chapter,true,preview_chapter==chapter)
				save()
				return
		var end: float = minf(limit, (cut.start + cut.duration) / FPS)
		if manual and cut.voice != "" and seconds >= end - .000001:
			seconds = end - .001
			waiting = true
			playing = false
			save()
		elif linked and seconds >= limit:
			leave()
			return
		elif seconds >= duration - .000001:
			seconds = duration
			playing = false
			save()
		elif excerpt == Vector2.ZERO and absf(seconds - _last_save) >= 10.:
			save()
		_project(false)
	elif _last_size != current_size:
		_project(false)
	elif not silent:
		mix.sync(_cue(false))


func _project(jump: bool):
	var game = get_parent()
	var frame := clampi(floori(seconds * FPS + .00001), 0, int(data.frames) - 1)
	index = starts.bsearch(frame, false) - 1
	# 实景空镜和演员动作共用绝对起点。演出场记号不随空镜的增删而改变。
	if index < 0 or frame >= starts[index] + int(data.cuts[index].duration):
		index = -1
		cut = data.spaces[_spaces.bsearch(frame, false) - 1]
	else:
		cut = data.cuts[index]
	scene = data.scenes[int(cut.scene)]
	titles.dialogue.anticipate(data.cuts, index if index >= 0 else int(cut.before))
	picture.expose(game, scene, cut, index, seconds)
	if not silent:
		var cue := _cue(jump)
		mix.sync(cue)
		footfalls.sync(mix, game.cast, picture.rig.lens, cut, cue)
	_last_size = get_viewport().size
	game.panel.queue_redraw()


func _cue(jump: bool) -> Dictionary:
	var game = get_parent()
	var gain: float = game.volume * (1. - smoothstep(duration - 4., duration, seconds))
	return {
		"seconds":seconds, "playing":playing, "voiced":voiced, "muted":game.muted,
		"music":game.music, "volume":gain, "voice":Lang.voice(cut), "seek":jump,
		"voice_start":(cut.start + cut.lead) / FPS, "voice_length":(cut.length_en if Lang.english_voice() else cut.length) / FPS,
		"record":cut.gramophone, "door":cut.door, "ambience_base":cut.ambience_base,
		 "score":cut.score, "score_start":cut.score_start / FPS,
		"sfx":cut.sfx, "sfx_start":(cut.start + cut.offset) / FPS, "ambience":cut.ambience
	}


func draw(g):
	if atlas.active:
		atlas.draw(g,self)
		return
	if notes:
		notebook.draw(g, (cut.start + cut.duration) / FPS if waiting else seconds)
	else:
		if Lang.en and captions and not panel and index >= 0:
			Inscriptions.draw(g, index, seconds - cut.start / FPS, cut.duration / FPS)
		titles.draw(g, get_parent(), ui())
		atlas.draw(g,self)


func ui() -> Dictionary:
	var local: float = seconds - cut.start / FPS
	var scene_time: float = seconds - scene.start / FPS
	var span: float = cut.duration / FPS
	var u := clampf(local / span, 0., 1.)
	var speaker := ""
	var role := ""
	var faces: Dictionary = titles.dialogue.reactions.pairs.get(cut.id, {})
	if cut.speaker == "vera":
		speaker = "薇拉"
		role = "留声机录音"
	elif not cut.speaker.is_empty():
		var person: Dictionary = data.cast[cut.speaker]
		speaker = person.name
		role = person.role
		if cut.record:
			role = "门后的声音" if cut.chapter == 0 else "留声机录音"
			if cut.chapter == 0:
				speaker = role
		elif cut.vo:
			role = person.role + " · 回述"
	var stamp: String = scene.stamp if scene_time < 4.36 else ""
	var first: Dictionary = data.cuts[int(scene.index)]
	if not first.card.is_empty() and scene_time - first.duration / FPS < 3.7:
		stamp = scene.stamp
	# 视点没有进入书房。两次短暂回忆与供述按同一时间显示。
	match index:
		5, 6, 40, 382: stamp = "清晨七点零五分　大厅"
		10, 11, 383: stamp = "清晨七点零七分　书房外"
		14, 41: stamp = "清晨七点零七分　大厅"
		15, 16: stamp = "七点三十分　书房"
		17: stamp = "送茶后二十九分钟　七点三十六分　大厅"
		174: stamp = "唱针落下后三分钟"
		232: stamp = "第四天　下午三点四十六分"
		254: stamp = "十分钟后　九点四十六分"
		367: stamp = "封口时　罗伊的回忆"
		381: stamp = "第一天　七点零四分　书房"
		386: stamp = "七点一刻　书房外"
	var card: String = cut.card
	var fade := 0.
	if index == -1:
		stamp = ""
		if cut.space == "track":
			fade = 1. - smoothstep(0., 1.25, local)
	elif index == 238:
		fade = 1.
	elif index in [223, 225]:
		fade = Blackout.fade(index, u)
	elif cut.action == "blackout":
		fade = .93 * (1. - smoothstep(.55, 1., u))
	elif cut.sfx == "cut":
		fade = .88 * (1. - smoothstep(0., .37, u))
	elif scene_time < .26 and scene.start > 0.:
		fade = .45 * (1. - smoothstep(0., .26, scene_time))
	if card != "" and card != "ending":
		stamp = ""
	var linked := excerpt != Vector2.ZERO
	return {
		"title":Lang.text("剧情重演" if linked else data.title), "seconds":seconds - excerpt.x,
		"duration":excerpt.y - excerpt.x if linked else duration, "linked":linked, "playing":playing,
		"controls":_controls > 0., "panel":panel, "end":seconds >= duration,
		"chapter":0 if linked else int(cut.chapter), "speaker":Lang.text(speaker),
		"chapters":[{"title":scene.stamp, "start":0.}] if linked else data.chapters,
		"subtitle":Captions.read(cut, seconds), "actor":cut.speaker, "role":Lang.text(role),
		"left":faces.get("left", ""), "right":faces.get("right", ""),
		"left_free":Photography.Carry.empty_handed(faces.get("left", ""), cut),
		"right_free":Photography.Carry.empty_handed(faces.get("right", ""), cut),
		"left_mood":faces.get("a", ""), "right_mood":faces.get("b", ""),
		"observation":index in [9, 21, 24, 25, 37, 232, 234, 236, 237, 319, 320, 355] or (index == 257 and local * FPS + .00001 >= 65.) or Photography.Beats.FRAMES.has(index) or (
			not Photography.detail(index, local).is_empty()) or (
			Photography.Episodes.Trail.detail(cut, scene_time)),
		"narrator":cut.vo, "manual":manual, "waiting":waiting, "stamp":Lang.text(stamp),
		"card":card, "card_u":u, "fade":fade, "captions":captions,
		"voiced":voiced, "clean":clean, "language_tip":_language_tip > 0., "text_size":text_size
	}


func _scrub(x: float):
	var track: Rect2 = titles.track
	if track.size.x > 0.:
		var length := excerpt.y - excerpt.x if excerpt != Vector2.ZERO else duration
		seek(excerpt.x + length * (x - track.position.x) / track.size.x)


func _end_drag():
	# 切入章节或手记后，先前的鼠标移动和松开不能再改动阅读进度。
	if _drag:
		_drag = false
		playing = _was_playing and seconds < duration


func consume(event):
	if atlas.active:
		atlas.consume(self,event)
		return
	if event is InputEventKey and event.pressed and not event.echo and event.keycode==KEY_G:
		atlas.manual(self)
		return
	var game = get_parent()
	if event is InputEventMouseMotion:
		game.panel.cursor = event.position
		_controls = 2.25
		if _drag:
			_scrub(event.position.x)
		var hit: String = game.panel.action_at(event.position)
		Input.set_default_cursor_shape(Input.CURSOR_ARROW if hit in ["", "block"] else Input.CURSOR_POINTING_HAND)
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		_controls = 2.25
		game.panel.cursor = event.position
		var hit: String = game.panel.action_at(event.position)
		if event.pressed:
			if hit == "story/timeline" and not (panel or notes):
				_drag = true
				_was_playing = playing
				playing = false
				_scrub(event.position.x)
			elif hit != "":
				action(hit)
			elif not (panel or notes):
				action("story/play")
		elif _drag:
			_scrub(event.position.x)
			_end_drag()
			save()
		return
	if not (event is InputEventKey and event.pressed and not event.echo):
		return
	var key: int = event.keycode if event.keycode else event.physical_keycode
	# 键盘接管后，旧拖动的鼠标抬起不能覆盖跳转或暂停。
	if _drag and key in [KEY_SPACE, KEY_ENTER, KEY_KP_ENTER, KEY_DOWN, KEY_UP, KEY_LEFT,
			KEY_RIGHT, KEY_PAGEUP, KEY_PAGEDOWN, KEY_HOME, KEY_END]:
		_end_drag()
	match key:
		KEY_ESCAPE:
			action("story/notes" if notes else ("story/panel" if panel else "story/exit"))
		KEY_F11: game.fullscreen()
		KEY_F12: game.capture()
		KEY_F6: game.act("language")
		KEY_F7: game.act("audio_language")
		KEY_C: action("story/sub")
		KEY_V: action("story/voice")
		KEY_TAB: action("story/panel")
		KEY_J: action("story/notes")
		KEY_P: action("story/mode")
		KEY_M:
			game.muted = not game.muted
			game.prefs.changed()
			if not silent:
				mix.sync(_cue(false))
			_controls = 2.25
		_:
			if panel or notes:
				return
			match key:
				KEY_SPACE: action("story/play")
				KEY_ENTER, KEY_KP_ENTER, KEY_DOWN: action("story/nextline")
				KEY_UP: action("story/prevline")
				KEY_LEFT: action("story/back10")
				KEY_RIGHT: action("story/ahead10")
				KEY_PAGEUP: _chapter(int(cut.chapter) - 1)
				KEY_PAGEDOWN: _chapter(int(cut.chapter) + 1)
				KEY_HOME: action("story/restart")
				KEY_END:
					if excerpt != Vector2.ZERO:
						leave()
					else:
						seek(duration)
						save()


func _chapter(number: int):
	if excerpt != Vector2.ZERO:
		playing = true
		seek(excerpt.x)
		return
	var next := clampi(number, 0, data.chapters.size() - 1)
	panel = false
	notes = false
	playing = true
	seek(data.chapters[next].start)
	save()
	_controls = 1.12


func _step_line(direction: int):
	# 逐句等候时，底栏“播放”和“自动”都应先让章节面板退场。
	panel = false
	if seconds >= duration and direction > 0:
		_chapter(0)
		return
	var next := index + direction
	if index == -1:
		next = int(cut.before) - (1 if direction < 0 else 0)
	playing = true
	# 逐句停留后让门响、证物特写和冲突完整演完。
	if direction > 0 and waiting:
		var to = (cut.start + cut.duration) / FPS
		if excerpt == Vector2.ZERO and atlas.enabled and not clean and atlas.board.rec.completed(to)>atlas.board.rec.completed(seconds):
			waiting=false
			seconds=to
			atlas.start(self,atlas.board.rec.completed(to),true)
			save()
			return
		seek(to)
		_controls = 0.
		return
	while next >= 0 and next < data.cuts.size():
		var row: Dictionary = data.cuts[next]
		if row.voice != "":
			seek(row.start / FPS)
			_controls = 0.
			return
		next += direction
	seek(duration if direction > 0 else 0.)


func action(code: String):
	if code=="story/atlas":
		atlas.manual(self)
		return
	if atlas.active and code!="story/exit":
		return
	_controls = 2.25
	if code == "story/settings":
		get_parent().act("settings")
		return
	if excerpt != Vector2.ZERO and code in ["story/panel", "story/notes"]:
		return
	if code.begins_with("story/page/"):
		notebook.action(code)
		get_parent().panel.queue_redraw()
		return
	if notes and code not in ["story/notes", "story/exit"]:
		return
	if code.begins_with("story/chapter/"):
		_chapter(code.get_slice("/", 2).to_int())
		return
	match code:
		"story/exit":
			leave()
			return
		"story/notes":
			if not notes:
				_end_drag()
				if not panel:
					_was_playing = playing
				panel = false
				playing = false
				save()
			else:
				playing = _was_playing and seconds < duration
			notes = not notes
		"story/nextline": _step_line(1)
		"story/prevline": _step_line(-1)
		"story/mode":
			manual = not manual
			if not manual and waiting:
				_step_line(1)
		"story/panel":
			if not panel:
				_end_drag()
				_was_playing = playing
				playing = false
				save()
			else:
				playing = _was_playing and seconds < duration
			panel = not panel
		"story/voice", "story/sub":
			if code == "story/voice":
				voiced = not voiced
			else:
				captions = not captions
			if not _drag:
				save()
		"story/restart": _chapter(0)
		"story/back10", "story/ahead10":
			seek(seconds + (-10. if code == "story/back10" else 10.))
			save()
		"story/play":
			if waiting:
				_step_line(1)
				return
			if panel:
				panel = false
			if seconds >= duration:
				_chapter(0)
			else:
				playing = not playing
				if not playing:
					save()
	if not silent:
		mix.sync(_cue(false))
	get_parent().panel.queue_redraw()
