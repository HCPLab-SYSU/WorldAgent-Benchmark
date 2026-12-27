extends RefCounted
const TABS = {
	KEY_TAB: "atlas", KEY_P: "people", KEY_J: "entries", KEY_O: "objects",
	KEY_L: "trails", KEY_T: "moments"
}
var _start := Vector2.ZERO
var _previous := Vector2.ZERO
var _drag := false
var _move := 0
var _intent := ""
var _hand := false


func rest():
	_move = 0
	_drag = false
	_intent = ""
	if _hand:
		Input.set_default_cursor_shape(Input.CURSOR_ARROW)
		_hand = false


func scrubbing() -> bool:
	return _intent == "scrub"


func travel() -> Vector2:
	return Vector2(
		int(Input.is_physical_key_pressed(KEY_D)) - int(Input.is_physical_key_pressed(KEY_A)),
		int(Input.is_physical_key_pressed(KEY_S)) - int(Input.is_physical_key_pressed(KEY_W))
	)


func height() -> float:
	return float(Input.is_physical_key_pressed(KEY_E)) - float(Input.is_physical_key_pressed(KEY_Q))


func refresh_pointer(g):
	var p: Vector2 = g.panel.cursor
	var clickable = g.panel.action_at(p)
	g.pointed = ""
	if not _move and not clickable and not g.sheet and not g.links_open and g.screen != "menu" and g.show_hud:
		if g.panel.get_rect().has_point(p):
			g.pointed = g.cast.pick(g.rig.lens, p, g.stage)
	var active: bool = clickable not in ["", "block"] or g.pointed != ""
	if active != _hand:
		Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND if active else Input.CURSOR_ARROW)
		_hand = active


func consume(g, event):
	if event is InputEventKey and event.pressed and not event.echo:
		_key(g, event)
	elif event is InputEventMouseMotion:
		g.panel.cursor = event.position
		if _move:
			_drag_at(g, event.position)
			g.pointed = ""
		else:
			refresh_pointer(g)
	elif event is InputEventMouseButton:
		g.panel.cursor = event.position
		var key = event.button_index
		if key in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]:
			if g.links_open:
				return
			if event.pressed and g.sheet == "trails":
				g.act("trail/newer" if key == MOUSE_BUTTON_WHEEL_UP else "trail/older")
				return
			if not event.pressed or g.sheet or g.screen == "menu" or g.screen == "walk" and g.practice.current:
				return
			if g.screen == "watch" and g.panel.track.has_point(event.position):
				var signum := 1 if key == MOUSE_BUTTON_WHEEL_UP else -1
				g.panel.overlay.clock.scale_at(g.panel, g, event.position.x, signum)
				return
			if g.screen == "watch" and g.reel.film:
				g.release_camera()
			g.rig.zoom((-1. if key == MOUSE_BUTTON_WHEEL_UP else 1.) * event.factor)
			return
		if event.pressed:
			_move = key
			_intent = g.panel.action_at(event.position)
			# 点到列表外的场景或放映尺只收起重演，不同时选人、接管镜头或拖动时间。
			if g.links_open and (key == MOUSE_BUTTON_RIGHT or _intent in ["", "scrub"]):
				g.act("reenact")
				return
			_start = event.position
			_previous = _start
			_drag = false
			if _intent == "scrub" and key != MOUSE_BUTTON_LEFT:
				_intent = "block"
				if key == MOUSE_BUTTON_RIGHT:
					g.panel.overlay.clock.scale_at(g.panel, g, event.position.x, 0)
			if _intent == "scrub":
				_drag_at(g, event.position)
		elif _move == key:
			var action = _intent
			var dragged = _drag
			rest()
			if key == MOUSE_BUTTON_RIGHT and not dragged and g.sheet:
				g.act("close")
			if key != MOUSE_BUTTON_LEFT or dragged or action == "scrub":
				return
			if action != "":
				if action.begins_with("reenact/") and not g.links_open:
					return
				if g.panel.action_at(event.position) == action:
					g.act(action)
			elif not g.sheet and g.screen != "menu":
				_click(g, event.position)


func _drag_at(g, p: Vector2):
	if _intent == "scrub":
		if not g.show_hud or not g.panel.track.has_area():
			rest()
			return
		var target: float = g.panel.overlay.clock.at(g.panel.track, p.x)
		# 从按下到松开只算一次跳转，保留最初的构图、方向与播放状态。
		if not _drag and (target != g.reel.position or g.reel.running or g.reel.film):
			g.previous_view = g.viewpoint()
			_drag = true
		g.position_at(target)
		return
	if _intent or g.sheet or g.screen == "menu" or g.screen == "walk" and g.practice.current:
		return
	if not _drag and p.distance_to(_start) < 4.:
		return
	_drag = true
	var delta = p - _previous
	_previous = p
	var look: Vector2 = delta * (g.prefs.sensitivity * .01)
	if g.prefs.invert_y:
		look.y = -look.y
	if g.screen == "watch" and g.reel.film:
		g.release_camera()
	if _move == MOUSE_BUTTON_RIGHT or _move == MOUSE_BUTTON_MIDDLE:
		if g.rig.mode == "follow":
			g.release_camera()
		if g.roaming or (g.rig.mode in ["fly", "walk"] and _move == MOUSE_BUTTON_RIGHT):
			g.rig.rotate(look)
		else:
			g.rig.pan(delta)
	else:
		g.rig.rotate(look)


