extends SceneTree
## 隔离检查。只读公开投影，验证输入、可见性、自由翻转、按键、放大和只读历史。
const Inspector = preload("res://detective/artifact/inspector.gd")
const Kit = preload("res://detective/kit.gd")
const DETAILS = {
	"stand": ["top", "bottom"], "cup": ["top", "bottom"],
	"boot": ["bottom"], "bell": ["bottom", "front"], "key": ["back"],
	"spool": ["front"], "book": ["left"], "handle": ["bottom"]
}
var inspector := Inspector.new()
var ui = Kit.new()
var frame: Dictionary
var review := false
var busy := false
var errors := 0
var current: Control
var buttons := {}
var submitted := {}
var evidence_dir := ""
var all_angles := false


func _initialize():
	call_deferred("_run")


func act(action, payload):
	submitted = {"action": action, "payload": payload}


func play_lines(_lines): pass
func push(_id): pass
func back(): pass


func _check(ok: bool, message: String):
	if not ok:
		push_error(message)
		errors += 1


func _open():
	if is_instance_valid(current):
		current.free()
	current = Control.new()
	root.add_child(current)
	ui.full(current)
	inspector.build(self, current)
	for i in 4:
		await process_frame
	buttons.clear()
	for button in current.find_children("*", "Button", true, false):
		if button.has_meta("qa"):
			buttons[button.get_meta("qa")] = button
		var rect: Rect2 = button.get_global_rect()
		_check(current.get_global_rect().encloses(rect), "Button outside page " + button.text)
	for pane in current.find_children("*", "ScrollContainer", true, false):
		_check(not pane.get_v_scroll_bar().visible, "Task should fit without scrolling")
	_check(is_instance_valid(inspector._scope), "Missing specimen for public task")


func _click(button: Button):
	var click := InputEventMouseButton.new()
	click.position = button.get_global_rect().get_center()
	click.pressed = true
	click.button_index = MOUSE_BUTTON_LEFT
	click.button_mask = MOUSE_BUTTON_MASK_LEFT
	root.push_input(click, true)
	click.pressed = false
	click.button_mask = 0
	root.push_input(click, true)


func _manual(scope):
	var click := InputEventMouseButton.new()
	click.position = scope.get_global_rect().get_center()
	click.pressed = true
	click.button_index = MOUSE_BUTTON_LEFT
	click.button_mask = MOUSE_BUTTON_MASK_LEFT
	root.push_input(click, true)
	var drag := InputEventMouseMotion.new()
	drag.relative = Vector2(25., 28.)
	drag.position = click.position + drag.relative
	drag.button_mask = MOUSE_BUTTON_MASK_LEFT
	var start: Quaternion = scope.body.quaternion
	root.push_input(drag, true)
	click.pressed = false
	click.button_mask = 0
	root.push_input(click, true)
	_check(not scope.body.quaternion.is_equal_approx(start), "Drag did not reach lens")
	click.button_index = MOUSE_BUTTON_WHEEL_UP
	click.pressed = true
	root.push_input(click, true)
	_check(scope.state.scale > 1., "Wheel did not zoom lens")
	click.pressed = false
	root.push_input(click, true)


func _take(key: String):
	if not evidence_dir:
		return
	await RenderingServer.frame_post_draw
	var path := evidence_dir.path_join(key + ".png")
	_check(root.get_texture().get_image().save_png(path) == OK, "Could not save " + key)


