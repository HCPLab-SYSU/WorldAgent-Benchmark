extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/footfalls/check.gd
const Cast = preload("res://actors/cast.gd")
const Photography = preload("res://cinema/photography.gd")
const Mix = preload("res://cinema/mix.gd")
const Footfalls = preload("res://cinema/mixing/footfalls.gd")
var cast := Cast.new()
var photo := Photography.new()
var mix := Mix.new()
var steps := Footfalls.new()
var film: Dictionary
var errors := []
var materials := {}


func _initialize():
	_run.call_deferred()


func _check(ok: bool, label: String):
	if not ok and label not in errors:
		errors.append(label)


func _sample(index: int, hz: int, mode := "") -> Array:
	var cut: Dictionary = film.cuts[index]
	var scene: Dictionary = film.scenes[cut.scene]
	var span: float = cut.duration / 30.
	var hits := []
	for frame in ceili(span * hz):
		var t := float(frame) / hz
		var now: float = cut.start / 30. + t
		photo._people(cast, scene, cut, index, now, t, span, t / span)
		photo.rig.apply()
		if mode == "idle":
			for id in scene.actors:
				cast.nodes[id].position = Photography.Sets.SETS[scene.place].slots[scene.actors.find(id)]
		if mode == "away":
			photo.rig.lens.rotate_y(PI)
		var cue := {"seek": frame == 0 or mode == "seek", "muted": mode == "mute",
			"playing": mode != "pause", "seconds": now, "volume": 1.}
		var channel := steps._channel
		steps.sync(mix, cast, photo.rig.lens, cut, cue)
		if mode == "language" and frame > 0 and frame % 5 == 0:
			# F6/F7 通过 refresh_language 原位重投，不能吞掉下一次落脚或重播上一步。
			cue.seek = true
			steps.sync(mix, cast, photo.rig.lens, cut, cue)
		while channel != steps._channel:
			var player: AudioStreamPlayer = mix.get_node("Footfall%d" % channel)
			_check(player.playing and player.bus == mix._buses[0], "脚步未进入放映总线")
			var path := String(mix._library._beds.find_key(player.stream))
			var surface := path.get_file().get_basename().left(-1)
			_check(surface in Footfalls.LEVEL, "缺少脚步采样")
			materials[surface] = true
			if cut.action == "flee":
				_check(surface == "drift", "雪道材质")
			hits.append(t)
			channel = (channel + 1) % Footfalls.CHANNELS
	return hits


func _transport():
	var cue := {"seek": true, "muted": false, "playing": true, "seconds": 10., "volume": 1.}
	mix.sync(cue)
	var channel := steps._channel
	steps._play(mix, Vector3.ZERO, 2., 0)
	var near: AudioStreamPlayer = mix.get_node("Footfall%d" % channel)
	channel = steps._channel
	steps._play(mix, Vector3.ZERO, 7., 0)
	var far: AudioStreamPlayer = mix.get_node("Footfall%d" % channel)
	_check(near.volume_linear > far.volume_linear * 2., "距离衰减")
	var playback := near.get_stream_playback()
	cue.seek = false
	cue.playing = false
	mix.sync(cue)
	_check(near.stream_paused and far.stream_paused, "暂停漏音")
	cue.playing = true
	mix.sync(cue)
	_check(near.playing and near.get_stream_playback() == playback, "恢复时重播")
	cue.muted = true
	mix.sync(cue)
	_check(AudioServer.is_bus_mute(AudioServer.get_bus_index(near.bus)), "静音漏音")
	cue.muted = false
	cue.seek = true
	cue.seconds = 2.
	cue.voice_start = 2.
	cue.voice_length = 2.
	cue.voice = "01_001"
	mix.sync(cue)
	_check(not near.playing and not far.playing, "跳时残响")
	channel = steps._channel
	steps._play(mix, Vector3.ZERO, 2., 0)
	var ducked: AudioStreamPlayer = mix.get_node("Footfall%d" % channel)
	_check(mix._speech.playing and ducked.volume_linear < near.volume_linear * .5, "对白闪避")


func _signal():
	# 尚未开启底声和配乐，主输出只有这一踩。确认真实解码结果。
	var capture := AudioEffectCapture.new()
	capture.buffer_length = 1.
	var slot := AudioServer.get_bus_effect_count(0)
	AudioServer.add_bus_effect(0, capture)
	steps._play(mix, Vector3(0., 0., 15.), 4., 0)
	var deadline := Time.get_ticks_msec() + 2500
	while capture.get_frames_available() < AudioServer.get_mix_rate() * .32 and Time.get_ticks_msec() < deadline:
		await process_frame
	var peak := 0.
	for frame in capture.get_buffer(capture.get_frames_available()):
		peak = maxf(peak, maxf(absf(frame.x), absf(frame.y)))
	AudioServer.remove_bus_effect(0, slot)
	_check(peak > .005 and peak < .2, "雪地脚步输出峰值 %f" % peak)


func _run():
	if AudioServer.get_driver_name() != "Dummy":
		quit(2)
		return
	film = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	root.add_child(cast)
	root.add_child(mix)
	mix._setup()
	await _signal()
	for id in film.cast:
		cast.add_actor(id)
	photo.rig = Photography.Operator.new(root, null)
	photo.acting = Photography.Acting.new(cast)
	var entry := -1
	var total := 0
	for index in film.cuts.size():
		var cut: Dictionary = film.cuts[index]
		if cut.shot != "enter" and cut.action not in ["strike", "shove", "flee"]:
			continue
		if entry < 0 and cut.shot == "enter":
			entry = index
		var reference := _sample(index, 30)
		total += reference.size()
		_check(not reference.is_empty(), "无落脚 %d" % index)
		_check(_sample(index, 30, "language") == reference, "原位换语种时落脚异常 %d" % index)
		for hz in [15, 60]:
			var other := _sample(index, hz)
			_check(other.size() == reference.size(), "步数 %d @%d %s" % [index, hz, other])
			for j in mini(other.size(), reference.size()):
				_check(absf(other[j] - reference[j]) < .07, "落脚时刻 %d @%d" % [index, hz])
		# 加速扫片时给音频线程机会回收上一镜已经停止的 Ogg 播放实例。
		await process_frame
	for mode in ["mute", "pause", "seek", "away", "idle"]:
		_check(_sample(entry, 30, mode).is_empty(), mode)
	cast.hide()
	_check(_sample(entry, 30).is_empty(), "空镜")
	cast.show()
	_check("drift" in materials and materials.size() > 1, "室内与雪道")
	await create_timer(.9).timeout
	_transport()
	await create_timer(.12).timeout
	mix.stop()
	_check(mix.get_child_count() == 0, "退出后残留声部")
	print("EBONY_FOOTFALL ", total, " ", materials.keys(), " ", errors)
	photo.acting.reset()
	cast.free()
	mix.free()
	await create_timer(.3).timeout
	quit(int(not errors.is_empty()))