func _click(g, p):
	var person = g.cast.pick(g.rig.lens, p, g.stage)
	if g.screen == "walk":
		if g.practice.current:
			g.act("take")
		elif person in ["pianist", "butler"]:
			g.practice.visit(person)
		else:
			g.practice.go(g.rig.pick_ground(p))
	elif person:
		g.act("person/" + person)
	elif g.rig.room == "all":
		var ray = g.rig.lens.project_ray_normal(p)
		var pt = Plane(Vector3.UP, .17).intersects_ray(g.rig.lens.project_ray_origin(p), ray)
		if pt:
			g.act("room/" + g.stage.locate(pt.x, pt.z))


func _jump(g, at: float):
	rest()
	var target := clampf(at, 0., g.reel.limit)
	if target != g.reel.position:
		g.previous_view = g.viewpoint()
		g.position_at(target)


func _key(g, e):
	var code = e.keycode
	if g.screen == "watch" and not g.sheet and (code == KEY_K or (code == KEY_ESCAPE and g.links_open)):
		# 隐藏界面时不应让一个不可见的片段列表暂停放映。
		g.show_hud = true
		g.act("reenact")
	elif code == KEY_F11:
		g.act("full")
	elif code == KEY_F12:
		g.act("capture")
	elif code == KEY_M:
		g.act("sound")
	elif code == KEY_ESCAPE:
		if g.sheet:
			g.act("close")
		elif g.screen == "menu":
			if g.panel.cover.exploring:
				g.act("explore_back")
			elif g.marked:
				g.act("resume")
		elif g.screen == "walk" and g.practice.current:
			g.act("leave")
		elif not g.show_hud:
			g.show_hud = true
		else:
			g.act("menu")
	elif code == KEY_F1:
		g.act("settings")
	elif g.screen == "watch" and code in TABS:
		g.act(TABS[code])
	elif g.sheet:
		if g.screen == "watch":
			if g.sheet == "moments":
				g.panel.archive.moments.key(g, e)
			elif g.sheet == "trails" and code in [KEY_PAGEUP, KEY_PAGEDOWN]:
				g.act("trail/newer" if code == KEY_PAGEUP else "trail/older")
	elif g.screen == "menu":
		var choices = g.panel.cover.options(g)
		if code in [KEY_UP, KEY_W]:
			g.panel.cover.navigate(g,-1)
		elif code in [KEY_DOWN, KEY_S]:
			g.panel.cover.navigate(g,1)
		elif code == KEY_D:
			g.act("detective")
		elif code == KEY_G:
			g.act("gallery")
		elif code in [KEY_ENTER, KEY_SPACE, KEY_KP_ENTER]:
			g.act(choices[g.panel.cover.choice][0])
	elif code == KEY_H:
		rest()
		g.act("hud")
	elif g.links_open:
		if code >= KEY_1 and code <= KEY_4:
			g.act("reenact/%d" % (code - KEY_1))
		elif code >= KEY_KP_1 and code <= KEY_KP_4:
			g.act("reenact/%d" % (code - KEY_KP_1))
	elif g.screen == "walk":
		if code in [KEY_E, KEY_SPACE, KEY_ENTER]:
			g.act("take")
		elif code in [KEY_1, KEY_2] and g.practice.current:
			g.act("reply/" + str(code - KEY_1))
		elif code == KEY_2:
			g.act("walk_view")
		elif code == KEY_R:
			if g.practice.current:
				g.practice.close(g.rig)
			g.rig.walk()
		elif code == KEY_BACKSPACE:
			g.act("exit_walk")
	else:
		match code:
			KEY_SPACE:
				g.act("play")
			KEY_LEFT, KEY_RIGHT:
				if e.alt_pressed and code == KEY_LEFT:
					g.act("return_view")
				else:
					_jump(g, g.reel.position + (-1 if code == KEY_LEFT else 1) * (3600. if e.shift_pressed else 600.))
			KEY_UP, KEY_EQUAL, KEY_KP_ADD:
				g.act("speed+")
			KEY_DOWN, KEY_MINUS, KEY_KP_SUBTRACT:
				g.act("speed-")
			KEY_HOME:
				_jump(g, 0.)
			KEY_END:
				_jump(g, g.recording.duration)
			KEY_BRACKETLEFT:
				g.act("prev")
			KEY_BRACKETRIGHT:
				g.act("next")
			KEY_R:
				g.act("reverse")
			KEY_F:
				g.act("flight")
			KEY_V:
				g.act("roam")
			KEY_C:
				g.act("director")
			KEY_B:
				g.act("bookmark")
			KEY_G:
				g.act("room/all" if g.rig.room != "all" else "room/estates")
			KEY_1:
				if g.rig.mode == "follow":
					g.act("eye")
			KEY_2:
				if g.rig.mode == "follow":
					g.act("framing")
			KEY_BACKSPACE:
				g.act("detach")