func _examine():
	var task: Dictionary = frame.chronicle.task
	var model: String = task.model
	var scope = inspector._scope
	var submit: Button = buttons["artifact:submit"]
	_check(submit.disabled, "Unanswered task should be locked")
	_check(scope.glass.own_world_3d, "Viewport should not share the live world")
	print("Inspect ", model, " at ", scope.size, " in ", current.size)
	await _take(model)
	buttons["artifact:notes"].pressed.emit()
	for side in Inspector.FACES:
		var pose: Button = buttons["artifact:face:" + side]
		pose.pressed.emit()
		scope._process(.4)
		_check(scope.state.face == side and pose.button_pressed, "Missing preset " + side)
		_check(scope.body.quaternion.is_equal_approx(scope.state.rotation), "Rotation not applied")
		var label: String = Inspector.LABELS[Inspector.FACES.find(side)]
		_check(inspector._notes.text.begins_with(label), "No description for " + side)
		if all_angles or side in DETAILS[model]:
			await _take(model + "-" + side)
	buttons["artifact:notes"].pressed.emit()
	var initial_light: Vector3 = scope._key.position
	for index in 3:
		buttons["artifact:light"].pressed.emit()
		_check((initial_light == scope._key.position) == (index == 2), "Light position cycle")
	_manual(scope)
	var event := InputEventKey.new()
	event.pressed = true
	event.keycode = KEY_LEFT
	var original_pose: Quaternion = scope.body.quaternion
	var original_pan: Vector2 = scope.state.pan
	var original_scale: float = scope.state.scale
	var point: Vector2 = scope.size * Vector2(.62, .43)
	var offset: Vector2 = (point - scope.size * .5) * scope.lens.size / scope.size.y
	var focus := InputEventMouseButton.new()
	focus.position = scope.global_position + point
	focus.button_index = MOUSE_BUTTON_LEFT
	focus.shift_pressed = true
	for turn in 2:
		focus.pressed = true
		root.push_input(focus, true)
		focus.pressed = false
		root.push_input(focus, true)
		scope._process(.4)
		if turn == 0:
			_check(scope.state.scale >= 2.4 and scope.state.pan.is_equal_approx(original_pan - offset), "Detail not centered")
			event.shift_pressed = true
			var x: float = scope.state.pan.x
			_check(inspector.key(self, event) and scope.state.pan.x < x, "Keyboard pan failed")
			event.shift_pressed = false
			scope.spin(Vector2(.47, -.12))
	_check(scope.body.quaternion.is_equal_approx(original_pose), "Lost overview angle")
	_check(scope.state.pan.is_equal_approx(original_pan) and scope.state.scale == original_scale, "Lost overview")
	var before: Quaternion = scope.body.quaternion
	_check(inspector.key(self, event), "Keyboard orbit not handled")
	_check(not before.is_equal_approx(scope.body.quaternion), "Orbit did not change")
	buttons["artifact:zoom"].pressed.emit()
	_check(scope.state.scale > 1., "Zoom did not change")
	buttons["artifact:notes"].pressed.emit()
	_check(inspector._notes.text == Inspector.OBSERVATION[model], "Notes unavailable")
	for text in task.hints:
		buttons["artifact:hint"].pressed.emit()
		_check(text in inspector._advice.text, "Missing hint")
	# 任意选择，核对玩家输入是否原样提交。这里不存放任何标准答案。
	var draft := []
	for i in task.questions.size():
		var answer: int = (i + int(frame.chapter)) % 3
		draft.append(answer)
		_click(buttons["artifact:answer:%d:%d" % [i, answer]])
	_check(not submit.disabled, "Complete task locked")
	submitted.clear()
	_click(submit)
	_check(submitted == {"action": "solve", "payload": {"answer": draft}}, "Unexpected payload")
	if model == "handle":
		await _take(model + "-chosen")
	review = true
	await _open()
	_check(not buttons.has("artifact:submit"), "Submit shown during review")
	for key in buttons:
		if key.begins_with("artifact:answer:"):
			_check(buttons[key].disabled, "Review is not read-only")
	review = false
	await _open()
	_check(inspector._draft.answers == draft, "Lost a draft after review")


func _run():
	var args := OS.get_cmdline_user_args()
	if args.size() < 1:
		push_error("Supply the public projection file from project.py")
		quit(1)
		return
	if DisplayServer.get_name() == "headless":
		root.size = root.content_scale_size
	elif args.size() > 1:
		if OS.get_environment("EBONY_VIEWPORT"):
			if not await preload("../../cinema/window.gd").prepare(self):
				quit(1)
				return
		evidence_dir = args[1]
		all_angles = "--all" in args
		DirAccess.make_dir_recursive_absolute(evidence_dir)
	var frames = JSON.parse_string(FileAccess.get_file_as_string(args[0]))
	if not frames is Array or frames.size() != 8:
		push_error("Invalid inspection view sample")
		quit(1)
		return
	for item in frames:
		frame = item
		await _open()
		await _examine()
	current.free()
	await process_frame
	print("Inspection errors: ", errors)
	quit(1 if errors > 0 else 0)

