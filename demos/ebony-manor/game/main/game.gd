extends Node3D
const Lang = preload("res://locale/language.gd")
const MenuClock = preload("res://manor/clockwork.gd")
## The single point of composition. Only transport may advance the recorded world.
const Estate = preload("res://manor/estate.gd")
const Ensemble = preload("res://actors/cast.gd")
const Sound = preload("res://audio/sound.gd")
const Operator = preload("res://camera/lens.gd")
const Timeline = preload("res://world/timeline.gd")
const Transport = preload("res://main/transport.gd")
const Chronicle = preload("res://world/chronicle.gd")
const Rehearsal = preload("res://walk/rehearsal.gd")
const Keys = preload("res://main/controls.gd")
const Interface = preload("res://ui/hud.gd")
const Edition = preload("res://main/preferences.gd")
const Display = preload("res://main/display.gd")
const Video = preload("res://main/video.gd")
const Options = preload("res://main/options.gd")
const Visitor = preload("res://explore/visitor.gd")
const Reading = preload("res://main/reading.gd")
const Feature = preload("res://cinema/player.gd")
const Preparation = preload("res://cinema/preparation.gd")
const ReplayLinks = preload("res://cinema/replay_links.gd")
# The interactive entrance opens the snowy forecourt first. Embedded productions
# can still instantiate game.tscn for a fully assembled set before their first cue.
@export var title_first := false
const PLAYABLE = ["story", "story_continue", "resume", "cinema", "observe", "wander", "salon", "detective"]
var world_ready := false
var gallery_index := preload("res://ui/chapter_index.gd").new()
var detective
var links_open := false
const Reconstruction = preload("res://cinema/reconstruction.gd")
var feature := Feature.new()
var reconstruction := Reconstruction.new()
var visitor = Visitor.new()
var reading = Reading.new()
var roaming := false
var stage = Estate.new()
var cast = Ensemble.new()
var recording = Timeline.new()
var reel = Transport.new(recording.duration)
var book = Chronicle.new(recording)
var practice = Rehearsal.new()
var sound = Sound.new()
var keys = Keys.new()
var prefs = Edition.new()
var display := Display.new()
var video := Video.new()
var options := Options.new()
var unfocused := false
var panel = Interface.new()
var rig
var state: Dictionary = {}
var places: Dictionary = {}
var screen := "loading"
var sheet := ""
var back := ""
var marked := false
var show_hud := true
var muted := false
var music := true
var volume := .62
var quality := 1
var sync_mode: int = DisplayServer.VSYNC_MAILBOX
var time := 0.
var progress := 0.
var subtitle := ""
var flash := 0.
var notice := ""
var note_age := 0.
var pointed := ""
var quitting := false
var _saved_rig
var _trial_frame = recording.at(0.)
var _saved_hud := true
var _saved_roam := false
var _booted := 0
var _menu_time := 0.
var _last_page := -1
var _last_room := ""
var _last_watch: Dictionary = {}
var previous_view := {}


func _ready():
	get_tree().auto_accept_quit = false
	if DisplayServer.get_name() != "headless":
		sync_mode = DisplayServer.window_get_vsync_mode()
		_size_ui()
		get_window().size_changed.connect(_size_ui)
		DisplayServer.set_icon(Image.load_from_file("res://art/seal.png"))
	var layer = CanvasLayer.new()
	add_child(layer)
	layer.add_child(panel)
	prefs.load_user(self)
	var args := OS.get_cmdline_user_args()
	display.setup(get_window(), args)
	video.initialize()
	video.pace(self)
	if display._native:
		get_window().focus_exited.connect(focus_changed.bind(false))
		get_window().focus_entered.connect(focus_changed.bind(true))
	if "--lang=en" in args or "--lang=zh" in args:
		Lang.en = "--lang=en" in args
	if "--voice=en" in args or "--voice=zh" in args:
		Lang.audio_mode = 2 if "--voice=en" in args else 1
	if DisplayServer.get_name() != "headless":
		get_window().title = Lang.window_title()
	panel.init(self)
	add_child(stage)
	add_child(cast)
	add_child(sound)
	add_child(feature)
	feature.titles.dialogue.streaming = title_first
	refresh_audio()
	feature.text_size = prefs.text_size
	rig = Operator.new(self, stage)
	apply_quality()
	_booted = Time.get_ticks_msec()
	call_deferred("_load_game")


