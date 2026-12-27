extends Button
## A native focusable card with an engraved letter and a lifted paper corner.
## Width is set by the container. A wrapped line can increase only the height.
const INK = Color("1a302f")
const BRONZE = Color("8a5d36")
const HONEY = Color("f3d99b")
const LIGHT = Color("fff4db")
const STITCH = Color("936137")
const BREAKS = TextServer.BREAK_MANDATORY | TextServer.BREAK_WORD_BOUND | TextServer.BREAK_ADAPTIVE

var face: Font
var roman: Font
var number := ""
var copy := ""
var detail := ""
var selected := false
var emphasis := false
var font_size := 20
var floor_height := 62.
var role := ""
var slot := -1
var drag_family := ""
var hovering_drop := false
var photo: Texture2D
var _copy_height := 0.
var _detail_height := 0.
var _drag_arm := false
var _audio: Callable
var _suppress_click := false
signal moved(from: String, origin: int, to: String, target: int)


static func create(parent: Control, u, mark: String, caption: String, action: Callable,
		tag: String, note := "", height := 62., font_px := 20):
	var c = new()
	c.face = u.sans
	c.roman = u.roman
	c.floor_height = height
	c.font_size = font_px
	c.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	c.custom_minimum_size = Vector2(0, height)
	c.set_meta("qa", tag)
	c.flat = true
	c.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	c.focus_mode = Control.FOCUS_ALL
	c.clip_contents = true
	c.number = mark
	c.copy = caption
	c.detail = note
	parent.add_child(c)
	c.resized.connect(c.measure)
	c._audio = u.cue
	c.pressed.connect(c.activate.bind(action))
	c.focus_entered.connect(c.queue_redraw)
	c.focus_exited.connect(c.queue_redraw)
	c.measure()
	c.describe()
	return c


func activate(action: Callable) -> void:
	if not _suppress_click and action.is_valid():
		if _audio.is_valid():
			_audio.call()
		action.call()


func _gui_input(event: InputEvent) -> void:
	if event is InputEventKey or (event is InputEventMouseButton and event.pressed):
		_suppress_click = false


func mark(on: bool, stamp := "", armed := false) -> void:
	selected = on
	emphasis = armed
	if stamp:
		number = stamp
	describe()
	queue_redraw()


func set_copy(caption: String, note := "") -> void:
	copy = caption
	detail = note
	describe()
	measure()
	queue_redraw()


func describe() -> void:
	accessibility_name = (number + "，" if number and number != "·" else "") + copy
	accessibility_description = ("已选。" if selected else "已拿起。" if emphasis else "") + detail


func _indent() -> float:
	return 66. if number else 19.


func measure() -> void:
	if photo:
		return
	var width := size.x - _indent() - 23.
	if width < 48. or face == null:
		return
	_copy_height = face.get_multiline_string_size(
		copy, HORIZONTAL_ALIGNMENT_LEFT, width, font_size, -1, BREAKS
	).y
	_detail_height = 0.
	if detail:
		_detail_height = face.get_multiline_string_size(
			detail, HORIZONTAL_ALIGNMENT_LEFT, width, 17, -1, BREAKS
		).y + 4.
	var h = maxf(floor_height, ceilf(_copy_height + _detail_height + 20.))
	if not is_equal_approx(custom_minimum_size.y, h):
		custom_minimum_size.y = h


