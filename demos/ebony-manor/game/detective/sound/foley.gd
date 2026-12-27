extends RefCounted
## Schedule only public actions. Changing a page or seeking through history
## must not replay a clue, the loss of power, or a bell.
const Piano = preload("res://detective/sound/piano_cues.gd")
const Room = preload("res://detective/sound/room.gd")
const GESTURES := {
	"read": [["leaf", .12, .076, 1.], ["leaf", .34, .035, 1.38]],
	"write": [["tap", .29, .043, 1.62], ["nib", .36, .068, .96],
		["nib", .53, .054, 1.28], ["nib", .64, .056, .88], ["nib", .91, .041, 1.15]],
	"inspect": [["cloth", .08, .064, 1.09], ["tap", .43, .048, 1.29]],
	"offer": [["leaf", .16, .056, .84], ["cloth", .36, .069, 1.04]],
	"hold": [["cloth", .08, .058, .9], ["leaf", .31, .028, .95]],
	"point": [["cloth", .15, .047, 1.37]],
	"refuse": [["cloth", .12, .053, 1.22], ["cloth", .36, .047, 1.13]],
	"think": [["cloth", .24, .039, .81]],
	"nod": [["cloth", .18, .032, 1.25]],
	"turn": [["sole", .06, .084, 1.08], ["cloth", .17, .073, .79]],
	"startle": [["cloth", .03, .089, 1.38], ["sole", .16, .14, 1.04]]
}
const NEAR := {"wide": .59, "two": .78, "close": 1., "over": .88, "detail": 1.17}
const INTENSITY := {"urgent": 1.1, "angry": 1.15, "soft": .74, "sad": .79}
const METAL := "res://cinema/sound/motifs/turn_key.ogg"
const PAPER := "res://audio/page.ogg"
const LABELS := {
	"page": [PAPER, .133, 1.], "open": [PAPER, .113, .95],
	"close": [PAPER, .087, 1.28], "select": ["tap", .067, 1.23],
	"talk": ["res://audio/talk.ogg", .145, 1.],
	"accept": ["res://audio/accept.ogg", .168, 1.],
	"confirm": ["res://audio/accept.ogg", .168, 1.],
	"error": ["sole", .127, .79], "dial": ["tap", .102, 1.77],
	"pin": ["nib", .089, 1.38], "evidence": ["leaf", .115, 1.]
}
var _mix
var _room: Room
var _queue := []
var _step_index := {}
var _elapsed := 0.
var _last_step := -1.
var _last_click := -1.
var _gesture_role := ""
var _piano := ""
var _notes: Array = []
var _played := 0
var _next_pulse := -1.
var _strikes := 0
var _bell_gain := .0
var _duck := 1.
var _toll_until := -1.


func setup(mixer, room: Room):
	_mix = mixer
	_room = room


func reset():
	mute()
	end_beat()


func mute():
	# Keep the armed key and the notes already played. Restoring sound should
	# admit future hammer contacts without replaying old ones.
	_queue.clear()
	_step_index.clear()
	_elapsed = 0.
	_last_step = -1.
	_last_click = -1.
	_next_pulse = -1.
	_strikes = 0
	_toll_until = -1.
	_mix.hush()


func _queue_sound(name: String, delay: float, gain: float, pan: float = 0., rate: float = 1., group: String = "action"):
	_queue.append({
		"at": _elapsed + delay, "name": name, "gain": gain, "pan": pan, "rate": rate, "group": group
	})


func tick(dt: float, voiced: bool):
	_elapsed += dt
	_duck = lerpf(_duck, .57 if voiced else 1., 1. - exp(-dt * (12. if voiced else 4.4)))
	if _strikes > 0 and _elapsed >= _next_pulse:
		var level := _bell_gain * (1. - (9 - _strikes) * .03)
		var pan := _room.pan(Room.EstateSfx.HALL_CLOCK)
		_mix.strike("bronze", level * _duck, pan, 1., "bell")
		_strikes -= 1
		_next_pulse += .69
	for i in range(_queue.size() - 1, -1, -1):
		var cue: Dictionary = _queue[i]
		if cue.at > _elapsed:
			continue
		_queue.remove_at(i)
		var side: float = cue.pan
		if cue.group == "gesture":
			side = _room.pan(_room.actor(_gesture_role))
		_mix.strike(cue.name, cue.gain * _duck, side, cue.rate, cue.group)


func tolling() -> bool:
	return _elapsed < _toll_until


func at_piano() -> bool:
	return not _piano.is_empty()


static func control_sound(tag: String) -> String:
	if tag in LABELS:
		return tag
	# A tap on "next" is silent. It must not imitate a metronome or a key.
	if tag in ["film_next", "film_prev", "film_audio"]:
		return ""
	if tag in ["film_log", "film_journal"]:
		return "open"
	var part := tag.get_slice(":", 0)
	var field := tag.get_slice(":", 1) if tag.contains(":") else ""
	if field in ["back", "exit", "close", "cancel", "exit_review"] or tag == "film_log_back":
		return "close"
	if field in ["submit", "commit", "confirm", "save", "advance", "begin"]:
		return "confirm"
	if field in ["journal", "map", "history", "leads", "guide", "notes"]:
		return "open"
	if tag.begins_with("lab:next:") or tag.begins_with("lab:prev:") or tag in ["short:plus", "short:minute"]:
		return "dial"
	if tag.begins_with("lab:press:") or field == "replay":
		return "talk"
	if part == "artifact" and field in ["face", "zoom", "lens", "light"]:
		return "dial"
	if field in ["proof", "evidence", "answer", "mark", "relation", "link", "source"]:
		return "pin"
	if part in ["history", "journal", "evidence", "leads"] or field in ["read", "hint", "excerpt", "scope"]:
		return "page"
	return "select"