func _size_ui():
	# 2K 下每个逻辑像素约占 1.21 个屏幕像素。小窗口仍能完整显示档案。
	var win := get_window()
	var units := clampi(roundi(minf(win.size.x / 16., win.size.y / 9.) * .825), 100, 132)
	var target := Vector2i(16, 9) * units
	if win.content_scale_size != target:
		win.content_scale_size = target


func _requested_mode(opts: PackedStringArray) -> String:
	if feature.preview_chapter >= 0:
		return "story"
	for flag in ["detective", "story", "continue-story", "film", "salon", "observe", "wander", "gallery"]:
		if "--" + flag in opts:
			return {"continue-story": "story_continue", "film": "cinema"}.get(flag, flag)
	return ""


func _load_game():
	# 关窗会立即释放声音节点。分帧加载每次恢复后都先检查退出请求。
	subtitle = "点亮壁炉"
	for i in 2:
		await get_tree().process_frame
		if quitting:
			return
	var action := _requested_mode(OS.get_cmdline_user_args())
	var forecourt: bool = title_first and action in ["", "gallery"]
	stage.begin(recording.event_time("lights_off"), title_first)
	apply_quality()
	progress = .146
	if not forecourt:
		await _load_world(action)
		return
	# Portico, hall shell, vestibule and weather are the same meshes used in play.
	# The exterior camera never visits the upstairs furniture or the other rooms.
	var count := 0
	for block in stage.record.assets:
		if block.id not in Estate.FRONT:
			continue
		stage.install(block, true)
		count += 1
		progress = .15 + .84 * count / Estate.FRONT.size()
		await get_tree().process_frame
		if quitting:
			return
	reading.load_user(rig, recording)
	_menu_image(0.)
	panel.cover.focus_title(self)
	screen = "menu"
	flash = .78
	progress = 1.
	print("Ebony Manor | title ready | %d ms | %d exterior sections" % [
		Time.get_ticks_msec() - _booted, stage.sections.size()])
	if action:
		act(action)
	refresh_hold()


func _load_world(action: String):
	var started := Time.get_ticks_msec()
	screen = "loading"
	keys.rest()
	panel.hits.clear()
	progress = .146
	subtitle = "打开庄园"
	await get_tree().process_frame
	if quitting:
		return
	var stamp = Time.get_ticks_msec()
	# Freeze one budget for the whole visit, including the salon when it is
	# opened later. Do not mix differently sized textures across copies.
	stage.compact_textures = video.compact_textures
	stage.salon.compact_textures = stage.compact_textures
	for i in stage.record.assets.size():
		stage.install(stage.record.assets[i])
		progress = .146 + .474 * float(i + 1) / stage.record.assets.size()
		if Time.get_ticks_msec() - stamp > 32:
			await get_tree().process_frame
			if quitting:
				return
			stamp = Time.get_ticks_msec()
	reading.load_user(rig, recording)
	if action == "resume" and not reading.latest:
		# The file or a prop model may have disappeared since the title was shown.
		action = ""
		message("未能恢复上次的镜头")
	var warm := action in ["story", "story_continue"] and Preparation.needed(OS.get_cmdline_user_args())
	subtitle = "宾客入场"
	cast.cues(recording.events)
	for i in recording.order.size():
		var role = recording.order[i]
		cast.add_actor(role, stage.compact_textures)
		panel.take(role)
		progress = .62 + (.20 if warm else .37) * float(i + 1) / recording.order.size()
		await get_tree().process_frame
		if quitting:
			return
	state = recording.at(0.)
	places = stage.occupants(state)
	world_ready = true
	if action in ["story", "story_continue", "salon", "wander"]:
		stage.salon.furnish()
	if warm:
		await Preparation.prepare(self)
		if quitting:
			return
	_menu_image(0.)
	progress = 1.
	subtitle = "雪夜回响"
	for i in 3:
		await get_tree().process_frame
		if quitting:
			return
	screen = "menu"
	panel.cover.focus_story(self)
	flash = 1.
	print(
		(
			"Ebony Manor | "
			+ RenderingServer.get_video_adapter_name()
			+ (
				" | %d ms | %d roles | %d commissions"
				% [Time.get_ticks_msec() - started, cast.nodes.size(), stage.props.size()]
			)
		)
	)
	if action:
		act(action)
	refresh_hold()


