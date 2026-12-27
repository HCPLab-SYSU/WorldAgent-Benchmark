extends SceneTree
## Isolated --headless --audio-driver Dummy only. The capture lives in memory.
const Sound = preload("res://detective/sound/soundscape.gd")
const Narrator = preload("res://detective/sound/narrator.gd")
const Piano = preload("res://detective/sound/piano_cues.gd")
const Room = preload("res://detective/sound/room.gd")
const Mixer = preload("res://detective/sound/mixer.gd")

class Stage:
	extends Node3D
	signal footstep(role: String, point: Vector3)
	signal door(room: String)
	signal piano_contact(kind: String, index: int, position: Vector3)
	var camera := Camera3D.new()
	var dressing = self

var volume := .62
var muted := false
var music := true
var prefs := {"voice_level": 100, "music_level": 100}
var _director := Stage.new()
var _audio := Sound.new()
var _errors: Array[String] = []
var _capture := AudioEffectCapture.new()


func _initialize():
	if AudioServer.get_driver_name() != "Dummy":
		printerr("Please use --audio-driver Dummy.")
		quit(2)
		return
	call_deferred("_run")


func check(value: bool, reason: String):
	if not value:
		_errors.append(reason)
		printerr(reason)


func _frame(rev: int, minute: int, room := "H", chapter := 1) -> Dictionary:
	return {
		"run_id": "qa", "revision": rev, "time": minute, "room": room,
		"history": [{"action": "open" if rev == 0 else "move:" + room}],
		"campaign": true, "chapter": chapter, "chronicle": {"phase": "investigate", "task": null},
		"lights": true, "fuel": maxi(0, 180 - minute), "evidence": [], "ending": null
	}


func _playing(group: String) -> int:
	var total := 0
	for p in _audio._mix._pool:
		if p.playing and p.get_meta("part", "") == group:
			total += 1
	return total


func _capture_ms(ms: int) -> Vector3:
	_capture.clear_buffer()
	await create_timer(ms / 1000.).timeout
	var n := _capture.get_frames_available()
	if n == 0:
		check(false, "Missing mixed device frames.")
		return Vector3.ZERO
	var energy := Vector2.ZERO
	var peak := 0.
	for point in _capture.get_buffer(n):
		energy += point * point
		peak = maxf(peak, maxf(absf(point.x), absf(point.y)))
	return Vector3(sqrt(energy.x/n), sqrt(energy.y/n), peak)


func _piano():
	var strikes := 0
	for kind in ["double", "signal", "hover", "black", "score", "single", "chord"]:
		var sheet := Piano.events(kind, 4.)
		_audio.play_beat({"piano": kind, "duration": 4., "speaker": "pianist", "gesture": "read"})
		check(_audio._effects._queue.is_empty(), "Gesture noise over a piano close-up")
		for index in sheet.size():
			var count := _audio._mix._next
			_director.piano_contact.emit("other_line", index, Vector3.ZERO)
			_director.piano_contact.emit(kind, -1, Vector3.ZERO)
			_director.piano_contact.emit(kind, 100, Vector3.ZERO)
			check(count == _audio._mix._next, "Accepted a stale key")
			_director.piano_contact.emit(kind, index, Vector3(-1., 1., 0.))
			_director.piano_contact.emit(kind, index, Vector3(-1., 1., 0.))
			check(_audio._effects._played & (1 << index) != 0, "Missed physical contact")
			check(_audio._mix._next == (count + sheet[index][2].size()) % Mixer.POOL, "Repeated or missing note")
			strikes += sheet[index][2].size()
		_audio.end_beat()
		check(_playing("keys") == 0, "Stuck damper")
	check(strikes == 12, "Expected 12 performed notes")
	check(is_equal_approx(Piano.events("single", 4.)[0][0], 2.12), "Single did not follow line length")


