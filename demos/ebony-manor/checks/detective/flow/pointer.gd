extends RefCounted
## Only the game viewport receives input. No OS mouse movements, OS key events,
## direct signals, or calls into the game controller.

var tree: SceneTree
var error := ""
var pressed := 0
var scrolled := 0
var tags: Array[String] = []
var _last_press := ""


func _init(scene_tree: SceneTree):
	tree = scene_tree


func find(tag: String) -> BaseButton:
	for node in tree.root.find_children("*", "BaseButton", true, false):
		if node.get_meta("qa", "") == tag and node.is_visible_in_tree() and not node.is_queued_for_deletion():
			return node
	return null


func available() -> Array[String]:
	var result: Array[String] = []
	for node in tree.root.find_children("*", "BaseButton", true, false):
		if node.is_visible_in_tree() and node.has_meta("qa"):
			result.append(str(node.get_meta("qa")) + (" (disabled)" if node.disabled else ""))
	return result


func _bring_into_view(button: BaseButton):
	var parent := button.get_parent()
	while parent:
		if parent is ScrollContainer:
			var previous := Vector2i(parent.scroll_horizontal, parent.scroll_vertical)
			parent.ensure_control_visible(button)
			if previous != Vector2i(parent.scroll_horizontal, parent.scroll_vertical):
				scrolled += 1
				await tree.process_frame
				await tree.process_frame
				if not is_instance_valid(button) or not is_instance_valid(parent):
					return
		parent = parent.get_parent()


func _rect(node: Control) -> Rect2:
	return node.get_global_transform_with_canvas() * Rect2(Vector2.ZERO, node.size)


func _visible_rect(button: BaseButton) -> Rect2:
	var area := _rect(button).intersection(tree.root.get_visible_rect())
	var parent := button.get_parent()
	while parent:
		if parent is Control and parent.clip_contents:
			area = area.intersection(_rect(parent))
		parent = parent.get_parent()
	return area


func _observe_press(tag: String):
	_last_press = tag


func _hover(point: Vector2):
	var motion := InputEventMouseMotion.new()
	motion.position = point
	motion.global_position = point
	tree.root.push_input(motion, true)


func _button(point: Vector2, down: bool):
	var e := InputEventMouseButton.new()
	e.button_index = MOUSE_BUTTON_LEFT
	e.button_mask = MOUSE_BUTTON_MASK_LEFT if down else 0
	e.position = point
	e.global_position = point
	e.pressed = down
	tree.root.push_input(e, true)


func click(tag: String) -> bool:
	error = ""
	var button := find(tag)
	if not button:
		error = "No visible button '%s', available %s" % [tag, available()]
		return false
	if button.disabled:
		error = "Button '%s' is disabled" % tag
		return false
	await _bring_into_view(button)
	if not is_instance_valid(button) or not button.is_visible_in_tree():
		error = "Button disappeared while scrolling to " + tag
		return false
	var area := _visible_rect(button)
	if area.size.x < 6.0 or area.size.y < 6.0:
		error = "Clipped button '%s': %s, visible %s" % [tag, _rect(button), area]
		return false
	var point := area.get_center()
	_hover(point)
	var hover := tree.root.gui_get_hovered_control()
	if not hover or (hover != button and not button.is_ancestor_of(hover)):
		error = "Button '%s' is covered at %s by %s" % [
			tag, point, hover.get_path() if hover else "<no hover target>"
		]
		return false
	_last_press = ""
	button.pressed.connect(_observe_press.bind(tag), CONNECT_ONE_SHOT)
	_button(point, true)
	_button(point, false)
	await tree.process_frame
	await tree.process_frame
	if _last_press != tag:
		error = "Viewport mouse press missed '%s' at %s" % [tag, point]
		return false
	pressed += 1
	tags.append(tag)
	return true
