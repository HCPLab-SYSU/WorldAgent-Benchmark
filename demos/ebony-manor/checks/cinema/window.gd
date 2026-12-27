extends RefCounted
## 只给实机检查使用。部分 Windows 显示器会在初始化时重新应用工程的全屏模式。
## 用较小的 --resolution 1600x900 初始化，在窗口化完成后按 EBONY_VIEWPORT 设定输出。
static func prepare(tree: SceneTree) -> bool:
	var requested := OS.get_environment("EBONY_VIEWPORT")
	if requested.is_empty():
		return true
	var parts := requested.split("x")
	if parts.size() != 2 or not parts[0].is_valid_int() or not parts[1].is_valid_int():
		push_error("EBONY_VIEWPORT 需使用 2560x1440 这样的尺寸")
		return false
	var size := Vector2i(int(parts[0]), int(parts[1]))
	if size.x < 1 or size.y < 1 or DisplayServer.get_name() == "headless":
		push_error("请使用图形窗口和有效尺寸")
		return false
	var window := tree.root
	var corner := Vector2i(-4200, -3000)
	for screen in DisplayServer.get_screen_count():
		corner = corner.min(DisplayServer.screen_get_position(screen) - size - Vector2i(128, 128))
	await tree.process_frame
	await tree.process_frame
	window.mode = Window.MODE_WINDOWED
	window.position = corner
	await tree.process_frame
	window.size = size
	window.position = corner
	await tree.process_frame
	if window.size != size or window.mode != Window.MODE_WINDOWED:
		push_error("无法设置取景窗口，实际 %s，模式 %d" % [window.size, window.mode])
		return false
	var view := Rect2i(window.position, window.size)
	for screen in DisplayServer.get_screen_count():
		if view.intersects(Rect2i(DisplayServer.screen_get_position(screen), DisplayServer.screen_get_size(screen))):
			push_error("测试窗口与显示器相交，取消采集")
			return false
	print("EBONY_VIEWPORT ", window.size, " offscreen ", window.position)
	return true
