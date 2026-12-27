extends Node
## 室内乐与风雪按实时时间混音。回放瞬态仅来自连续正放中的位移、门扇和断电。
const Layout = preload("res://walk/layout.gd")
const Salon = preload("res://audio/salon.gd")
const Acoustics = preload("res://audio/acoustics.gd")
const SALON := Vector3(-13.999, 3.88, -1.72)
const HALL_FIRE := Vector3(-5.92, 0.45, -2.93)
const HALL_CLOCK := Vector3(-1.97, 1.74, -5.53)
const STUDY_FIRE := Vector3(-14.5, 0.50, -5.3)
const ENGINE := Vector3(-15.45, 1.216, 21.242)
const SALON_FIRE := SALON + Vector3(0, 0.5, -3.4)
const SALON_CLOCK := SALON + Vector3(4.84, 1.4, -2.42)
const RESPONSES := {
	"waltz": [SALON + Vector3(1.461, 1.15, -.213), .135],
	"chess": [SALON + Vector3(-1.772, .51, -.538), .10],
	"case": [SALON + Vector3(3.487, .37, -2.723), .096],
	"fire": [SALON_FIRE, .15],
	"tray": [SALON + Vector3(-1.219, 1.02, -.787), .10],
}
const WINDOW := SALON + Vector3(-5.5, 1.6, 0)
const LOOPS := ["nocturne","wind","snow","clock","fire","motor"]
const FOLEY := ["relay","page","talk","accept"]
const FLOORS := {"rug": 0.115, "oak": 0.215, "stone": 0.26, "drift": 0.185}
const UI := ["page","talk","accept"]

# Stereo buses keep the listener at the subject even in an orthographic shot.
# The camera alone determines the right vector, including during a pause.
class Voice:
	var player: AudioStreamPlayer
	var panner: AudioEffectPanner
	var muffler: AudioEffectLowPassFilter
	var level := 0.0

	func place(pan: float, cutoff: float, weight: float) -> void:
		panner.pan = lerpf(panner.pan, pan, weight)
		muffler.cutoff_hz = lerpf(muffler.cutoff_hz, cutoff, weight)

	func gain(target: float, weight: float) -> void:
		level = lerpf(level, target, weight)
		player.volume_db = linear_to_db(maxf(level, 0.00001))


var _library := {}
var _layers := {}
var _steps: Array[Voice] = []
var _visitor_distance := 0.
var _windows := {}
var _door: Voice
var _openings := {}
var _door_delay := 0.
var _door_motion := false
var _door_air := 0.
var _interface: Voice
var _detail: Voice
var _sounds := {}
var _response := ""
var _clock_focus := 0.
var _switch: Voice
var _buses: Array[StringName] = []
var _volume := 0.55
var _muted := false
var _music := true
var music_level := 1.
var _salon := false
var _ear := Vector3.ZERO
var _right := Vector3.RIGHT
var _zone := ""
var _smooth := 1.0
var _time := -1.0
var _power := true
var _storm := true
var _phase := {}
var _since_contact := 0.0
var _last_position := Vector2.INF
var _salon_count := 0
var _distance := 0.0
var _heel := -1


func _ready() -> void:
	setup()


func _bus(suffix: String) -> StringName:
	var bus := StringName("Manor_%d_%s" % [get_instance_id(), suffix])
	# Godot 4.5.1 的 add_bus 不加锁，追加时不能让混音线程同时访问总线表。
	AudioServer.lock()
	var index := AudioServer.bus_count
	AudioServer.add_bus()
	AudioServer.unlock()
	AudioServer.set_bus_name(index, bus)
	if not _buses.is_empty():
		AudioServer.set_bus_send(index, _buses[0])
	_buses.append(bus)
	return bus


func _voice(label: String, spatial: bool = true) -> Voice:
	var v := Voice.new()
	v.player = AudioStreamPlayer.new()
	v.player.name = label
	add_child(v.player)
	if spatial:
		v.player.bus = _bus(label)
		v.panner = AudioEffectPanner.new()
		v.muffler = AudioEffectLowPassFilter.new()
		v.muffler.resonance = 0.45
		var index := AudioServer.get_bus_index(v.player.bus)
		AudioServer.add_bus_effect(index, v.muffler)
		AudioServer.add_bus_effect(index, v.panner)
	else:
		v.player.bus = _buses[0]
	v.gain(0.0, 1.0)
	return v


