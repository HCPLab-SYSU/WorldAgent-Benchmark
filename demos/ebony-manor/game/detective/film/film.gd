extends RefCounted
## The active segment is an immutable projection. Playback can seek within it but
## never sends a game action, consumes clock time, or edits the phase-one film.
const Faces = preload("res://detective/film/faces.gd")
const Print = preload("res://detective/film/letterpress.gd")
const Nav = preload("res://detective/film/buttons.gd")
const RATES := [1., 1.4, 2., .75]
var index := 0
var furthest := -1
var card := false
var paused := false
var auto := false
var rate := 1.
var in_log := false
var reread := false
var lines := []
var beat := {}
var active := false
var _age := 0.
var _visual_age := 0.
var _deadline := 0.
var _title := ""
var _participants := []
var _layer: Control
var _print
var _nav
var _log: Control
var _faces := Faces.new()


func build(d, root: Control) -> void:
	if active:
		leave(d)
	_layer = root
	var args: Dictionary = d.arg
	var c: Dictionary = d.frame.chronicle
	lines = []
	for item in args.get("lines", c.get("beats", [])):
		if item is String:
			lines.append({"speaker": "narrator", "text": item})
		elif item is Dictionary and item.has("text"):
			lines.append(item)
	reread = args.get("reread", false) or d.review
	var start := int(args.get("index", -1))
	var slate: bool = args.get("opening", false) or args.get("chapter_changed", false)
	card = args.get("_film_card", not reread and slate and start < 0)
	index = clampi(start, 0, maxi(lines.size() - 1, 0))
	furthest = clampi(int(args.get("_film_furthest", -1)), -1, lines.size() - 1)
	paused = args.get("_film_paused", false)
	in_log = false
	_title = args.get("title", d.frame.get("last", {}).get("title", c.title))
	_faces.clear_axis()
	_participants = Faces.cast_for(lines, d.frame.get("actors", []))
	_print = Print.new()
	root.add_child(_print)
	d.ui.full(_print)
	_print.bind(d)
	_print.history = reread
	var field := Control.new()
	root.add_child(field)
	d.ui.full(field)
	field.mouse_filter = Control.MOUSE_FILTER_STOP
	field.gui_input.connect(_click.bind(d, field))
	_nav = Nav.new()
	_nav.build(d.ui, root, _print, func(command): _command(d, command))
	active = true
	if lines.is_empty() or start >= lines.size():
		_finish.call_deferred(d, root)
		return
	_present(d)


func line_name(d, line: Dictionary, transcript := false) -> String:
	var who: String = line.get("speaker", "narrator")
	if who == "host":
		return "遗留的文字"
	if who in Faces.ROLES:
		return d.person_name(who)
	return "旁白" if transcript or _title.is_empty() else _title


func _next_label(d) -> String:
	if index < lines.size() - 1:
		return "下一句"
	if reread:
		return "结束回读"
	if d.frame.get("ending"):
		return "走向终章"
	var c: Dictionary = d.frame.chronicle
	if c.get("task"):
		return "开始调查"
	if c.phase == "interval":
		return "整理结论"
	if c.phase == "final":
		return "准备陈述"
	return "继续调查"


func _snapshot(d):
	# A pause, settings change or inspection of the journal may rebuild this
	# control tree. The persisted game only receives the furthest read position.
	d.arg.index = -1 if card else index
	d.arg._film_furthest = furthest
	d.arg._film_card = card
	d.arg._film_paused = paused


func _controls(d):
	_nav.sync(self, d.soundscape, _next_label(d), d.game.muted)
	_print.auto = auto
	_print.held = paused
	_print.queue_redraw()
	_snapshot(d)


func _present(d):
	_age = 0.
	_visual_age = 0.
	_deadline = 0.
	beat = {}
	var faces := {}
	if not card:
		beat = lines[index].duplicate(true)
		beat.id = "%s:%d:%s:%d" % [str(d.frame.get("run_id", "")), int(d.frame.get("revision", 0)), "r" if reread else "a", index]
		beat.participants = _participants.duplicate()
		var speed := rate if auto else 1.
		_deadline = maxf(3., 1. + float(beat.text.length()) / 4.6) / speed
		beat.duration = _deadline
		if paused:
			d.soundscape.set_paused(true, "film")
		d.soundscape.set_rate(speed)
		d.director.play_beat(beat)
		d.soundscape.play_beat(beat)
		if not d.director.closeup():
			faces = _faces.composition(d, lines, index, _participants)
		if index > furthest:
			furthest = index
			if not reread:
				d.read_line(index)
	_print.display(card, _title, line_name(d, beat), beat, faces, index + 1, lines.size())
	_hold(d)
	_controls(d)