func _notification(what):
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		finish()


func _exit_tree():
	if is_instance_valid(detective):
		detective.shutdown()
	video.restore()


func focus_changed(focused: bool):
	if quitting:
		return
	unfocused = not focused
	if screen == "loading":
		return
	keys.rest()
	options.release()
	video.activity()
	refresh_hold()


func refresh_hold():
	var away: bool = unfocused and prefs.pause_away
	if screen == "gallery":
		feature.atlas.suspend(away or options.opened(self))
	if screen == "story":
		feature.suspend(away or options.opened(self))
	if screen == "detective":
		detective.hold(away,options.opened(self))
	sound.set_muted(muted or away or screen in ["story", "gallery"] or (screen == "detective" and detective.in_case()))


func refresh_audio():
	sound.music_level = prefs.music_level * .01
	feature.mix.music_level = prefs.music_level * .01
	feature.mix.voice_level = prefs.voice_level * .01
	sound.set_volume(volume)
	sound.set_music(music)
	sound.set_muted(muted or screen in ["story", "gallery"] or (screen == "detective" and detective.in_case()) or (unfocused and prefs.pause_away))


func finish():
	if quitting:
		return
	quitting = true
	if is_instance_valid(detective):
		detective.shutdown()
	if display.previous.is_empty():
		display.observe(get_window())
	if screen == "story":
		feature.leave()
	elif screen == "gallery":
		feature.atlas.clear()
	_remember()
	prefs.save_user(self)
	if is_instance_valid(sound):
		sound.free()
	await get_tree().create_timer(.24).timeout
	get_tree().quit()


func set_sync(mode: int):
	if DisplayServer.get_name() == "headless" or mode == sync_mode:
		return
	if mode not in [DisplayServer.VSYNC_MAILBOX, DisplayServer.VSYNC_ENABLED, DisplayServer.VSYNC_DISABLED]:
		return
	# 部分显示设备会回退到标准同步。界面和下次启动都以实际生效的模式为准。
	DisplayServer.window_set_vsync_mode(mode as DisplayServer.VSyncMode)
	sync_mode = DisplayServer.window_get_vsync_mode()


func apply_quality():
	video.apply(self)


func fullscreen():
	if not display.previous.is_empty():
		return
	var next := display.last_full if display.mode == Window.MODE_WINDOWED else Window.MODE_WINDOWED
	display.switch(get_window(), next, display.window_size, display.monitor, false)
	keys.rest()
	options.release()
	prefs.changed()


func message(s: String):
	notice = s
	note_age = 2.12


func _input(event: InputEvent):
	if not quitting and screen != "loading" and not unfocused:
		video.activity()
		if options.consume(self, event):
			get_viewport().set_input_as_handled()
			return
		if screen == "gallery" or screen == "chapters":
			if screen == "gallery":
				feature.atlas.consume(feature, event)
			else:
				gallery_index.consume(self, event)
			get_viewport().set_input_as_handled()
			return
		if screen == "detective":
			if detective.consume(event):
				get_viewport().set_input_as_handled()
			return
		if screen == "story":
			feature.consume(event)
			get_viewport().set_input_as_handled()
		else:
			keys.consume(self, event)


func _sync_shot():
	# 同一帧可能先切换放映或循环重播，随后立刻收藏。时钟、人物与构图应一起更新。
	if state.time != reel.position:
		state = recording.at(reel.position)
		places = stage.occupants(state)
	if reel.film:
		rig.mode = "film"
		reel.director.compose(rig, state)
	elif rig.mode == "follow":
		rig.update_follow(state)


func _toggle_playback():
	reel.toggle()
	if state.time != reel.position:
		sound.reset_transport()
		_sync_shot()
		_last_page = -1


