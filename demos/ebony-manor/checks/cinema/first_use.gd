extends SceneTree
## 快速排查材质第一次入镜的长帧。刻意跳时，不代替 live.gd 的完整放映。
const FPS := 30.
const HITCH_MS := 120.


func _initialize():
	call_deferred("_run")


func _run():
	var work := OS.get_environment("EBONY_WORK").replace("\\", "/").simplify_path().to_lower()
	var profile := OS.get_user_data_dir().replace("\\", "/").simplify_path().to_lower()
	if work.is_empty() or not profile.begins_with(work + "/user/") or AudioServer.get_driver_name() != "Dummy" \
			or DisplayServer.get_name() == "headless" or not RenderingServer.is_render_loop_enabled():
		push_error("请用独立用户目录和 Live 图形窗口检查首次取景")
		quit(2)
		return
	if not await preload("window.gd").prepare(self):
		quit(2)
		return
	var app = load("res://main/game.tscn").instantiate()
	root.add_child(app)
	app.set_process_input(false)
	while app.screen == "loading":
		await process_frame
	if app.screen != "menu":
		push_error("请从主菜单进入首次取景检查")
		quit(2)
		return
	app.set_process(false)
	var film = app.feature
	film.clean = true
	film.silent = true
	app.act("story")
	Engine.max_fps = mini(30, Engine.max_fps) if Engine.max_fps > 0 else 30
	var rows: Array = film.data.cuts + film.data.spaces
	rows.sort_custom(func(a, b): return a.start < b.start)
	var peak := 0.
	var gaps := []
	var samples := 0
	var selected := {}
	await RenderingServer.frame_post_draw
	var prior := Time.get_ticks_usec()
	for row in rows:
		var longest := 0.
		# 段首、动作与停留各取一帧。第 17 帧覆盖试杯两层涟漪交叠的瞬间。
		for offset in [0, mini(17, int(row.duration) - 1), floori(row.duration * .72)]:
			await process_frame
			var frame := int(row.start) + int(offset)
			film.seek(frame / FPS)
			if film.cut.start != row.start or not film.picture.rig.lens.current:
				push_error("画面定位错误 %d" % frame)
				quit(1)
				return
			await RenderingServer.frame_post_draw
			var now := Time.get_ticks_usec()
			var step := (now - prior) / 1000.
			peak = maxf(peak, step)
			longest = maxf(longest, step)
			if step > HITCH_MS:
				gaps.append({"frame":frame, "shot":film.index, "ms":step})
			prior = now
			samples += 1
		if film.index in [52, 253, 254]:
			selected[film.index] = longest
	print("EBONY_FIRST_USE ", JSON.stringify({"sections":rows.size(), "samples":samples, "peak_ms":peak,
		"focus_ms":selected, "over_120ms":gaps, "device":RenderingServer.get_video_adapter_name()}))
	film.leave()
	app.queue_free()
	for i in 6:
		await process_frame
	quit()
