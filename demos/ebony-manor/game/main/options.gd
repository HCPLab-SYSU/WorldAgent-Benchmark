extends RefCounted
## 唯一接收设置输入的地方。放映、档案和试走各自保留原来的页面及播放状态。
const Lang = preload("res://locale/language.gd")
const View = preload("res://ui/settings.gd")
var view := View.new()
var page := 0
var guide := 0
var row := -1
var reset_until := 0
var _under := ""
var _pressed := ""
var _sliding := ""


func opened(g) -> bool:
	return g.sheet in ["settings", "credits"]


func release():
	_pressed = ""
	_sliding = ""


func _clear(g):
	release()
	reset_until = 0
	g.keys.rest()
	g.pointed = ""
	g.panel.hits.clear()
	view.rows.clear()
	view.sliders.clear()
	g.panel.queue_redraw()
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)


func open(g, id: String):
	if not g.display.previous.is_empty():
		return
	if g.sheet == id:
		close(g)
		return
	if not opened(g):
		_under = g.sheet
		guide = 0 if g.screen in ["story", "menu", "chapters", "gallery"] else (2 if g.screen == "walk" else 1)
		g.sound.cue("page")
	g.sheet = id
	row = -1
	g.note_age = 0.
	g.panel.guide_until = 0.
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	_clear(g)
	g.refresh_hold()


func close(g):
	if not g.display.previous.is_empty():
		choose(g, "revert")
		return
	g.sheet = _under
	_under = ""
	_clear(g)
	g.refresh_hold()
	g.video.activity()
	g.prefs.flush(g, true)


func _key(g, event: InputEventKey) -> bool:
	var key := event.keycode if event.keycode else event.physical_keycode
	var enter := key in [KEY_ENTER, KEY_KP_ENTER]
	if not g.display.previous.is_empty():
		if not event.echo:
			if key == KEY_ESCAPE:
				choose(g, "revert")
			elif enter and not event.alt_pressed:
				choose(g, "keep")
		return true
	if key == KEY_F11 or (enter and event.alt_pressed):
		if not event.echo:
			g.fullscreen()
		return true
	if key == KEY_F1:
		if not event.echo:
			if opened(g):
				close(g)
			else:
				open(g, "settings")
		return true
	if key == KEY_F3:
		if not event.echo:
			choose(g, "meter")
		return true
	if not opened(g):
		return false
	if event.echo and key not in [KEY_UP, KEY_DOWN, KEY_LEFT, KEY_RIGHT]:
		return true
	match key:
		KEY_ESCAPE: close(g)
		KEY_F12: g.capture()
		KEY_M: choose(g, "sound")
		KEY_F6: choose(g, "language")
		KEY_F7: choose(g, "audio_language")
		KEY_TAB:
			if g.sheet == "credits":
				open(g, "settings")
			else:
				choose(g, "options/%d" % posmod(page + (-1 if event.shift_pressed else 1), View.PAGES.size()))
		KEY_UP, KEY_DOWN:
			if not view.rows.is_empty():
				var direction := 1 if key == KEY_DOWN else -1
				row = posmod((0 if row < 0 and direction < 0 else row) + direction, view.rows.size())
		KEY_LEFT, KEY_RIGHT, KEY_ENTER, KEY_KP_ENTER, KEY_SPACE:
			if g.sheet == "credits":
				open(g, "settings")
			elif not view.rows.is_empty():
				row = clampi(row, 0, view.rows.size() - 1)
				var action: Array = view.rows[row]
				choose(g, action[0 if key == KEY_LEFT else (1 if key == KEY_RIGHT else 2)])
		KEY_R:
			if g.sheet == "settings" and page != 4:
				choose(g, "reset")
	g.panel.queue_redraw()
	return true


func consume(g, event: InputEvent) -> bool:
	if event is InputEventKey and event.pressed:
		return _key(g, event)
	if not opened(g):
		return false
	if not (event is InputEventMouseButton or event is InputEventMouseMotion):
		return true
	var p: Vector2 = event.position
	g.panel.cursor = p
	var hit: String = g.panel.action_at(p)
	if event is InputEventMouseMotion:
		if not event.relative.is_zero_approx():
			row = -1
		var hand := hit not in ["", "block"] or _sliding != ""
		Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND if hand else Input.CURSOR_ARROW)
		if _sliding:
			_drag(g, p.x)
	elif event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
		close(g)
	elif event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			row = -1
			_pressed = hit
			if view.sliders.has(hit) and g.display.previous.is_empty():
				_sliding = hit
				_drag(g, p.x)
		else:
			var activate := _pressed == hit and _sliding.is_empty()
			if _sliding:
				_drag(g, p.x)
			release()
			if activate and hit not in ["", "block"]:
				g.act(hit)
	g.panel.queue_redraw()
	return true


func _drag(g, x: float):
	if not view.sliders.has(_sliding):
		return
	var track: Rect2 = view.sliders[_sliding]
	var u := clampf((x - track.position.x) / track.size.x, 0., 1.)
	var value := roundi(40 + u * 160) if _sliding == "look" else roundi(u * 100)
	choose(g, _sliding + "/" + str(value))


func _resize(g, direction: int):
	var d = g.display
	if d.mode != Window.MODE_WINDOWED:
		return
	var size: Vector2i = g.get_window().size
	var next: Vector2i = d.neighbor(size, direction)
	if next != size:
		d.switch(g.get_window(), d.mode, next, d.monitor, true, true)