func _load_clip(id: String, loop: bool) -> void:
	var path := "res://audio/%s.ogg" % id
	var clip := AudioStreamOggVorbis.load_from_buffer(FileAccess.get_file_as_bytes(path))
	if clip == null:
		push_error("Cannot decode " + path)
		return
	clip.loop = loop
	_library[id] = clip


func _loop(label: String, id: String, offset: float = 0.0) -> void:
	var v := _voice(label, id != "nocturne")
	_layers[label] = v
	if _library.has(id):
		v.player.stream = _library[id]
		v.player.play(offset)


func setup() -> void:
	if not _buses.is_empty() or not is_inside_tree():
		return
	_bus("mix")
	AudioServer.add_bus_effect(AudioServer.get_bus_index(_buses[0]), AudioEffectHardLimiter.new())
	set_volume(_volume)
	set_muted(_muted)
	for id in LOOPS:
		_load_clip(id, true)
	for id in FOLEY:
		_load_clip(id, false)
	for material in FLOORS:
		for i in 4:
			_load_clip(material + str(i), false)
	_loop("music", "nocturne")
	_loop("winter", "wind")
	_loop("sash", "snow")
	_loop("escapement", "clock")
	_loop("hall", "fire")
	_loop("study", "fire", 7.12)
	_loop("salon", "fire", 15.46)
	_loop("engine", "motor")
	_switch = _voice("switch")
	_windows = Acoustics.windows()
	_door = _voice("sliding")
	_door.player.stream = Acoustics.slide()
	_interface = _voice("interface", false)
	_detail = _voice("detail")
	_sounds = Salon.compose()
	for i in 5:
		_steps.append(_voice("step%d" % i))


func _exit_tree() -> void:
	while not _buses.is_empty():
		var index := AudioServer.get_bus_index(_buses.pop_back())
		if index > 0:
			AudioServer.remove_bus(index)


func set_volume(gain: float) -> void:
	_volume = clampf(gain, 0.0, 1.0)
	if _volume == 0.:
		_stop_detail()
		_stop_contacts()
	if not _buses.is_empty():
		var mix := AudioServer.get_bus_index(_buses[0])
		AudioServer.set_bus_volume_db(mix, linear_to_db(maxf(_volume, 0.00001)))
		AudioServer.set_bus_mute(mix, _muted or _volume == 0.0)


func set_music(enabled: bool) -> void:
	_music = enabled
	if (not enabled or music_level <= 0.) and _response == "waltz":
		_stop_detail()


func set_muted(value: bool) -> void:
	_muted = value
	if value:
		_stop_detail()
		_stop_contacts()
	if not _buses.is_empty():
		AudioServer.set_bus_mute(AudioServer.get_bus_index(_buses[0]), value or _volume == 0.0)


func cue(id: String) -> void:
	if id in UI and _library.has(id) and not _muted and _volume > 0:
		_interface.player.stream = _library[id]
		_interface.gain(0.14 if id == "page" else 0.186, 1.0)
		_interface.player.play()


func _stop_detail() -> void:
	_clock_focus = 0.
	_response = ""
	if _detail:
		_detail.player.stop()


func _place_detail(instant: bool) -> void:
	var source: Array = RESPONSES[_response]
	var gain := _locate(_detail, source[0], source[1], instant)
	if _response == "waltz":
		gain *= music_level
	_detail.gain(gain, 1. if instant else _smooth)


# 仅由试走对白进入节点时调用。普通回答和静物不配提示声。
func salon_cue(target: String, line: String) -> void:
	if not _salon or _muted or _volume <= 0.:
		return
	var id := ""
	if target == "pianist":
		match line:
			"pianist" when _music and music_level > 0.: id = "waltz"
			"ember": id = "fire"
			"pause": id = "tray"
	elif target == line:
		if target == "clock":
			# 让原有擒纵机构靠近，保留节拍和相位。
			_clock_focus = 2.8
		elif target in ["chess", "case", "fire"]:
			id = target
	if id.is_empty():
		return
	_response = id
	_detail.player.stream = _sounds[id]
	_place_detail(true)
	_detail.player.play()


func reset_transport() -> void:
	_visitor_distance = 0.
	_salon = false
	_stop_detail()
	_phase.clear()
	_time = -1.0
	_last_position = Vector2.INF
	_salon_count = 0
	_distance = 0.0
	_since_contact = 0.0
	_openings.clear()
	_door_delay = 0.
	_door_air = 0.
	_door_motion = false
	_stop_contacts()


func _stop_contacts() -> void:
	if _door:
		_door.player.stop()
	if _switch:
		_switch.player.stop()
	for voice in _steps:
		voice.player.stop()


