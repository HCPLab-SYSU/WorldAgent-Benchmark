extends RefCounted
const Map = preload("res://detective/floorplan.gd")
const Reports = preload("res://detective/findings.gd")
const Lang = preload("res://locale/language.gd")
const ROOMS_EN = {
	"H":"Great Hall", "S":"Study", "B":"Butler’s Room", "R":"Generator Room", "M":"Merchant’s Room", "G":"Main Gate",
	"K":"Kitchen", "D":"Dining Room", "Y":"Courtyard", "W":"Woodshed", "C":"East Wing", "I":"Doctor’s Room",
	"A":"Maid’s Room", "T":"Writer’s Room",
}
var _map = Map.new()
var _forms = Reports.new()
var _marks := true
var _show_doors := false
var _conceal := false
var _tray: Control
var _view: Control
var _pins: Control
var _points: Dictionary = {}
var _compass: Button
var _hint: Label
var _badge: Label
const CONTROLS := "WASD 走动    ·    右键环视    ·    滚轮缩放    ·    空格回正    ·    Tab 隐藏界面"
var _hover_id := ""
var _probe_delay := 0.0
var _next_door := ""
var _last_projection := Transform3D.IDENTITY
var _last_span := Vector2.ZERO
var _last_viewport := Vector2.ZERO
var _last_actors := PackedVector3Array()
var _layout_valid := false

class RoutePin extends Control:
	# Buttons can move aside for a passing character. Connect only the tracked
	# one to its actual doorway, rather than drawing a line for every action.
	var start := Vector2.ZERO
	var end := Vector2.ZERO

	func mark(box: Rect2, target: Vector2):
		var point := target.clamp(Vector2(12, 110), size - Vector2(12, 134))
		var edge := point.clamp(box.position, box.end)
		if edge == start and point == end:
			return
		start = edge
		end = point
		queue_redraw()

	func _draw():
		if start.distance_squared_to(end) < 225.:
			return
		var axis := start.direction_to(end)
		var tip := end - axis * 8.
		draw_line(start, tip, Color("140f0cb3"), 4., true)
		draw_line(start, tip, Color("f2ca82"), 1.6, true)
		draw_circle(end, 6., Color("10262f"), true, -1., true)
		draw_circle(end, 5., Color("f2ca82"), false, 1.4, true)
		draw_circle(end, 1.8, Color("ffedc6"))

var _route_pin: RoutePin

func _ui(zh: String, en: String) -> String:
	return en if Lang.en else zh

func _room(d, id: String) -> String:
	return ROOMS_EN[id] if Lang.en and id in ROOMS_EN else d.room_name(id)

func clear_route():
	_map.clear_route()
	_next_door = ""

class Vignette extends Control:
	# Retain textures for the lifetime of the drawing, including resizes.
	var top := GradientTexture2D.new()
	var foot := GradientTexture2D.new()

	func _init():
		var wash = Gradient.new()
		wash.offsets = PackedFloat32Array([0.,.46,1.])
		wash.colors = PackedColorArray([Color("030e16fa"),Color("06151bc9"),Color("07191e00")])
		for t in [top,foot]:
			t.width = 4
			t.height = 256
			t.gradient = wash
		top.fill_from = Vector2.ZERO
		top.fill_to = Vector2.DOWN
		foot.fill_from = Vector2.DOWN
		foot.fill_to = Vector2.ZERO

	func _draw():
		draw_texture_rect(top,Rect2(0,0,size.x,165),false)
		draw_texture_rect(foot,Rect2(0,size.y-177,size.x,177),false)
		draw_line(Vector2(25,97),Vector2(size.x-25,97),Color("cbac7059"),1,true)
		for x in [26,size.x-26]:
			draw_circle(Vector2(x,97),2.8,Color("d4af78"))

