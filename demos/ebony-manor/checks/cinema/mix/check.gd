extends SceneTree
## 使用 --headless --audio-driver Dummy --path game --script <本脚本绝对路径>。
const Mix = preload("res://cinema/mix.gd")
var failures: Array[String] = []


func _initialize() -> void:
	call_deferred("_run")


func check(condition: bool, message: String) -> void:
	if not condition:
		failures.append(message)
		push_error(message)


func _sample_line() -> String:
	for file in DirAccess.get_files_at("res://cinema/voice"):
		if file.ends_with(".ogg"):
			var data := FileAccess.get_file_as_bytes("res://cinema/voice/" + file)
			if AudioStreamOggVorbis.load_from_buffer(data).get_length() > 2.0:
				return file.get_basename()
	return ""


func _peak(capture: AudioEffectCapture) -> float:
	var frames := capture.get_buffer(capture.get_frames_available())
	check(not frames.is_empty(), "Dummy 没有输出采样")
	var peak := 0.0
	for sample in frames:
		peak = maxf(peak, maxf(absf(sample.x), absf(sample.y)))
	return peak


func _languages(mix, cue: Dictionary) -> void:
	var bus := AudioServer.get_bus_index(mix._buses[1])
	cue.voiced = true
	cue.voice = "01_001"
	cue.voice_start = 4.
	cue.voice_length = 2.
	cue.seconds = 4.45
	cue.record = false
	cue.door = true
	cue.sfx = ""
	cue.ambience = "hearth"
	mix.sync(cue)
	var original: AudioStream = mix._speech.stream
	check(mix._speech.playing and mix._speech.bus == mix._buses[1] and not mix._surface.playing,
			"门后人声只隔门，不露唱片噪声")
	check(not AudioServer.is_bus_effect_enabled(bus, 0) and not AudioServer.is_bus_effect_enabled(bus, 1)
			and AudioServer.is_bus_effect_enabled(bus, 2), "门板与唱片的频响独立")
	check(mix.get_node("hearth").playing and mix.get_node("hearth").stream.loop
			and mix.get_node("fire").playing and not mix.get_node("steam").playing, "大厅与炉火循环")
	cue.playing = false
	mix.sync(cue)
	cue.voice = "en/01_001"
	mix.sync(cue)
	check(not mix._speech.playing and not mix._surface.playing, "暂停换配音时抢播")
	cue.playing = true
	mix.sync(cue)
	check(mix._speech.playing and mix._speech.stream != original, "英语配音沿用了中文声源")
	await create_timer(.08).timeout
	check(absf(mix._speech.get_playback_position() - .53) < .13, "暂停换语种后没有接续句中位置")
	cue.voice = "01_001"
	mix.sync(cue)
	check(mix._speech.playing and mix._speech.stream == original, "原位切回中文")
	cue.voice_length = .30
	mix.sync(cue)
	check(not mix._speech.playing, "切到较短语句后未按时收声")
	cue.voice = ""
	cue.door = false
	cue.seconds = 42.
	cue.ambience = "steam"
	cue.ambience_base = "blackout"
	mix.sync(cue)
	check(mix.get_node("steam").playing and mix.get_node("steam").stream.loop
			and not mix.get_node("fire").playing and not mix.get_node("hearth").playing, "停电后厨房蒸汽循环")
	var stop_at: Array = mix._arrangement.wind_stop
	cue.ambience = "winter"
	cue.seconds = stop_at[0] / 30.
	mix.sync(cue)
	var wind: float = mix.get_node("wind").volume_linear
	cue.seconds = (stop_at[0] + stop_at[1]) / 60.
	mix.sync(cue)
	check(wind > .01 and absf(mix.get_node("wind").volume_linear - .5 * wind) < .001, "半程风压")
	var film: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	for at in [stop_at[1] / 30., film.frames / film.fps - .1]:
		cue.seconds = at
		mix.sync(cue)
		check(not mix.get_node("wind").playing and not mix.get_node("snow").playing, "此后风雪不再起")
	cue.seconds = (stop_at[0] - 1.) / 30.
	mix.sync(cue)
	check(mix.get_node("wind").playing and mix.get_node("snow").playing, "倒带未恢复风雪")
	var motifs := 0
	for i in mix._props.size():
		var take: Dictionary = mix._props[i]
		if take.name.begins_with("motifs/"):
			cue.seconds = take.start / 30.
			mix.sync(cue)
			check(mix._prop_tracks[i].playing and not mix._prop_tracks[i].stream.loop, "拟音 " + take.name)
			motifs += 1
	check(motifs > 0, "未加载新版拟音表")


