extends Button
## A long campaign has hundreds of checkpoints. Keep each entry a single
## focusable button instead of instantiating a layout subtree per checkpoint.

var primary: String
var secondary: String
var face: Font
var chosen := false
var normal: StyleBoxFlat
var active: StyleBoxFlat
var hover: StyleBoxFlat
var on_choose: Callable
var paint := true


func setup(d, column: Control, tag: String, top: String, bottom: String, action: Callable):
	var u = d.ui
	face = u.sans
	if not column.has_meta("entry_styles"):
		var selected = u.skin(Color("21484b"), Color(u.GOLD,.84), 0, 4)
		selected.border_width_left = 4
		column.set_meta("entry_styles", [
			u.skin(Color("11232c"), Color(u.RULE,.3), 0, 4), selected,
			u.skin(Color("265052"), u.GOLD, 0, 4)])
	var styles = column.get_meta("entry_styles")
	normal = styles[0]
	active = styles[1]
	hover = styles[2]
	flat = true
	clip_text = true
	custom_minimum_size.y = 70.
	size_flags_horizontal = Control.SIZE_EXPAND_FILL
	mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	if u.cue.is_valid():
		pressed.connect(u.cue)
	pressed.connect(_activate)
	assign(tag, top, bottom, action)


func _activate():
	if on_choose.is_valid():
		on_choose.call()


func assign(tag: String, top: String, bottom: String, action: Callable):
	primary = top
	secondary = bottom
	chosen = false
	on_choose = action
	tooltip_text = primary + "\n" + secondary
	accessibility_name = primary
	accessibility_description = secondary
	set_meta("qa", tag)
	queue_redraw()


func set_paint(value: bool):
	if paint != value:
		paint = value
		queue_redraw()


func select_entry(value: bool):
	if chosen != value:
		chosen = value
		queue_redraw()


func _draw():
	if face == null or not paint:
		return
	var style = hover if is_hovered() or has_focus() else (active if chosen else normal)
	draw_style_box(style, Rect2(Vector2.ZERO, size))
	var top = (size.y-face.get_height(20)-face.get_height(16)-2.)*.5
	draw_string(face, Vector2(16, roundf(top+face.get_ascent(20))), primary,
		HORIZONTAL_ALIGNMENT_LEFT, size.x-28., 20, Color("f2ecdc"))
	var bottom = top + face.get_height(20) + 2. + face.get_ascent(16)
	draw_string(face, Vector2(16, roundf(bottom)), secondary,
		HORIZONTAL_ALIGNMENT_LEFT, size.x-28., 16, Color("b2c5c4"))
