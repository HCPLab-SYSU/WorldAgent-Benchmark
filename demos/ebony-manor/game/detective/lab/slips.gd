extends VBoxContainer
## Ordered notes and matching cards share native drag-and-drop, mouse-only
## alternatives and keyboard focus. Slots keep their position when reordered.
const Card = preload("res://detective/lab/card.gd")
const THREADS = [Color("f3c681"), Color("8dd8c6"), Color("eca69a"), Color("c6b5ef")]
var ui
var t: Dictionary
var s: Dictionary
var _left := []
var _right := []
var _up := []
var _down := []
var _held := -1
var _side := ""
var _focus := -1
var _drag := {}
signal changed


func setup(kit, task: Dictionary, draft: Dictionary):
	ui = kit
	t = task
	s = draft
	size_flags_vertical = Control.SIZE_EXPAND_FILL
	alignment = BoxContainer.ALIGNMENT_CENTER
	set_process(false)
	add_theme_constant_override("separation", 14)
	if t.kind == "order":
		_order()
	else:
		_pair()
	resized.connect(queue_redraw)
	refresh()


func _order() -> void:
	for i in t.items.size():
		var line = ui.row(self, 9)
		var card = Card.create(line, ui, "%02d" % (i + 1), t.items[s.values[i]],
			_move_mark.bind(i), "", "", 75., 20)
		card.drag_family = "order"
		card.slot = i
		card.moved.connect(_on_drop)
		card.gui_input.connect(_key.bind(i))
		_left.append(card)
		var up = ui.btn(line, "上移", _move.bind(i, i - 1), "line")
		var down = ui.btn(line, "下移", _move.bind(i, i + 1), "line")
		up.disabled = i == 0
		down.disabled = i == t.items.size() - 1
		_up.append(up)
		_down.append(down)


func _key(event: InputEvent, i: int) -> void:
	if not event is InputEventKey or not event.pressed:
		return
	var pos := i
	match event.keycode:
		KEY_UP: pos -= 1
		KEY_DOWN: pos += 1
		KEY_HOME: pos = 0
		KEY_END: pos = t.items.size() - 1
		_: return
	_left[i].accept_event()
	_move(i, clampi(pos, 0, t.items.size() - 1))


func _move_mark(i: int) -> void:
	if _held < 0:
		_held = i
		refresh()
		return
	_move(_held, i)


func _move(i: int, to: int) -> void:
	_held = -1
	var item = s.values.pop_at(i)
	s.values.insert(to, item)
	_left[to].grab_focus()
	changed.emit()


func _pair() -> void:
	for i in t.left.size():
		var row = ui.row(self, 0)
		var first = Card.create(row, ui, String.chr(65 + i), t.left[i],
			_anchor.bind("left", i), "lab:left:%d" % i, "", 96., 20)
		var gap := Control.new()
		gap.custom_minimum_size.x = 154.
		gap.mouse_filter = Control.MOUSE_FILTER_IGNORE
		row.add_child(gap)
		var last = Card.create(row, ui, "·", t.right[i], _anchor.bind("right", i),
			"lab:right:%d" % i, "", 96., 20)
		first.role = "left"
		last.role = "right"
		for card in [first, last]:
			card.slot = i
			card.drag_family = "pair"
			card.moved.connect(_on_drop)
			card.resized.connect(queue_redraw)
			card.mouse_entered.connect(_show_thread.bind(card))
			card.mouse_exited.connect(_clear_thread)
		_left.append(first)
		_right.append(last)


func _show_thread(card) -> void:
	_focus = card.slot if card.role == "left" else s.values.find(card.slot)
	queue_redraw()


func _clear_thread() -> void:
	_focus = -1
	queue_redraw()