func _process(dt: float):
	if quitting:
		return
	if display.observe(get_window()):
		prefs.changed()
	if not display.previous.is_empty() and display.remaining_ms() <= 0:
		options.choose(self, "revert")
	prefs.flush(self)
	video.pace(self)
	dt = minf(.12, dt)
	time += dt
	flash = maxf(0., flash - dt * 2.68)
	note_age = maxf(0., note_age - dt)
	panel.queue_redraw()
	if screen == "loading":
		return
	if screen == "detective":
		detective.advance(dt)
		return
	if unfocused and prefs.pause_away:
		return
	if options.opened(self):
		if screen not in ["story", "gallery"]:
			sound.preview(rig.lens, dt)
		return
	if screen == "gallery":
		feature.atlas.tick(feature, dt)
		return
	if screen == "chapters":
		_menu_image(dt)
		return
	if screen == "story":
		feature.advance(dt)
		return
	if screen == "menu":
		_menu_image(dt)
		keys.refresh_pointer(self)
		return
	var movement = keys.travel() if sheet == "" else Vector2.ZERO
	var fast = Input.is_key_pressed(KEY_SHIFT) != prefs.fast_walk
	if not movement.is_zero_approx() or keys.height() != 0.:
		video.activity()
	if screen == "walk":
		var distance = practice.advance(dt if not sheet else 0., movement, fast, rig, cast)
		var view = rig.apply()
		for who in ["butler", "pianist"]:
			var actor: Node3D = cast.nodes[who]
			if rig.walking_close():
				actor.visible = rig.in_front_of_cut(actor, who == "butler")
			elif who == "pianist":
				actor.visible = true
		view.ambience = practice.clock
		view.inside = practice.current != "" or rig.walking_close()
		stage.reveal(rig.lens, _trial_frame, view)
		keys.refresh_pointer(self)
		sound.update_salon(practice.pilot.point, distance, rig.lens, dt, cast.gait.phase)
		if practice.toast:
			practice.toast = false
			sound.salon_cue(practice.target, practice.current)
			flash = .58
		return
	var ticking = sheet == "" and not links_open
	var metres := 0.
	if ticking:
		if reel.tick(dt):
			sound.reset_transport()
		if not movement.is_zero_approx() and rig.mode in ["film", "follow"]:
			release_camera()
		if not roaming:
			rig.steer(dt, movement, keys.height(), fast)
	_sync_shot()
	if roaming and ticking:
		metres = visitor.advance(rig, state, dt, movement, keys.height(), fast)
	var view = rig.apply()
	# 菜单与试走有独立时钟。仅观察模式下跳过完全相同的场景更新，音频和界面仍按帧推进。
	var projection := [rig.lens.global_transform, rig.lens.size, rig.lens.fov, get_viewport().size,
		quality, rig.eyes, rig.subject, roaming]
	if not is_same(_last_watch.get("frame"), state) or _last_watch.view != view or _last_watch.camera != projection:
		stage.reveal(rig.lens, state, view)
		cast.frame_at(state, stage.present, places, false)
		reconstruction.apply(cast, state, state.time)
		if rig.eyes:
			cast.nodes[rig.subject].hide()
		elif roaming and rig.anchor.y < 2.22:
			# 时间跳转时演员可能恰好穿过相机。只隐藏遮住镜头的身体。
			for actor in cast.nodes.values():
				if actor.visible and actor.position.distance_squared_to(rig.anchor - Vector3.UP * 1.6) < .084:
					actor.hide()
		_last_watch = {"frame": state, "view": view, "camera": projection}
	# 视角移动和人物走位都会改变光标下的目标，即使鼠标没有移动。
	keys.refresh_pointer(self)
	if rig.room != _last_room and not reel.film and rig.mode == "explore" and not rig.context:
		flash = maxf(.226, flash)
	_last_room = rig.room
	var chapter = book.current(reel.position)
	if chapter != _last_page:
		_last_page = chapter
		panel.show_event(time)
	sound.update(state, rig.lens, reel.running and ticking, reel.rate(), dt)
	if metres > 0.:
		sound.visitor_step(rig.anchor, metres)
	sound.update_doors(stage.materials.door_positions, dt)
	if not reel.running and reel.position >= recording.duration and show_hud:
		panel.show_event(time - 2.)


