extends RefCounted
const Board = preload("board.gd")
const Lang = preload("res://locale/language.gd")
const Paths = preload("branches.gd")
const MODES = ["story", "world", "trace"]
var board := Board.new()
var active := false
var gallery := false
var enabled := true
var automatic := false
var resume := false
var unlocked := -1
var mode := 0
var age := 0.
var world_age := 0.
var timer := 0.
var selected := -1
var zoom := 1.
var pan := Vector2.ZERO
var dragging := false
var _start := Vector2.ZERO
var _offset := Vector2.ZERO
var _moved := false
var _paused := false
var _suspended := false
var _preview := false
var _hint := 0.
var locked_hint := 0.
var minimal := false
var _fade := 0.
var _music: AudioStreamPlayer
var _underlay: Viewport
var _was_disabled := false
var _reading := {}

func setup(f):
	board.rec.setup(f)
	_music = AudioStreamPlayer.new()
	_music.name="ChapterInterlude"
	f.add_child(_music)
	enabled = "--plain-story" not in OS.get_cmdline_user_args()

func span() -> float:
	return 30. if mode==1 or board.rec.chapter in [2,3,4,5,7] else 23.

func fit():
	if mode==0:
		board.paths.choose(board.rec.chapter)
	_reset_camera()

func _reset_camera():
	board.bounds.clear()
	pan=Vector2.ZERO
	zoom=1.
	dragging=false

# The menu owns the allowed range. A gallery has no loaded film or active cue.
# Browsing it must leave the player's position, resume bookmark and pose intact.
func browse(f, completed: int, chapter: int) -> bool:
	if active or f.get_parent().screen != "gallery":
		return false
	if completed < 0 or completed >= f.data.chapters.size() or chapter < 0 or chapter > completed:
		return false
	gallery = true
	unlocked = completed
	_open(f, chapter, false, false)
	return true

func start(f,chapter:int,auto:bool,preview:=false):
	if active or chapter < 0 or chapter >= f.data.chapters.size() or f.excerpt!=Vector2.ZERO or f.notes or f.panel:
		return
	gallery=false
	resume=f.playing
	f.playing=false
	unlocked=chapter
	_open(f,chapter,auto,preview)

func _open(f, chapter: int, auto: bool, preview: bool):
	active=true
	# All atlas pages draw an opaque background. Keep the camera and its last
	# pose intact, but skip the hidden 3D pass and all its shadows while reading.
	_underlay = f.get_viewport()
	_was_disabled = _underlay.disable_3d
	_underlay.disable_3d = true
	_preview=preview
	_suspended=false
	minimal=false
	_fade=0.
	_hint=0.
	locked_hint=0.
	board.rec.choose(f,chapter)
	restart()
	automatic=auto
	if not auto:
		age=9.
	Input.mouse_mode=Input.MOUSE_MODE_VISIBLE
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	if not f.silent:
		if not gallery:
			f.mix.sync(f._cue(false))
		_music.stream=AudioStreamOggVorbis.load_from_buffer(FileAccess.get_file_as_bytes("res://audio/nocturne.ogg"))
		_music.stream_paused=false
		_music.volume_db=-80.
		if _music.stream:
			_music.play()
	f.get_parent().panel.hits.clear()

func suspend(hold: bool):
	_suspended = hold
	if hold:
		dragging = false
	_music.stream_paused = hold

func restart():
	_paused=false
	_reading.clear()
	age=0.
	world_age=0.
	selected=-1
	mode=0
	timer=0.
	automatic=true
	fit()

func close(f):
	if not active:return
	var back_to_menu := gallery
	clear()
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	var game=f.get_parent()
	game.panel.hits.clear()
	if back_to_menu:
		game.screen="menu"
		game.close_gallery()
		return
	f.playing=resume and f.seconds<f.duration
	f._controls=0.
	f._project(true)

func clear():
	if active:
		if is_instance_valid(_underlay):
			_underlay.disable_3d = _was_disabled
		_underlay = null
		_music.stop()
		_music.stream=null
		board.rec.plates.clear()
		board.paths.release()
		board.bounds.clear()
	active=false
	_reading.clear()
	gallery=false
	unlocked=-1
	selected=-1
	automatic=false
	dragging=false
	_hint=0.

func manual(f):
	if active:
		close(f)
		return
	if f.notes or f.panel or f.excerpt!=Vector2.ZERO or f._drag:return
	var n=board.rec.completed(f.seconds)
	if n<0:
		_hint=3.
		return
	start(f,n,false)