func build(d,root: Control):
	match d.page:
		"field": _field(d,root)
		"actions": _actions(d,root)
		"map": _map.build(d,root)
		"confirm": _confirm(d,root)
		"loading": pass
		"failure":
			var u = d.ui
			var v = u.page(root,_ui("无法打开调查", "Investigation unavailable"),_ui("案卷服务", "Case files"),860,360)
			u.label(v,d.arg.get("error",""),23)
			u.label(v,_ui("你的剧情放映和观察模式仍可从主菜单使用。", "Story and observation are still available from the main menu."),19,u.MUTED)
			u.spacer(v)
			u.btn(v,_ui("回到庄园", "Main menu"),d.to_menu,"gold","failure:menu")
		_: _forms.build(d,root)

func _field(d,root):
	var u = d.ui
	var f = d.frame
	_view = root
	_hover_id = ""
	_probe_delay = 0.
	_conceal = false
	_points = {}
	_layout_valid = false
	root.gui_input.connect(_click.bind(d))
	_tray = Control.new()
	root.add_child(_tray)
	u.full(_tray)
	_tray.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var shade = Vignette.new()
	_tray.add_child(shade)
	u.full(shade)
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var top = u.row(_tray,16)
	top.set_anchors_preset(Control.PRESET_TOP_WIDE)
	top.offset_top = 23
	top.offset_left = 37
	top.offset_right = -37
	var t = u.label(top,d.format_time(int(f.time)),42,u.GOLD,false)
	t.add_theme_font_override("font",u.roman)
	var title = u.col(top,1)
	var no = int(f.get("chapter",1))
	if f.get("campaign",false):
		u.label(title,_ui("第 %s 章    /    %s", "Chapter %s    /    %s") % [str(no) if Lang.en else "一二三四五六七八"[no-1],f.chronicle.title],16,u.MUTED,false)
	else:
		u.label(title,_ui("全庄园快案", "Full manor") if f.full else _ui("经典快案", "Classic case"),16,u.MUTED,false)
	u.heading(title,_room(d, f.room),24,u.TEXT)
	u.spacer(top)
	var info = u.col(top,2)
	if d.review:
		u.heading(info,_ui("回看    ·    第 %d 步", "Review    ·    Step %d") % int(f.revision),23,u.GOLD)
		u.label(info,_ui("当前是过去的调查记录", "Viewing an earlier record"),16,u.TEXT,false)
		u.btn(top,_ui("回到现在", "Back to present"),d.exit_review,"gold","review:exit")
	else:
		var mode := ""
		if f.mode == "api":
			mode = _ui("联网  ·  余 %d 次", "Online  ·  %d calls left") % int(f.api_remaining) if f.get("api_ready") and f.get("api_remaining",0)>0 else _ui("联网  ·  离线回退", "Offline fallback")
		if not f.lights:
			mode = _ui("主灯已熄", "Lights out") + ("   ·   " + mode if mode else "")
		if mode:
			u.label(info,mode,17,u.GREEN if f.lights else u.RED,false).horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		var status = _ui("本章  %d / %d    ·    选查  %d / %d", "Chapter  %d / %d    ·    Optional  %d / %d") % [f.chronicle.done,f.chronicle.total,f.chronicle.optionalDone,f.chronicle.optionalTotal] if f.get("campaign",false) else _ui("已归档 %d 份材料", "Evidence collected  %d") % f.evidence.size()
		u.label(info,status,17,u.TEXT,false).horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	u.btn(top,_ui("菜单", "Menu"),d.push.bind("pause"),"line","field:pause").tooltip_text = _ui("Esc   暂停与调查指南\n", "Esc   Pause and controls\n") + _ui(CONTROLS, "WASD to walk · Right drag to look · Scroll to zoom · Space to reset · Tab to hide")
	var bottom = u.row(_tray,9)
	bottom.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	bottom.offset_top = -79
	bottom.offset_bottom = -28
	bottom.offset_left = 34
	bottom.offset_right = -34
	u.btn(bottom,_ui("地图", "Map"),d.push.bind("map"),"line","field:map").tooltip_text = _ui("M   查看房间，追踪路线", "M   Rooms and routes")
	u.btn(bottom,_ui("案卷", "Journal"),d.push.bind("journal"),"line","field:journal").tooltip_text = _ui("J   比对材料，写笔记", "J   Compare evidence and take notes")
	u.btn(bottom,_ui("足迹", "History"),d.push.bind("history"),"line","field:history").tooltip_text = _ui("R   回看与分支重查", "R   Review or branch from an earlier step")
	if f.get("campaign",false):
		u.btn(bottom,_ui("线索", "Leads"),d.push.bind("leads"),"line","field:leads").tooltip_text = _ui("L   查看本章调查目标", "L   Chapter objectives")
	_compass = u.btn(bottom,"",_cycle_marks.bind(d),"quiet","field:hotspots")
	_compass.visible = not d.review
	_mark_label()
	u.spacer(bottom)
	var special = f.get("campaign",false) and (f.chronicle.phase in ["task","final","interval","strategy"] or f.chronicle.done == f.chronicle.total)
	_route_controls(d, bottom, special)
	if d.review:
		if f.get("campaign",false) and f.chronicle.task:
			var which = "artifact" if f.chronicle.task.kind == "artifact" else "lab"
			u.btn(bottom,_ui("查看当时谜题", "View puzzle"),d.push.bind(which),"line","review:task")
		elif f.get("campaign",false) and f.chronicle.phase=="final":
			u.btn(bottom,_ui("查看当时陈述", "View statement"),d.push.bind("trial"),"line","review:trial")
		if f.get("campaign",false) and f.chronicle.beats:
			u.btn(bottom,_ui("重温这段对话", "Replay dialogue"),d.play_lines.bind(f.chronicle.beats),"line","review:reread")
		u.btn(bottom,_ui("从此重查", "Branch here"),d.push.bind("history",{"mode":"steps","revision":int(f.revision)}),"gold","review:history")
	elif f.ending:
		u.btn(bottom,_ui("查看结局", "View ending"),d.go.bind("ending" if f.get("campaign",false) else "short_result"),"gold","field:ending")
	else:
		if f.get("campaign",false):
			var phase = f.chronicle.phase
			if phase == "task":
				u.btn(bottom,_ui("继续推理", "Resume puzzle"),d.pick_action.bind("solve"),"gold","field:task")
			elif phase == "final":
				u.btn(bottom,_ui("最后陈述", "Final statement"),d.pick_action.bind("summation"),"gold","field:trial")
			elif phase == "interval":
				u.btn(bottom,_ui("本章回顾", "Chapter recap"),d.pick_action.bind("advance"),"gold","field:interval")
			elif phase == "strategy":
				u.btn(bottom,_ui("九点安排", "Plan for nine"),d.pick_action.bind("strategy"),"gold","field:strategy")
			elif f.chronicle.done == f.chronicle.total:
				u.btn(bottom,_ui("章末推理", "Draw conclusions"),d.pick_action.bind("board"),"gold","field:board")
		var secondary = special or not _next_door.is_empty()
		var actions = u.btn(bottom,_ui("其他行动", "More actions") if secondary else _ui("查看行动", "Actions"),d.push.bind("actions"),"line" if secondary else "gold","field:actions")
		actions.custom_minimum_size.x = 158
		actions.tooltip_text = _ui("F   现场调查与相邻地点", "F   Investigate or move")
	_hint = u.label(_tray,_next_hint(d),18,u.TEXT,false)
	_hint.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_hint.offset_left = -minf(640, _hint.get_minimum_size().x*.5 + 22)
	_hint.offset_right = -_hint.offset_left
	_hint.grow_horizontal = Control.GROW_DIRECTION_BOTH
	_hint.offset_top = -128
	_hint.offset_bottom = -90
	_hint.add_theme_stylebox_override("normal",u.skin(Color("081921d9"),Color("c2a26b82"),8))
	_hint.visible = not _hint.text.is_empty()
	_badge = u.label(_tray,CONTROLS,15,u.MUTED,false)
	_badge.hide()
	_badge.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_badge.offset_left = -500
	_badge.offset_right = 500
	_badge.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_badge.grow_horizontal = Control.GROW_DIRECTION_BOTH
	_badge.offset_top = -26
	_badge.offset_bottom = -4
	_pins = Control.new()
	_tray.add_child(_pins)
	u.full(_pins)
	_pins.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_pins.visible = _marks
	_route_pin = RoutePin.new()
	_route_pin.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_pins.add_child(_route_pin)
	u.full(_route_pin)

