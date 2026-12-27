extends SceneTree
## Run with --headless --audio-driver Dummy --path game --script <absolute path>.
const Sound = preload("res://audio/sound.gd")
const Timeline = preload("res://world/timeline.gd")
var errors: Array[String] = []


func _initialize() -> void:
	call_deferred("_run")


func check(ok: bool, reason: String) -> void:
	if not ok:
		errors.append(reason)
		push_error(reason)


func _run() -> void:
	if AudioServer.get_driver_name() != "Dummy":
		push_error("This check requires --audio-driver Dummy")
		quit(1)
		return
	var count := AudioServer.bus_count
	var camera := Camera3D.new()
	root.add_child(camera)
	camera.global_position = Vector3(0, 28, 24)
	camera.set_meta("ear", Vector3(0.0, 1.45, 0.0))
	var sound := Sound.new()
	root.add_child(sound)
	sound.setup()
	check(sound._library.size() == 26, "Missing clips")
	for key in sound._library:
		var clip: AudioStreamOggVorbis = sound._library[key]
		check(clip.get_length() > 0.58, "Empty clip " + key)
		check(clip.loop == (key in Sound.LOOPS), "Wrong looping state " + key)
	check(sound._library.nocturne.get_length() >= 168, "Score cut short")
	var mix := AudioServer.get_bus_index(sound._buses[0])
	var capture := AudioEffectCapture.new()
	capture.buffer_length = 1.5
	AudioServer.add_bus_effect(mix, capture)
	var timeline := Timeline.new()
	var off := timeline.event_time("lights_off")
	var before := timeline.at(off - 4)
	var after := timeline.at(off)
	sound.update(before, camera, false, 450, 1.0)
	check(sound._layers.hall.panner.pan < -0.5, "Hall fire left of viewer")
	var muffled: float = sound._layers.study.muffler.cutoff_hz
	check(muffled < 2000, "Study occlusion")
	camera.rotation.y = PI
	sound.update(before, camera, false, 450, 1.0)
	check(sound._layers.hall.panner.pan > 0.5, "Camera orientation")
	await create_timer(0.36).timeout
	var buffer := capture.get_buffer(capture.get_frames_available())
	var peak := 0.0
	for sample in buffer:
		peak = maxf(peak, maxf(absf(sample.x), absf(sample.y)))
	check(peak > 0.0001 and peak < 1.0, "No valid mix on dummy output")
	print("Captured %d frames, peak %.5f" % [buffer.size(), peak])
	sound.update(after, camera, true, 450, 0.016)
	check(sound._switch.player.playing, "Forward power loss")
	sound._switch.player.stop()
	sound.update(after, camera, true, 450, 0.016)
	check(not sound._switch.player.playing, "Same frame retrigger")
	sound.update(before, camera, true, -450, 0.016)
	sound.update(after, camera, false, 450, 0.016)
	check(not sound._switch.player.playing, "Reverse / paused retrigger")
	sound.update(timeline.at(0), camera, false, 450, 0.016)
	sound.update(after, camera, true, 450, 0.016)
	check(not sound._switch.player.playing, "Scrub retrigger")
	sound.update(after, camera, false, 450, 2.0)
	check(sound._layers.engine.level < 0.0001, "Engine still present")
	sound.update(timeline.at(timeline.duration), camera, false, 450, 2.0)
	check(sound._layers.sash.level < 0.0001, "Storm remains")
	sound.set_music(false)
	sound.update(after, camera, false, 450, 4.0)
	check(sound._layers.music.level < 0.0001, "Score still present")
	sound.set_volume(0)
	check(AudioServer.is_bus_mute(mix), "Zero gain")
	sound.set_muted(true)
	sound.set_volume(0.83)
	check(AudioServer.is_bus_mute(mix), "Mute survives gain")
	sound.set_muted(false)
	check(not AudioServer.is_bus_mute(mix), "Unmute")
	for id in Sound.UI:
		sound.cue(id)
		check(sound._interface.player.stream == sound._library[id], "Missing cue " + id)
	camera.set_meta("ear", Vector3(0.0, 1.5, 0.0))
	# Sample an actual heel strike from the first recorded butler journey.
	var start: float = timeline.tracks.butler[0][0]
	var contact := false
	sound.reset_transport()
	for i in 80:
		var recorded := timeline.at(start + 15.0*i)
		sound.update(recorded, camera, true, 450, 1.0/30.0)
		if sound._steps[0].player.playing:
			contact = true
			break
	check(contact, "Expected a contact during the first leg")
	sound.reset_transport()
	for i in 80:
		sound.update(timeline.at(start + 15.0*(79-i)), camera, true, -450, 1.0/30.0)
	check(not sound._steps[0].player.playing, "Reverse contact")
	sound.reset_transport()
	for i in 10:
		sound.update(timeline.at(start + 300.0*i), camera, true, 9000, 1.0/30.0)
	check(not sound._steps[0].player.playing, "Fast-forward contact")
	sound.update_salon(Vector2.ZERO, 0.0, camera, 0.1, 2.95)
	check(sound._zone == "salon", "Incorrect local ear")
	sound.update_salon(Vector2(.1,0), 0.1, camera, 0.1, 3.26)
	check(sound._steps[0].player.playing and sound._steps[0].player.stream in [
			sound._library.rug0,sound._library.rug1,sound._library.rug2,sound._library.rug3], "Rug")
	sound.update_salon(Vector2(.1,0), 0.0, camera, 0.4, 1.21)
	check(sound._salon_count == 1, "Stance reset must be silent")
	check(Sound._floor(Sound.SALON + Vector3(2,0,0)) == "oak", "Parquet")
	check(Sound._floor(Vector3(0,0,-13)) == "drift", "Courtyard")
	check(Sound._floor(Vector3(14,0,-2)) == "stone", "Kitchen")
	sound.reset_transport()
	sound.update(after, camera, true, 450, 0.1)
	check(not sound._switch.player.playing, "Transport reset")
	sound.free()
	camera.free()
	# Let the dummy mixer drain deferred playback releases.
	await create_timer(0.25).timeout
	check(AudioServer.bus_count == count, "Buses leaked")
	if errors.is_empty():
		print("Audio observer checks passed")
	quit(0 if errors.is_empty() else 1)