func _transport():
	for pair in [
		["film_next",""], ["artifact:lens","dial"], ["notes:confirm","confirm"],
		["timeline:unknown","select"], ["lab:press:2","talk"], ["lab:next:1","dial"],
		["field:journal","open"], ["journal:excerpt","page"], ["trial:answer:1","pin"],
	]:
		check(_audio._effects.control_sound(pair[0]) == pair[1], "Unexpected UI cue for " + pair[0])
	var n := _audio._mix._next
	_director.footstep.emit("detective", Vector3.ZERO)
	_director.footstep.emit("detective", Vector3.ZERO)
	check(_audio._mix._next == (n + 1) % Mixer.POOL, "Footstep debounce")
	_director.door.emit("S")
	check(_playing("movement") >= 2, "Moving door missing")
	_audio.tick(.06)
	_audio.set_paused(true, "film")
	_audio.set_paused(true)
	_audio.set_paused(false, "film")
	var now := _audio._effects._elapsed
	_audio.tick(.1)
	check(_audio._effects._elapsed == now and _audio._mix._paused, "Overlapping pause reasons")
	_audio.set_paused(false)
	_audio.tick(.1)
	check(_audio._effects._elapsed > now and not _audio._mix._paused, "Failed to resume")
	muted = true
	_audio.tick(.1)
	_audio.ui("accept")
	_director.footstep.emit("detective", Vector3.ZERO)
	check(_playing("ui") == 0 and _playing("movement") == 0, "Mute did not cancel contacts")
	muted = false
	volume = 0.
	_audio.tick(.1)
	check(_audio._muted, "Master zero")
	volume = .62
	_audio.tick(.1)
	_audio.ui("accept")
	check(_playing("ui") == 1, "UI did not resume")
	var first := _frame(30, 179, "M", 5)
	var ninth := _frame(31, 180, "R", 6)
	_audio.update_frame(first, true)
	_audio.update_frame(ninth)
	check(_audio._effects._strikes == 9, "Ninth bell not scheduled")
	for i in 100:
		_audio.tick(.01)
	check(_audio._effects._strikes == 7 and _audio._effects.tolling(), "Ninth-bell spacing")
	_audio.update_frame(_frame(32,181, "H", 6))
	for i in 560:
		_audio.tick(.01)
	check(_audio._effects._strikes == 0 and not _audio._effects.tolling(), "Ninth bell tail")
	_audio.update_frame(first, true)
	_audio.update_frame(ninth, true)
	check(_audio._effects._strikes == 0 and _playing("bell") == 0, "Review replayed the bell")
	_audio.update_frame(_frame(32, 181, "H", 6))
	var blackout := _frame(33, 182, "H", 6)
	blackout.lights = false
	_audio.update_frame(blackout)
	_audio.tick(.11)
	check(_playing("action") == 1, "No power relay")
	var quick := _frame(1, 32, "C")
	quick.run_id = "quick"
	quick.campaign = false
	_audio.update_frame(quick, true)
	quick.revision = 2
	quick.history = [{"action": "inspect:C"}]
	quick.evidence = [{"id":"PC"}]
	_audio.update_frame(quick)
	check(_audio._effects._queue.size() == 3, "Servant bell plate")
	quick.revision = 3
	quick.history = [{"action":"inspect:D"}]
	quick.time = 45
	quick.evidence = [{"id":"PD"}]
	_audio.update_frame(quick)
	check(_audio._effects._queue.size() == 6, "Piano score short investigation")


func _arrangements():
	var chart := _audio._music
	check(chart._book.size() == 12, "Missing movements")
	for movement in chart._book.size():
		var scene := _frame(0, 0, "H", mini(movement + 1, 8))
		if movement >= 8:
			scene.ending = {"id": ["F9","F1","F2","F4"][movement - 8]}
		_audio.update_frame(scene, true)
		check(chart._move == movement, "Wrong chapter or coda")
		var piece: Dictionary = chart._book[movement]
		for pass_no in 6:
			chart._passage = pass_no
			for i in piece.bars.size():
				chart._bar = i
				chart._queue.clear()
				chart._arrange()
				var b = piece.bars[i]
				if b.chord.is_empty():
					check(chart._queue.is_empty(), "Filled intentional rest")
				for note in chart._queue:
					check(note.at >= chart._next and note.length > 0., "Nonpositive note")
					check(note.at + note.length <= chart._next + piece.length * piece.tick + .0001, "Note out of bar")
					if b.art == "cut":
						check(note.at + note.length <= chart._next + 2. * piece.tick, "Lost eighth-count rest")
		chart.stop()