func _route_controls(d, bottom, secondary):
	_next_door = ""
	var path = _map.tracking(d)
	if not path:
		return
	var u = d.ui
	var offer = _map.next_offer(d.frame, path)
	if not offer.is_empty():
		_next_door = offer.id
		var text = _ui("下一站 ", "Next · ") + _room(d, path[1])
		if not d.frame.get("campaign",false):
			if path.size() > 2:
				text = _ui("去%s · 先到%s", "%s via %s") % [_room(d, path.back()), _room(d, path[1])]
			if offer.has("minutes"):
				text += _ui(" %d 分钟", " %d min") % int(offer.minutes)
		u.btn(bottom, text, _map.advance_route.bind(d), "line" if secondary else "gold", "field:route").tooltip_text = _ui("G   确认下一站", "G   Confirm next stop")
	else:
		u.label(bottom, _ui("暂缓前往", "On hold · ") + _room(d, path.back()), 17, u.MUTED, false)
	u.btn(bottom, _ui("取消追踪", "Stop tracking"), _map.cancel.bind(d), "line", "field:route_cancel")
	u.spacer(bottom)

func _next_hint(d) -> String:
	var f = d.frame
	if d.review:
		return _ui("回看期间不会改变调查进度", "Reviewing a step preserves your progress.")
	if not f.get("campaign",false):
		return d.quick.wish(f)
	var c = f.chronicle
	if c.task:
		return _ui("待完成    /    ", "In progress    /    ")+str(c.task.title)
	if c.phase == "final":
		return _ui("最后陈述    /    请准备五份依据，再向在场众人说明案情", "Prepare five pieces of evidence for your final statement.")
	if c.phase == "interval":
		return _ui("本章推理已完成，打开本章回顾前往下一章", "Open the chapter recap to continue.")
	if c.phase == "strategy":
		return _ui("九点将至，决定谁来照看商人、谁去保护原账。", "Decide who will guard the merchant and the ledger before nine.")
	var path = _map.tracking(d)
	if path:
		var stops = PackedStringArray()
		for room in path:
			stops.append(_room(d, room))
		return _ui("前往%s    /    还剩 %d 段    ·    %s", "To %s    /    %d stops left    ·    %s") % [_room(d, path.back()), path.size()-1, " → ".join(stops)]
	if c.done == c.total:
		return _ui("本章必查材料已齐，可作出章末推理或继续选查。", "Draw your conclusions or follow optional leads.")
	var target = {}
	for lead in c.leads:
		if not lead.done and not lead.optional:
			if target.is_empty() or lead.room == f.room:
				target = lead
			if lead.room == f.room:
				break
	if target:
		var guide := _ui("打开地图查看路线", "Open the map")
		if target.room == f.room:
			guide = _ui("点选现场标记", "Select a marker") if _marks else _ui("查看行动", "Actions")
		return guide+"    /    "+_room(d, target.room)+"    ·    "+target.name
	return str(c.objective)