static func _room(p: Vector3) -> String:
	return Acoustics.room(p)


static func _floor(p: Vector3) -> String:
	var zone := _room(p)
	if zone == "salon":
		var local := p - SALON
		return "rug" if Layout.RUG.has_point(Vector2(local.x, local.z)) else "oak"
	return Acoustics.surface(p, zone)


func _locate(v: Voice, pos: Vector3, gain: float, instant: bool = false, portal: bool = false) -> float:
	var relative := pos - _ear
	var distance := relative.length()
	var pan := 0.87 * relative.dot(_right) / maxf(1.6, distance)
	var closed := not portal and _room(pos) != _zone
	var cutoff := 1450.0 if closed else lerpf(14900, 3600, smoothstep(2.0, 18.0, distance))
	v.place(pan, cutoff, 1.0 if instant else _smooth)
	var level := gain / (1.0 + 0.054 * distance * distance)
	return level * (0.24 if closed else 1.0) * (1.0 - smoothstep(15, 23, distance))


func _source(label: String, pos: Vector3, gain: float) -> void:
	var v: Voice = _layers[label]
	v.gain(_locate(v, pos, gain), _smooth)


func preview(camera: Camera3D, dt: float) -> void:
	# 设置页只更新此刻的环境与音乐音量，不触发新的脚步、门声或对白。
	_ambience(camera, dt)
	if _salon and _detail.player.playing:
		_place_detail(false)


func _ambience(camera: Camera3D, dt: float) -> void:
	_ear = camera.get_meta("ear", camera.global_position)
	if _salon:
		_ear += SALON
	_right = camera.global_basis.x.normalized()
	_zone = _room(_ear)
	_smooth = 1.0 - exp(-dt*8.0)
	var weather := 1.0 if _storm else 0.0
	var outside := _zone == "outside"
	var answering := _response == "waltz" and _detail.player.playing
	var score := .056 if answering else .228
	_layers.music.gain(score * music_level if _music else 0.0, 1.0 - exp(-dt * (14. if answering else 2.8)))
	# 进屋后风的高频先收去，厅门合上后只余低沉的底声。
	var air := 1. if outside else _door_air
	var draft := .57 if _zone in ["glass", "shed"] else .35
	_layers.winter.place(0., lerpf(1550., 16000., air), _smooth)
	_layers.winter.gain((.052 + weather * .136) * lerpf(draft, 1., air), 1. - exp(-dt * 3.))
	_source("hall", HALL_FIRE, 0.285)
	_source("study", STUDY_FIRE, 0.265)
	_source("salon", SALON_FIRE, 0.32)
	_source("escapement", SALON_CLOCK if _zone == "salon" else HALL_CLOCK,
			.21 + .18 * smoothstep(0., .7, _clock_focus))
	_source("engine", ENGINE, 0.185 if _power else 0.0)
	if outside:
		_source("sash", _ear + Vector3(-1.2, 0, -1.5), weather * .26)
	elif _zone == "salon":
		_source("sash", WINDOW, weather * .17)
	elif _windows.has(_zone):
		var glass := Vector3.INF
		for point: Vector3 in _windows[_zone]:
			if point.distance_squared_to(_ear) < glass.distance_squared_to(_ear):
				glass = point
		_source("sash", glass, weather * (.215 if _zone == "glass" else .155))
	else:
		_layers.sash.gain(0., _smooth)


func _step(p: Vector3, index: int, actor: String, gain: float) -> void:
	if _muted or _volume <= 0 or _ear.distance_squared_to(p) > 324.0:
		return
	var material := _floor(p)
	var seed_value := actor.hash() + index
	var id := material + str(seed_value % 4)
	if not _library.has(id):
		return
	for v in _steps:
		if v.player.playing:
			continue
		var level := _locate(v, p, gain*FLOORS[material], true)
		if level > 0.002:
			v.player.stream = _library[id]
			v.player.pitch_scale = 0.954 + 0.012 * ((seed_value * 7) % 9)
			v.gain(level, 1.0)
			v.player.play()
		break