func _menu_image(dt: float):
	_menu_time += dt
	var interior := screen == "detective"
	var breath = sin(_menu_time * .093)
	var drift = cos(_menu_time * .067)
	var eye = Vector3(.45 + .41 * breath, 2.05 + .11 * drift, 28.28 + .54 * drift)
	var aim = Vector3(-4.7 + .13 * breath, 4.66, 10.12)
	var menu_frame: Dictionary = _trial_frame
	if interior:
		# Title clock is a presentation prop. Keep recorded time and live saves untouched.
		menu_frame = _trial_frame.duplicate()
		menu_frame.time = 21. * 3600. - MenuClock.START
		eye = Vector3(-1.125 + .064 * breath,1.553 + .038 * drift,-3.96 + .066 * drift)
		aim = Vector3(-2.246,1.65,-5.24)
	var view = {
		"room": "hall" if interior else "estates",
		"mode": "menu", "aim": aim, "yaw": atan2(eye.x-aim.x,eye.z-aim.z),
		"inside": interior, "daylight": .28 if interior else .125, "ambience": _menu_time
	}
	var cam = rig.lens
	cam.projection = Camera3D.PROJECTION_PERSPECTIVE
	cam.fov = (26.3 + .34 * drift) if interior else 43.2
	cam.far = 540.
	cam.near = .065
	cam.attributes.dof_blur_near_enabled = false
	cam.attributes.dof_blur_far_enabled = false
	cam.position = eye
	cam.look_at(aim)
	cam.set_meta("ear",eye if interior else Vector3(0.,2.,14.))
	stage.reveal(cam,menu_frame,view)
	sound.update(menu_frame,cam,false,0.,dt)


func _remember():
	if screen == "watch" and not reading.save_latest(viewpoint()):
		message("未能保存本次观看位置")


func menu():
	if screen == "story":
		feature.leave()
		return
	links_open = false
	reconstruction.reset(cast)
	if screen == "menu":
		return
	_last_watch.clear()
	note_age = 0.
	panel.guide_until = 0.
	_remember()
	back = screen
	screen = "menu"
	sheet = ""
	panel.cover.focus_story(self)
	flash = .82
	marked = true
	cast.hide()
	sound.reset_transport()
	keys.rest()


func _leave_menu():
	sheet = ""
	cast.show()
	flash = .7
	sound.reset_transport()


func _stop_trial():
	if _saved_rig:
		rig.restore(_saved_rig)
		_saved_rig = null
		practice.reset()
		show_hud = _saved_hud
		roaming = _saved_roam
		cast.position = Vector3.ZERO
		sound.reset_transport()
	screen = "watch"


func _watch(film: bool):
	_leave_menu()
	_stop_trial()
	previous_view = {}
	roaming = false
	show_hud = true
	if film:
		reel.seek(0.)
		reel.speed = 3
		reel.direction = 1
		reel.cinema(true)
		reel.running = true
		rig.preset("estates")
		_sync_shot()
		_last_page = -1
	else:
		reel.cinema(false)
		reel.running = false
		rig.preset("hall")
		_last_page = book.current(reel.position)


func _walk():
	_leave_menu()
	_last_watch.clear()
	if not _saved_rig:
		_saved_rig = rig.remember()
		_saved_hud = show_hud
		_saved_roam = roaming
	roaming = false
	show_hud = true
	screen = "walk"
	practice.reset()
	rig.walk()
	cast.position = Estate.WALK_PLANE
	cast.stand_in_salon()


func release_camera():
	reel.cinema(false)
	if rig.mode == "fly":
		roaming = false
		rig.begin_flight()
		rig.update_follow(state)
	else:
		rig.detach()


func _toggle_roam():
	if roaming:
		release_camera()
		return
	if reel.film:
		release_camera()
	visitor.enter(stage, rig, state.poses)
	roaming = true
	panel.guide_until = time + 5.2


func position_at(t: float):
	if reel.film:
		release_camera()
	seek(t)


func seek(t: float, freeze := true):
	if freeze:
		reel.running = false
	reel.seek(t)
	sound.reset_transport()
	_sync_shot()
	_last_page = -1


func viewpoint() -> Dictionary:
	return {
		"time": reel.position, "speed": reel.speed, "direction": reel.direction,
		"rig": rig.remember(), "running": reel.running, "roaming": roaming
	}


func mark_view() -> String:
	var point := viewpoint()
	for old in reading.marks:
		if old.time == point.time and old.rig == point.rig and old.roaming == point.roaming:
			return "这个镜头已在书签中"
	if reading.marks.size() >= reading.LIMIT:
		return "书签已满，请在时刻页移除一枚"
	if reading.add(point):
		return Lang.text("已收藏当前镜头    ·    %s") % book.stamp(reel.position)
	return "未能保存书签"