func _click(event: InputEvent,d):
	if d.busy or d._changed or d.page!="field":
		return
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		# The actual Control buttons consume their own input. A marker's old
		# layout slot must not intercept floor clicks after it moved or hid.
		var id = d.director.pick(event.position, false)
		if id and not d.review:
			d.pick_action(id)
		else:
			d.director.walk_to(event.position)

func _mark_label():
	_compass.text = (_ui("收起标记", "Hide markers") if _show_doors else _ui("全部标记", "All markers")) if _marks else _ui("显示线索标记", "Show clues")
	_compass.tooltip_text = _ui("切换现场线索、全部出入口或隐藏标记\nH   隐藏或恢复标记", "Cycle through clues, all exits and no markers\nH   Hide or restore markers")

func _cycle_marks(d):
	if _marks and not _show_doors:
		_show_doors = true
		_layout_valid = false
		_mark_label()
	else:
		_show_doors = false
		_toggle_marks(d)

func _toggle_marks(d):
	_marks = not _marks
	_layout_valid = false
	_pins.visible = _marks
	_hint.text = _next_hint(d)
	_mark_label()

func _preview_text(frame:Dictionary,code:String) -> String:
	for option in frame.actions:
		if option.id != code:
			continue
		var suffix := ""
		if not frame.get("campaign",false) and option.get("minutes",0)>0:
			suffix = _ui("    ·    耗时 %d 分钟", "    ·    %d min") % option.minutes
		return _ui("左键查看%s    ·    %s%s", "Click to view %s    ·    %s%s") % [_ui("路线", "Route") if code.begins_with("move:") else _ui("行动", "Action"),ROOMS_EN[code.trim_prefix("move:")] if Lang.en and code.trim_prefix("move:") in ROOMS_EN else option.label,suffix]
	return ""

