extends SceneTree
## Actual visible keys, the pianist's hands and the detective sound pool.
## This test advances the dressing clock without changing the world or a save.
const Estate = preload("res://manor/estate.gd")
const Cast = preload("res://actors/cast.gd")
const Dressing = preload("res://detective/scenery/set_dressing.gd")
const Sound = preload("res://detective/sound/soundscape.gd")
const Cues = preload("res://detective/sound/piano_cues.gd")
const Keyboard = preload("res://detective/scenery/keybed.gd")
const Mixer = preload("res://detective/sound/mixer.gd")
var stage := Estate.new()
var cast := Cast.new()
var camera := Camera3D.new()
var dressing := Dressing.new()
var sound := Sound.new()
var prefs := {"voice_level": 100, "music_level": 100}
var volume := .62
var music := true
var muted := false
var _count := 0
var _pitch_count := 0
var _failed := false
var _at := 0.
var _rate := 30.
var _before := 0


func _initialize():
	if AudioServer.get_driver_name() != "Dummy":
		printerr("Please use --audio-driver Dummy.")
		quit(2)
		return
	call_deferred("_run")


func _run():
	root.add_child(stage)
	stage.begin(0.)
	for info in stage.record.assets:
		if info.id == "hall":
			stage.install(info)
	root.add_child(cast)
	cast.add_actor("pianist")
	root.add_child(camera)
	root.add_child(dressing)
	dressing.setup(self)
	var frame := {"run_id":"dummy", "room":"H", "campaign":true, "time":0, "chapter":1}
	dressing.update_frame(frame)
	root.add_child(sound)
	sound.setup(self)
	sound.bind_director(self)
	# The scene immediately notifies the player before this observer.
	dressing.piano_contact.connect(_strike)
	sound.enter(frame)
	for fps in [24., 60.]:
		_rate = fps
		_count = 0
		_pitch_count = 0
		for cue in ["double", "signal", "chord", "black", "hover", "score", "single"]:
			var beat := {"speaker":"pianist", "piano":cue, "duration":3.4, "text":"请仔细听。"}
			dressing.play_beat(beat)
			sound.play_beat(beat)
			var prior := _count
			var shot := dressing.insert_view()
			camera.set_meta("ear", shot.get("aim", Vector3.ZERO))
			for i in roundi(3.4 * fps):
				_at = (i + 1) / fps
				_before = sound._mix._next
				dressing.tick(1./fps)
				sound.tick(1./fps)
			_expect(_count - prior == Cues.events(cue, 3.4).size(), "Contact count for " + cue)
			sound.end_beat()
			await process_frame
		_expect(_pitch_count == 12 and _count == 7, "Wrong number of keys")
		print("Piano at %d fps: %d contacts, %d keys" % [fps, _count, _pitch_count])
	dressing.leave()
	sound.leave()
	sound.free()
	dressing.free()
	camera.free()
	cast.free()
	stage.free()
	await create_timer(.35).timeout
	quit(1 if _failed else 0)


func _expect(value: bool, issue: String):
	if not value:
		_failed = true
		printerr("FAILED ", issue)


func _strike(kind: String, index: int, pos: Vector3):
	var event: Array = Cues.events(kind, 3.4)[index]
	_expect(_at >= event[0] - .00001 and _at < event[0] + 1./_rate + .00001, kind + ": missed the touch frame")
	_expect(pos.is_finite(), "Non-finite keyboard source")
	_expect(sound._mix._next == (_before + event[2].size()) % Mixer.POOL, kind + ": missing audio attack")
	for pitch in event[2]:
		var key: MeshInstance3D = dressing._music._keys._pieces[pitch]
		var rest := Keyboard.point(pitch)
		var depressed := key.transform * rest
		_expect(depressed.y < rest.y - .003, "Unpressed note " + str(pitch))
		_pitch_count += 1
	_count += 1

