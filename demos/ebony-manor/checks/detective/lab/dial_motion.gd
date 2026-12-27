extends SceneTree
const Dial = preload("res://detective/lab/dial.gd")
var dial := Dial.new()
var clicks: Array[int] = []
var failed := false


func _initialize():
	call_deferred("_exercise")


func check(ok: bool, label: String):
	if not ok:
		failed = true
		printerr(label)


func point(degrees: float) -> Vector2:
	return dial.size * .5 + Vector2.UP.rotated(deg_to_rad(degrees)) * 100.


func button(degrees: float, pressed: bool):
	var e := InputEventMouseButton.new()
	e.button_index = MOUSE_BUTTON_LEFT
	e.position = point(degrees)
	e.pressed = pressed
	dial._gui_input(e)


func drag(degrees: float):
	var e := InputEventMouseMotion.new()
	e.button_mask = MOUSE_BUTTON_MASK_LEFT
	e.position = point(degrees)
	dial._gui_input(e)


func key(code: Key):
	var e := InputEventKey.new()
	e.keycode = code
	e.pressed = true
	dial._gui_input(e)


func _exercise():
	root.add_child(dial)
	dial.size = Vector2(240, 240)
	dial.configure(null, ["A", "B", "C", "D"], 0)
	dial.picked.connect(func(value): clicks.append(value); dial.choose(value))
	button(0, true)
	for angle in [44, 46, 44, 46]:
		drag(angle)
	check(clicks.is_empty(), "boundary chatter")
	check(absf(dial.hand - deg_to_rad(46)) < .001, "continuous tracking")
	drag(52)
	drag(44)
	button(44, false)
	check(clicks == [1], "ratchet release")
	await create_timer(.28).timeout
	check(absf(angle_difference(dial.hand, PI * .5)) < .001, "snap")
	key(KEY_END)
	check(dial.index == 3, "end")
	key(KEY_RIGHT)
	check(dial.index == 0, "wrap")
	key(KEY_LEFT)
	key(KEY_HOME)
	check(dial.index == 0, "home")
	button(270, true)
	drag(357)
	dial.release_focus()
	check(dial.index == 0 and not dial._moving, "focus release")
	print("DIAL_MOTION failed=",failed)
	quit(int(failed))
