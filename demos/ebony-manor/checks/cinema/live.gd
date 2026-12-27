extends SceneTree
## 使用正常游戏帧率播放，不调用 seek 或离线制帧。实测需使用隔离测试目录。
const Lang = preload("res://locale/language.gd")
var elapsed := PackedFloat32Array()
var sections := {}
var heard := {}
var seen := {}
var spaces := {}
var failures := PackedStringArray()


func _initialize():
	call_deferred("_watch")


func _isolated() -> bool:
	var base := OS.get_environment("EBONY_WORK").replace("\\", "/").simplify_path().to_lower()
	var roaming := OS.get_environment("APPDATA").replace("\\", "/").simplify_path().to_lower()
	var local := OS.get_environment("LOCALAPPDATA").replace("\\", "/").simplify_path().to_lower()
	var profile := OS.get_user_data_dir().replace("\\", "/").simplify_path().to_lower()
	return not base.is_empty() and roaming == base + "/user" and local == base + "/local" and (
		profile.begins_with(roaming + "/") and not FileAccess.file_exists("user://screening-v1.cfg"))


func _watch():
	if not _isolated() or DisplayServer.get_name() == "headless" or not RenderingServer.is_render_loop_enabled():
		push_error("请使用独立的图形测试目录启动")
		quit(2)
		return
	if not await preload("window.gd").prepare(self):
		quit(2)
		return
	var game = load("res://main/game.tscn").instantiate()
	root.add_child(game)
	game.set_process_input(false)
	while game.screen == "loading":
		await process_frame
	var film = game.feature
	var target: float = film.duration
	if OS.get_environment("EBONY_SECONDS").is_valid_float():
		target = clampf(OS.get_environment("EBONY_SECONDS").to_float(), 1., film.duration)
	if game.screen != "menu" or film.resume_time != 0.:
		push_error("实测需要新的观察档案")
		quit(2)
		return
	game.act("story")
	var start := Time.get_ticks_usec()
	var last := start
	var update := 0.
	var prior_start := -1
	var next_start := 0
	var previous := -1.
	var stalls := 0
	var max_step := 0.
	var spoken := 0
	var voice_due := false
	var last_voice_delay := 0.
	var max_voice_delay := 0.
	var latest_voice := ""
	var peak_vram := 0.
	var music := 0
	while true:
		await process_frame
		var now := Time.get_ticks_usec()
		var step := (now - last) / 1000.
		max_step = maxf(max_step, step)
		if step > 120.:
			stalls += 1
			if stalls <= 32:
				print("LIVE hitch t=%.2f shot=%d ms=%.1f nodes=%d" % [film.seconds, film.index, step, get_node_count()])
		elapsed.append(step)
		last = now
		if game.screen != "story" or not film.picture.rig.lens.current or film.seconds < previous:
			failures.append("场景或时间不连贯")
			break
		# 连续空镜共用 index = -1，以绝对起帧检查每个切点。
		if prior_start != film.cut.start:
			if film.cut.start != next_start:
				failures.append("段落起帧应为 %d，实际为 %d" % [next_start, film.cut.start])
				break
			prior_start = int(film.cut.start)
			next_start = prior_start + int(film.cut.duration)
			if film.index == -1:
				spaces[film.cut.space] = true
			else:
				if film.index != seen.size():
					failures.append("演出序号应为 %d，实际为 %d" % [seen.size(), film.index])
					break
				seen[film.index] = true
			sections[int(film.cut.chapter)] = true
			if film.cut.voice != "":
				spoken += 1
		var voice_start: float = (film.cut.start + film.cut.lead) / film.data.fps
		if film.cut.voice != "" and film.seconds >= voice_start:
			voice_due = true
			if not heard.has(film.index) and is_instance_valid(film.mix._speech) and film.mix._speech.playing:
				# 不能把上一句的尾音或另一种语言的语音计作当前台词。
				var id: String = ("en/" if Lang.english_voice() else "") + film.cut.voice
				var stream = film.mix._library._lines.get("res://cinema/voice/%s.ogg" % id)
				if film.mix._line != id or film.mix._speech.stream != stream or stream == null:
					failures.append("声轨与剪辑不符 " + str(film.cut.id))
					break
				last_voice_delay = (film.seconds - voice_start) * 1000.
				if last_voice_delay > max_voice_delay:
					max_voice_delay = last_voice_delay
					latest_voice = film.cut.id
				heard[film.index] = true
		if is_instance_valid(film.mix._track) and film.mix._track.playing:
			music += 1
		peak_vram = maxf(peak_vram, Performance.get_monitor(Performance.RENDER_VIDEO_MEM_USED))
		if film.seconds >= update:
			var delta := maxf(.001, (now - start) * .000001)
			print("LIVE t=%.2f real=%.2f fps=%.2f shot=%d chapters=%d speech=%d nodes=%d vram=%d" % [
				film.seconds, delta, elapsed.size() / delta, film.index, sections.size(), heard.size(),
				get_node_count(), Performance.get_monitor(Performance.RENDER_VIDEO_MEM_USED) / 1048576])
			update += 30.
		if film.seconds >= target:
			break
		if not film.playing or film.seconds <= previous:
			failures.append("意外停播")
			break
		previous = film.seconds
	var wall := (Time.get_ticks_usec() - start) * .000001
	if target == film.duration and (seen.size() != film.data.cuts.size() or sections.size() != film.data.chapters.size()
			or spaces.size() != film.data.spaces.size() or next_start != film.data.frames
			or heard.size() != spoken or film.playing or not film.ui().end):
		failures.append("未正常播放至片尾")
	if target > 30. and music == 0:
		failures.append("未检测到实际配乐播放")
	if voice_due and heard.is_empty():
		failures.append("未检测到实际配音播放")
	elapsed.sort()
	var report := {"seconds":film.seconds, "wall":wall, "drawn":elapsed.size(), "chapters":sections.size(),
		"cuts":seen.size(), "spaces":spaces.size(), "voice":heard.size(), "fps":elapsed.size() / maxf(.001, wall),
		"p95_ms":elapsed[floori(elapsed.size() * .95)], "p99_ms":elapsed[floori(elapsed.size() * .99)],
		"max_ms":max_step, "over_120ms":stalls, "screen":str(root.size), "ui":str(root.content_scale_size),
		"ui_lang":"en" if Lang.en else "zh", "voice_lang":"en" if Lang.english_voice() else "zh",
		"max_voice_frame_lag_ms":max_voice_delay, "latest_voice":latest_voice, "peak_vram_mib":peak_vram / 1048576.,
		"device":RenderingServer.get_video_adapter_name(), "failures":failures}
	print("EBONY_LIVE ", "PASS " if failures.is_empty() else "FAIL ", JSON.stringify(report))
	film.leave()
	game.set_process(false)
	game.queue_free()
	for n in 6:
		await process_frame
	quit(int(not failures.is_empty()))
