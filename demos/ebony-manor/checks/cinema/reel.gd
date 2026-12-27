extends SceneTree
## 从真实放映机导出连续的游戏画面。原片帧号作文件名，与离线声轨共享 30 Hz 起点。
## 必须显式指定截取范围 [EBONY_IN, EBONY_OUT_FRAME)，避免意外录制全片。
## 默认同步写盘。设置 EBONY_WRITERS=1 至 4 可让 JPEG 编码与下一帧绘制并行。
var app
var film
var writers: Array[FrameWriter] = []


# 每个线程只持有一帧。两个信号量轮流交接槽位，写完并释放图像后才能复用。
class FrameWriter:
	var thread := Thread.new()
	var idle := Semaphore.new()
	var ready := Semaphore.new()
	var image: Image
	var path: String
	var result := OK

	static func save(frame: Image, target: String) -> Error:
		if FileAccess.file_exists(target):
			push_error("目标已存在 " + target)
			return ERR_ALREADY_EXISTS
		var err := frame.save_jpg(target, .97)
		if err != OK:
			push_error("导出失败 " + target + " " + error_string(err))
		return err

	func run() -> void:
		while true:
			idle.post()
			ready.wait()
			if image == null:
				return
			result = save(image, path)
			image = null

	func submit(frame: Image, target: String) -> Error:
		idle.wait()
		if result != OK:
			idle.post()
			return result
		image = frame
		path = target
		ready.post()
		return OK

	func finish() -> Error:
		idle.wait()
		ready.post() # 空槽通知线程退出。
		thread.wait_to_finish()
		return result


func _finish_writers() -> Error:
	var result := OK
	for writer in writers:
		if writer.finish() != OK:
			result = FAILED
	writers.clear()
	return result


func _finalize():
	# 窗口关闭时也要收回仍在等待或写盘的线程。
	_finish_writers()


func _initialize():
	call_deferred("_extract")


func _extract():
	var out := OS.get_environment("EBONY_WORK")
	var start := OS.get_environment("EBONY_IN")
	var end := OS.get_environment("EBONY_OUT_FRAME")
	var count := OS.get_environment("EBONY_WRITERS")
	if count not in ["", "1", "2", "3", "4"]:
		push_error("EBONY_WRITERS 需为 1 至 4，留空则同步写盘")
		quit(1)
		return
	if out.is_empty() or not start.is_valid_int() or not end.is_valid_int() or (
			start.to_int() < 0 or end.to_int() <= start.to_int() or DirAccess.make_dir_recursive_absolute(out) != OK):
		push_error("请指定导出目录和连续的剧情帧区间")
		quit(1)
		return
	if DisplayServer.get_name() == "headless" or RenderingServer.is_render_loop_enabled():
		push_error("请使用 --disable-render-loop --fixed-fps 30 和图形设备启动")
		quit(1)
		return
	if not await preload("window.gd").prepare(self):
		quit(2)
		return
	var delay := 100
	if OS.get_environment("EBONY_FRAME_DELAY").is_valid_int():
		delay = maxi(0, OS.get_environment("EBONY_FRAME_DELAY").to_int())
	app = load("res://main/game.tscn").instantiate()
	root.add_child(app)
	# 隐藏窗口也会收到鼠标移动。离线逐帧定位不走 advance()，唤出的控制条不会自行消失。
	app.set_process_input(false)
	while app.screen == "loading":
		await process_frame
	app.set_process(false)
	app.flash = 0.
	app.panel.cursor = Vector2(-99., -99.)
	film = app.feature
	film.silent = true
	film.clean = true
	if end.to_int() > int(film.data.frames):
		push_error("超出正片范围")
		quit(1)
		return
	for i in count.to_int():
		var writer := FrameWriter.new()
		if writer.thread.start(writer.run) != OK:
			push_error("无法启动写盘线程")
			_finish_writers()
			quit(1)
			return
		writers.append(writer)
	film.begin(float(start.to_int()) / 30.)
	film.captions = true
	# 保留字幕、题卡和人物立绘，整段都不显示按钮或时间轴。
	var result := OK
	for k in range(start.to_int(), end.to_int()):
		var target := out.path_join("%06d.jpg" % k)
		if FileAccess.file_exists(target):
			push_error("目标已存在 " + target)
			result = ERR_ALREADY_EXISTS
			break
		film.seek(float(k) / 30.)
		# 等待骨架和 UI 更新，只有手动提交画面才消耗实际绘制时间。
		await process_frame
		if k == start.to_int():
			await process_frame
			RenderingServer.force_draw(true, 0.)
			OS.delay_msec(delay)
		if app.screen != "story" or not film.clean or film.panel or film.notes or not film.captions \
				or not film.playing or absf(film.seconds * film.FPS - k) > .001:
			push_error("放映状态或片位意外改变，停止导出第 %d 帧" % k)
			result = FAILED
			break
		RenderingServer.force_draw(true, 1. / 30.)
		var frame := root.get_texture().get_image()
		if frame == null or frame.get_size() != root.size:
			push_error("取帧失败 " + target)
			result = FAILED
			break
		if writers.is_empty():
			result = FrameWriter.save(frame, target)
		else:
			result = writers[(k - start.to_int()) % writers.size()].submit(frame, target)
		if result != OK:
			break
		if k % 150 == 0:
			print("REEL frame=", k, " shot=", film.index, " size=", root.size)
		if delay > 0:
			OS.delay_msec(delay)
	if _finish_writers() != OK:
		result = FAILED
	film.clean = true
	film.leave()
	app.queue_free()
	for n in 4:
		await process_frame
		OS.delay_msec(50)
	if result == OK:
		print("REEL DONE ", start, "-", end, " frames=", end.to_int() - start.to_int())
	quit(0 if result == OK else 1)
