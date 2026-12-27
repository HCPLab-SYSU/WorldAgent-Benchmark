extends RefCounted
## 保存的是显示器、窗口客户区和全屏方式。游戏从不切换桌面的分辨率。
const MODES := [Window.MODE_WINDOWED, Window.MODE_FULLSCREEN, Window.MODE_EXCLUSIVE_FULLSCREEN]
const SIZES := [Vector2i(800, 450), Vector2i(960, 540), Vector2i(1280, 720), Vector2i(1600, 900),
	Vector2i(1920, 1080), Vector2i(2560, 1440), Vector2i(3200, 1800), Vector2i(3840, 2160)]
const PREVIEW_MS := 12000
var mode := Window.MODE_FULLSCREEN
var last_full := Window.MODE_FULLSCREEN
var monitor := -1
var window_size := Vector2i(1600, 900)
var maximized := false
var previous := {}
var deadline := 0
var _position := Vector2i.ZERO
var _placed := false
var _settle := 0
var _native := false
var _refresh := 60.
var _next_check := 0


func setup(win: Window, args: PackedStringArray):
	# 离屏取景和固定帧录制由采集器设定尺寸，不把测试窗口移到玩家桌面。
	_native = DisplayServer.get_name() != "headless" and OS.get_environment("EBONY_VIEWPORT").is_empty() \
		and Engine.get_write_movie_path().is_empty() and OS.get_environment("EBONY_WORK").is_empty()
	monitor = valid_screen(monitor, win.current_screen if _native else 0)
	if "--windowed" in args:
		mode = Window.MODE_WINDOWED
		maximized = false
		window_size = Vector2i(1280, 720)
		if _native:
			monitor = valid_screen(DisplayServer.get_primary_screen(), win.current_screen)
	if _native:
		_apply(win)
	elif DisplayServer.get_name() != "headless":
		mode = normalize(win.mode)
		window_size = win.size
		monitor = valid_screen(win.current_screen, 0)
	refresh_rate(true)


func refresh_rate(force := false) -> float:
	var now := Time.get_ticks_msec()
	if DisplayServer.get_name() != "headless" and (force or now >= _next_check):
		var hz := DisplayServer.screen_get_refresh_rate(valid_screen(monitor, 0))
		_refresh = hz if hz > 0. else 60.
		_next_check = now + 2000
	return _refresh


static func valid_screen(request: int, fallback: int) -> int:
	var count := maxi(DisplayServer.get_screen_count(), 1)
	return request if request >= 0 and request < count else clampi(fallback, 0, count - 1)


static func normalize(value: int) -> int:
	return value if value in MODES else Window.MODE_WINDOWED


func area() -> Rect2i:
	if DisplayServer.get_name() != "headless":
		var rect := DisplayServer.screen_get_usable_rect(valid_screen(monitor, 0))
		if rect.has_area():
			return rect
	return Rect2i(0, 0, 1920, 1080)


static func fit(size: Vector2i, desktop: Vector2i) -> Vector2i:
	# 保留标题栏、边框和任务栏的空间。小显示器也能看见应用的关闭按钮。
	var limit := (desktop - Vector2i(32, 72)).max(Vector2i(320, 180))
	var wanted := size.max(Vector2i(800, 450))
	var factor := minf(1., minf(float(limit.x) / wanted.x, float(limit.y) / wanted.y))
	return Vector2i(Vector2(wanted) * factor).min(limit)


func sizes() -> Array[Vector2i]:
	var list: Array[Vector2i] = []
	var desk := area().size
	for item: Vector2i in SIZES:
		if fit(item, desk) == item:
			list.append(item)
	var largest := fit(Vector2i(7680, 4320), desk)
	if not list.has(largest):
		list.append(largest)
	return list


func neighbor(current: Vector2i, direction: int) -> Vector2i:
	var list := sizes()
	if direction < 0:
		list.reverse()
	for item in list:
		if (item.x - current.x) * direction > 0 or (item.x == current.x and (item.y - current.y) * direction > 0):
			return item
	return current


func snapshot() -> Dictionary:
	return {"mode":mode, "last_full":last_full, "monitor":monitor, "size":window_size,
		"maximized":maximized, "position":_position, "placed":_placed}


func _restore(data: Dictionary):
	mode = data.mode
	last_full = data.last_full
	monitor = valid_screen(data.monitor, 0)
	window_size = data.size
	maximized = data.maximized
	_position = data.position
	_placed = data.placed


func _apply(win: Window):
	if not _native:
		return
	monitor = valid_screen(monitor, win.current_screen)
	refresh_rate(true)
	var desk := area()
	_settle = 4
	if mode == Window.MODE_WINDOWED or win.current_screen != monitor:
		win.mode = Window.MODE_WINDOWED
		win.current_screen = monitor
		win.min_size = Vector2i(800, 450).min(fit(Vector2i(800, 450), desk.size))
		window_size = fit(window_size, desk.size)
		win.size = window_size
		var target := _position if _placed else desk.get_center() - window_size / 2
		var top_left := desk.position + Vector2i(10, 40)
		win.position = target.clamp(top_left, (desk.end - window_size - Vector2i(10, 12)).max(top_left))
	if mode == Window.MODE_WINDOWED:
		if maximized:
			win.mode = Window.MODE_MAXIMIZED
	else:
		win.mode = mode as Window.Mode


func observe(win: Window) -> bool:
	if not _native or win.mode == Window.MODE_MINIMIZED:
		return false
	if _settle > 0:
		_settle -= 1
		if _settle:
			return false
	var was := mode
	var screen := win.current_screen
	var actual := normalize(win.mode)
	var changed := monitor != screen or mode != actual
	monitor = screen
	if changed:
		refresh_rate(true)
	mode = actual as Window.Mode
	if mode != Window.MODE_WINDOWED:
		last_full = mode
		return changed
	if was != mode:
		_placed = false
	var large := win.mode == Window.MODE_MAXIMIZED
	changed = changed or large != maximized
	maximized = large
	if not large and win.size.x > 0 and win.size.y > 0:
		changed = changed or window_size != win.size
		window_size = win.size
		_position = win.position
		_placed = true
	return changed


func switch(win: Window, next_mode: int, next_size: Vector2i, next_monitor: int, preview: bool, resize := false):
	if not previous.is_empty() or next_mode not in MODES:
		return
	observe(win)
	var before := snapshot()
	if next_monitor != monitor or window_size != next_size or resize:
		_placed = false
		maximized = false
	mode = next_mode as Window.Mode
	if mode != Window.MODE_WINDOWED:
		last_full = mode
	monitor = valid_screen(next_monitor, monitor)
	window_size = fit(next_size, area().size)
	if snapshot() == before:
		return
	if preview:
		previous = before
		deadline = Time.get_ticks_msec() + PREVIEW_MS
	_apply(win)


func decide(win: Window, keep: bool):
	if previous.is_empty():
		return
	if keep:
		observe(win)
	else:
		_restore(previous)
		_apply(win)
	previous = {}
	deadline = 0


func remaining_ms() -> int:
	return maxi(0, deadline - Time.get_ticks_msec())