func _language(g):
	g.panel.choose_fonts()
	if DisplayServer.get_name() != "headless":
		g.get_window().title = Lang.window_title(g.screen == "detective")
	if g.screen == "story":
		g.feature.refresh_language()
	g.panel.queue_redraw()


func _reset(g):
	if Time.get_ticks_msec() >= reset_until:
		reset_until = Time.get_ticks_msec() + 3500
		return
	reset_until = 0
	match page:
		0:
			g.quality = 1
			g.video.preset(1)
			g.video.cap = 60
			g.set_sync(DisplayServer.VSYNC_MAILBOX)
			g.apply_quality()
			g.display.switch(g.get_window(), Window.MODE_FULLSCREEN, Vector2i(1600, 900), g.display.monitor, true)
		1:
			var saved_scale: int = g.video.scale
			g.video.preset(g.quality)
			g.video.scale = saved_scale
			g.video.meter = false
			g.video.compact_textures = false
			g.apply_quality()
		2:
			g.volume = .62
			g.muted = false
			g.music = true
			g.prefs.music_level = 100
			g.prefs.voice_level = 100
			g.prefs.text_size = 100
			g.feature.text_size = 100
			g.feature.voiced = true
			g.feature.captions = true
			g.feature.save_preferences()
			Lang.audio_mode = g.prefs.DEFAULT_VOICE
			_language(g)
			g.refresh_audio()
		3:
			g.prefs.sensitivity = 100
			g.prefs.invert_y = false
			g.prefs.fast_walk = false
			g.prefs.pause_away = true
			g.video.economy = true
			g.video.film_frame = false
			g.feature.refresh_framing()
			g.refresh_hold()


func choose(g, code: String):
	if code in ["", "block"]:
		return
	var d = g.display
	if not d.previous.is_empty():
		if code in ["keep", "revert", "close"]:
			d.decide(g.get_window(), code == "keep")
			_clear(g)
			g.prefs.changed()
			g.prefs.flush(g, true)
		return
	if code != "reset":
		reset_until = 0
	var key := code.get_slice("/", 0)
	var tag := code.get_slice("/", 1)
	var value := tag.to_int()
	var v = g.video
	var p = g.prefs
	var f = g.feature
	match key:
		"close":
			close(g)
			return
		"options":
			if value >= 0 and value < View.PAGES.size():
				page = value
				row = -1
				_clear(g)
				g.sound.cue("page")
			return
		"guide":
			guide = clampi(value, 0, 2)
			return
		"reset": _reset(g)
		"full": g.fullscreen()
		"mode": d.switch(g.get_window(), value, d.window_size, d.monitor, true)
		"size": _resize(g, value)
		"monitor":
			var index := posmod(d.monitor + value, maxi(1, DisplayServer.get_screen_count()))
			d.switch(g.get_window(), d.mode, d.window_size, index, true)
		"sync": g.set_sync(value)
		"cap":
			if value in v.CAPS:
				v.cap = value
		"quality":
			if tag.is_valid_int() and value >= 0 and value < v.PRESETS.size():
				g.quality = value
				v.preset(value)
				g.apply_quality()
		"scale", "aa", "fog", "shadows", "ao", "indirect":
			if key in ["ao", "indirect"]:
				v.set(key, not v.get(key))
			elif key == "scale":
				if value not in v.SCALES:
					return
				v.scale = value
			else:
				v.set(key, clampi(value, 0, 3 if key == "aa" else 2))
			g.apply_quality()
		"meter": v.meter = not v.meter
		"compact_textures": v.compact_textures = not v.compact_textures
		"economy": v.economy = not v.economy
		"aspect":
			v.film_frame = value == 1
			f.refresh_framing()
			_clear(g)
		"language", "audio_language", "ui_lang", "voice_lang":
			match key:
				"language": Lang.en = not Lang.en
				"audio_language": Lang.audio_mode = (Lang.audio_mode + 1) % 3
				"ui_lang": Lang.en = value == 1
				"voice_lang": Lang.audio_mode = clampi(value, 0, 2)
			_language(g)
		"sound", "music", "voice", "volume", "music_gain", "voice_gain", "vol+", "vol-":
			var was_voiced: bool = f.voiced
			match key:
				"sound": g.muted = not g.muted
				"music": g.music = not g.music
				"voice": f.voiced = not f.voiced
				"volume", "vol+", "vol-":
					if key != "volume":
						value = roundi(g.volume * 100) + (10 if key == "vol+" else -10)
					g.volume = clampi(value, 0, 100) * .01
					g.muted = false
				"music_gain":
					p.music_level = clampi(value, 0, 100)
					g.music = true
				"voice_gain":
					p.voice_level = clampi(value, 0, 100)
					f.voiced = true
			if f.voiced != was_voiced:
				f.save_preferences()
			g.refresh_audio()
			f.refresh_audio()
		"captions":
			f.captions = not f.captions
			f.save_preferences()
		"text":
			if value in [100, 115, 130]:
				p.text_size = value
				f.text_size = value
		"look": p.sensitivity = clampi(value, 40, 200)
		"invert": p.invert_y = not p.invert_y
		"fast": p.fast_walk = not p.fast_walk
		"away":
			p.pause_away = not p.pause_away
			g.refresh_hold()
		_: return
	if not d.previous.is_empty():
		_clear(g)
	p.changed()
	g.panel.queue_redraw()
