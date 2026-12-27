extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/props_audio/check.gd
const Mix = preload("res://cinema/mix.gd")
const Shears = preload("res://cinema/episodes/paper/shears.gd")
const Retirement = preload("res://cinema/episodes/retirement.gd")
const Visitor = preload("res://cinema/episodes/visitor.gd")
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
	var before := AudioServer.bus_count
	var mix := Mix.new()
	root.add_child(mix)
	var film: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	var cut: Dictionary = film.cuts[193]
	var names := mix._props.map(func(t): return t.name)
	var paper: Dictionary = mix._props[names.find("paper_cut")]
	var latch: Dictionary = mix._props[names.find("latch")]
	var visitor: Dictionary = mix._props[names.find("visitor")]
	var call: Dictionary = film.cuts[392]
	_check(visitor.name == "visitor" and visitor.knocks.size() == Visitor.KNOCKS.size(), "来客拟音")
	for i in Visitor.KNOCKS.size():
		_check(visitor.knocks[i] == film.cuts[391].start + Visitor.KNOCKS[i], "来客叩门帧 %d" % i)
	_check(visitor.start + visitor.frames <= call.start + call.lead, "叩门遮住隔门喊话")
	for i in 2:
		_check(paper.snips[i] == cut.start + Shears.CUTS[i], "剪刀时点 %d" % i)
	_check(paper.paper == cut.start + 42, "纸张落点")
	var door := Retirement.new()
	var time: float = (latch.close - film.cuts[212].start) / Mix.FPS
	_check(door._depth(time) == 1.9 and door._depth(time - 1. / Mix.FPS) < 1.9, "门闩合拢帧")
	for i in [192, 193, 212, 213, 391, 392]:
		_check(film.cuts[i].sfx.is_empty(), "原有拟音重叠 %d" % i)
	var line: Dictionary = film.cuts[192]
	var cue := {"playing": true, "muted": false, "music": false, "seek": true,
		"seconds": paper.snips[0] / Mix.FPS, "voice": line.voice,
		"voice_start": (line.start + line.lead) / Mix.FPS, "voice_length": line.length / Mix.FPS}
	mix.sync(cue)
	var scissors: AudioStreamPlayer = mix._prop_tracks[names.find("paper_cut")]
	var bolt: AudioStreamPlayer = mix._prop_tracks[names.find("latch")]
	_check(scissors.playing and mix._speech.playing and not bolt.playing, "第一剪和对白")
	_check(is_equal_approx(scissors.volume_linear, paper.speech_gain), "对白让位")
	var playback := scissors.get_stream_playback()
	cue.playing = false
	mix.sync(cue)
	_check(scissors.stream_paused, "暂停")
	cue.playing = true
	mix.sync(cue)
	_check(scissors.get_stream_playback() == playback, "恢复时重复触发")
	playback = null
	cue.seconds = paper.snips[1] / Mix.FPS
	mix.sync(cue)
	await create_timer(.08).timeout
	var pos: float = (paper.snips[1] - paper.start) / Mix.FPS
	_check(absf(scissors.get_playback_position() - pos - .08) < .12, "第二剪跳转")
	cue.seconds = latch.close / Mix.FPS
	mix.sync(cue)
	_check(not scissors.playing and bolt.playing and not bolt.stream.loop, "门闩单放")
	cue.seconds = (latch.start + latch.frames + 1.) / Mix.FPS
	mix.sync(cue)
	_check(not bolt.playing, "切镜残响")
	var taps: AudioStreamPlayer = mix._prop_tracks[names.find("visitor")]
	cue.voice = call.voice
	cue.voice_start = (call.start + call.lead) / Mix.FPS
	cue.voice_length = call.length / Mix.FPS
	cue.seconds = visitor.knocks[1] / Mix.FPS
	mix.sync(cue)
	_check(taps.playing and not taps.stream.loop and not mix._speech.playing, "来客第二叩单放")
	_check(is_equal_approx(taps.volume_linear, visitor.gain), "来客叩门增益")
	await create_timer(.08).timeout
	pos = (visitor.knocks[1] - visitor.start) / Mix.FPS
	_check(absf(taps.get_playback_position() - pos - .08) < .12, "第二叩跳转")
	cue.seconds = cue.voice_start
	mix.sync(cue)
	_check(not taps.playing and mix._speech.playing, "叩门止，隔门喊话起")
	mix.stop()
	_check(mix._prop_tracks.is_empty() and AudioServer.bus_count == before, "退出时未清空")
	mix.free()
	await create_timer(.25).timeout
	print("EBONY_PROPS ", errors)
	quit(int(not errors.is_empty()))