func _hold(d):
	var stopped := paused or in_log
	d.director.pause_beat(stopped)
	d.soundscape.set_paused(stopped, "film")


func _finish(d, expected: Control) -> void:
	if not active or _layer != expected or d.page != "film":
		return
	if not reread:
		d.read_line(lines.size())
	leave(d)
	d.film_done()


func leave(d) -> void:
	if not active:
		return
	active = false
	in_log = false
	d.soundscape.end_beat()
	d.soundscape.set_paused(false, "film")
	d.director.pause_beat(false)
	d.director.play_beat({})
	_print = null
	_nav = null
	_layer = null
	_log = null
	beat = {}
	lines = []
	_participants = []


func timing_category() -> String:
	if not active or paused or card or in_log:
		return "pause"
	return "review" if reread else "scene"


func tick(d, dt: float) -> void:
	if not active or not is_instance_valid(_print):
		return
	var scale := clampf(float(d.game.prefs.text_size) / 100., 1., 1.3)
	if not is_equal_approx(scale, _print.body_scale):
		_print.body_scale = scale
		_print.layout()
	if _nav.muted != d.game.muted:
		_controls(d)
	if in_log or paused:
		return
	_age += dt
	_visual_age += dt
	_print.age = _visual_age
	if not card:
		var u := clampf(_age / maxf(.05, _deadline), 0., 1.)
		_print.progress = (float(index) + (u if auto else 1.)) / maxi(1, lines.size())
		if auto and _age >= _deadline and (_age >= _deadline + 8. or not d.soundscape.speaking()):
			_command(d, "next")
			return
	if _visual_age < 1. or (auto and not card and _age < _deadline + .2):
		_print.queue_redraw()


func key(d, event: InputEventKey) -> bool:
	if not active or not event.pressed or event.echo:
		return false
	var code := event.keycode if event.keycode else event.physical_keycode
	if in_log:
		if code == KEY_ESCAPE or code == KEY_L:
			_log_action(d, "return", index)
			return true
		return false
	var command := ""
	match code:
		KEY_SPACE, KEY_ENTER, KEY_KP_ENTER, KEY_RIGHT, KEY_DOWN:
			command = "next"
		KEY_LEFT, KEY_UP:
			command = "prev"
		KEY_P:
			command = "pause"
		KEY_A:
			command = "auto"
		KEY_L:
			command = "log"
		KEY_J:
			command = "journal"
		KEY_M:
			command = "audio"
		KEY_V:
			command = "voice"
		KEY_ESCAPE:
			command = "menu"
		_:
			return false
	if not card or command in ["next", "menu", "audio"]:
		_command(d, command)
	return true


func _click(event: InputEvent, d, hit: Control):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		hit.accept_event()
		if not card:
			_command(d, "next")


func _command(d, id: String):
	if not active or in_log or d.page != "film":
		return
	match id:
		"next":
			if card:
				card = false
			elif index >= lines.size() - 1:
				_finish(d, _layer)
				return
			else:
				index += 1
			paused = false
			_present(d)
			return
		"prev":
			if index == 0:
				return
			index -= 1
			paused = false
			_present(d)
			return
		"skip":
			_finish(d, _layer)
			return
		"auto":
			auto = not auto
			paused = false
			if auto:
				# Reset only the reading timer. A piano stroke must never be
				# triggered twice when the reader changes speed or playback mode.
				_age = 0.
				_deadline = maxf(3., 1. + float(beat.text.length()) / 4.6) / rate
			_hold(d)
		"speed":
			rate = RATES[(RATES.find(rate) + 1) % RATES.size()]
		"pause":
			paused = not paused
			_hold(d)
		"audio":
			d.game.act("sound")
		"voice":
			if d.soundscape.narration_available():
				var enabled: bool = d.soundscape.set_narration(not d.soundscape.narration_enabled)
				if enabled and d.game.muted:
					d.toast("游戏已静音。按 M 开启声音，再重听本句。")
			else:
				d.toast("本机未检测到可用的中文朗读声音。")
		"log":
			in_log = true
			_hold(d)
			_log = _nav.transcript(d, self, _title, func(act, n): _log_action(d, act, n))
		"journal", "menu":
			_snapshot(d)
			if id == "menu" and reread:
				_finish(d, _layer)
			else:
				d.push("journal" if id == "journal" else "pause")
			return
	_controls(d)


func _log_action(d, action: String, n: int):
	if not active or not in_log or d.page != "film":
		return
	if action == "seek" and (n < 0 or n > furthest):
		return
	in_log = false
	_log.hide()
	_log.queue_free()
	_log = null
	if action == "seek":
		index = n
		paused = false
		_present(d)
	else:
		_hold(d)
		_controls(d)
