extends SceneTree
## 隔离 APPDATA，Godot --headless --audio-driver Dummy --path game --script ../tools/cinema/offline/steps.gd -- <输出.json> --voice=zh
## 逐帧跑正片摄影与混音，不经过渲染器。用实际发声播放器的值记录音量和变调。
const Lang = preload("res://locale/language.gd")

class Recorder:
	extends "res://cinema/mixing/footfalls.gd"
	var events := []
	var frame := 0

	func _play(mix, point: Vector3, distance: float, variation: int) -> void:
		var channel := _channel
		super._play(mix, point, distance, variation)
		if channel == _channel:
			return
		var player: AudioStreamPlayer = mix.get_node("Footfall%d" % channel)
		var path: String = mix._library._beds.find_key(player.stream)
		var clip := path.get_file().get_basename()
		var actor := ""
		for id in _tracks:
			if id.hash() + _tracks[id].count == variation:
				actor = id
				break
		events.append({"frame":frame, "actor":actor, "surface":clip.left(-1),
			"variant":int(clip.right(1)), "pitch":player.pitch_scale, "gain":player.volume_linear,
			"point":[point.x, point.y, point.z], "distance":distance})


func _initialize():
	_run.call_deferred()


func _run():
	var args := OS.get_cmdline_user_args()
	if (args.size() not in [1, 2] or not args[0].ends_with(".json") or FileAccess.file_exists(args[0])
			or (args.size() == 2 and args[1] not in ["--voice=zh", "--voice=en"])
			or DisplayServer.get_name() != "headless" or AudioServer.get_driver_name() != "Dummy"):
		printerr("使用 --headless --audio-driver Dummy，在 -- 后传入新建的 JSON 路径，可附加 --voice=zh 或 --voice=en。")
		quit(2)
		return
	var game = load("res://main/game.tscn").instantiate()
	root.add_child(game)
	while game.screen == "loading":
		await process_frame
	game.set_process(false)
	game.muted = false
	game.volume = 1.
	# 两种配音的句尾不同，脚步音量须使用相应语言的对白闪避。默认中文，不沿用用户设置。
	Lang.audio_mode = 2 if "--voice=en" in args else 1
	var voice := "en" if Lang.english_voice() else "zh"
	var story = game.feature
	var logbook := Recorder.new()
	story.footfalls = logbook
	story.clean = true
	story.voiced = true
	story.begin()
	story.mix._recording = true
	var frames := int(story.data.frames)
	for frame in range(1, frames):
		logbook.frame = frame
		story.seconds = float(frame) / story.FPS
		story._project(false)
		if frame % 120 == 0:
			await process_frame
		if frame % 4500 == 0 or frame == 2430:
			print("脚步进度 ", frame, " / ", frames, "，已录 ", logbook.events.size())
	var result := {"fps":story.FPS, "frames":frames, "events":logbook.events, "voice":voice,
		"cut_sha256":FileAccess.get_sha256("res://cinema/cut.json")}
	story.leave()
	game.queue_free()
	await create_timer(.3).timeout
	var output := FileAccess.open(args[0], FileAccess.WRITE)
	if not output or logbook.events.is_empty():
		printerr("脚步导出失败")
		quit(1)
		return
	output.store_string(JSON.stringify(result, "\t", true, true))
	output.close()
	print("EBONY_STEPS ", logbook.events.size(), " ", voice)
	quit()
