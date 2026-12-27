extends SceneTree
## 通过 Dummy 驱动采集真实声部与限幅前混音。不打开扬声器。
const Sound = preload("res://audio/sound.gd")
var failed := false


func _initialize() -> void:
	call_deferred("_run")


func check(ok: bool, reason: String) -> void:
	if not ok:
		failed = true
		push_error(reason)


func peak(samples: PackedVector2Array) -> float:
	var top := 0.
	for sample in samples:
		top = maxf(top, maxf(absf(sample.x), absf(sample.y)))
	return top


func capture_bus(bus: StringName, index := -1) -> AudioEffectCapture:
	var capture := AudioEffectCapture.new()
	capture.buffer_length = 4.
	AudioServer.add_bus_effect(AudioServer.get_bus_index(bus), capture, index)
	return capture


func _run() -> void:
	if AudioServer.get_driver_name() != "Dummy":
		push_error("请指定 --audio-driver Dummy")
		quit(1)
		return
	var count := AudioServer.bus_count
	var camera := Camera3D.new()
	root.add_child(camera)
	camera.set_meta("ear", Vector3(.4, 1.2, .2))
	var sound := Sound.new()
	root.add_child(sound)
	sound.set_volume(1.)
	var detail := sound._detail.player
	var part := capture_bus(detail.bus)
	var mix := capture_bus(sound._buses[0], 0)
	sound.salon_cue("pianist", "pianist")
	check(not detail.playing, "试走以外不应响起")
	sound.update_salon(Vector2.ZERO, 0., camera, 1.)
	sound.salon_cue("pianist", "pianist")
	check(detail.playing and detail.stream == sound._sounds.waltz, "缺少钢琴回应")
	check(sound._detail.panner.pan > .3, "右侧钢琴方位")
	var rate := AudioServer.get_mix_rate()
	var deadline := Time.get_ticks_msec() + 14000
	while part.get_frames_available() < rate * 1.5 and Time.get_ticks_msec() < deadline:
		sound.update_salon(Vector2.ZERO, 0., camera, .016)
		await process_frame
	var piano := part.get_buffer(part.get_frames_available())
	var full := mix.get_buffer(mix.get_frames_available())
	var ceiling := peak(full)
	print("钢琴 %d 帧，声部峰值 %.5f，限幅前峰值 %.5f" % [piano.size(), peak(piano), ceiling])
	check(ceiling > .01 and ceiling < .95, "总线过载或没有声音")
	check(piano.size() >= rate * 1.5, "混音采集不足")
	if piano.size() >= rate * 1.5:
		for start in [.12, .584, 1.079]:
			var note := peak(piano.slice(int(rate * start), int(rate * (start + .19))))
			var rest := peak(piano.slice(int(rate * (start - .08)), int(rate * start)))
			check(note > maxf(.006, 1.5 * rest), "无法分辨第 %.3f 秒的琴音" % start)
	camera.rotation.y = PI
	sound.salon_cue("pianist", "pianist")
	sound.update_salon(Vector2.ZERO, 0., camera, .26)
	check(sound._detail.panner.pan < -.3, "转身后声像未跟随")
	check(sound._layers.music.level < .08, "配乐未为钢琴让位")
	sound.set_music(false)
	check(not detail.playing, "关闭音乐仍有琴声")
	sound.salon_cue("pianist", "pianist")
	sound.salon_cue("pianist", "count")
	sound.salon_cue("desk", "desk")
	check(not detail.playing, "关闭音乐时或普通回答重复提示")
	sound.salon_cue("clock", "clock")
	sound.update_salon(Vector2.ZERO, 0., camera, .4)
	var near: float = sound._layers.escapement.level
	sound.update_salon(Vector2.ZERO, 0., camera, 3.)
	sound.update_salon(Vector2.ZERO, 0., camera, 1.)
	check(not detail.playing and near > sound._layers.escapement.level * 1.5, "摆钟未还原")
	for item in [["chess","chess","chess"], ["case","case","case"], ["fire","fire","fire"],
			["pianist","ember","fire"], ["pianist","pause","tray"]]:
		sound.salon_cue(item[0], item[1])
		check(detail.playing and detail.stream == sound._sounds[item[2]], "近景声不符 " + item[1])
		var stream: AudioStreamWAV = detail.stream
		check(stream.loop_mode == AudioStreamWAV.LOOP_DISABLED, "近景声循环")
		var high := 0
		var data := stream.data
		for i in range(0, data.size(), 2):
			high = maxi(high, absi(data.decode_s16(i)))
		check(high == 24576 and data.decode_s16(data.size() - 2) == 0, "音量与收尾 " + item[1])
	sound.set_muted(true)
	sound.salon_cue("fire", "fire")
	check(not detail.playing, "静音时仍有瞬态")
	sound.set_muted(false)
	sound.salon_cue("chess", "chess")
	sound.set_volume(0.)
	sound.salon_cue("chess", "chess")
	check(not detail.playing, "零音量仍有瞬态")
	sound.set_volume(1.)
	sound.set_music(true)
	sound.salon_cue("pianist", "pianist")
	sound.reset_transport()
	sound.salon_cue("pianist", "pianist")
	check(not detail.playing, "退出试走仍有琴声")
	sound.update_salon(Vector2.ZERO, 0., camera, .016)
	sound.salon_cue("fire", "fire")
	for time in [100., 90., 8000.]:
		sound.update({"time":time, "storm":true, "powered":true, "poses":{}}, camera,
				true, -1. if time == 90. else 1., .016)
		check(not detail.playing, "观察、倒放或跳时触发试走声音")
	sound.free()
	camera.free()
	await create_timer(.2).timeout
	check(AudioServer.bus_count == count, "混音总线未释放")
	if not failed:
		print("会客室声音检查通过")
	quit(1 if failed else 0)
