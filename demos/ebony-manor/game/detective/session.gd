extends Node
## State shared by the native UI and the stage. Only public projections arrive here.
const Kit = preload("res://detective/kit.gd")
const Lang = preload("res://locale/language.gd")
const Pipe = preload("res://detective/bridge.gd")
const Bookmark = preload("res://detective/bookmark.gd")
const ROOMS = {
	"H":"中央大厅","S":"书房","B":"管家房","R":"发电机房","M":"商人房","G":"庄园大门",
	"K":"厨房","D":"餐厅","Y":"后庭","W":"柴房","C":"东翼长廊","I":"医生房","A":"女仆房","T":"作家房",
}
const PEOPLE = {
	"detective":"侦探","doctor":"医生","butler":"管家","writer":"作家","merchant":"商人",
	"host":"庄园主人","cook":"厨师","pianist":"钢琴家","gardener":"园丁","hunter":"猎人",
	"old_lady":"老妇人","nurse":"护士","maid":"女仆","narrator":"旁白",
}
var game
var active := false
var busy := false
var review := false
var page := ""
var frame := {}
var arg := {}
var saves := []
var director
var soundscape
var film
var quick
var field
var ui := Kit.new()
var bridge := Pipe.new()
var clock := Bookmark.new()
var layer := CanvasLayer.new()
var _backdrop := preload("res://detective/reading_backdrop.gd").new()
var surface: Control
var _desk
var _book
var _lab
var _artifact
var _dispatch
var _stack := []
var _live := {}
var _stage := false
var _away := false
var _under_settings := false
var _changed := false
var _pending_items := []
var _banner: Label
var _busy_cover: ColorRect
var _progress: Label
var _wait := 0.
var _busy_text := ""
var _pending_action := ""
var _approaching := false
var _toast_life := 0.
var _meter: Label
var _id_seed := Crypto.new().generate_random_bytes(12).hex_encode()
var _id_counter := 0

func setup(owner_game):
	game = owner_game
	layer.layer = 6
	add_child(layer)
	layer.add_child(_backdrop)
	get_viewport().size_changed.connect(_resize_backdrop)
	layer.hide()
	_busy_cover = ColorRect.new()
	_busy_cover.color = Color.TRANSPARENT
	layer.add_child(_busy_cover)
	ui.full(_busy_cover)
	_busy_cover.hide()
	_busy_cover.z_index = 100
	var ring = CenterContainer.new()
	_busy_cover.add_child(ring)
	ui.full(ring)
	_progress = ui.label(ring,"",22,ui.GOLD,false)
	_progress.add_theme_stylebox_override("normal",ui.skin(Color("0e2129f7"),ui.RULE,20))
	_progress.hide()
	var toast_bar = CenterContainer.new()
	layer.add_child(toast_bar)
	toast_bar.set_anchors_preset(Control.PRESET_CENTER_TOP)
	toast_bar.offset_left = -540
	toast_bar.offset_right = 540
	toast_bar.offset_top = 90
	toast_bar.offset_bottom = 170
	toast_bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	toast_bar.z_index = 101
	_banner = ui.label(toast_bar,"",20,ui.TEXT,false)
	_banner.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_banner.add_theme_stylebox_override("normal",ui.skin(Color("0b2429fa"),ui.RULE,14))
	_banner.hide()
	_meter = ui.label(layer,"",15,ui.GOLD,false)
	_meter.set_anchors_preset(Control.PRESET_CENTER_TOP)
	_meter.offset_left = -100.
	_meter.offset_right = 100.
	_meter.offset_top = 2.
	_meter.offset_bottom = 30.
	_meter.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_meter.add_theme_stylebox_override("normal",ui.skin(Color("0b171edf"),ui.RULE,3))
	_meter.z_index = 88
	_meter.hide()
	ui.cue = _cue
	_desk = load("res://detective/desk/desk.gd").new()
	_book = load("res://detective/notebook/notebook.gd").new()
	_lab = load("res://detective/lab/lab.gd").new()
	_artifact = null
	quick = load("res://detective/short/quick.gd").new()
	film = load("res://detective/film/film.gd").new()
	field = load("res://detective/field.gd").new()
	director = load("res://detective/stage/director.gd").new()
	soundscape = load("res://detective/sound/soundscape.gd").new()
	add_child(director)
	add_child(soundscape)
	director.setup(game)
	soundscape.setup(game)
	soundscape.bind_director(director)