func return_to(point: Dictionary, resume_playback := false):
	if point.is_empty() or not rig.restore(point.rig):
		return
	reel.cinema(rig.mode == "film")
	roaming = point.get("roaming", false)
	if roaming:
		visitor.enter(stage, rig)
	reel.speed = point.speed
	reel.direction = point.direction
	seek(point.time)
	reel.running = resume_playback and point.running
	_close_sheet()
	flash = .38


func visit_moment(seconds: float, role: String):
	if screen != "watch" or role not in recording.order:
		return
	previous_view = viewpoint()
	roaming = false
	position_at(seconds)
	rig.follow(role, state)
	_close_sheet()
	flash = .3


func _close_sheet():
	if options.opened(self):
		options.close(self)
		return
	sheet = ""
	keys.rest()
	pointed = ""


func chapter(which: int):
	var item = book.pages[which]
	previous_view = viewpoint()
	roaming = false
	reel.cinema(false)
	seek(item.time)
	rig.preset(item.room)
	_close_sheet()


func open_tab(id: String):
	if id in ["settings", "credits"]:
		options.open(self, id)
		return
	if options.opened(self):
		options.close(self)
	panel.guide_until = 0.
	note_age = 0.
	sheet = "" if sheet == id else id
	if sheet == "trails":
		panel.archive.trails.open(self)
	elif sheet == "atlas":
		panel.archive.atlas.open(self)
	elif sheet == "moments":
		panel.archive.moments.open(self)
	elif sheet == "entries":
		panel.archive.journal.open(self)
	pointed = ""
	keys.rest()
	sound.cue("page")


func open_gallery(chapter: int, limit: int):
	if screen != "chapters" or quitting:
		return
	screen = "gallery"
	if not feature.atlas.browse(feature, limit, chapter):
		screen = "chapters"
		return
	refresh_hold()


func close_gallery():
	screen = "menu"
	panel.hits.clear()
	panel.cursor = Vector2(-100, -100)
	panel.cover.latest = panel.cursor
	keys.rest()
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	refresh_hold()
	_menu_image(0.)
	flash = .44