func _draw() -> void:
	if face == null or size.x < 25. or size.y < 18.:
		return
	var hot: bool = (is_hovered() or hovering_drop) and not disabled
	var dark := selected or emphasis or _drag_arm
	var fg := LIGHT if dark else INK
	var accent := HONEY if dark else BRONZE
	var paper := Color("ecdbb9")
	if dark:
		paper = Color("27534f") if selected else Color("724637")
	if hot:
		paper = paper.lightened(.09)
	if disabled:
		paper = paper.darkened(.24)
	var body := Rect2(Vector2.ONE, size - Vector2(2, 3))
	draw_rect(Rect2(Vector2(2, 3), size - Vector2(3, 3)), Color("020b1055"))
	draw_rect(body, paper)
	draw_rect(body, HONEY if dark or hot else STITCH, false, 1.3, true)
	var v := size.y * .5
	var fold := Vector2(size.x - 2., 2.)
	draw_colored_polygon(PackedVector2Array([fold, fold + Vector2(-12, 0), fold + Vector2(0, 12)]),
		Color(accent, .45 if dark else .22))
	if photo:
		var aspect := float(photo.get_width()) / photo.get_height()
		var width := minf(size.x - 24., (size.y - 49.) * aspect)
		var r := Rect2(Vector2((size.x - width) * .5, 8.), Vector2(width, width / aspect))
		draw_rect(r, Color("112328"))
		draw_texture_rect(photo, r, false)
		draw_rect(r, accent, false, 1.2)
		draw_string(face, Vector2(0, size.y - 13), copy, HORIZONTAL_ALIGNMENT_CENTER, size.x, font_size, fg)
	else:
		if number:
			var hub := Vector2(31., v)
			draw_arc(hub, 16., 0., TAU, 48, Color(accent, .72), 1., true)
			draw_string(roman, Vector2(9., v + 6.), number, HORIZONTAL_ALIGNMENT_CENTER,
				44., 20, accent)
			draw_line(Vector2(54., 12.), Vector2(54., size.y - 12.), Color(accent, .28))
		var width := size.x - _indent() - 23.
		if width > 48.:
			var top := v - (_copy_height + _detail_height) * .5
			var at := Vector2(_indent(), top + face.get_ascent(font_size))
			draw_multiline_string(face, at, copy, HORIZONTAL_ALIGNMENT_LEFT, width, font_size, -1, fg, BREAKS)
			if detail:
				at.y = top + _copy_height + 4 + face.get_ascent(17)
				draw_multiline_string(face, at, detail, HORIZONTAL_ALIGNMENT_LEFT, width, 17, -1,
					accent, BREAKS)
	if selected or emphasis:
		draw_rect(Rect2(2, 2, 4, size.y - 5), accent)
	if selected and not drag_family and number != "":
		var check := Vector2(size.x - 18., v)
		draw_polyline(PackedVector2Array([check + Vector2(-5, 0), check + Vector2(-1, 4),
			check + Vector2(7, -6)]), HONEY, 2., true)
	if has_focus() or hovering_drop:
		draw_rect(body.grow(-4), Color(accent, .87), false, 1.4, true)


func _get_drag_data(_at_position: Vector2) -> Variant:
	if not drag_family or disabled:
		return null
	_suppress_click = true
	var drag := Label.new()
	drag.add_theme_font_override("font", face)
	drag.add_theme_font_size_override("font_size", 19)
	drag.add_theme_color_override("font_color", HONEY)
	drag.add_theme_color_override("font_outline_color", INK)
	drag.add_theme_constant_override("outline_size", 8)
	drag.text = number + "   " + copy.left(18)
	drag.mouse_filter = Control.MOUSE_FILTER_IGNORE
	set_drag_preview(drag)
	_drag_arm = true
	queue_redraw()
	return {"family": drag_family, "role": role, "slot": slot}


func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	if not data is Dictionary or drag_family.is_empty() or data.get("family") != drag_family:
		return false
	if drag_family == "order":
		return data.slot != slot
	return data.role != role


func _drop_data(_at_position: Vector2, data: Variant) -> void:
	if _can_drop_data(_at_position, data):
		if _audio.is_valid():
			_audio.call()
		moved.emit(data.role, int(data.slot), role, slot)


func _notification(what):
	if what == NOTIFICATION_MOUSE_ENTER and get_viewport().gui_is_dragging():
		hovering_drop = _can_drop_data(Vector2.ZERO, get_viewport().gui_get_drag_data())
		queue_redraw()
	if what == NOTIFICATION_MOUSE_EXIT or what == NOTIFICATION_DRAG_END:
		hovering_drop = false
		queue_redraw()
	if what == NOTIFICATION_DRAG_END and _drag_arm:
		_drag_arm = false
		queue_redraw()