func _anchor(side: String, i: int) -> void:
	if _held >= 0 and _side != side:
		if _side == "left":
			_join(_held, i)
		else:
			_join(i, _held)
		return
	var from: int = i if side == "left" else s.values.find(i)
	if from >= 0 and s.values[from] != -1:
		s.values[from] = -1
		_held = -1
		changed.emit()
		return
	_held = -1 if _held == i and _side == side else i
	_side = side
	refresh()


func _join(i: int, j: int):
	var previous: int = s.values.find(j)
	if previous >= 0:
		s.values[previous] = -1
	s.values[i] = j
	_held = -1
	changed.emit()


func _on_drop(from: String, origin: int, _to: String, target: int):
	if t.kind == "order":
		_move(origin, target)
	elif from == "left":
		_join(origin, target)
	else:
		_join(target, origin)


func reset() -> void:
	_held = -1
	_side = ""
	refresh()


func refresh() -> void:
	for i in _left.size():
		if t.kind == "order":
			var id: int = s.values[i]
			_left[i].set_meta("qa", "lab:item:%d" % id)
			_left[i].set_copy(t.items[id])
			_left[i].mark(false, "", _held == i)
			_up[i].set_meta("qa", "lab:up:%d" % id)
			_down[i].set_meta("qa", "lab:down:%d" % id)
		else:
			var m: int = s.values.find(i)
			_left[i].mark(s.values[i] >= 0, "", _side == "left" and _held == i)
			_right[i].mark(m >= 0, String.chr(65 + m) if m >= 0 else "·", _side == "right" and _held == i)
	queue_redraw()


func _pin(i: int, left: bool) -> Vector2:
	var card: Button = _left[i] if left else _right[i]
	var pos: Vector2 = card.position + card.get_parent().position
	return pos + Vector2(card.size.x + 8 if left else -8, card.size.y * .5)


func _notification(what):
	if what == NOTIFICATION_DRAG_BEGIN and t.get("kind") == "pair":
		var data = get_viewport().gui_get_drag_data()
		if data is Dictionary and data.get("family") == "pair":
			_drag = data
			set_process(true)
	elif what == NOTIFICATION_DRAG_END and not _drag.is_empty():
		_drag = {}
		set_process(false)
		queue_redraw()


func _process(_dt):
	# Redraw only during an active drag, not while the player reads a clue.
	queue_redraw()


func _draw():
	if t.get("kind") != "pair" or _left.is_empty():
		return
	for i in _left.size():
		var j: int = s.values[i]
		if j < 0 or i == _focus:
			continue
		_wire(i, j)
	if _focus >= 0 and s.values[_focus] >= 0:
		_wire(_focus, s.values[_focus])
	if not _drag.is_empty():
		var origin := _pin(_drag.slot, _drag.role == "left")
		var tip := get_local_mouse_position()
		# End at the inward edge of the destination card.
		var lo := _pin(0, true).x
		var hi := _pin(0, false).x
		tip.x = clampf(tip.x, lo, hi)
		draw_dashed_line(origin, tip, ui.GOLD, 3., 9.)
		draw_circle(tip, 5., ui.GOLD)
	for i in _left.size():
		for left in [true, false]:
			var p = _pin(i, left)
			var key: int = (i if s.values[i] >= 0 else -1) if left else s.values.find(i)
			draw_circle(p, 7., Color("172024"), true, -1., true)
			draw_circle(p, 5., THREADS[key % THREADS.size()] if key >= 0 else ui.RULE, true, -1., true)
			draw_circle(p - Vector2(1, 1), 1.75, ui.PAPER)


func _wire(i: int, j: int) -> void:
	var a = _pin(i, true)
	var b = _pin(j, false)
	var h := Vector2.RIGHT * 63.
	var curve := PackedVector2Array()
	for k in 33:
		curve.append(a.bezier_interpolate(a + h, b - h, b, k / 32.))
	draw_polyline(curve, Color("09171e"), 9., true)
	draw_polyline(curve, THREADS[i % THREADS.size()], 4. if i == _focus else 2.5, true)