func act(code: String):
	if quitting or screen == "loading":
		return
	if not code or code == "block":
		return
	video.activity()
	if code in ["settings", "credits"]:
		open_tab(code)
		return
	if options.opened(self):
		options.choose(self, code)
		return
	if code.get_slice("/", 0) in ["language", "audio_language", "quality", "sync", "sound", "music", "vol+", "vol-"]:
		options.choose(self, code)
		return
	if screen == "menu" and code in ["explore", "explore_back"]:
		keys.rest()
		panel.cover.show_exploration(self, code == "explore")
		return
	if screen == "menu" and code == "gallery":
		keys.rest()
		panel.hits.clear()
		panel.cover.exploring = false
		var entries: Array = panel.cover.options(self)
		for i in entries.size():
			if entries[i][0] == "gallery":
				panel.cover.choice = i
				break
		screen = "chapters"
		gallery_index.open(self)
		return
	if screen == "menu" and not world_ready and code in PLAYABLE:
		_load_world(code)
		return
	if screen == "story":
		if code in ["menu", "story/exit"]:
			feature.leave()
		elif code.begins_with("story/"):
			feature.action(code)
		elif code == "quit":
			finish()
		return
	if screen == "watch" and not sheet:
		if code == "reenact":
			links_open = not links_open
			keys.rest()
			return
		if code.begins_with("reenact/"):
			var range_sec := ReplayLinks.interval(feature.data, code.get_slice("/", 1).to_int())
			links_open = false
			if range_sec.y > range_sec.x:
				feature.reenact(range_sec)
			return
	links_open = false
	if code in ["resume", "cinema", "observe", "wander", "salon", "play"]:
		sound.cue("accept")
	match code:
		"detective":
			if screen != "menu":
				return
			if not is_instance_valid(detective):
				var investigation = load("res://detective/session.gd")
				if not investigation or not investigation.can_instantiate():
					message("调查模块未能载入，请检查游戏文件。")
					return
				detective = investigation.new()
				add_child(detective)
				detective.setup(self)
			screen = "detective"
			keys.rest()
			panel.hits.clear()
			panel.cursor = Vector2(-100,-100)
			flash = 0.
			note_age = 0.
			detective.start()
			refresh_hold()
		"quit":
			finish()
		"close":
			_close_sheet()
		"menu":
			menu()
		"resume":
			_leave_menu()
			if marked:
				screen = back
			else:
				screen = "watch"
				return_to(reading.latest)
		"story", "story_continue":
			if screen != "menu":
				menu()
			feature.begin(feature.resume_time if code == "story_continue" else 0.)
		"cinema":
			_watch(true)
		"observe":
			_watch(false)
		"wander":
			_watch(false)
			rig.preset("gate")
			_toggle_roam()
		"roam":
			_toggle_roam()
		"salon":
			_walk()
		"exit_walk":
			_stop_trial()
			flash = .631
		"atlas", "people", "entries", "objects", "trails", "moments":
			open_tab(code)
		"bookmark":
			if screen == "watch":
				message(mark_view())
		"return_view":
			return_to(previous_view, true)
			previous_view = {}
		"full":
			fullscreen()
		"hud":
			show_hud = not show_hud
		"play":
			_toggle_playback()
		"speed+", "speed-":
			reel.speed = clampi(reel.speed + (1 if code == "speed+" else -1), 0, reel.SPEEDS.size() - 1)
			panel.overlay.clock.show(time)
		"reverse":
			reel.direction = -reel.direction
			panel.overlay.clock.show(time)
			if not reel.running:
				_toggle_playback()
		"next", "prev":
			var index: int = book.neighbor(reel.position, 1 if code == "next" else -1)
			# 到了首尾再按一次，不应抹掉刚才的返回位置或重置镜头。
			if book.pages[index].time != reel.position:
				chapter(index)
		"director":
			if reel.film:
				release_camera()
			else:
				roaming = false
				if reel.position >= reel.limit:
					seek(0.)
				rig.preset("hall")
				reel.direction = 1
				reel.cinema(true)
				reel.running = true
				_sync_shot()
		"flight":
			if reel.film:
				release_camera()
			if not roaming:
				rig.begin_flight()
				rig.update_follow(state)
			roaming = false
		"eye":
			rig.switch_eyes(state)
		"framing":
			rig.switch_framing(state)
		"walk_view":
			if screen == "walk" and not practice.current:
				rig.switch_walk_view(practice.pilot.point)
		"detach":
			release_camera()
		"take":
			if practice.current:
				practice.pick(-1, rig)
			else:
				practice.visit(practice.nearest())
		"leave":
			practice.close(rig)
		"capture":
			capture()
		_:
			var pair = code.split("/", true, 1)
			if pair.size() != 2:
				return
			var tag: String = pair[1]
			match pair[0]:
				"room":
					_close_sheet()
					reel.cinema(false)
					if roaming and tag in Visitor.SPOTS:
						visitor.place(stage, rig, tag, state.poses)
					else:
						roaming = false
						rig.preset(tag)
					flash = .41
				"person":
					_close_sheet()
					if roaming:
						previous_view = viewpoint()
					roaming = false
					reel.cinema(false)
					rig.follow(tag, state)
					flash = .3
				"object":
					_close_sheet()
					if roaming:
						previous_view = viewpoint()
					roaming = false
					reel.cinema(false)
					rig.orbit_prop(tag)
					flash = .38
				"page":
					chapter(tag.to_int())
				"trail":
					if sheet == "trails":
						panel.archive.trails.act(self, tag)
				"moment":
					if sheet == "moments":
						panel.archive.moments.act(self, tag)
				"journal":
					if sheet == "entries":
						panel.archive.journal.act(self, tag)
				"visit":
					practice.visit(tag)
				"reply":
					practice.pick(tag.to_int(), rig)


func capture():
	var dir = OS.get_system_dir(OS.SYSTEM_DIR_PICTURES).path_join("乌木庄园")
	if DirAccess.make_dir_recursive_absolute(dir) != OK:
		dir = OS.get_user_data_dir()
	var path = dir.path_join(Time.get_datetime_string_from_system(false, true).replace(":", "-") + ".png")
	await RenderingServer.frame_post_draw
	var result = get_viewport().get_texture().get_image().save_png(path)
	message(Lang.text("照片已保存至  %s") % dir if result == OK else "照片未能保存")
