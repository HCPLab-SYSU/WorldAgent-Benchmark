extends SceneTree
## 低速采集保留每一帧模拟和混音，只在两帧渲染之间等待。
var _period_us := 0
var _last_start := 0
var stills_only := "--stills-only" in OS.get_cmdline_user_args()
var logic_only := DisplayServer.get_name() == "headless"


func _initialize():
	if logic_only:
		call_deferred("_fit_viewport")
	var limit := OS.get_environment("EBONY_CAPTURE_RATE").to_int()
	if limit > 0 and not logic_only:
		_period_us = ceili(1000000. / float(limit))
		RenderingServer.viewport_set_measure_render_time(root.get_viewport_rid(), true)
		process_frame.connect(_pace)
	if OS.get_environment("EBONY_VIEWPORT"):
		call_deferred("_window")
	else:
		call_deferred("run")


func _window():
	if not await preload("cinema/window.gd").prepare(self):
		quit(2)
		return
	call_deferred("run")


func _fit_viewport():
	# 窗口初始化会把无头视口重置为 64×64。加载主场景前恢复工程的 16:9 布局。
	root.size = root.content_scale_size


func advance(count := 2):
	for i in count:
		if stills_only or logic_only:
			await process_frame
		else:
			await RenderingServer.frame_post_draw


func photo() -> Image:
	if stills_only:
		RenderingServer.force_draw(true, 1. / 30.)
	return root.get_texture().get_image()


func drain_audio():
	# 固定时间步会迅速走完退出计时。留出真实的时间，供静音设备释放播放流。
	if stills_only or logic_only:
		for i in 4:
			OS.delay_msec(66)
			await process_frame


func _pace():
	# 重镜头按实测绘制时间再次放慢，留出约三倍的间隙。
	var gpu_ms := RenderingServer.viewport_get_measured_render_time_gpu(root.get_viewport_rid())
	var period := maxi(_period_us, ceili(clampf(gpu_ms, 0., 500.) * 4000.))
	var wait := period - (Time.get_ticks_usec() - _last_start)
	if wait > 0:
		OS.delay_usec(wait)
	_last_start = Time.get_ticks_usec()