func _hover(d,dt:float):
	# Recheck stationary pointers as the camera moves, without picking the cast every frame.
	_probe_delay -= dt
	if _probe_delay > 0. and not d.busy and not _conceal:
		return
	_probe_delay = .05
	var code := ""
	var control := _view.get_viewport().gui_get_hovered_control()
	if not d.busy and not _conceal and not Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
		if control == _view:
			code = d.director.pick(_view.get_local_mouse_position(), false)
		elif control is Button and control.get_parent() == _pins and control.is_visible_in_tree():
			code = control.get_meta("action_id","")
	_view.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if code and control == _view else Control.CURSOR_ARROW
	if code == _hover_id:
		return
	_hover_id = code
	var preview := _preview_text(d.frame,code) if code else ""
	_badge.text = preview if preview else CONTROLS
	_badge.visible = not preview.is_empty()
	if preview:
		_badge.add_theme_color_override("font_color",d.ui.GOLD)
	else:
		_badge.add_theme_color_override("font_color",d.ui.MUTED)

func _layout_changed(d, camera: Camera3D) -> bool:
	# Marker anchors follow the public marks, not blink and breathing bones.
	# A stopped camera should not project/sort every exit on every draw.
	var span := Vector2(camera.size, camera.fov)
	var actors := PackedVector3Array()
	for id in d.director.block.tracks:
		actors.append(d.director.block.eyes(id))
	if _layout_valid and _last_projection == camera.global_transform and span == _last_span \
			and _last_viewport == _view.size and actors == _last_actors:
		return false
	_last_projection = camera.global_transform
	_last_span = span
	_last_viewport = _view.size
	_last_actors = actors
	_layout_valid = true
	return true