func ui(id: String):
	if _elapsed - _last_click < .045 or (at_piano() and id.begins_with("film_")):
		return
	var kind := control_sound(id)
	if kind.is_empty():
		return
	var cue: Array = LABELS[kind]
	_mix.strike(cue[0], cue[1], 0., cue[2], "ui")
	_last_click = _elapsed


func footstep(role: String, point: Vector3):
	if _elapsed - _last_step < .073:
		return
	var heel: int = _step_index.get(role, 0) + 1
	_step_index[role] = heel
	_room.step(role, point, heel, _duck * (1. if role == "detective" else .83))
	_last_step = _elapsed


func door(room_id: String):
	var side := .36 if room_id in ["M", "G", "C", "A", "I", "T", "D"] else -.36
	_mix.strike("door", .15 * _duck, side, .95 if room_id in ["G", "Y"] else 1.02, "movement")
	_queue_sound("res://cinema/music/latch.ogg", .28, .121, side, 1., "movement")


func end_beat():
	_piano = ""
	_gesture_role = ""
	_notes = []
	_played = 0
	for i in range(_queue.size() - 1, -1, -1):
		if _queue[i].group == "gesture":
			_queue.remove_at(i)
	_mix.hush("gesture")
	_mix.hush("keys")


func perform(beat: Dictionary):
	end_beat()
	_piano = String(beat.get("piano", ""))
	if at_piano():
		_notes = Piano.events(_piano, float(beat.get("duration", 3.)))
		return
	_gesture_role = String(beat.get("speaker", ""))
	var strength: float = NEAR.get(beat.get("shot", ""), .9) * INTENSITY.get(beat.get("mood", ""), 1.)
	var rate := 1. + sin(String(beat.get("text", "")).length() * 21.) * .047
	for cue in GESTURES.get(beat.get("gesture", ""), []):
		_queue_sound(cue[0], cue[1], strength * cue[2], 0., cue[3] * rate, "gesture")


func contact(kind: String, index: int, position: Vector3):
	# The animation owns the instant of impact. A stale or already delivered
	# contact cannot retrigger the sound, even if the hand is held on the key.
	if kind != _piano or index < 0 or index >= _notes.size() or _played & (1 << index):
		return
	_played |= 1 << index
	var part: Array = _notes[index]
	for key in part[2]:
		var instrument: String = kind + str(key)
		if kind == "single":
			instrument = "single"
		if kind == "double":
			instrument = "first" if index == 0 else "second"
		var pan: float = .77 * _room.pan(position, -.19) + (key - 64) * .005
		var gain: float = part[3] * (1. if kind == "chord" else 1.28)
		_mix.strike(instrument, gain * _duck, pan, 1., "keys")


func transition(frame: Dictionary, previous: Dictionary):
	# Called exactly once per consecutive commit. A subsequent chapter change
	# must not cancel the last strikes of a toll already in progress.
	var ninth: bool = previous.time < 180 and frame.time >= 180
	if ninth:
		_strikes = 9
		_next_pulse = _elapsed
		_toll_until = _elapsed + 6.48
		_bell_gain = .12 if frame.ending else .174
	if frame.lights != previous.lights:
		_queue_sound("res://audio/relay.ogg", .08, .187, -.5, 1.12 if frame.lights else .94)
	elif frame.lights and frame.fuel <= 30 and previous.fuel > 30:
		_queue_sound("sole", .22, .107, -.34, .63)
		_queue_sound("sole", .40, .117, -.34, .52)
	var code: String = frame.action
	if frame.campaign:
		if code in ["board", "summation"]:
			_queue_sound("leaf", 0., .061, -.19, .84)
			_queue_sound("leaf", .18, .053, .13, 1.07)
		elif code == "solve" and previous.task == "dial":
			_queue_sound("tap", 0., .102, -.06, 1.53)
		return
	if code == "inspect:C" and "PC" in frame.evidence and not ninth:
		# The plate demonstrates this signal locally. Do not imply an NPC rang.
		for cue in [[.0, .1, 1.12], [.18, .1, 1.12], [.54, .15, .89]]:
			_queue_sound("service", cue[0], cue[1], .32, cue[2])
	elif code == "inspect:D" and "PD" in frame.evidence:
		_queue_sound("felt54", 0., .087, -.23, pow(2., 6./12.))
		_queue_sound("felt66", .21, .087, 0., pow(2., -2./12.))
		_queue_sound("felt66", .42, .087, .23, pow(2., 3./12.))
	elif code == "inspect:Y":
		_queue_sound("leaf", 0., .042, -.23, .64)
	elif code == "inspect:K":
		_queue_sound(METAL, 0., .11, -.31, 1.42)
	elif code in ["hang_lamp","take_portable","secure_gate","refuel","fetch_fuel"]:
		_queue_sound(METAL, 0., .14, -.24, .90)
		_queue_sound("sole", .13, .126, -.18, .74)
	elif code in ["search","verify","collect","compare_copy","request_witness","accuse"] or code.begins_with("show:") or code.begins_with("inspect:"):
		_queue_sound(PAPER, 0., .088, -.21)
	if frame.evidence.size() > previous.evidence.size() and code not in ["inspect:C", "inspect:D"] and not frame.ending:
		_queue_sound("tap", .21, .068, .12, 1.1)

