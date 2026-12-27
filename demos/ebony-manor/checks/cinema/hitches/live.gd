extends SceneTree
## 在发行包中按原片速度单独重走三处异常。表内区分主线程工作与整帧时长。
## detail.json 每行依次为轮次、目标段、帧号、实际段、片位、帧间隔、主循环、额外存档、
## 提交、GPU、各类管线累计编译数和当前语音。片位用秒，其余时间用毫秒。
const RATE := 30.
const TARGETS := {55: 123, 304: 36, 329: 10}
var rows := []
var game
var film
var out := OS.get_environment("EBONY_WORK")


func _initialize():
	call_deferred("_run")


func _counters() -> Array:
	var a := []
	for kind in [RenderingServer.RENDERING_INFO_PIPELINE_COMPILATIONS_CANVAS,
			RenderingServer.RENDERING_INFO_PIPELINE_COMPILATIONS_MESH,
			RenderingServer.RENDERING_INFO_PIPELINE_COMPILATIONS_SURFACE,
			RenderingServer.RENDERING_INFO_PIPELINE_COMPILATIONS_DRAW,
			RenderingServer.RENDERING_INFO_PIPELINE_COMPILATIONS_SPECIALIZATION]:
		a.append(RenderingServer.get_rendering_info(kind))
	return a


func _run():
	var base := out.replace("\\", "/").simplify_path().to_lower()
	var user := OS.get_user_data_dir().replace("\\", "/").simplify_path().to_lower()
	if not base or not user.begins_with(base + "/user/") or FileAccess.file_exists("user://screening-v1.cfg") \
			or FileAccess.file_exists("user://display.ini") or not RenderingServer.is_render_loop_enabled() \
			or AudioServer.get_driver_name() != "Dummy" or not OS.get_environment("EBONY_VIEWPORT"):
		push_error("请用 Live 模式和新的隔离用户目录运行")
		quit(2)
		return
	if not await preload("../window.gd").prepare(self):
		quit(2)
		return
	RenderingServer.viewport_set_measure_render_time(root.get_viewport_rid(), true)
	game = load("res://main/game.tscn").instantiate()
	root.add_child(game)
	game.set_process_input(false)
	while game.screen == "loading":
		await process_frame
	game.set_process(false)
	game.act("story")
	film = game.feature
	var rid := root.get_viewport_rid()
	var failures := 0
	for pass_id in 5:
		for shot in TARGETS:
			var cut: Dictionary = film.data.cuts[shot]
			var offset: int = TARGETS[shot]
			var prior := 160 if shot == 55 else 100
			var target := int(cut.start) + offset
			var start := target - prior
			var begin := start / RATE
			film.playing = true
			film.seek(begin)
			film._last_save = begin
			await RenderingServer.frame_post_draw
			var before := Time.get_ticks_usec()
			var peak := 0.
			var missed := 0
			var count := 0
			var cpu_max := 0.
			var save_max := 0.
			for i in range(1, 261):
				await process_frame
				var t0 := Time.get_ticks_usec()
				game._process(1. / RATE)
				var t1 := Time.get_ticks_usec()
				var save := 0.
				# 额外两次叠加保存，使用隔离的临时档案，计时独立。
				if i == prior and pass_id in [2, 4]:
					film.save()
					save = (Time.get_ticks_usec() - t1) / 1000.
				await RenderingServer.frame_post_draw
				var end := Time.get_ticks_usec()
				var step := (end - before) / 1000.
				before = end
				var cpu := (t1 - t0) / 1000.
				cpu_max = maxf(cpu_max, cpu)
				save_max = maxf(save_max, save)
				peak = maxf(peak, step)
				if step > 120.:
					missed += 1
				if i == prior and film.index != shot:
					failures += 1
				rows.append([pass_id, shot, start + i, film.index, film.seconds, step, cpu, save,
					RenderingServer.viewport_get_measured_render_time_cpu(rid),
					RenderingServer.viewport_get_measured_render_time_gpu(rid), _counters(), film.mix._line])
				count += 1
			print("INTERVAL run=%d shot=%d count=%d peak=%.2f cpu_max=%.2f save_max=%.2f hitches=%d"
				% [pass_id, shot, count, peak, cpu_max, save_max, missed])
	var fd := FileAccess.open(out.path_join("detail.json"),FileAccess.WRITE)
	fd.store_string(JSON.stringify(rows))
	fd.close()
	print("CLIP_RUN count=", rows.size(), " failures=", failures)
	if failures:
		push_error("Did not reach shot")
	game.finish()
