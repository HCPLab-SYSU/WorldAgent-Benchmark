extends Node
## 所有起音、转场与闪避都用影片秒。录制慢帧时不能依据墙钟或播放设备延迟纠偏。
const Library = preload("mixing/library.gd")
const SCORES := ["snow", "doubt", "hearth", "blackout", "danger", "truth"]
const SFX := {
	"cut": .30, "shiver": .33, "recall": .32,
	"knock": .41, "needle": .46, "thud": .43, "glass": .36, "dull": .36,
}
# 两次杯响的增益相同，区别只来自杯沿和余振。对白以外还需给这些声音让位。
const SPOTLIGHT := {
	"knock": [.26, 1.18], "glass": [.22, 1.4], "dull": [.22, 1.4],
	"cut": [.15, 2.6], "needle": [.22, 1.6],
}
const ROOMS := {
	# 风、窗雪、壁炉、机械钟、发电机
	"hall":     [.041, .053, .14, .038, .0],
	"winter":   [.139, .195, .0, .0, .0],
	"quiet":    [.021, .024, .0, .035, .0],
	"engine":   [.035, .018, .0, .0, .105],
	"blackout": [.057, .075, .0, .03, .0],
}
const MOTIFS := {"hearth": .084, "steam": .078}
const FADE := 1.45
const FPS := 30.
var _arrangement: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/mixing/arrangement.json"))
var _props: Array = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/music/foley.json"))
var _prop_tracks: Array[AudioStreamPlayer] = []
var _library := Library.new()
var _buses: Array[StringName] = []
var _rooms: Array[AudioStreamPlayer] = []
var _effects: Array[AudioStreamPlayer] = []
var _speech: AudioStreamPlayer
var _surface: AudioStreamPlayer
var _keys: AudioStreamPlayer
var _track: AudioStreamPlayer
var _tail: AudioStreamPlayer
var _score := ""
var _score_start := -1.0
var _fade_start := -1.0
var _line := ""
var _line_start := -1.0
var _pending := {}
var _now := -1.0
var _previous := -1.0
var _paused := false
var _duck := 0.0
var _score_level := 1.0
var music_level := 1.0
var voice_level := 1.0
var _next_check := 0.0
var _recording := false


func _bus(label: String) -> int:
	var id := StringName("Cinema_%d_%s" % [get_instance_id(), label])
	# Godot 4.5.1 的 add_bus 不加锁，追加时不能让混音线程同时访问总线表。
	AudioServer.lock()
	var index := AudioServer.bus_count
	AudioServer.add_bus()
	AudioServer.unlock()
	AudioServer.set_bus_name(index, id)
	if not _buses.is_empty():
		AudioServer.set_bus_send(index, _buses[0])
	_buses.append(id)
	return index


func _player(label: String, bus: int = 0) -> AudioStreamPlayer:
	var player := AudioStreamPlayer.new()
	player.name = label
	player.bus = _buses[bus]
	add_child(player)
	return player


func _setup() -> void:
	_recording = not Engine.get_write_movie_path().is_empty()
	var limiter := AudioEffectHardLimiter.new()
	limiter.ceiling_db = -1.2
	AudioServer.add_bus_effect(_bus("Mix"), limiter)
	var disc := _bus("Disc")
	var high := AudioEffectHighPassFilter.new()
	var low := AudioEffectLowPassFilter.new()
	high.cutoff_hz = 170.0
	low.cutoff_hz = 3900.0
	high.resonance = .45
	low.resonance = .45
	AudioServer.add_bus_effect(disc, high)
	AudioServer.add_bus_effect(disc, low)
	var wood := AudioEffectLowPassFilter.new()
	wood.cutoff_hz = 2450.
	wood.resonance = .45
	AudioServer.add_bus_effect(disc, wood)
	_speech = _player("Speech")
	_surface = _player("Stylus", 1)
	_surface.stream = Library.surface_noise()
	_surface.volume_linear = .105
	_keys = _player("Piano")
	_keys.stream = _library.clip("res://cinema/music/keys.ogg")
	for take in _props:
		var folder := "sound" if take.name.begins_with("motifs/") else "music"
		var player := _player("Prop%d" % _prop_tracks.size() if folder == "sound" else take.name)
		player.stream = _library.clip("res://cinema/%s/%s.ogg" % [folder, take.name])
		_prop_tracks.append(player)
	_track = _player("ScoreA")
	_tail = _player("ScoreB")
	# 近处的杯响需要从风声里分辨出来，室内用隔着窗的风雪和慢燃的壁炉。
	var beds := {"snow":"cinema/music/snow_window", "fire":"cinema/music/hearth_fire"}
	for id in ["wind", "snow", "fire", "clock", "motor"]:
		var layer := _player(id)
		layer.stream = _library.clip("res://%s.ogg" % beds.get(id, "audio/" + id), true)
		_rooms.append(layer)
	for id in MOTIFS:
		var layer := _player(id)
		layer.stream = _library.clip("res://cinema/sound/motifs/%s.ogg" % id, true)
		_rooms.append(layer)
	for i in 4:
		_effects.append(_player("Accent%d" % i))


