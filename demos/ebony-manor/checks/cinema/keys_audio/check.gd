extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/keys_audio/check.gd
const Mix = preload("res://cinema/mix.gd")
const Hands = preload("res://cinema/episodes/piano_memory.gd")
var errors := []


func _initialize():
	_run.call_deferred()


func _check(ok: bool, label: String):
	if not ok:
		errors.append(label)


func _run():
	if AudioServer.get_driver_name() != "Dummy":
		quit(2)
		return
	var count := AudioServer.bus_count
	var mix := Mix.new()
	root.add_child(mix)
	var film: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	var cut: Dictionary = film.cuts.filter(func(c): return c.id == "07_013").front()
	var keys: Dictionary = mix._arrangement["keys"]
	_check(keys.notes.size() == 3, "未弹的第四音")
	for i in 3:
		var note: Array = keys.notes[i]
		_check(note[1] == cut.start + Hands.ONSETS[i] and note[2] == Hands.HOLD[i], "指尖与琴音 %d" % i)
	var cue := {"playing": true, "seek": true, "muted": false, "music": true,
		"volume": 1., "score": cut.score, "score_start": cut.score_start / Mix.FPS,
		"seconds": (keys.start - 1) / Mix.FPS, "ambience": cut.ambience}
	mix.sync(cue)
	_check(not mix._keys.playing and mix._track.volume_linear < .0001, "落键前留白")
	cue.seek = false
	cue.seconds = keys.start / Mix.FPS
	mix.sync(cue)
	var play := mix._keys.get_stream_playback()
	_check(play != null and not mix._keys.stream.loop, "钢琴起音")
	cue.music = false
	cue.seconds += .03
	mix.sync(cue)
	_check(not mix._track.playing and mix._keys.playing, "关闭配乐时现场声丢失")
	cue.playing = false
	mix.sync(cue)
	_check(mix._keys.stream_paused, "暂停")
	cue.playing = true
	mix.sync(cue)
	_check(play == mix._keys.get_stream_playback(), "恢复时重复起音")
	play = null
	cue.seek = true
	cue.seconds = (keys.start + 1.) / Mix.FPS
	cue.voice = cut.voice
	cue.voice_start = (cut.start + cut.lead) / Mix.FPS
	cue.voice_length = cut.length / Mix.FPS
	mix.sync(cue)
	_check(mix._speech.playing and is_equal_approx(mix._keys.volume_linear, keys.speech_gain), "对白让位")
	var second: float = keys.notes[1][1] + 4.
	cue.seconds = second / Mix.FPS
	mix.sync(cue)
	await create_timer(.09).timeout
	_check(absf(mix._keys.get_playback_position() - (second - keys.start) / Mix.FPS - .09) < .12, "跳至第二音")
	cue.muted = true
	cue.voiced = false
	cue.seconds = (cut.start + cut.duration + 3.) / Mix.FPS
	mix.sync(cue)
	_check(AudioServer.is_bus_mute(AudioServer.get_bus_index(mix._keys.bus)), "总静音")
	_check(not mix._speech.playing and mix._keys.playing, "下一句中的琴声余响")
	cue.muted = false
	cue.music = true
	cue.seconds = (keys.start + keys.frames + 23.) / Mix.FPS
	mix.sync(cue)
	_check(not mix._keys.playing and mix._track.volume_linear < .0001, "末音保持未弹")
	for rest in mix._arrangement.rests:
		var f: Array = rest.frames
		cue.score = rest.score
		cue.score_start = 0.
		for frame in [f[0], (f[0] + f[1]) / 2., f[1], f[2], (f[2] + f[3]) / 2., f[3]]:
			if frame < 0.:
				continue
			cue.seconds = frame / Mix.FPS
			mix.sync(cue)
			var level := .365 if frame in [f[0], f[3]] else (0. if frame in [f[1], f[2]] else .1825)
			_check(absf(mix._track.volume_linear - level) < .0001, "%s %s" % [rest.cue, frame])
	mix.stop()
	_check(AudioServer.bus_count == count and not mix.get_child_count(), "退出后残留播放器或总线")
	mix.free()
	await create_timer(.35).timeout
	print("EBONY_KEYS ", errors)
	quit(int(not errors.is_empty()))