func _mixing():
	_audio.update_frame(_frame(0, 0), true)
	for i in 25:
		_audio.tick(.04)
	var ambient: Vector3 = await _capture_ms(350)
	print("music and room RMS L/R, peak ", ambient)
	check(ambient.x > .0001 and ambient.y > .0001 and ambient.z < .93, "Mix silent or overloaded")
	music = false
	_audio.tick(.02)
	for b in _audio._mix.beds.values():
		b.player.stop()
	_audio.play_beat({"speaker": "pianist", "piano": "chord", "duration": 5.})
	await create_timer(.38).timeout
	_director.piano_contact.emit("chord", 0, Vector3(-6.,1.,.0))
	var sound: Vector3 = await _capture_ms(330)
	print("chord from left RMS L/R, peak ", sound)
	check(sound.x > .004 and sound.x > sound.y * 1.2 and sound.z < .92, "Missing stereo chord")
	_audio.play_beat({"speaker":"pianist", "piano":"chord"})
	_director.camera.rotate_y(PI)
	_director.piano_contact.emit("chord", 0, Vector3(-6.,1.,.0))
	sound = await _capture_ms(330)
	print("chord from right RMS L/R, peak ", sound)
	check(sound.y > .004 and sound.y > sound.x * 1.2, "Camera did not reverse stereo image")
	_audio.set_paused(true)
	await create_timer(.16).timeout
	var silent: Vector3 = await _capture_ms(120)
	check(silent.z < .0001, "Unexpected spill during pause")
	_audio.set_paused(false)
	music = true


func _run():
	var original_buses := AudioServer.bus_count
	root.add_child(_director)
	_director.add_child(_director.camera)
	_director.camera.set_meta("ear", Vector3(0.,1.,0.))
	root.add_child(_audio)
	_audio.setup(self)
	_audio.bind_director(_director)
	_capture.buffer_length = .75
	var slot := AudioServer.get_bus_effect_count(0)
	AudioServer.add_bus_effect(0, _capture)
	var now := Time.get_ticks_usec()
	_audio.enter(_frame(0,0))
	print("prepare us ", Time.get_ticks_usec() - now)
	check(not _audio.narration_available(), "Dummy must not use OS voice")
	check(not _audio.set_narration(true), "Unexpected voice")
	var sample := {"language":"zh_CN","name":"Huihui","id":"HKEY_LOCAL_MACHINE\\Speech\\Tokens\\TTS_MS_ZH-CN_HUIHUI_11.0"}
	check(Narrator.local_voice(sample), "No local voice")
	sample.name = "Cloud"
	check(not Narrator.local_voice(sample), "Remote voice accepted")
	sample.name = "Huihui"
	sample.language = "en_US"
	check(not Narrator.local_voice(sample), "English voice selected")
	check(_audio._mix._pcm.size() == 40, "Expected 39 instruments and door")
	_piano()
	_transport()
	_arrangements()
	await _mixing()
	var buses := AudioServer.bus_count
	_audio.leave()
	_audio.enter(_frame(0,0))
	check(AudioServer.bus_count == buses, "Reentering allocated more buses")
	_audio.leave()
	AudioServer.remove_bus_effect(0, slot)
	_audio.free()
	_director.free()
	await create_timer(.36).timeout
	check(AudioServer.bus_count == original_buses, "Leaked audio buses")
	if _errors.is_empty():
		print("PASS: stage, piano contacts, transitions, 12 movements, stereo, mute and disposal.")
	quit(0 if _errors.is_empty() else 1)

