extends SceneTree
## 使用游戏音频、离线建筑目录和观察记录。必须指定 --headless --audio-driver Dummy。
const Sound = preload("res://audio/sound.gd")
const Timeline = preload("res://world/timeline.gd")
var failed := false


func _initialize() -> void:
	call_deferred("_run")


func check(ok: bool, message: String) -> void:
	if not ok:
		push_error(message)
		failed = true


func _run() -> void:
	if AudioServer.get_driver_name() != "Dummy":
		push_error("请使用 Dummy 音频驱动")
		quit(1)
		return
	var count := AudioServer.bus_count
	var camera := Camera3D.new()
	root.add_child(camera)
	var sound := Sound.new()
	root.add_child(sound)
	sound.set_volume(1.)
	var story := Timeline.new()
	var first := story.at(0.)
	var surfaces := {
		"rug": [Vector3(0,0,8), Vector3(-8,0,.5), Vector3(8,0,29), Vector3(21,0,11),
				Vector3(15,0,12), Vector3(3.49,1.4,-2.5), Vector3(1.8,3.28,-4.96),
				Vector3(-7.45,3.88,-2.6), Sound.SALON],
		"oak": [Vector3(2.45,1.4,-2.5), Vector3(-11,0,0), Sound.SALON + Vector3(2,0,0)],
		"stone": [Vector3(0,0,9.5), Vector3(9.2,0,12), Vector3(3.49,0,-2.5),
				Vector3(-22,0,-13), Vector3(-14,0,13), Vector3(-15,0,21)],
		"drift": [Vector3(-18,0,-13), Vector3(0,0,13), Vector3(0,0,-13), Vector3(27,0,15)],
	}
	for material in surfaces:
		for point: Vector3 in surfaces[material]:
			var eye := point + Vector3.UP * 1.6
			camera.set_meta("ear", eye)
			sound.reset_transport()
			sound.update(first, camera, false, 450., .2)
			sound.visitor_step(eye, .69)
			var player: AudioStreamPlayer = sound._steps[0].player
			var id := material as String
			check(player.playing and player.stream == sound._library[id + str("visitor".hash() % 4)],
					"%s 脚下应为 %s" % [point, id])
	sound.reset_transport()
	camera.set_meta("ear", Vector3(-11.1,1.6,15.1))
	sound.update(first, camera, false, 450., 2.)
	check(sound._zone == "glass" and sound._layers.sash.panner.pan > .45, "暖房右侧窗雪")
	check(sound._layers.sash.level > .15 and sound._layers.engine.level < .03, "暖房隔墙声")
	camera.rotation.y = PI
	sound.update(first, camera, false, 450., 2.)
	check(sound._layers.sash.panner.pan < -.45, "转身后暖房声像")
	camera.rotation.y = 0.
	var off := story.event_time("lights_off")
	var before := story.at(off - 4.)
	var after := story.at(off)
	camera.set_meta("ear", Vector3(0,1.6,14))
	sound.update(before, camera, false, 450., 2.)
	var wind: float = sound._layers.winter.level
	sound.update(after, camera, true, 450., .016)
	check(not sound._switch.player.playing, "露天不应直接听见配电开关")
	camera.set_meta("ear", Sound.ENGINE)
	sound.update(before, camera, false, 450., 2.)
	check(sound._layers.engine.level > .17 and sound._layers.winter.level < wind * .5, "机房与室外")
	sound.update(after, camera, true, 450., .016)
	check(sound._switch.player.playing and sound._switch.level > .2, "机组近处断电")
	sound.reset_transport()
	sound.update(before, camera, false, 450., .1)
	sound.update(after, camera, true, 7200., .016)
	check(not sound._switch.player.playing, "快速定位时不补播断电")

	# 截取记录中正在回房的一段，只保留该人的实测姿态；离场后不再发声。
	sound.reset_transport()
	var contact := false
	for i in 41:
		var frame := story.at(253800. + 15. * i)
		var p: Dictionary = frame.poses.merchant
		if p.status != "retiring":
			continue
		frame.poses = {"merchant": p}
		camera.set_meta("ear", Vector3(p.x, 1.6, p.z))
		sound.update(frame, camera, true, 450., 1. / 30.)
		if sound._steps[0].player.playing:
			contact = true
			break
	check(contact, "回房途中缺少实际落脚")
	sound.reset_transport()
	# 单独构造已离场却残留了步态的坏输入，脚底就在听者下方。
	camera.set_meta("ear", Vector3(0., 1.6, 0.))
	var absent := {"time": 0., "storm": true, "powered": true, "poses": {
		"visitor_test": {"status": "out", "walk": 1., "phase": 0., "x": 0., "z": 0.}
	}}
	sound.update(absent, camera, false, 450., .1)
	absent.time += 10.
	absent.poses.visitor_test.phase += PI * 1.5
	sound.update(absent, camera, true, 450., .1)
	check(not sound._steps[0].player.playing, "已离场的人不应触发落脚")

	# 与材料层共用同一扇门的数组，逐帧原位更新。
	var doors := [[Vector3(0,0,10), 0.]]
	var listener := Vector3(-.8, 1.6, 8.7)
	camera.set_meta("ear", listener)
	sound.reset_transport()
	sound.update(first, camera, false, 450., 2.)
	sound.update_doors(doors, .1)
	var sliding := sound._door.player
	var capture := AudioEffectCapture.new()
	capture.buffer_length = 2.
	AudioServer.add_bus_effect(AudioServer.get_bus_index(sliding.bus), capture)
	doors[0][1] = .46
	sound.visitor_step(listener, .12)
	sound.update_doors(doors, .04)
	check(sliding.playing and sound._door.panner.pan > .3, "真实步行推门")
	var deadline := Time.get_ticks_msec() + 8000
	while capture.get_frames_available() < AudioServer.get_mix_rate() * .53 and Time.get_ticks_msec() < deadline:
		await process_frame
	var samples := capture.get_buffer(capture.get_frames_available())
	var peak := 0.
	for sample in samples:
		peak = maxf(peak, maxf(absf(sample.x), absf(sample.y)))
	print("门扇 %d 帧，声部峰值 %.5f" % [samples.size(),peak])
	check(peak > .005 and peak < .25, "门声无混音或过响")
	doors[0][1] = 1.
	sound.update_doors(doors, 1.)
	sound.update(first, camera, false, 450., 1.)
	check(sound._layers.winter.level > wind * .8, "外门打开后风声没有增强")
	sound.update_doors(doors, .1)
	check(not sliding.playing, "静止门不应重复播放")
	doors[0][1] = .58
	sound.update(story.at(.5), camera, true, 450., .016)
	sound.update_doors(doors, .016)
	check(sliding.playing and sliding.pitch_scale < 1., "连续正放关门")
	sound.set_muted(true)
	check(not sliding.playing, "静音后仍在播放门声")
	sound.set_muted(false)
	sound.reset_transport()
	doors[0][1] = .15
	sound.update(after, camera, true, 450., .016)
	sound.update_doors(doors, 1.)
	doors[0][1] = .44
	sound.update(before, camera, true, -450., .016)
	sound.update_doors(doors, .016)
	check(not sliding.playing, "定位或倒放重复开门")
	sound.free()
	camera.free()
	await create_timer(.2).timeout
	check(AudioServer.bus_count == count, "混音总线未释放")
	if not failed:
		print("步行与回放声音检查通过")
	quit(1 if failed else 0)