func start():
	active = true
	if DisplayServer.get_name() != "headless":
		game.get_window().title = Lang.window_title(true)
	layer.show()
	frame = {}
	saves = []
	_stack.clear()
	_live.clear()
	_banner.hide()
	_busy_cover.hide()
	go("loading")
	if not bridge.open():
		go("failure",{"error":"找不到案卷服务。请完整解压游戏和 runtime 文件夹，再打开游戏。"})
		return
	request("state",{},func(data):
		frame = data
		go("home")
	)

func id() -> String:
	_id_counter += 1
	return _id_seed+"-"+str(_id_counter)

func person_name(role: String) -> String:
	return PEOPLE.get(role,role)

func room_name(room: String) -> String:
	return ROOMS.get(room,room)

func format_time(minute: int) -> String:
	return "%02d:%02d" % [18+floori(minute/60.),minute%60]

func portrait(role: String) -> Texture2D:
	return game.panel.portraits.get(role)

func in_case() -> bool:
	return _stage

func _cue(tag: String = "select"):
	if _stage:
		soundscape.ui(tag)

func toast(text: String):
	if not text:
		return
	_banner.text = text
	_banner.show()
	_toast_life = 3.5

func request(cmd: String,body: Dictionary,callback: Callable):
	if busy or not active:
		return
	if _stage:
		clock.flush(self)
	busy = true
	_wait = 0.
	_pending_action = ""
	_approaching = false
	_progress.get_parent().offset_top = 0
	_busy_text = "核对案卷"
	if cmd == "act":
		_busy_text = "等待调查结果"
		if frame.get("mode") == "api" and frame.get("api_ready") and frame.get("api_remaining",0)>0:
			_busy_text = "正在推演本次行动    ·    "+str(frame.get("model","")).left(30)
			if page in ["confirm","short"] and not body.action.begins_with("move:") and body.action not in ["accuse","wait","advance","board","strategy"]:
				_pending_action = body.action
	elif cmd == "new":
		_busy_text = "准备案卷"
	_busy_cover.show()
	_busy_cover.move_to_front()
	_progress.hide()
	_busy_cover.color = Color.TRANSPARENT
	bridge.send(cmd,body,func(result):
		busy = false
		_busy_cover.hide()
		if _approaching:
			if not result.ok:
				director.cancel_anticipation()
				surface.show()
			_approaching = false
		if not active:
			return
		if result.ok:
			if callback.is_valid():
				callback.call(result.data)
		elif not bridge._alive() or cmd == "state":
			go("failure",{"error":result.error})
		else:
			toast(result.error)
			if _stage:
				soundscape.ui("error")
	)

func refresh_saves(callback: Callable):
	request("saves",{},func(data):
		saves = data.saves
		callback.call()
	)

func act(code: String,params: Dictionary={}):
	if busy or review or not _stage:
		return
	var body = {"run_id":frame.run_id,"revision":frame.revision,"request_id":id(),"action":code,"params":params}
	request("act",body,func(data): _present(data,code))

func pick_action(code: String):
	if review or not _stage or busy:
		return
	for option in frame.actions:
		if option.id == code:
			if not frame.get("campaign"):
				push("short",{"id":code})
			elif code in ["solve","summation","advance"]:
				_resume_phase()
			else:
				push("confirm",{"action":option})
			return
	toast("当前无法进行这项调查。")

func adopt(data: Dictionary):
	_present(data,"")