func sync(cue: Dictionary) -> void:
	if _buses.is_empty():
		_setup()
	_now = float(cue.seconds)
	var dt := _now - _previous
	var seek := bool(cue.get("seek", false)) and _now != _previous
	var jump := _previous < 0.0 or seek or dt < 0.0 or dt > .5
	var volume := clampf(cue.get("volume", 1.0), 0.0, 1.0)
	var silent := bool(cue.get("muted", false)) or volume <= 0.0
	var mix := AudioServer.get_bus_index(_buses[0])
	AudioServer.set_bus_volume_linear(mix, volume)
	AudioServer.set_bus_mute(mix, silent or not cue.playing)
	if jump:
		for player in get_children():
			player.stop()
		_pending.clear()
		_previous = -1.0
	if _paused != (not cue.playing):
		_paused = not cue.playing
		for player in get_children():
			# Godot 暂停流之后 playing 也为 false，不能据此筛掉恢复中的轨道。
			player.stream_paused = _paused
	if _paused:
		# 换语言后不能在恢复的首个音频缓冲里放出原来那一句。
		if _line != cue.get("voice", "") or not cue.get("voiced", true) or voice_level <= 0.:
			_speech.stop()
			_line = ""
		if not cue.get("record", false) or not cue.get("voiced", true) or voice_level <= 0.:
			_surface.stop()
		if music_level <= 0. or not cue.get("music", true):
			_track.stop()
			_tail.stop()
			_score = ""
		return
	var check := not _recording and not jump and _now >= _next_check
	if check or jump:
		_next_check = _now + .6
	var talking := _dialogue(cue, jump, check)
	var lead := float(cue.get("voice_start", 0.0)) - _now
	var incoming: bool = voice_level > 0. and cue.get("voiced", true) and cue.get("voice", "") != "" and lead > 0. and lead <= .12
	var target := 1.0 if talking or incoming else 0.0
	var weight := 1.0 - exp(-dt * (25.0 if talking else 2.1)) if not jump else 1.0
	_duck = lerpf(_duck, target, weight)
	# 在试压片的无声间隔留下钟声。保留片尾独奏的力度。
	var listening: bool = cue.get("ambience", "") == "quiet" and cue.get("score", "") == "doubt" \
			and cue.get("voice", "") == "" and cue.get("sfx", "") == ""
	var focus := .12 if listening else 1.
	var accent: Array = SPOTLIGHT.get(cue.get("sfx", ""), [])
	var age := _now - float(cue.get("sfx_start", 0.))
	if not accent.is_empty() and age >= -.12 and age < accent[1]:
		focus = accent[0]
	var rate := 32. if focus < _score_level else 2.25
	_score_level = lerpf(_score_level, focus, 1. if jump else 1. - exp(-dt * rate))
	_music(cue, jump, check)
	_performance(_keys, _arrangement["keys"], jump, check)
	for i in _props.size():
		_performance(_prop_tracks[i], _props[i], jump, check)
	_ambience(cue, jump, check, dt, listening)
	_accents(cue, silent)
	_previous = _now


func _align(player: AudioStreamPlayer, position: float, restart: bool, check: bool) -> void:
	if not player.stream:
		return
	var length := player.stream.get_length()
	var offset := fposmod(position, length)
	if restart:
		player.play(offset)
	elif check:
		var drift := absf(player.get_playback_position() - offset)
		if drift > .16 and length - drift > .16:
			player.seek(offset)


func _dialogue(cue: Dictionary, jump: bool, check: bool) -> bool:
	var voiced := bool(cue.get("voiced", true)) and voice_level > 0.
	var disc := voiced and bool(cue.get("record", false))
	var door := bool(cue.get("door", false))
	# 门板只改变距离和频响。唱针只在确实听到唱片的段落启用。
	var bus := AudioServer.get_bus_index(_buses[1])
	for i in 3:
		var enabled := door if i == 2 else disc
		if AudioServer.is_bus_effect_enabled(bus, i) != enabled:
			AudioServer.set_bus_effect_enabled(bus, i, enabled)
	if disc:
		_surface.volume_linear = .105 * voice_level
		_align(_surface, _now, jump or not _surface.playing, check)
	elif _surface.playing:
		_surface.stop()
	var id := String(cue.get("voice", ""))
	var start := float(cue.get("voice_start", 0.0))
	var offset := _now - start
	var duration := float(cue.get("voice_length", 0.0))
	if not voiced or id.is_empty() or offset < 0.0 or offset >= duration:
		if _speech.playing:
			_speech.stop()
		_line = ""
		return false
	var destination := _buses[1 if disc or door else 0]
	_speech.volume_linear = (1.20 if disc else .94) * (.82 if door else 1.) * voice_level
	if jump or id != _line or start != _line_start or _speech.bus != destination:
		_line = id
		_line_start = start
		_speech.stream = _library.clip("res://cinema/voice/%s.ogg" % id, false, true)
		_speech.bus = destination
		if _speech.stream and offset < _speech.stream.get_length():
			_speech.play(offset)
	elif check and _speech.playing and absf(_speech.get_playback_position() - offset) > .14:
		_speech.seek(offset)
	return _speech.playing


