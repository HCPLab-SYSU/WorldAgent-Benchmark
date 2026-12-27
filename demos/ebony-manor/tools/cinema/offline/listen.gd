extends SceneTree
## 用游戏实际的 _cue 与混音器，截取故事中依靠声音辨别的片段。仅供 Dummy 测试。
const Story = preload("res://cinema/player.gd")
const FPS := 30.
class Host extends Node:
	var muted := false
	var volume := 1.
	var music := true

var story: Story
var captures: Array[AudioEffectCapture] = []
var failed := false


func _initialize():
	call_deferred("_run")


func _tap(bus: int):
	var effect := AudioEffectCapture.new()
	effect.buffer_length = 2.
	AudioServer.add_bus_effect(bus, effect)
	captures.append(effect)


func _listen(name: StringName, players: Array):
	AudioServer.lock()
	var idx := AudioServer.bus_count
	AudioServer.add_bus()
	AudioServer.unlock()
	AudioServer.set_bus_name(idx, name)
	_tap(idx)
	for player in players:
		player.bus = name


func _levels(capture: AudioEffectCapture, a := 0., b := 2.) -> float:
	var buffer := capture.get_buffer(capture.get_frames_available())
	var start := roundi(a * AudioServer.get_mix_rate())
	var end := mini(buffer.size(), roundi(b * AudioServer.get_mix_rate()))
	var power := 0.
	for i in range(start, end):
		power += buffer[i].length_squared()
	return linear_to_db(maxf(0.000001, sqrt(power / (2. * maxi(1, end - start)))))


func _probe(id: int, label: String, shift: float, span: float, kind: int):
	story.cut = story.data.cuts[id]
	# 敲门与落针发生在镜头中间，取样以动作起点为准。
	var offset: float = story.cut.offset if kind == 2 else 0.
	var begin: float = (story.cut.start + offset) / FPS + shift
	story.playing = false
	story.seconds = begin
	story.mix.sync(story._cue(true))
	await create_timer(.085).timeout
	for capture in captures:
		capture.clear_buffer()
	story.playing = true
	story.mix.sync(story._cue(true))
	var heard_line := story.mix._speech.playing
	var started := Time.get_ticks_usec()
	while story.seconds < begin + span:
		await process_frame
		story.seconds = begin + (Time.get_ticks_usec() - started) * .000001
		story.mix.sync(story._cue(false))
		heard_line = heard_line or story.mix._speech.playing
	var levels := captures.map(func(c): return _levels(c))
	var edge: float = levels[kind] - levels[1]
	print("%-14s %7.2fs   台词%6.1f  配乐%6.1f  拟音%6.1f  环境%6.1f  差值%6.1f dB" % [
		label, begin, levels[0], levels[1], levels[2], levels[3], edge])
	# 唱针噪声也进入对白总线，不能代替实际的人声。
	if levels[kind] <= -85. or (kind == 0 and (not heard_line or edge < 8.)) or (kind == 2 and edge < 3.):
		push_error("声道缺失或重点被配乐掩盖 " + label)
		failed = true


func _run():
	if AudioServer.get_driver_name() != "Dummy":
		quit(1)
		return
	var old := AudioServer.bus_count
	var game := Host.new()
	root.add_child(game)
	story = Story.new()
	game.add_child(story)
	story.voiced = true
	var indices := {}
	for index in story.data.cuts.size():
		var row: Dictionary = story.data.cuts[index]
		if row.id:
			indices[row.id] = index
	story.cut = story.data.cuts[0]
	story.mix.sync(story._cue(true))
	# 仅拆分监听路径，不改变增益或效果。唱片总线仍由原混音器处理。
	_tap(AudioServer.get_bus_index(story.mix._buses[0]))
	_listen(&"ListenMusic", [story.mix._track, story.mix._tail])
	var foley := story.mix._effects.duplicate()
	foley.append_array(story.mix._prop_tracks)
	foley.append(story.mix._keys)
	_listen(&"ListenFoley", foley)
	_listen(&"ListenRoom", story.mix._rooms)
	var samples := 0
	for point in [
		["01_040", -1, "开场错音", .9, 1.6, 2],
		["01_001", -2, "敲门", 0., 1.18, 2], ["01_001", -1, "杯声", 0., .84, 2],
		["01_001", 0, "门后的声音", .23, 1.4, 0],
		["01_055", 0, "晚宴配乐下的对白", .3, 1.6, 0],
		["04_007", -1, "停电", 0., .84, 2], ["04_007", 0, "停电后第一句", .20, .74, 0],
		["04_025", -3, "落针", 0., .98, 2], ["04_091", 0, "报时前的钟", .15, 1., 3],
		["04_091", 0, "报时", 1.3, 1.5, 0],
		["04_025", -1, "试压片杯声", 0., .84, 2], ["04_025", 0, "试压片人声", .23, 1.4, 0],
		["04_026", 0, "卡针", .23, 1.4, 0],
		["07_013", 0, "琴前回忆", 2.4, 1.6, 2],
		["07_026", -1, "金边杯", 0., .84, 2], ["07_029", -2, "唱片里的杯子", 0., .84, 2],
		["08_022", 0, "三分钟", .20, 1.5, 0], ["08_046", 0, "末句", .23, 1.6, 0],
		["08_046", 1, "片尾", 1., 1.5, 1],
	]:
		var shot: int = indices[point[0]] + point[1]
		Story.Lang.audio_mode = 1
		await _probe(shot, point[2], point[3], point[4], point[5])
		samples += 1
		if point[5] == 0:
			Story.Lang.audio_mode = 2
			await _probe(shot, point[2] + " EN", point[3], point[4], point[5])
			samples += 1
	for i in 3:
		AudioServer.remove_bus(AudioServer.bus_count - 1)
	game.free()
	await create_timer(.26).timeout
	var ok := not failed and old == AudioServer.bus_count
	print("EBONY_LISTEN %s samples=%d" % ["PASS" if ok else "FAIL", samples])
	quit(0 if ok else 1)