func _present(data: Dictionary,code: String):
	var fresh := code.is_empty()
	var prior = frame
	review = false
	_live.clear()
	_stack.clear()
	_pending_items.clear()
	frame = data
	clock.start()
	if fresh:
		_leave_stage()
		_stage = true
		game.sound.set_muted(true)
		game.cast.show()
		director.enter(frame)
		soundscape.enter(frame)
	else:
		director.update_frame(frame)
		soundscape.update_frame(frame)
	if not frame.get("campaign"):
		go("short_result",{"opening":fresh})
		return
	var lines = frame.chronicle.beats
	var index = -1 if frame.reading_index == null else int(frame.reading_index)
	var opening = int(frame.revision) == 0
	var changed = frame.history[-1].action == "advance"
	if not fresh:
		for item in frame.evidence.slice(prior.evidence.size()):
			_pending_items.append(item)
	elif index < lines.size():
		for item in frame.evidence:
			if item.id in frame.history[-1].nodes:
				_pending_items.append(item)
	if lines and index < lines.size():
		go("film",{"lines":lines,"index":index,"opening":opening,"reread":false,"chapter_changed":changed})
	else:
		_resume_phase()

func _resume_phase():
	_stack.clear()
	var c = frame.chronicle
	if frame.get("ending"):
		go("ending")
	elif c.task:
		go("artifact" if c.task.kind == "artifact" else "lab")
	elif c.phase == "interval":
		go("interval")
	elif c.phase == "final":
		go("trial")
	elif _pending_items:
		go("material",{"items":_pending_items.duplicate()})
		_pending_items.clear()
	elif c.phase == "strategy":
		go("confirm",{"action":frame.actions[0]})
	else:
		go("field")

func read_line(index: int):
	if active and not review and page == "film" and not arg.get("reread"):
		clock.mark(index)

func play_lines(lines: Array):
	if not lines.is_empty():
		push("film",{"lines":lines,"opening":false,"index":0,"reread":true,"chapter_changed":false})

func film_done():
	if arg.get("reread"):
		back()
		return
	clock.mark(frame.chronicle.beats.size())
	clock.flush(self)
	_resume_phase()

func show_past(data: Dictionary):
	if not review:
		_live = {"frame":frame,"pending":_pending_items}
	review = true
	_stack.clear()
	frame = data
	director.update_frame(frame)
	soundscape.update_frame(frame,true)
	go("field")

func exit_review():
	if not review:
		return
	review = false
	_stack.clear()
	frame = _live.frame
	_pending_items = _live.pending
	_live.clear()
	director.update_frame(frame)
	soundscape.update_frame(frame,true)
	clock.start()
	go(("ending" if frame.get("campaign") else "short_result") if frame.get("ending") else "field")

func _leave_stage():
	_backdrop.release()
	field.clear_route()
	if not _stage:
		return
	_stage = false
	soundscape.set_paused(false,"desk")
	soundscape.leave()
	director.leave()
	game.cast.hide()
	game.rig.lens.current = true
	game._last_watch.clear()
	game.cast._posed.clear()
	game._menu_image(0.)
	if not game.quitting:
		game.refresh_hold()

func shutdown():
	if not active:
		return
	if _stage:
		clock.flush(self)
	active = false
	busy = false
	if page == "film":
		film.leave(self)
	_leave_stage()
	bridge.close()
	layer.hide()
	if is_instance_valid(surface):
		surface.queue_free()
	page = ""
	arg = {}
	_stack.clear()
	_live.clear()
	frame = {}
	review = false

func to_menu():
	shutdown()
	if game.marked and game.back == "walk":
		game.cast.stand_in_salon()
	if DisplayServer.get_name() != "headless":
		game.get_window().title = Lang.window_title()
	game.screen = "menu"
	game.panel.cover.focus_story(game)
	game.keys.rest()
	game.flash = .55
	game.sound.reset_transport()
	game.refresh_hold()
	game._menu_image(0.)

func open_settings():
	game.options.open(game,"settings")

func hold(away: bool,settings: bool):
	_away = away
	_under_settings = settings
	layer.visible = active and not settings
	_resize_backdrop()
	if soundscape:
		soundscape.set_paused(away or settings)

