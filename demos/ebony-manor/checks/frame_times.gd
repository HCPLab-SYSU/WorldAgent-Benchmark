extends SceneTree
## Native playability sample. Use frame boundaries rather than a synthetic physics delta.
var instance
var records := []
var report = OS.get_environment("EBONY_WORK")


func _initialize():
	call_deferred("run")


func section(name: String, count := 150, idle := false):
	# 旧包和新版都按活动中的场景取样，静止节能单独统计，避免把主动限帧误报为卡顿。
	var pacing = instance.get("video") if instance else null
	for i in 36:
		if pacing and not idle:
			pacing.activity()
		await RenderingServer.frame_post_draw
	var deltas: Array[float] = []
	var gpu: Array[float] = []
	var submit: Array[float] = []
	var rid := root.get_viewport_rid()
	var last = Time.get_ticks_usec()
	var started = last
	var calls = 0.
	var primitives = 0.
	for i in count:
		if pacing and not idle:
			pacing.activity()
		await RenderingServer.frame_post_draw
		var now = Time.get_ticks_usec()
		deltas.append((now - last) / 1000.)
		gpu.append(RenderingServer.viewport_get_measured_render_time_gpu(rid))
		submit.append(RenderingServer.viewport_get_measured_render_time_cpu(rid))
		calls += root.get_render_info(
			Viewport.RENDER_INFO_TYPE_VISIBLE, Viewport.RENDER_INFO_DRAW_CALLS_IN_FRAME
		)
		primitives += root.get_render_info(
			Viewport.RENDER_INFO_TYPE_VISIBLE, Viewport.RENDER_INFO_PRIMITIVES_IN_FRAME
		)
		last = now
	deltas.sort()
	gpu.sort()
	submit.sort()
	var row = {
		"scene": name,
		"limit": Engine.max_fps,
		"frames": count,
		"fps": snappedf(1000000. * count / (last - started), .1),
		"median_ms": snappedf(deltas[count / 2], .01),
		"render_cpu_ms": snappedf(submit[count / 2], .01),
		"render_gpu_ms": snappedf(gpu[count / 2], .01),
		"p95_ms": snappedf(deltas[floori(.95 * count)], .01),
		"max_ms": snappedf(deltas[-1], .01),
		"visible_draws": roundi(calls / count),
		"triangles": roundi(primitives / count),
		"graphics_MB":
		roundi(RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_VIDEO_MEM_USED) / 1048576.)
	}
	print(row)
	records.append(row)


func run():
	if not await preload("cinema/window.gd").prepare(self):
		quit(2)
		return
	RenderingServer.viewport_set_measure_render_time(root.get_viewport_rid(), true)
	# 空视口与游戏共用相同渲染设备和帧限，便于分辨系统负载波动。
	await section("empty", 96)
	instance = load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	root.add_child(instance)
	instance.set_process_input(false)
	while instance.screen == "loading":
		await process_frame
	var quality = OS.get_environment("EBONY_TEST_PROFILE")
	if not quality:
		quality = "1"
	var cap := OS.get_environment("EBONY_TEST_CAP")
	if cap and instance.get("video"):
		instance.options.choose(instance, "cap/" + cap)
	instance.act("quality/" + quality)
	await section("title")
	instance.act("observe")
	while instance.screen == "loading":
		await process_frame
	instance.act("room/hall")
	instance.act("play")
	await section("hall")
	instance.act("room/all")
	await section("plan")
	instance.act("room/estates")
	await section("snow")
	instance.act("person/writer")
	instance.seek(288600., false)
	await section("tracking", 330)
	instance.act("person/detective")
	instance.act("framing")
	await section("portrait")
	instance.act("wander")
	instance.seek(0.)
	await section("garden_path")
	instance.rig.walk_eye(Vector3(0., 1.6, 6.7), "vestibule")
	await section("doorway")
	instance.act("room/landing")
	await section("gallery")
	instance.act("room/rear")
	await section("rear")
	if instance.get("video"):
		await create_timer(2.1).timeout
		await section("idle", 60, true)
		instance.act("settings")
		await section("settings", 60)
		instance.act("close")
	instance.act("menu")
	instance.act("salon")
	instance.practice.go(Vector2(-3.3, 3.56))
	await section("walk")
	instance.practice.visit("pianist")
	while instance.practice.current == "":
		await RenderingServer.frame_post_draw
	await section("conversation")
	var result = {
		"driver": RenderingServer.get_video_adapter_name(),
		"size": str(root.size),
		"profile": quality,
		"vsync": DisplayServer.window_get_vsync_mode(),
		"samples": records
	}
	var file = FileAccess.open(
		report.path_join("frames-" + str(root.size.x) + "-" + quality + ".json"), FileAccess.WRITE
	)
	file.store_string(JSON.stringify(result, "  "))
	file.close()
	instance.act("quality/1")
	instance.finish()