func tick(d,_dt):
	if d.page=="field" and not d.review and is_instance_valid(_view):
		_hover(d,_dt)

	if d.page!="field" or d.review or _conceal or not _marks or not is_instance_valid(_pins):
		return
	var camera: Camera3D = d.director.camera
	if not _layout_changed(d, camera):
		return
	var w = _view.size.x
	var h = _view.size.y
	var visible = {}
	var occupied = []
	# Project the whole travelling detective (including his case). A door
	# marker used to end up on his legs in the east corridor and on arrival.
	for actor in d.director.block.tracks:
		var eye: Vector3 = d.director.block.eyes(actor)
		if not camera.is_position_behind(eye):
			var pos = camera.unproject_position(eye)
			if actor == "detective":
				var foot := camera.unproject_position(d.director.block.point(actor))
				var radius := clampf(pos.distance_to(foot) * .31, 36., 110.)
				occupied.append(Rect2(pos, Vector2.ZERO).expand(foot).grow_individual(radius, 34., radius, 16.))
			else:
				occupied.append(Rect2(pos-Vector2(28,35),Vector2(56,68)))
	for mark in d.director.hotspots():
		var point: Vector2 = mark.position
		var code: String = mark.id
		if not code or code in visible or point.x<8 or point.x>w-8 or point.y<65 or point.y>h-62:
			continue
		var door = code.begins_with("move:")
		if door and not _show_doors and code != _next_door:
			continue
		var b: Button
		if code in _points:
			b = _points[code]
		else:
			var title = mark.label
			if door:
				title = "›  "+_room(d, code.trim_prefix("move:"))
			else:
				title = "◇  "+title
			var style = "line" if door else "selected"
			if code == _next_door:
				title = _ui("下一站 ", "Next · ") + _room(d, code.trim_prefix("move:"))
				style = "gold"
			b = d.ui.btn(_pins,title,d.pick_action.bind(code),style,"pin:"+code)
			b.set_meta("action_id",code)
			b.add_theme_font_size_override("font_size",16 if door else 17)
			b.custom_minimum_size = Vector2(56,34)
			b.reset_size()
			_points[code] = b
		var half = b.size/2
		var base = point.clamp(Vector2(half.x+18,half.y+112),Vector2(w-half.x-18,h-half.y-141))
		var box = Rect2(base-half,b.size)
		var clean = false
		var shifts = [0,-43,43,-86,86] if door else [0,-43,-86,-129,-172,43,86]
		for dx in [0,-half.x-48.,half.x+48.,-half.x-118.,half.x+118.]:
			box.position.x = base.x-half.x+dx
			if box.position.x < 14 or box.end.x > w-14:
				continue
			for dy in shifts:
				box.position.y = base.y-half.y+dy
				if box.position.y >= 105 and box.end.y < h-132 and not occupied.any(func(other): return box.intersects(other)):
					clean = true
					break
			if clean:
				break
		if clean:
			b.position = box.position.round()
			b.show()
			if code == _next_door:
				_route_pin.mark(box, mark.point)
			visible[code] = true
			occupied.append(box.grow(5))
	_route_pin.visible = not _next_door.is_empty() and visible.has(_next_door)
	for id in _points:
		if not id in visible:
			_points[id].hide()

func key(d,event) -> bool:
	var code = event.keycode if event.keycode else event.physical_keycode
	if d.page != "field":
		return false
	match code:
		KEY_TAB:
			_conceal = not _conceal
			_tray.visible = not _conceal
		KEY_ESCAPE:
			if not _conceal:
				return false
			_conceal = false
			_tray.show()
		KEY_F:
			if not d.review and not d.frame.get("ending"):
				d.push("actions")
		KEY_T:
			if not d.review and not d.frame.get("campaign",false) and not d.frame.get("ending"):
				d.pick_action("wait")
		KEY_R: d.push("history")
		KEY_J: d.push("journal")
		KEY_L:
			if d.frame.get("campaign",false):
				d.push("leads")
		KEY_M: d.push("map")
		KEY_G:
			if _conceal or d.review or not _next_door:
				return false
			if event.ctrl_pressed or event.alt_pressed or event.meta_pressed or event.shift_pressed:
				return false
			_map.advance_route(d)
		KEY_H: _toggle_marks(d)
		KEY_Q: d.director.rotate_camera(-1)
		KEY_E: d.director.rotate_camera(1)
		KEY_SPACE,KEY_HOME: d.director.reset_camera()
		_: return false
	return true

