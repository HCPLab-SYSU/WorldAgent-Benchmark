extends Node
## Live detective soundtrack. Its only narrative input is the public projection.
## The action clock, automatic dialogue and the audio device remain independent.
const Mixer = preload("res://detective/sound/mixer.gd")
const Chamber = preload("res://detective/sound/chamber.gd")
const Room = preload("res://detective/sound/room.gd")
const Foley = preload("res://detective/sound/foley.gd")
const Narrator = preload("res://detective/sound/narrator.gd")
var _game
var _mix := Mixer.new()
var _music := Chamber.new()
var _room := Room.new()
var _effects := Foley.new()
var _reader := Narrator.new()
var _prepared := false
var _started := false
var _holds := {}
var _frame := {}
var _line := {}
var _muted := true
var _voice_level := 0.
var _music_level := 0.
var _pending_read := false
var narration_enabled := false


func setup(game):
	_game = game


func _prepare():
	if _prepared:
		return
	_mix.setup(self)
	_music.setup(_mix)
	_room.setup(_game, _mix)
	_effects.setup(_mix, _room)
	_prepared = true


func _bind(source, signal_name: StringName, handler: Callable):
	if is_instance_valid(source) and source.has_signal(signal_name) and not source.is_connected(signal_name, handler):
		source.connect(signal_name, handler)


func bind_director(director):
	_room.director = director
	_bind(director, &"footstep", _footstep)
	_bind(director, &"door", _door)
	if is_instance_valid(director) and "dressing" in director:
		_bind(director.dressing, &"piano_contact", _piano_contact)


func _audible() -> bool:
	return _started and not _muted and _holds.is_empty()


func _footstep(role: String, point: Vector3):
	if _audible():
		if "cast" in _game and not _room.actor(role).is_finite():
			return
		_room.place()
		_effects.footstep(role, point)


func _door(room_id: String):
	if _audible():
		_effects.door(room_id)


func _piano_contact(kind: String, index: int, position: Vector3):
	if _audible():
		_room.place()
		_effects.contact(kind, index, position)


func ui(event: String):
	if _audible():
		_effects.ui(event)


func _levels():
	var volume := clampf(_game.volume, 0., 1.)
	var muted: bool = _game.muted or volume <= .001
	if muted and not _muted:
		_effects.mute()
		_music.tick(0., 0., 0., true)
	_muted = muted
	_mix.levels(volume, muted)
	_music_level = _game.prefs.music_level * .01 if _game.music and not _muted else 0.
	var voice := volume * clampf(_game.prefs.voice_level * .01, 0., 1.) if not muted else 0.
	# A SAPI line has its own fixed volume and cannot be attenuated by a Godot bus.
	if not is_equal_approx(voice, _voice_level):
		_reader.stop()
		_voice_level = voice


func enter(frame: Dictionary):
	if _started:
		leave()
	_prepare()
	bind_director(_room.director)
	_started = true
	_levels()
	_mix.start_beds()
	_mix.pause(not _holds.is_empty())
	update_frame(frame, true)


func _projection(frame: Dictionary) -> Dictionary:
	# Only keep the small set of visible values needed to detect a transition.
	var story = frame.get("chronicle") if frame.get("campaign", false) else null
	var task = story.get("task") if story else null
	var history: Array = frame.get("history", [])
	var ids := []
	for item in frame.get("evidence", []):
		ids.append(item.id)
	return {
		"run": frame.get("run_id"), "revision": int(frame.get("revision", 0)),
		"room": frame.get("room", "H"), "time": int(frame.get("time", 0)),
		"campaign": frame.get("campaign", false), "chapter": int(frame.get("chapter", 1)),
		"phase": story.get("phase", "") if story else "", "task": task.get("kind", "") if task else "",
		"action": history.back().get("action", "") if not history.is_empty() else "",
		"evidence": ids, "lights": frame.get("lights", true), "fuel": frame.get("fuel", 0),
		"storm_clear": frame.get("storm_clear", false), "ending": frame.get("ending")
	}


func update_frame(frame: Dictionary, seek: bool = false):
	if not _started:
		return
	_levels()
	var previous := _frame
	_frame = _projection(frame)
	var changed: bool = previous.is_empty() or _frame.run != previous.run
	if not seek and not changed and _frame.revision == previous.revision:
		return
	end_beat()
	if seek or changed or _frame.revision != previous.revision + 1 or _frame.time < previous.time:
		_effects.reset()
		_music.stop()
	elif not _muted and not previous.ending:
		_effects.transition(_frame, previous)
		if not _frame.campaign and frame.get("last") and _frame.action != "wait":
			_line = {"speaker": frame.last.get("speaker", ""), "text": frame.last.get("text", "")}
			_speak()
	_music.cue(_frame)


func play_beat(beat: Dictionary):
	if not _started:
		return
	_reader.stop()
	_pending_read = false
	_line = beat
	_effects.perform(beat)
	if _muted:
		_effects.mute()
	_speak()


func end_beat():
	_line = {}
	_pending_read = false
	_reader.stop()
	if _prepared:
		_effects.end_beat()


func _speak():
	if narration_enabled and not _line.is_empty() and _voice_level > .001:
		_pending_read = not _holds.is_empty()
		if not _pending_read:
			_reader.read(_line, _voice_level)


func set_rate(rate: float):
	_reader.rate = clampf(rate, .7, 2.)


func narration_available() -> bool:
	return _reader.available()


func set_narration(enabled: bool) -> bool:
	narration_enabled = enabled and narration_available()
	_pending_read = false
	_reader.stop()
	if narration_enabled:
		_speak()
	return narration_enabled


func speaking() -> bool:
	return _reader.speaking()


func set_paused(value: bool, source: String = "host"):
	if value:
		_holds[source] = true
	else:
		_holds.erase(source)
	if not _started:
		return
	_levels()
	var paused := not _holds.is_empty()
	_mix.pause(paused)
	_reader.pause(paused)
	if _pending_read and not paused:
		_pending_read = false
		_speak()


func tick(dt: float):
	if not _started or not _holds.is_empty() or dt <= 0.:
		return
	_levels()
	if _muted:
		return
	var voiced := _reader.tick(dt)
	var outside = _line.get("exterior", false)
	var focus: bool = _frame.task == "dial" or _line.get("target") == "clock"
	_room.tick(_frame, true if outside else false, outside is String and outside == "departure", focus, .56 if voiced else 1., dt)
	_effects.tick(dt, voiced)
	var level := .74 if not _frame.task.is_empty() else .94
	if _effects.at_piano():
		level = 0.
	elif voiced:
		level = .25
	elif _line.get("text") and _frame.campaign:
		level = .63
	_music.tick(dt, _music_level, level, _effects.tolling())


func leave():
	if not _started:
		return
	_started = false
	end_beat()
	_effects.reset()
	_music.stop()
	_mix.stop()
	_muted = true
	_holds.erase("film")
	_frame = {}


func _exit_tree():
	if _prepared:
		leave()
		_mix.dispose()

