extends RefCounted
## A dry stereo desk, seven room channels, and independent chamber music.
## Panning from the subject's point of view also works for orthographic shots.
const Library = preload("res://cinema/mixing/library.gd")
const Acoustics = preload("res://audio/acoustics.gd")
const BANK := "res://detective/sound/instruments.bin"
const SPREAD := [-.83, -.57, -.28, 0., .28, .57, .83]
const BEDS := ["wind", "snow", "fire", "clock", "motor"]
const POOL := 24

var _host: Node
var _buses: Array[StringName] = []
var _room := AudioEffectReverb.new()
var _library := Library.new()
var _pcm := {}
var _pool: Array[AudioStreamPlayer] = []
var _next := 0
var _paused := false
var _muted := false
var _volume := -1.
var stage: Array[StringName] = []
var orchestra: Array[StringName] = []
var beds := {}
var master: StringName
var music: StringName
var dry: StringName


func _bus(label: String, parent: StringName = &"Master") -> StringName:
	var bus := StringName("NinthBell_%d_%s" % [_host.get_instance_id(), label])
	# Keep all child sends to the left, where Godot mixes the parent afterwards.
	AudioServer.lock()
	var idx := AudioServer.bus_count
	AudioServer.add_bus()
	AudioServer.unlock()
	AudioServer.set_bus_name(idx, bus)
	AudioServer.set_bus_send(idx, parent)
	_buses.append(bus)
	return bus


func _effect(bus: StringName, effect: AudioEffect):
	AudioServer.add_bus_effect(AudioServer.get_bus_index(bus), effect)


func _pan(bus: StringName, value: float) -> AudioEffectPanner:
	var effect := AudioEffectPanner.new()
	effect.pan = value
	_effect(bus, effect)
	return effect


func player(label: String, bus: StringName) -> AudioStreamPlayer:
	var p := AudioStreamPlayer.new()
	p.name = label
	p.bus = bus
	p.volume_linear = 0.
	_host.add_child(p)
	return p


func setup(host: Node):
	_host = host
	master = _bus("Mix")
	var limiter := AudioEffectHardLimiter.new()
	limiter.ceiling_db = -1.6
	_effect(master, limiter)
	levels(0., true)
	dry = _bus("Stage", master)
	_room.room_size = .52
	_room.predelay_msec = 19.
	_room.damping = .68
	_room.wet = .12
	_room.dry = 1.
	_effect(dry, _room)
	for i in SPREAD.size():
		var seat := _bus("Position%d" % i, dry)
		_pan(seat, SPREAD[i])
		stage.append(seat)
	music = _bus("Music", master)
	var hall := AudioEffectReverb.new()
	hall.room_size = .67
	hall.damping = .58
	hall.spread = .93
	hall.predelay_msec = 27.
	hall.wet = .21
	hall.dry = .94
	_effect(music, hall)
	for i in 3:
		var seat := _bus("Desk%d" % i, music)
		_pan(seat, [-.23, .28, .04][i])
		orchestra.append(seat)
	for label in BEDS:
		var bus := _bus(label, dry)
		var low := AudioEffectLowPassFilter.new()
		low.resonance = .45
		low.cutoff_hz = 12000.
		_effect(bus, low)
		var pan := _pan(bus, 0.)
		var p := player(label, bus)
		p.stream = _library.clip("res://audio/%s.ogg" % label, true)
		beds[label] = {"player": p, "pan": pan, "filter": low, "gain": 0.}
	for i in POOL:
		_pool.append(player("Foley%d" % i, dry))
	_read_bank()
	_pcm["door"] = Acoustics.slide()


func _read_bank():
	var f := FileAccess.open(BANK, FileAccess.READ)
	if not f or f.get_buffer(8).get_string_from_ascii() != "NINTHP01":
		push_warning("侦探模式音色文件不可用，保留环境与动作录音。")
		return
	var hz := f.get_32()
	var count := f.get_32()
	if hz != 24000 or count != 39:
		push_warning("侦探模式乐器文件版本不符。")
		return
	for i in count:
		var label := f.get_buffer(12).get_string_from_ascii()
		var length := f.get_32()
		if length <= 0 or length > hz * 7 or f.get_position() + 2 * length > f.get_length():
			push_warning("侦探模式音色文件不完整。")
			return
		var sound := AudioStreamWAV.new()
		sound.format = AudioStreamWAV.FORMAT_16_BITS
		sound.mix_rate = hz
		sound.data = f.get_buffer(2 * length)
		_pcm[label] = sound


func clip(label: String) -> AudioStream:
	if _pcm.has(label):
		return _pcm[label]
	if label.begins_with("res://"):
		return _library.clip(label)
	return null


func levels(volume: float, muted: bool):
	if _volume != volume:
		_volume = volume
		AudioServer.set_bus_volume_linear(AudioServer.get_bus_index(master), maxf(.00001, volume))
	if _muted != muted:
		_muted = muted
		if muted:
			hush()
		AudioServer.set_bus_mute(AudioServer.get_bus_index(master), muted or _paused)


func pause(value: bool):
	if _paused == value:
		return
	_paused = value
	AudioServer.set_bus_mute(AudioServer.get_bus_index(master), value or _muted)
	for p in _host.get_children():
		if p is AudioStreamPlayer:
			p.stream_paused = value


func start_beds():
	for label in beds:
		var bed: Dictionary = beds[label]
		bed.gain = 0.
		bed.player.volume_linear = 0.
		if bed.player.stream:
			bed.player.play()


func bed(label: String, level: float, pan: float, cutoff: float, dt: float):
	var b: Dictionary = beds[label]
	var weight := 1. - exp(-dt * 6.)
	b.gain = lerpf(b.gain, level, weight)
	b.player.volume_linear = b.gain
	b.pan.pan = lerpf(b.pan.pan, pan, weight)
	b.filter.cutoff_hz = lerpf(b.filter.cutoff_hz, cutoff, weight)


func echo(wet: float, dt: float):
	_room.wet = lerpf(_room.wet, wet, 1. - exp(-dt * 3.))


func strike(label: String, level: float, pan: float, pitch: float, group: String):
	if level <= .0001 or _muted or _paused:
		return
	var stream := clip(label)
	if not stream:
		return
	# Find a free chair. Quiet incidental sounds can never steal a piano key.
	var found := -1
	for offset in POOL:
		var i := (_next + offset) % POOL
		var player := _pool[i]
		if not player.playing:
			found = i
			break
		if player.get_meta("part", "") in ["movement", "gesture", "ui"] and found == -1:
			found = i
	if found < 0:
		return
	_next = (found + 1) % POOL
	var p := _pool[found]
	p.stop()
	p.set_meta("part", group)
	p.stream = stream
	p.bus = master if group == "ui" else stage[clampi(roundi(pan * 3.6) + 3, 0, 6)]
	p.volume_linear = clampf(level, .00001, 1.)
	p.pitch_scale = clampf(pitch, .45, 2.5)
	p.play()


func hush(group: String = ""):
	for p in _pool:
		if group == "" or p.get_meta("part", "") == group:
			p.stop()


func stop():
	pause(false)
	levels(0., true)
	for b in beds.values():
		b.player.stop()


func dispose():
	while not _buses.is_empty():
		var idx := AudioServer.get_bus_index(_buses.pop_back())
		if idx > 0:
			AudioServer.remove_bus(idx)