func _actions(d,root):
	var u = d.ui
	var f = d.frame
	var all = u.page(root,_ui("行动清单", "Actions"),_room(d, f.room)+"   /   "+d.format_time(f.time),1390,810)
	var r = u.row(all,24)
	u.expand(r)
	var left = u.box(r,"panel")
	u.expand(left.get_parent())
	left.get_parent().size_flags_stretch_ratio = 1.43
	var right = u.box(r,"ink")
	u.expand(right.get_parent())
	u.heading(left,_ui("现场调查", "Investigate"),24)
	u.heading(right,_ui("相邻地点", "Nearby rooms"),24)
	var items = u.scroll(left)
	var routes = u.scroll(right)
	var path = _map.tracking(d)
	var next_move = _map.next_offer(f, path)
	if path:
		u.label(routes, _ui("追踪中    /    %s    ·    剩余 %d 段", "To %s    ·    %d stops left") % [_room(d, path.back()), path.size()-1], 18, u.GOLD)
	var n = 0
	var m = 0
	for entry in f.actions:
		var title = _room(d,entry.id.trim_prefix("move:")) if Lang.en and entry.id.begins_with("move:") else entry.label
		var style = "line"
		var walk = entry.id.begins_with("move:")
		var host = routes if walk else items
		if walk:
			m += 1
			if entry.id == next_move.get("id"):
				style = "selected"
				title = _ui("下一站    /    ", "Next    /    ") + title
			if not f.get("campaign",false):
				title += _ui("    ·    %d 分钟", "    ·    %d min") % entry.minutes
		else:
			n += 1
			if entry.id in ["board","summation","solve","advance","strategy"]:
				style = "gold"
		var b = u.btn(host,title,d.pick_action.bind(entry.id),style,"action:"+entry.id)
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		if not walk:
			u.label(host,entry.description,17,u.MUTED)
			u.line(host)
	if not n:
		u.label(items,_ui("这里暂时没有可进行的调查。打开地图，选择另一处有线索的房间。", "No actions here. Open the map to find another room with clues."),21)
	if not m:
		u.label(routes,_ui("请先完成当前调查。", "Finish the current investigation first."),20,u.MUTED)
	var foot = u.row(all)
	u.btn(foot,_ui("返回现场", "Back to scene"),d.back,"line","actions:back")
	u.btn(foot,_ui("庄园地图", "Map"),d.push.bind("map"),"line","actions:map")
	if f.get("campaign",false):
		u.btn(foot,_ui("全部线索", "All leads"),d.push.bind("leads"),"line","actions:leads")
	u.spacer(foot)
	u.label(foot,_ui("本章移动不耗费调查时间", "Travel takes no time in this chapter.") if f.get("campaign",false) else _ui("移动与调查会推进案件时钟", "Travel and investigation advance the clock."),17,u.MUTED,false)

func _confirm(d,root):
	var u = d.ui
	var f = d.frame
	var a = d.arg.action
	var walk = a.id.begins_with("move:")
	var v = u.page(root,_room(d,a.id.trim_prefix("move:")) if Lang.en and walk else a.label,d.format_time(f.time)+"    /    "+_room(d, f.room),880,445)
	var card = u.box(v,"paper",23)
	u.expand(card.get_parent())
	var body = u.scroll(card)
	u.heading(body,_ui("路线", "Route") if walk else _ui("调查手记", "Field notes"),21,u.RUST)
	u.label(body,a.description,23,u.INK)
	if walk:
		var path = _map.tracking(d)
		if path and a.id == _map.next_offer(f, path).get("id"):
			var remaining = path.size() - 2
			var note = _ui("本段将抵达目的地。", "This is your last stop.") if not remaining else _ui("本段结束后，距%s还剩 %d 段。", "To %s    ·    Stops after this move    %d") % [_room(d, path.back()), remaining]
			u.label(body, note, 19, u.TEAL)
	if a.id == "board":
		var left = int(f.chronicle.optionalTotal-f.chronicle.optionalDone)
		if left > 0:
			u.label(body,_ui("还有 %d 场选查。完成论证后封存本章，无法返回补查。", "Optional leads left · %d. Finishing the argument closes this chapter permanently.") % left,19,u.RUST)
	var foot = u.row(v)
	u.btn(foot,_ui("返回", "Back"),d.back,"line","confirm:back")
	u.spacer(foot)
	if not walk and f.mode == "api":
		u.label(foot,_ui("本次调查可能发起模型请求", "This action may call the model."),16,u.MUTED,false)
	u.btn(foot,_ui("前往", "Go") if walk else _ui("开始调查", "Investigate"),d.act.bind(a.id),"gold","confirm:go").custom_minimum_size.x = 170