func tick(f,dt:float):
	if not active:
		_hint=maxf(0.,_hint-dt)
		return
	if _suspended:return
	locked_hint=maxf(0.,locked_hint-dt)
	var game=f.get_parent()
	if not f.silent:
		if not gallery:_music.stream_paused=f.suspended
		var gain=game.volume*game.prefs.music_level*.0022 if game.music and not game.muted else 0.
		gain*=smoothstep(0.,1.,age)
		if not automatic:
			gain*=.35
		if automatic and not (_preview or gallery):
			gain*=1.-smoothstep(span()-1.,span(),timer)
		_music.volume_db=linear_to_db(maxf(.0001,gain))
	_fade=minf(1.,_fade+dt*2.7)
	if not automatic:return
	age+=dt
	timer+=dt
	if mode==0 and timer<10.:
		var swept=smoothstep(.4,2.,timer)*(1.-smoothstep(6.7,9.,timer))
		zoom=1.+.09*swept
		pan=Vector2(68.-136.*smoothstep(.8,6.4,timer),0)*swept
	if mode==0 and timer>=8. and timer<16.:
		var target=15 if timer<11. else (19 if timer<14. else -1)
		if board.paths.show_branch!=target:
			board.paths.show_branch=target
			board.paths.focus(board.rec.chapter,target)
			selected=target
	if mode==0 and timer>=16.:
		mode=2
		world_age=0.
		selected=-1
		fit()
	if mode==2:
		world_age+=dt
		if timer>=23. and span()>23.:
			mode=1
			world_age=0.
			selected=-1
			fit()
	if mode==1:
		world_age+=dt
		if board.rec.rows.size():
			selected=clampi(floori((world_age-.55)/4.*board.rec.rows.size()),-1,board.rec.rows.size()-1)
	if timer>=span():
		if _preview or gallery:
			automatic=false
			timer=0.
			mode=0
			age=9.
			fit()
			selected=-1
			_preview=false
		else:
			close(f)

func draw(g,f):
	if active:
		board.draw(g,f,self)
		var dark = 1.-_fade
		if automatic and not (_preview or gallery):
			dark=maxf(dark,smoothstep(span()-.36,span(),timer))
		if dark>0.:g.draw_rect(Rect2(Vector2.ZERO,g.size),Color(.017,.04,.055,dark))
	elif _hint>0:
		var c=Vector2(g.w*.5,g.h*.21)
		g.cartouche(Rect2(c-Vector2(253,24),Vector2(506,48)),g.DARK,g.RULE)
		g.mid("Finish a chapter to unlock its graph." if Lang.en else "首章结束后可回看世界演化图谱",c,20,g.GOLD)

func graph_cursor(cursor:Vector2) -> Vector2:
	var pivot=Vector2(800,420)
	return (((cursor-board.origin)/board.scale)-pivot-pan)/zoom+pivot

func _hold():
	automatic=false
	_paused=false
	locked_hint=0.
	if mode==0:age=9.
	else:world_age=7.

func _open_chapter(f, chapter: int):
	if chapter < 0 or chapter > unlocked:
		locked_hint = 2.
		return
	locked_hint=0.
	_reading.clear()
	board.rec.choose(f,chapter)
	mode=0
	selected=-1
	timer=0.
	_hold()
	fit()

func _mode(f, next: int):
	# Looking up a state or quote should not erase a selected hypothetical
	# route. Retain the cursor and camera only for this chapter and visit.
	if not automatic and not board.paths.overview:
		_reading[mode]=[selected,board.paths.branch,pan,zoom]
	if board.paths.overview and mode==0 and board.paths.current!=board.rec.chapter:
		_reading.clear()
		board.rec.choose(f,board.paths.current)
	board.paths.choose(board.rec.chapter)
	mode=next
	selected=-1
	_hold()
	_reset_camera()
	if _reading.has(mode):
		var place=_reading[mode]
		selected=place[0]
		pan=place[2]
		zoom=place[3]
		if mode==0:
			board.paths.focus(board.rec.chapter,Paths.FIRST[place[1]] if place[1]>=0 else selected)
			board.paths.highlighted=selected

func _select(f, index: int):
	if mode==0:
		var chapter := int(index / 100)
		index %= 100
		if chapter < 0 or chapter > unlocked or index >= board.paths.boxes.size():
			return
		if chapter != board.rec.chapter:
			_open_chapter(f, chapter)
		if index in board.paths.active_path:
			board.paths.highlighted=index
		else:
			board.paths.focus(chapter,index)
	elif index < 0 or index >= (board.rec.rows.size() if mode==1 else board.rec.comparison.size()):
		return
	_hold()
	selected=index

func _choose_route(index: int):
	if mode!=0 or board.paths.overview or index < -1 or index >= Paths.PLAN.size():
		return
	_hold()
	_reset_camera()
	selected = Paths.FIRST[index] if index >= 0 else 0
	board.paths.focus(board.rec.chapter,selected)

