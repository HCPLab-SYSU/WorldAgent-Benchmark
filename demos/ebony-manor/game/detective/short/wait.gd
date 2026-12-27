extends RefCounted
## The player proposes a deadline. The kernel may end the wait early.
const Brief = preload("res://detective/short/brief.gd")
const Watch = preload("res://detective/short/watch.gd")

var _slider: HSlider
var _when: Label
var _duration: Label
var _warnings: Label
var _commit: Button
var _minus: Button
var _plus: Button
var _watch
var _stops := {}
var _run := ""
var _target := 0


func build(d, root: Control) -> void:
	var u = d.ui
	var f: Dictionary = d.frame
	var start := int(f.time)
	var latest := "%s/%s" % [f.get("run_id", ""), f.revision]
	if latest != _run:
		_target = mini(360, start + 10)
		_run = latest
	var page = u.page(root, "原地等候", "%s    /    案件钟" % d.room_name(f.room), 1160., 704.)
	var body = u.row(page, 24)
	u.expand(body)
	var left = u.box(body, "ink", 18)
	_watch = Watch.new()
	left.add_child(_watch)
	_watch.configure(u.roman, start, 355., true)
	u.spacer(left)
	Brief.center(u.heading(left, "拨动分针", 24))
	Brief.center(u.label(left, "拖动表针或按方向键调整时刻", 17, u.MUTED))
	u.spacer(left)
	var right = u.col(body, 10)
	u.expand(right)
	var ribbon = u.row(right)
	u.label(ribbon, "此刻　%s" % d.format_time(start), 20, u.MUTED, false)
	u.spacer(ribbon)
	_when = u.heading(ribbon, "", 32)
	u.spacer(ribbon)
	_duration = u.label(ribbon, "", 18, u.MUTED, false)
	ribbon.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	for item in ribbon.get_children():
		item.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	var handle = u.row(right)
	_minus = u.btn(handle, "− 1", _increment.bind(-1), "line", "short:minute:-1")
	_slider = HSlider.new()
	_slider.set_meta("qa", "short:until")
	_slider.min_value = start + 1
	_slider.max_value = 360
	_slider.step = 1
	_slider.ticks_on_borders = true
	_slider.tick_count = 2
	_slider.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	_slider.add_theme_stylebox_override("slider", u.skin(u.INK, u.RULE, 4))
	_slider.add_theme_stylebox_override("grabber_area", u.skin(u.TEAL, u.GOLD, 4))
	_slider.add_theme_stylebox_override("grabber_area_highlight", u.skin(u.RULE, u.GOLD, 4))
	_slider.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	handle.add_child(_slider)
	u.expand(_slider, false)
	_plus = u.btn(handle, "＋ 1", _increment.bind(1), "line", "short:minute:1")
	var steps = u.row(right, 8)
	for step in [5, 10, 30, 60]:
		var button = u.btn(steps, "＋ %d 分" % step, _choose_time.bind(start + step), "line", "short:plus:%d" % step)
		button.disabled = start + int(step) > 360
		u.expand(button, false)
	u.line(right)
	var heading = u.label(right, "约定与期限", 18, u.MUTED, false)
	var times = u.row(right, 8)
	_stops = {}
	var goals := {150: "管家交班", 180: "商人约见", 360: "午夜结案"}
	if f.lights and int(f.fuel) > 0:
		var fuel := start + int(f.fuel)
		if fuel < 360 and not goals.has(fuel):
			goals[fuel] = "燃料耗尽"
	var keys = goals.keys()
	keys.sort()
	for minute in keys:
		if minute <= start:
			continue
		var label := "%s　%s" % [d.format_time(minute), goals[minute]]
		var button = u.btn(times, label.replace("　", "\n"), _choose_time.bind(minute), "line", "short:at:%d" % minute)
		button.custom_minimum_size.y = 68
		button.toggle_mode = true
		u.expand(button, false)
		_stops[minute] = button
	heading.visible = not _stops.is_empty()
	u.line(right)
	var notes = u.scroll(right)
	_warnings = u.label(notes, "", 18, u.RED)
	u.label(notes, Brief.status(d), 17, u.TEXT)
	u.label(notes, "等候时，其他人仍会照常行动。若提前结案，等候会中止。", 17, u.MUTED)
	u.line(page)
	var footer = u.row(page)
	u.btn(footer, "取消", d.back, "quiet", "short:back")
	u.spacer(footer)
	_commit = u.btn(footer, "", _submit.bind(d), "gold", "short:commit")
	_commit.custom_minimum_size.x = 194
	_slider.value = clampi(_target, start + 1, 360)
	_watch.adjusted.connect(_choose_time)
	_slider.value_changed.connect(_update.bind(d))
	_update(_slider.value, d)


func _submit(d) -> void:
	if not d.busy and not d.review:
		d.act("wait", {"until": _target})


func _choose_time(value: int) -> void:
	if value != _target:
		_slider.value = value
	elif _stops.has(value):
		_stops[value].set_pressed_no_signal(true)


func _increment(delta: int) -> void:
	_choose_time(_target + delta)


func _update(value: float, d) -> void:
	_target = int(value)
	_when.text = "等到　%s" % d.format_time(_target)
	_duration.text = "经过 %d 分钟" % (_target - int(d.frame.time))
	_minus.disabled = _target <= _slider.min_value
	_plus.disabled = _target >= _slider.max_value
	_commit.text = "等到 %s" % d.format_time(_target)
	_watch.show_time(_target)
	for minute in _stops:
		_stops[minute].set_pressed_no_signal(_target == minute)
	_warnings.text = "\n".join(Brief.warnings(d, _target, d.frame.room, "wait"))
	_warnings.visible = not _warnings.text.is_empty()


func key(event: InputEventKey) -> bool:
	if not is_instance_valid(_slider):
		return false
	match event.keycode:
		KEY_LEFT:
			_increment(-1)
		KEY_RIGHT:
			_increment(1)
		KEY_UP:
			_increment(5)
		KEY_DOWN:
			_increment(-5)
		_:
			return false
	return true