func update(frame: Dictionary, camera: Camera3D, playing: bool, speed: float, dt: float) -> void:
	if _salon:
		reset_transport()
		_salon = false
	var now: float = frame.time
	var span := now - _time
	var forward := playing and speed > 0 and _time >= 0 and span > 0 and span <= speed*dt*1.6 + 0.1
	var audible := forward and speed <= 2250.
	_door_motion = audible
	var lost_power: bool = audible and _power and not frame.powered
	_power = frame.powered
	_storm = frame.storm
	_ambience(camera, dt)
	if lost_power and _zone not in ["outside", "shed"] and _library.has("relay") and not _muted and _volume > 0:
		# A local relay and the deceleration of the motor, never a cue for
		# unseen activity. The relay reaches occupied rooms via the wiring.
		_switch.player.stream = _library.relay
		var motor := _locate(_switch, ENGINE, .155, true)
		if _zone != "generator":
			_switch.place(0., 3200., 1.)
		_switch.gain(.082 + motor, 1.)
		_switch.player.play()
	_since_contact += dt
	var nearest := INF
	var actor := ""
	var point := Vector3.ZERO
	for who in frame.poses:
		var pose: Dictionary = frame.poses[who]
		var heel := floori(pose.phase / PI)
		var previous: int = _phase.get(who, heel)
		_phase[who] = heel
		# 回房、返厅和离场途中仍会落脚，已经离开的人不发声。
		if not audible or heel <= previous or pose.walk < 0.06 or pose.status in ["dead", "out"]:
			continue
		var p := Vector3(pose.x, 0.0, pose.z)
		var dist := p.distance_squared_to(_ear)
		# 隔墙的脚步不能压过本室演员。
		if _room(p) != _zone:
			dist *= 4.
		if dist < nearest:
			nearest = dist
			actor = who
			point = p
	# One audible contact per crossing, thinning dense crowds and accelerated
	# footage instead of playing a burst of every skipped step.
	if actor != "" and _since_contact >= 0.105:
		_step(point, _phase[actor], actor, 1.0 - 0.72*smoothstep(560, 2250, speed))
		_since_contact = 0.0
	_time = now


func visitor_step(eye: Vector3, metres: float) -> void:
	if _salon or metres <= 0. or metres > 1.5 or not is_finite(metres):
		return
	_door_motion = true
	var heel := floori(_visitor_distance / .68)
	_visitor_distance += metres
	if floori(_visitor_distance / .68) > heel:
		_step(eye - Vector3.UP * 1.6, heel, "visitor", .78)


# 每帧在 update 和 visitor_step 之后传入实际门扇开度。模型复用数组，
# 历史只存标量。跳转时接收新位置，不能在下一帧补播。
func update_doors(doors: Array, dt: float) -> void:
	if _salon:
		return
	_door_delay = maxf(0., _door_delay - dt)
	_door_air = 0.
	var nearest := 3.25 * 3.25
	var center := Vector3.INF
	var opening := false
	for door in doors:
		var anchor: Vector3 = door[0]
		var amount: float = door[1]
		var previous: float = _openings.get(anchor, amount)
		_openings[anchor] = amount
		var at := anchor + Vector3.UP * 1.17
		var dist := at.distance_squared_to(_ear)
		if dist > 3.25 * 3.25:
			continue
		if amount > 0. and _zone != "outside":
			for side in [Vector3.RIGHT, Vector3.LEFT, Vector3.FORWARD, Vector3.BACK]:
				if _room(at + side * .32) == "outside":
					_door_air = maxf(_door_air, amount * (1. - smoothstep(1., 10., dist)))
					break
		# 只跟随连续滑动，略过整扇突变、远处开合和停在临界点的抖动。
		if not _door_motion or dist >= nearest or absf(amount - previous) > .60:
			continue
		if (previous < .3 and amount >= .3) or (previous > .65 and amount <= .65):
			nearest = dist
			center = at
			opening = amount > previous
	_door_motion = false
	if not center.is_finite() or _muted or _volume <= 0. or _door_delay > 0.:
		return
	_door.gain(_locate(_door, center, .135, true, true), 1.)
	_door.player.pitch_scale = 1.04 if opening else .92
	_door.player.play()
	_door_delay = .62


func update_salon(position: Vector2, metres: float, camera: Camera3D, dt: float,
		phase: float = -1.0) -> void:
	if not _salon:
		reset_transport()
		_salon = true
		_storm = true
		_power = true
	_ambience(camera, dt)
	_clock_focus = maxf(0., _clock_focus - dt)
	if _detail.player.playing:
		_place_detail(false)
	_distance += maxf(metres, 0.0)
	var heel := floori(phase/PI) if phase >= 0 else floori(_distance/0.5918 + 0.386)
	if _last_position.is_finite() and position.distance_squared_to(_last_position) > 1.0e-12 and heel != _heel:
		_salon_count += 1
		_step(SALON + Vector3(position.x, 0, position.y), _salon_count, "detective", 1.16)
	_last_position = position
	_heel = heel