func _step(f, direction: int):
	if mode==0 and board.paths.overview:
		board.paths.current=posmod(board.paths.current+direction,unlocked+1)
		return
	if mode==0:
		_hold()
		selected=board.paths.step(direction)
		var focus: Vector2 = board.paths.layout(board.rec.chapter)[selected].get_center()
		_reveal(focus)
	else:
		var count: int = board.rec.rows.size() if mode==1 else board.rec.comparison.size()
		if not count:return
		var at := selected if selected>=0 or direction>0 else 0
		_select(f,posmod(at+direction,count))
		for slot in board.bounds:
			if slot[1]==selected:
				_reveal(slot[0].get_center(),slot[0].size*.5+Vector2(3.,3.))
				break

func _vertical(f, direction: int):
	if mode==0 and board.paths.overview:
		var cursor: int = board.paths.current
		var target := cursor+direction*2
		if target>=0 and target<=unlocked:
			board.paths.current=target
		elif target>unlocked and cursor%2==1 and target-1==unlocked:
			board.paths.current=unlocked
	elif mode==0:
		_choose_route(posmod(board.paths.branch+1+direction,Paths.PLAN.size()+1)-1)
	elif mode==2 and board.rec.comparison.size()==6:
		_select(f,posmod(selected+3,6) if selected>=0 else (0 if direction>0 else 3))
		_reset_camera()
	else:
		_step(f,direction)

# Keep context at the default zoom. When zoomed, scroll only the distance
# needed to reveal the next selection, including its title and illustration.
func _reveal(at: Vector2, extent := Vector2(88.,76.)):
	if zoom==1. and pan==Vector2.ZERO:return
	var p := (at-Paths.CENTER)*zoom+Paths.CENTER+pan
	var inset := extent*zoom
	pan+=p.clamp(Vector2(35.,Paths.NAV_BOTTOM)+inset,Vector2(1565.,810.)-inset)-p
	_clamp()

func _clamp():
	var limit := Vector2(800.,364.)*maxf(0.,zoom-1.)+Vector2(100.,80.)
	if mode==0:
		var before: float = board.rec.chapter*Paths.WIDTH*zoom
		var after: float = (unlocked-board.rec.chapter)*Paths.WIDTH*zoom
		pan.x=clampf(pan.x,-after-limit.x,before+limit.x)
		pan.y=clampf(pan.y,-limit.y,limit.y)
	else:
		pan=pan.clamp(-limit,limit)

# Rebase the origin when a drag crosses the midpoint. Zoom, hit areas and
# the world/links tabs should all refer to the chapter at the viewport centre.
func _sync_chapter(f):
	if mode!=0 or board.paths.overview:return
	var width := Paths.WIDTH*zoom
	var prior: int = board.rec.chapter
	var chapter := clampi(prior-floori(pan.x/width+.5),0,unlocked)
	if chapter==prior:return
	var shift := (chapter-prior)*width
	pan.x+=shift
	_offset.x+=shift
	_reading.clear()
	board.rec.choose(f,chapter)
	board.paths.choose(chapter)
	board.bounds.clear()
	selected=-1

func _zoom(f, point: Vector2, factor: float):
	if mode==0 and board.paths.overview:return
	_hold()
	dragging=false
	var prior := zoom
	zoom=clampf(zoom*factor,.77 if mode==0 else .92,3.8)
	var rel := point-Paths.CENTER
	pan=rel-(rel-pan)*(zoom/prior)
	_clamp()
	_sync_chapter(f)

func _zoom_key(f, factor: float):
	var target := Rect2()
	if mode==0 and selected>=0 and not board.paths.overview:
		var focus: Vector2 = board.paths.layout(board.rec.chapter)[selected].get_center()
		target = Rect2(focus-Vector2(88,76),Vector2(176,152))
	elif mode!=0 and selected>=0:
		for slot in board.bounds:
			if slot[1]==selected:
				target=slot[0]
				break
	if target.has_area():
		_zoom(f,Paths.CENTER+(target.get_center()-Paths.CENTER)*zoom+pan,factor)
		if selected>=0:_reveal(target.get_center(),target.size*.5)
	else:
		_zoom(f,Paths.CENTER,factor)