func _performance(player: AudioStreamPlayer, take: Dictionary, jump: bool, check: bool) -> void:
	# 钢琴与道具动作共用影片时钟，提前启动同一段短录音。跳转只接续对应位置的余音。
	var age: float = _now - take.start / FPS
	if age < 0. or age >= take.frames / FPS or not player.stream:
		if player.playing:
			player.stop()
		return
	player.volume_linear = lerpf(take.gain, take.speech_gain, _duck)
	if jump or _previous < take.start / FPS:
		player.play(age)
	elif check and player.playing and absf(player.get_playback_position() - age) > .09:
		player.seek(age)


func _score_envelope(id: String) -> float:
	# 留白期间配乐继续走时，听觉重点回到现场。跳至渐变中途也从同一增益起。
	var frame := _now * FPS
	for rest in _arrangement.rests:
		var f: Array = rest.frames
		if rest.score == id and frame >= f[0] and frame <= f[3]:
			return 1. - smoothstep(f[0], f[1], frame) + smoothstep(f[2], f[3], frame)
	return 1.


func _music(cue: Dictionary, jump: bool, check: bool) -> void:
	var id := String(cue.get("score", ""))
	var start := float(cue.get("score_start", 0.0))
	if not cue.get("music", true) or music_level <= 0. or not id in SCORES or _now < start:
		_track.stop()
		_tail.stop()
		_score = ""
		return
	var change := jump or _score != id or _score_start != start
	if change:
		_tail.stop()
		var retiring := _track
		_track = _tail
		_tail = retiring
		_score = id
		_score_start = start
		_fade_start = _now
		_track.stream = _library.clip("res://cinema/music/%s.ogg" % id, true)
	var gain := lerpf(.365, .183, _duck) * _score_level * _score_envelope(id) * music_level
	var blend := smoothstep(0., FADE, _now - _fade_start) if _tail.playing else 1.0
	_track.volume_linear = gain * sqrt(blend)
	_align(_track, _now - start, change, check)
	if _tail.playing:
		_tail.volume_linear = gain * sqrt(1.0 - blend)
		if blend >= 1.0:
			_tail.stop()


func _ambience(cue: Dictionary, jump: bool, check: bool, dt: float, listening: bool) -> void:
	var ambience := String(cue.get("ambience", "hall"))
	var base := String(cue.get("ambience_base", "blackout" if ambience == "steam" else "hall"))
	var levels: Array = ROOMS.get(ambience, ROOMS.get(base, ROOMS.hall))
	var stop_at: Array = _arrangement.get("wind_stop", [])
	var weight := 1.0 if jump else 1.0 - exp(-dt * 3.5)
	for i in _rooms.size():
		var layer := _rooms[i]
		var gain := 0.
		if i < levels.size():
			gain = .11 if listening and i == 3 else float(levels[i])
		elif layer.name == ambience:
			gain = MOTIFS[ambience]
		# 镜头切向窗外时保持上一个房间的风压，避免先突然变响。倒放按片时还原。
		var fading: bool = i < 2 and not stop_at.is_empty() and _now * FPS >= stop_at[0]
		if fading:
			gain = ROOMS.blackout[i] * (1. - smoothstep(stop_at[0], stop_at[1], _now * FPS))
		gain *= lerpf(1.0, .60, _duck)
		layer.volume_linear = gain if fading else lerpf(layer.volume_linear, gain, weight)
		if layer.volume_linear < .0001:
			if layer.playing:
				layer.stop()
		else:
			_align(layer, _now, jump or not layer.playing, check)


func _accents(cue: Dictionary, silent: bool) -> void:
	# 预告可以只出现一帧。只在跨过起点时触发，跳转不追补，换镜也保留余音。
	var id := String(cue.get("sfx", ""))
	if id == "blow":
		id = "thud"
	var start := float(cue.get("sfx_start", 0.0))
	if id in SFX and start > _previous and (_previous >= 0.0 or start >= _now - .0001):
		_pending[start] = id
	for at: float in _pending.keys():
		if at > _now:
			continue
		var effect: String = _pending[at]
		_pending.erase(at)
		if silent:
			continue
		for player in _effects:
			if player.playing:
				continue
			player.stream = _library.clip("res://cinema/music/%s.ogg" % effect)
			player.volume_linear = SFX[effect] * lerpf(1., .74, _duck)
			if player.stream:
				player.play()
			break


func stop() -> void:
	for player in get_children():
		player.stop()
		player.free()
	_release_buses()
	_rooms.clear()
	_effects.clear()
	_prop_tracks.clear()
	_pending.clear()
	_previous = -1.0
	_paused = false
	_library = Library.new()


func _release_buses() -> void:
	while not _buses.is_empty():
		var index := AudioServer.get_bus_index(_buses.pop_back())
		if index > 0:
			AudioServer.remove_bus(index)


func _exit_tree() -> void:
	_release_buses()
