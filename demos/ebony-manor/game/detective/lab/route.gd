extends Control
## A plan drawn exclusively from public connectivity. Choose the ring order
## with fewer confusing crossings, without consulting the hidden path.
const GOLD = Color("ebc789")
const LINE = Color("79958c")
const HINT = Color("8fdeb9")
const BG = Color("11242a")
const DARK = Color("06141a")
var ui
var t: Dictionary
var path: Array
var _ring := []
var _pins := []
var _back: Button
var _text: Label
signal changed


func setup(parent: Control, kit, task: Dictionary, selections: Array) -> void:
	t = task
	ui = kit
	path = selections
	_ring = _arrange()
	parent.add_child(self)
	custom_minimum_size = Vector2(680, 342)
	ui.expand(self)
	resized.connect(_layout)
	for i in t.places.size():
		var stop := Button.new()
		add_child(stop)
		stop.clip_text = true
		stop.focus_mode = Control.FOCUS_ALL
		stop.set_meta("qa", "lab:place:%d" % i)
		stop.add_theme_font_override("font", ui.sans)
		stop.add_theme_font_size_override("font_size", 18)
		stop.add_theme_stylebox_override("focus", ui.skin(Color.TRANSPARENT, GOLD, 1, 4))
		stop.pressed.connect(_choose.bind(i))
		if ui.cue.is_valid():
			stop.pressed.connect(ui.cue)
		_pins.append(stop)
	var foot = ui.row(parent)
	_text = ui.label(foot, "", 18, GOLD)
	_text.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_back = ui.btn(foot, "撤回一步", _undo, "line", "lab:undo")
	_layout()
	refresh()


func _score(order: Array) -> float:
	var spans = []
	var total := 0.
	for edge in t.edges:
		var i := order.find(int(edge[0]))
		var j := order.find(int(edge[1]))
		var a := mini(i, j)
		var b := maxi(i, j)
		total += mini(b-a, order.size()+a-b)
		for pair in spans:
			if (pair.x < a and a < pair.y and pair.y < b) or (a < pair.x and pair.x < b and b < pair.y):
				total += order.size() * 2
		spans.append(Vector2i(a, b))
	var end := order.find(int(t.end))
	return total + absf(end - order.size() * .5) * .7


func _arrange() -> Array:
	var order := range(t.places.size())
	order.erase(int(t.start))
	order.push_front(int(t.start))
	var best := _score(order)
	for _pass in 3:
		for i in range(1, order.size() - 1):
			for j in range(i + 1, order.size()):
				var candidate := order.duplicate()
				candidate[i] = order[j]
				candidate[j] = order[i]
				var score := _score(candidate)
				if score < best:
					order = candidate
					best = score
	return order


func _layout():
	if _pins.is_empty():
		return
	var extent := size * .5 - Vector2(98., 52.)
	for i in _ring.size():
		var pin: Button = _pins[_ring[i]]
		var angle := i * TAU / _ring.size()
		var pos := size * .5 + Vector2(-cos(angle), -sin(angle)) * extent
		pin.size = Vector2(154., 52.)
		pin.position = (pos - pin.size * .5).round()
	queue_redraw()


func _point(i: int) -> Vector2:
	return _pins[i].get_rect().get_center()


func _joins(a: int, b: int) -> bool:
	for e in t.edges:
		if (a == int(e[0]) and b == int(e[1])) or (a == int(e[1]) and b == int(e[0])):
			return true
	return false


func _available(id: int) -> bool:
	if path.is_empty():
		return id == int(t.start)
	return id not in path and path.back() != int(t.end) and _joins(path.back(), id)


func _undo() -> void:
	if not path.is_empty():
		path.pop_back()
		changed.emit()


func _choose(id: int) -> void:
	if id in path:
		path.resize(path.find(id) + 1)
	elif _available(id):
		path.append(id)
	changed.emit()


func refresh() -> void:
	var trail := PackedStringArray()
	for i in path:
		trail.append(t.places[i])
	_text.text = ("起点　%s　　　终点　%s" % [t.places[int(t.start)], t.places[int(t.end)]]
		if path.is_empty() else "　›　".join(trail))
	_back.disabled = path.is_empty()
	for i in _pins.size():
		var pin: Button = _pins[i]
		var used := i in path
		var valid := _available(i)
		pin.disabled = not used and not valid
		pin.mouse_default_cursor_shape = Control.CURSOR_ARROW if pin.disabled else Control.CURSOR_POINTING_HAND
		var prefix := ""
		if i == int(t.start):
			prefix = "起"
		elif i == int(t.end):
			prefix = "终"
		if used:
			prefix = "%02d" % (path.find(i) + 1)
		pin.text = (prefix + "  " if prefix else "") + str(t.places[i])
		var base = GOLD if used else ui.TEAL
		var ink = ui.INK if used else ui.TEXT
		pin.add_theme_stylebox_override("normal", ui.skin(base, GOLD if used else HINT, 2, 6))
		pin.add_theme_stylebox_override("hover", ui.skin(GOLD if used else Color("387565"), GOLD, 2, 6))
		pin.add_theme_stylebox_override("disabled", ui.skin(Color("152d36"), Color("44635d"), 2, 6))
		pin.add_theme_color_override("font_disabled_color", ui.MUTED)
		pin.add_theme_color_override("font_color", ink)
		pin.add_theme_color_override("font_hover_color", ink)
	queue_redraw()


func _draw() -> void:
	if _pins.is_empty():
		return
	draw_rect(Rect2(Vector2.ZERO, size), BG)
	for x in range(12, int(size.x), 24):
		for y in range(12, int(size.y), 24):
			draw_circle(Vector2(x, y), .85, Color("31484a"))
	for edge in t.edges:
		var a := int(edge[0])
		var b := int(edge[1])
		var next: bool = not path.is_empty() and (
			(a == path.back() and _available(b)) or (b == path.back() and _available(a)))
		draw_dashed_line(_point(a), _point(b), HINT if next else LINE, 2.25 if next else 1.6, 9.)
	for i in range(1, path.size()):
		var a := _point(path[i-1])
		var b := _point(path[i])
		draw_line(a, b, DARK, 9., true)
		draw_line(a, b, GOLD, 3., true)
		var mid := a.lerp(b, .5)
		var dir := a.direction_to(b)
		var org := mid - dir * 8.
		draw_colored_polygon(PackedVector2Array([org + dir.orthogonal()*6., mid + dir*8.,
			org - dir.orthogonal()*6.]), GOLD)