func _cmd(f,cmd:String):
	dragging=false
	match cmd:
		"pause":
			if automatic:
				automatic=false
				_paused=true
			elif _paused:
				automatic=true
				_paused=false
			else:
				_cmd(f,"replay")
		"all":
			_mode(f,0)
			selected=-1
			fit()
			board.paths.overview=true
		"fit":
			if mode==0 and board.paths.overview:
				_open_chapter(f,board.paths.current)
			else:
				_hold()
				_reset_camera()
		"toggle":enabled=not enabled
		"replay":
			if mode==0 and board.paths.overview:
				_open_chapter(f,board.paths.current)
			restart()
		"continue":close(f)
		"story","world","trace":_mode(f,MODES.find(cmd))
		"previous":_step(f,-1)
		"next":_step(f,1)
		"locked":locked_hint=2.
		_:
			if cmd.begins_with("open/") or cmd.begins_with("chapter/"):
				_open_chapter(f,cmd.get_slice("/",1).to_int())
			elif cmd.begins_with("route/"):
				_choose_route(cmd.get_slice("/",1).to_int())

func _key(f,event:InputEventKey):
	var key: int = event.keycode if event.keycode else event.physical_keycode
	dragging=false
	if key>=KEY_1 and key<=KEY_8:
		_open_chapter(f,key-KEY_1)
		return
	if key>=KEY_KP_1 and key<=KEY_KP_8:
		_open_chapter(f,key-KEY_KP_1)
		return
	match key:
		KEY_ESCAPE,KEY_G:close(f)
		KEY_ENTER,KEY_KP_ENTER:
			if mode==0 and board.paths.overview:
				_open_chapter(f,board.paths.current)
			else:close(f)
		KEY_SPACE:_cmd(f,"pause")
		KEY_TAB:_mode(f,posmod(mode+(-1 if event.shift_pressed else 1),MODES.size()))
		KEY_HOME:_cmd(f,"fit")
		KEY_H:
			minimal=not minimal
			f.get_parent().panel.hits.clear()
		KEY_R:_cmd(f,"replay")
		KEY_A:_cmd(f,"story" if mode==0 and board.paths.overview else "all")
		KEY_PAGEUP,KEY_PAGEDOWN:
			var current: int = board.paths.current if mode==0 else board.rec.chapter
			_open_chapter(f,current+(-1 if key==KEY_PAGEUP else 1))
		KEY_LEFT,KEY_RIGHT:_step(f,1 if key==KEY_RIGHT else -1)
		KEY_UP,KEY_DOWN:_vertical(f,1 if key==KEY_DOWN else -1)
		KEY_PLUS,KEY_EQUAL,KEY_KP_ADD:_zoom_key(f,1.2)
		KEY_MINUS,KEY_KP_SUBTRACT:_zoom_key(f,1./1.2)
		KEY_F6:f.get_parent().act("language")
		KEY_F12:f.get_parent().capture()
		KEY_M:
			f.get_parent().muted=not f.get_parent().muted
			f.get_parent().prefs.changed()

func _node_at(cursor: Vector2) -> int:
	var point := graph_cursor(cursor)
	for slot in board.bounds:
		if slot[0].has_point(point):return slot[1]
	return -1

func consume(f,event):
	if not active or _suspended:return
	if event is InputEventKey and event.pressed and not event.echo:
		_key(f,event)
		return
	if not event is InputEventMouse:return
	var g=f.get_parent().panel
	g.cursor=event.position
	var point: Vector2=(event.position-board.origin)/board.scale
	var top := Paths.NAV_BOTTOM if mode==0 and not board.paths.overview and not automatic else 68.
	var on_map: bool=not (mode==0 and board.paths.overview) and (minimal or (point.y>top and point.y<811.))
	var hit: String=g.action_at(g.cursor)
	if event is InputEventMouseMotion:
		if dragging and event.button_mask & MOUSE_BUTTON_MASK_LEFT:
			_moved = _moved or point.distance_to(_start)>4.
			if _moved:
				pan=_offset+point-_start
				_clamp()
				_sync_chapter(f)
		elif dragging:
			dragging=false
		var hand:=hit.begins_with("atlas/") or (on_map and _node_at(g.cursor)>=0)
		Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND if hand else Input.CURSOR_ARROW)
		return
	if not event is InputEventMouseButton:return
	if event.pressed and on_map and event.button_index in [MOUSE_BUTTON_WHEEL_UP,MOUSE_BUTTON_WHEEL_DOWN]:
		_zoom(f,point,1.2 if event.button_index==MOUSE_BUTTON_WHEEL_UP else 1./1.2)
		return
	if event.button_index!=MOUSE_BUTTON_LEFT:return
	if event.pressed:
		if hit.begins_with("atlas/"):
			_cmd(f,hit.trim_prefix("atlas/"))
		elif on_map:
			_hold()
			_start=point
			_offset=pan
			_moved=false
			dragging=true
	elif dragging:
		dragging=false
		if not _moved and on_map and _start.distance_to(point)<=4.:
			var index:=_node_at(g.cursor)
			if index>=0:
				_select(f,index)
				return
			selected=-1
			if mode==0:board.paths.focus(board.rec.chapter,-1)
