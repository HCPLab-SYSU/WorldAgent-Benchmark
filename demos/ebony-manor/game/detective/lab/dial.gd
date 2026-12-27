extends Control
## Detents belong to this wheel's public legend. The hand snaps to a value
## without depending on render cadence or pointer velocity.
const GOLD = Color("e5bd78")
const DARK = Color("09191f")
const WARM = Color("f4dfbb")
const LINE = Color("95784a")
const BAND = Color("284441")

var wheel: Array
var index := 0
var hand := 0.
var hover := -1
var ui
var _moving := false
var _spin: Tween
signal picked(value: int)


func configure(kit, values: Array, current: int):
	ui = kit
	wheel = values
	index = current
	accessibility_description = str(values[current])
	hand = index * TAU / values.size()
	custom_minimum_size = Vector2(176., 220.)
	focus_mode = Control.FOCUS_ALL
	mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	mouse_exited.connect(func(): hover = -1; queue_redraw())
	focus_entered.connect(queue_redraw)
	focus_exited.connect(queue_redraw)
	focus_exited.connect(_release)


func choose(to: int, animate := true) -> void:
	index = posmod(to, wheel.size())
	accessibility_description = str(wheel[index])
	var angle := index * TAU / wheel.size()
	if _spin and _spin.is_valid():
		_spin.kill()
	if _moving:
		queue_redraw()
		return
	if not animate:
		hand = angle
		queue_redraw()
		return
	_spin = create_tween()
	_spin.tween_method(_set_hand, hand, hand + angle_difference(hand, angle), .17).set_trans(
		Tween.TRANS_CUBIC
	).set_ease(Tween.EASE_OUT)
	queue_redraw()


func _set_hand(value: float):
	hand = value
	queue_redraw()


func _detent(p: Vector2) -> int:
	var rel := p - size * .5
	if rel.length() < 15.:
		return -1
	return posmod(roundi((rel.angle() + PI * .5) * wheel.size() / TAU), wheel.size())


func _release() -> void:
	if not _moving:
		return
	_moving = false
	mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	choose(index)


func _track(p: Vector2, initial := false) -> void:
	var candidate := _detent(p)
	if candidate < 0:
		return
	# Keep the last notch when crossing its midpoint by a few pixels.
	# The needle still tracks the hand; only the latched value drives the case.
	var delta := p - size * .5
	var angle := delta.angle() + PI * .5
	var step := TAU / wheel.size()
	var margin := minf(step * .10, 4. / delta.length())
	if not initial and absf(angle_difference(index * step, angle)) <= step * .5 + margin:
		candidate = index
	if candidate != index:
		picked.emit(candidate)
	hand = angle
	hover = index
	queue_redraw()


func _pick(value: int) -> void:
	var next := posmod(value, wheel.size())
	if next != index:
		picked.emit(next)


func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				if event.position.distance_to(size * .5) > minf(size.x, size.y) * .5:
					return
				grab_focus()
				_moving = true
				mouse_default_cursor_shape = Control.CURSOR_DRAG
				if _spin and _spin.is_valid():
					_spin.kill()
				_track(event.position, true)
			elif _moving:
				_track(event.position)
				_release()
			accept_event()
		elif (event.button_index in [MOUSE_BUTTON_WHEEL_DOWN, MOUSE_BUTTON_WHEEL_UP]
				and event.pressed and has_focus() and not _moving):
			_pick(index + (1 if event.button_index == MOUSE_BUTTON_WHEEL_DOWN else -1))
			accept_event()
	elif event is InputEventMouseMotion:
		if _moving and (event.button_mask & MOUSE_BUTTON_MASK_LEFT):
			_track(event.position)
		else:
			_release()
			hover = _detent(event.position) if event.position.distance_to(size * .5) <= minf(size.x, size.y) * .5 else -1
			queue_redraw()
	elif event is InputEventKey and event.pressed and not _moving:
		match event.keycode:
			KEY_LEFT, KEY_UP: _pick(index - 1)
			KEY_RIGHT, KEY_DOWN: _pick(index + 1)
			KEY_HOME: _pick(0)
			KEY_END: _pick(wheel.size() - 1)
			_: return
		accept_event()


func _draw() -> void:
	if wheel.is_empty() or not ui:
		return
	var c := size * .5
	var r := minf(c.x, c.y) - 8.
	var n := wheel.size()
	if r < 32.:
		return
	var indexed := false
	for x in wheel:
		var w: float = ui.sans.get_string_size(str(x), HORIZONTAL_ALIGNMENT_LEFT, -1, 17).x
		if w > minf(r * .49, TAU * .46 * r / n):
			indexed = true
	draw_circle(c + Vector2(2, 4), r, Color("031014"))
	draw_circle(c, r, Color("6a5439"), true, -1, true)
	draw_circle(c, r * .95, DARK, true, -1, true)
	draw_circle(c, r * .79, BAND, true, -1, true)
	draw_circle(c, r * .755, Color("152a2f"), true, -1, true)
	for factor in [1., .97, .924, .795, .756, .326]:
		draw_arc(c, r * factor, 0, TAU, 120, GOLD if factor in [1., .795] else LINE, 1., true)
	if has_focus():
		draw_arc(c, r + 4., 0, TAU, 120, WARM, 1.4, true)
	if _moving:
		var sector := index * TAU / n - PI * .5
		draw_arc(c, r * .936, sector - PI / n, sector + PI / n, 48, GOLD, 3., true)
		draw_circle(c + Vector2.UP.rotated(hand) * r * .943, 4., WARM, true, -1., true)
	for i in n * 8:
		var dir := Vector2.UP.rotated(i * TAU / (n * 8))
		draw_line(c + dir * (r * .9), c + dir * r * (.806 if i % 8 == 0 else .862),
			GOLD if i % 8 == 0 else LINE, 2. if i % 8 == 0 else 1., true)
	for i in n:
		var angle := i * TAU / n
		var v := Vector2.UP.rotated(angle)
		var center := c + v * r * .554
		var txt := "%02d" % (i + 1) if indexed else str(wheel[i])
		var f: Font = ui.roman if indexed else ui.sans
		var fs := 19 if indexed else 17
		var width := f.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		if i == index or i == hover:
			var rect := Rect2(center - Vector2(width * .5 + 4., 13.), Vector2(width + 8., 26.))
			draw_style_box(ui.skin(GOLD if i == index else BAND, LINE, 0, 5), rect)
		draw_string(f, center + Vector2(-width*.5, f.get_ascent(fs) - f.get_height(fs)*.5),
			txt, HORIZONTAL_ALIGNMENT_LEFT, -1., fs, DARK if i == index else WARM)
	var dir := Vector2.UP.rotated(hand)
	var ortho := dir.orthogonal()
	draw_colored_polygon(PackedVector2Array([c + dir * r * .407, c + ortho*8, c - dir*r*.22, c - ortho*8]), GOLD)
	draw_colored_polygon(PackedVector2Array([c + dir*r*.75, c + dir*r*.88 - ortho*8, c + dir*r*.88 + ortho*8]), WARM)
	draw_circle(c, 13., DARK, true, -1., true)
	draw_circle(c, 10., GOLD, true, -1., true)
	draw_line(c - Vector2(5, 4), c + Vector2(5, 4), LINE, 2., true)