func push(target: String,params: Dictionary={}):
	if busy:
		return
	if target in ["saves","history"]:
		refresh_saves(func(): _push(target,params))
	else:
		_push(target,params)

func _push(target: String,params: Dictionary):
	_stack.append([page,arg])
	go(target,params)

func back():
	if busy:
		return
	if page == "film" and not arg.get("reread"):
		push("pause")
	elif _stack:
		var previous = _stack.pop_back()
		go(previous[0],previous[1])
	elif page in ["home","failure","loading"]:
		to_menu()
	elif not _stage:
		go("home")
	elif page == "field":
		if review:
			exit_review()
		else:
			push("pause")
	elif frame.get("ending"):
		go("home")
	else:
		go("field")

func go(target: String,params: Dictionary={}):
	if page == "short_result" and target != "short_result":
		soundscape.end_beat()
	if page == "film":
		film.leave(self)
	if target == "home":
		if _stage:
			clock.flush(self)
		_leave_stage()
		_stack.clear()
		review = false
		_live.clear()
	elif target in ["field","ending","short_result"]:
		_stack.clear()
	page = target
	arg = params
	if _stage:
		director.set_ui_mode(page)
		soundscape.set_paused(page in ["pause","config","saves"],"desk")
		_backdrop.sync(self)
	redraw()

func _resize_backdrop():
	if active and _stage:
		_backdrop.sync(self)

func redraw():
	if not _changed:
		_changed = true
		call_deferred("_paint")

func _paint():
	_changed = false
	if not active:
		return
	if is_instance_valid(surface):
		surface.hide()
		surface.queue_free()
	surface = Control.new()
	surface.name = "Page_"+page
	layer.add_child(surface)
	ui.full(surface)
	layer.move_child(surface,0)
	match page:
		"home","setup","config","saves","pause": _dispatch = _desk
		"journal","history","leads","notes": _dispatch = _book
		"lab","trial": _dispatch = _lab
		"artifact":
			if not _artifact:
				_artifact = load("res://detective/artifact/inspector.gd").new()
			_dispatch = _artifact
		"short","short_result": _dispatch = quick
		"film": _dispatch = film
		_: _dispatch = field
	_dispatch.build(self,surface)

func consume(event: InputEvent) -> bool:
	clock.attended()
	if busy or _changed:
		return true
	if event is InputEventKey and event.pressed:
		var key = event.keycode if event.keycode else event.physical_keycode
		var focused = get_viewport().gui_get_focus_owner()
		if focused is LineEdit or focused is TextEdit:
			if key == KEY_ESCAPE:
				focused.release_focus()
				return true
			return false
		if not event.echo:
			if _dispatch.has_method("key") and _dispatch.key(self,event):
				return true
			if key == KEY_ESCAPE:
				back()
				return true
			if key == KEY_F12:
				game.capture()
				return true
	if page == "field" and event is InputEventMouse:
		if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
			return false
		return director.handle_input(event)
	return false

func advance(dt: float):
	bridge.poll()
	if not active or _under_settings or _away:
		return
	_meter.visible = game.video.meter
	if game.video.meter:
		_meter.text = "%d FPS    ·    %d%%" % [Engine.get_frames_per_second(),game.video.scale]
	if _stage:
		if not busy and not review:
			clock.tick(self,dt)
		director.tick(dt)
		soundscape.tick(dt)
	else:
		game._menu_image(dt)
	if _toast_life > 0.:
		_toast_life -= dt
		if _toast_life <= 0.:
			_banner.hide()
	if busy:
		_wait += dt
		if _wait > .32:
			if _pending_action and not _approaching:
				_approaching = true
				_backdrop.restore()
				surface.hide()
				director.anticipate(_pending_action)
				_progress.get_parent().offset_top = get_viewport().get_visible_rect().size.y - 235.
			_progress.show()
			_progress.text = "%s     %.1f s" % [_busy_text,_wait]
			_busy_cover.color = Color("020b111c") if _approaching else Color("020b1160")
	elif not _changed and _dispatch and _dispatch.has_method("tick"):
		_dispatch.tick(self,dt)