func _run() -> void:
	if AudioServer.get_driver_name() != "Dummy":
		push_error("请使用 --audio-driver Dummy")
		quit(1)
		return
	var line := _sample_line()
	if line.is_empty():
		push_error("需要至少一条两秒以上的正式配音")
		quit(1)
		return
	var initial := AudioServer.bus_count
	var gain := AudioServer.get_bus_volume_db(0)
	var capture := AudioEffectCapture.new()
	capture.buffer_length = 1.0
	var slot := AudioServer.get_bus_effect_count(0)
	AudioServer.add_bus_effect(0, capture)
	var mix := Mix.new()
	root.add_child(mix)
	var cue := {
		"seconds": 12., "playing": true, "muted": false, "music": true, "volume": 1.,
		"voice": line, "voice_start": 12., "voice_length": 2., "voiced": true,
		"score": "snow", "score_start": 0., "sfx": "knock", "sfx_start": 12.10,
		"record": false, "seek": false, "ambience": "winter"
	}
	mix.sync(cue)
	check(AudioServer.bus_count == initial + 2, "电影总线与唱片总线")
	check(mix._speech.playing and mix._track.playing, "同步启动对白与配乐")
	var soft := mix._track.volume_linear
	check(soft < .21 and mix._effects.all(func(p): return not p.playing), "对白闪避与提前预告")
	var speaking := mix._speech.volume_linear
	mix.music_level = .35
	mix.voice_level = .75
	mix.sync(cue)
	check(is_equal_approx(mix._track.volume_linear, soft * .35) and
		is_equal_approx(mix._speech.volume_linear, speaking * .75), "配乐和配音音量独立")
	mix.music_level = 1.
	mix.voice_level = 1.
	cue.sfx = ""
	cue.seconds = 12.11
	mix.sync(cue)
	check(mix._effects[0].playing, "单帧预告在跨过起点时触发")
	var playback := mix._effects[0].get_stream_playback()
	cue.sfx = "knock"
	mix.sync(cue)
	check(mix._effects[0].get_stream_playback() == playback and not mix._effects[1].playing, "同帧重放")
	await create_timer(.32).timeout
	var peak := _peak(capture)
	check(peak > .015 and peak < .99, "含对白、配乐、风雪与敲门的混音峰值")
	cue.seconds = 12.32
	cue.playing = false
	mix.sync(cue)
	await create_timer(.10).timeout
	var paused := mix._speech.get_playback_position()
	capture.clear_buffer()
	await create_timer(.13).timeout
	check(_peak(capture) < .00001, "暂停漏音")
	check(absf(mix._speech.get_playback_position() - paused) < .035, "暂停漂移")
	cue.playing = true
	mix.sync(cue)
	await create_timer(.15).timeout
	check(mix._speech.get_playback_position() > paused + .05, "恢复对白")
	check(mix._effects[0].get_stream_playback() == playback, "恢复途中重击")
	playback = null
	cue.seek = true
	cue.seconds = 12.62
	cue.record = true
	mix.sync(cue)
	check(mix._effects.all(func(p): return not p.playing), "跳转补发过期瞬态")
	check(mix._surface.playing and mix._speech.bus == mix._buses[1], "唱片滤波与针噪")
	var bus := AudioServer.get_bus_index(mix._buses[1])
	check(AudioServer.is_bus_effect_enabled(bus, 0) and AudioServer.is_bus_effect_enabled(bus, 1)
			and not AudioServer.is_bus_effect_enabled(bus, 2), "室内唱片被隔门滤波")
	await create_timer(.08).timeout
	check(absf(mix._speech.get_playback_position() - .70) < .13, "句中跳转偏移")
	check(absf(mix._track.get_playback_position() - 12.70) < .13, "乐曲跳转偏移")
	capture.clear_buffer()
	await create_timer(.26).timeout
	var gramophone := _peak(capture)
	check(gramophone > .002 and gramophone < .99, "唱片混音峰值")
	cue.seek = false
	cue.voiced = false
	cue.seconds = 13.
	cue.score = "danger"
	cue.score_start = 13.
	cue.ambience = "engine"
	mix.sync(cue)
	check(not mix._speech.playing and not mix._surface.playing, "关闭配音与唱片噪音")
	check(mix._track.playing and mix._tail.playing, "双轨换曲")
	# 用影片时间模拟 30 fps 录制，主线程运行速度不影响包络。
	mix._recording = true
	for frame in range(1, 50):
		cue.seconds = 13. + frame / 30.
		mix.sync(cue)
		if frame == 22:
			check(mix._tail.volume_linear > .14 and mix._track.volume_linear > .14, "交叉渐变")
			var old := mix._tail.volume_linear
			var now := mix._track.volume_linear
			mix.music_level = .5
			mix.sync(cue)
			check(is_equal_approx(mix._tail.volume_linear, old * .5) and
				is_equal_approx(mix._track.volume_linear, now * .5), "交叉渐变期间双轨同步调节")
			mix.music_level = 1.
	check(not mix._tail.playing and mix._track.volume_linear > soft * 1.7, "对白结束后音乐回升")
	check(mix._rooms[4].playing and mix._rooms[4].volume_linear > .075, "发电机房环境声")
	cue.music = false
	cue.muted = true
	mix.sync(cue)
	check(not mix._track.playing and not mix._tail.playing, "关闭配乐")
	await create_timer(.12).timeout
	capture.clear_buffer()
	await create_timer(.12).timeout
	check(_peak(capture) < .00001, "静音漏音")
	check(AudioServer.get_bus_volume_db(0) == gain and not AudioServer.is_bus_mute(0), "修改了总输出")
	cue.playing = false
	cue.seek = true
	cue.seconds = 175.
	cue.score = "snow"
	cue.score_start = 0.
	cue.sfx_start = 175.
	cue.music = true
	cue.muted = false
	mix.sync(cue)
	check(mix._effects.all(func(p): return not p.playing), "暂停跳转时提前发声")
	cue.playing = true
	mix.sync(cue)
	mix.sync(cue)
	check(mix._effects[0].playing and not mix._effects[1].playing, "落在起点时应只触发一次")
	await create_timer(.08).timeout
	var position := fposmod(175.08, mix._track.stream.get_length())
	check(absf(mix._track.get_playback_position() - position) < .14, "跨循环跳转")
	for score in Mix.SCORES:
		var stream := mix._library.clip("res://cinema/music/%s.ogg" % score, true)
		check(stream != null and stream.loop and stream.get_length() > 60., "缺少配乐 " + score)
	for effect in Mix.SFX:
		var stream := mix._library.clip("res://cinema/music/%s.ogg" % effect)
		check(stream != null and not stream.loop, "缺少音效 " + effect)
	await _languages(mix, cue.duplicate())
	mix.stop()
	mix.stop()
	check(mix.get_child_count() == 0 and AudioServer.bus_count == initial, "停止后残留总线或播放器")
	mix.sync(cue)
	check(mix._track.playing, "重新进入电影")
	mix.free()
	AudioServer.remove_bus_effect(0, slot)
	await create_timer(.26).timeout
	check(AudioServer.bus_count == initial, "销毁后残留总线")
	print("电影音频 | %s | 对白混音峰值 %.4f | 留声机峰值 %.4f | 失败 %d" % [
		line, peak, gramophone, failures.size()
	])
	quit(0 if failures.is_empty() else 1)
