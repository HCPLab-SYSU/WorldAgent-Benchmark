extends RefCounted
## 《雪线之北》. Play the written melody against a second, independent voice.
## Every chapter keeps its own metre. Layers trade parts on successive passes.
const SONGS := "res://detective/sound/score.json"
const DEGREE := {"C": 0, "D": 2, "E": 4, "F": 5, "G": 7, "A": 9, "B": 11}
# Melody, reply, accompaniment, then [eighth, chord degree, held eighths].
const PARTS := {
	"felt": ["felt","bow","felt", [[0,0,6],[2,1,4],[3,2,3],[6,3,2]]],
	"pair": ["felt","glass","pluck", [[0,0,2],[2,2,1],[3,1,2],[5,3,1]]],
	"tracks": ["bow","felt","pluck", [[0,0,2],[2,2,1],[4,2,1],[6,0,2],[8,1,1]]],
	"waltz": ["felt","felt","felt", [[0,0,2],[2,2,2],[2,3,2],[4,1,2],[4,2,2]]],
	"divide": ["felt","bow","pluck", [[0,0,2],[1,1,1],[3,2,1],[4,0,2],[6,3,1],[7,2,1]]],
	"ash": ["bow","felt","felt", [[0,0,7],[3,1,4],[5,2,2]]],
	"ink": ["bow","felt","felt", [[0,0,4],[2,2,1],[4,0,4],[5,3,2],[6,2,1]]],
	"dawn": ["felt","bow","felt", [[0,0,4],[1,1,3],[2,2,3],[4,1,4],[5,3,3],[6,4,2]]],
	"coda": ["felt","bow","felt", [[0,0,7],[2,1,5],[3,2,4],[5,3,3],[6,4,2]]],
}
const GAPS := [2,5,3,6,2,4]
const ANCHORS := [30,42,54,66,78]
const VOLUME := {"bow": .79, "felt": 1., "pluck": .91, "glass": .88}
const VOICES := 18
var _mix
var _book: Array = []
var _chairs: Array = []
var _bar := 0
var _passage := 0
var _move := -1
var _queue: Array = []
var _clock := 0.
var _next := 0.
var _finished := false
var _gain := 0.
var _frame := {}
var _enabled := false


static func _midi(key: String) -> int:
	var accidental := -1 if key.contains("b") else (1 if key.contains("#") else 0)
	return 12 * (1 + int(key.right(1))) + int(DEGREE[key.left(1)]) + accidental


static func _phrase(text: String) -> Array:
	var out := []
	var beat := 0.
	for token in text.split(" ", false):
		var part := token.split("/")
		var length := float(part[1]) if part.size() == 2 else 1.
		if part[0] != "-":
			out.append([beat, _midi(part[0]), length])
		beat += length
	return out


func setup(mixer):
	_mix = mixer
	var sheet = JSON.parse_string(FileAccess.get_file_as_string(SONGS))
	if not sheet is Dictionary or sheet.get("movements", []).size() != 12:
		push_warning("无法载入《雪线之北》乐谱，将只播放现场声音。")
		return
	for piece in sheet.movements:
		var bars := []
		for row in piece.bars:
			var chord: Array = []
			for note in String(sheet.chords[row[0]]).split(" ", false):
				chord.append(_midi(note))
			bars.append({
				"chord": chord, "melody": _phrase(row[1]) if row.size()>1 else [],
				"reply": _phrase(row[2]) if row.size()>2 else [],
				"art": row[3] if row.size()>3 else ""
			})
		_book.append({"bars": bars, "tick": 30./piece.bpm, "length": 2*int(piece.beats), "style": piece.style})
	for i in VOICES:
		_chairs.append({"voice": mixer.player("Ensemble%d" % i, mixer.music), "until": -1.})


func stop():
	_move = -1
	_bar = 0
	_passage = 0
	_next = .16
	_clock = 0.
	_finished = false
	_gain = 0.
	_enabled = false
	_silence()


func _silence():
	_queue.clear()
	for c in _chairs:
		c.voice.stop()


func cue(frame: Dictionary):
	var movement := clampi(int(frame.get("chapter", 1)), 1, 8) - 1
	if not frame.get("campaign", false):
		movement = 0
	if frame.get("ending"):
		var ending: Dictionary = frame.ending
		match String(ending.get("base", ending.get("id", ""))):
			"F9": movement = 8 if frame.get("campaign", false) else 9
			"F1", "F7", "F8": movement = 9
			"F2": movement = 10
			_: movement = 11
	if movement != _move:
		stop()
		_move = movement
	_frame = frame


func _place(part: String, key: int, at: float, hold: float, level: float, lane: int, limit: int):
	if at >= limit:
		return
	var tick: float = _book[_move].tick
	var variation := 1. + sin(_bar * 11. + key * 3. + at * 5.) * .052
	var loudness := .85 if key > 72 else (1.14 if key < 41 else 1.)
	_queue.append({
		"part": part, "key": key, "at": _next + at * tick,
		"length": minf(limit - at, hold) * tick * .98,
		"gain": level * variation * loudness * VOLUME[part],
		"lane": lane
	})


func _arrange():
	var piece: Dictionary = _book[_move]
	var bar: Dictionary = piece.bars[_bar]
	if bar.chord.is_empty():
		return
	var measure: int = piece.length
	var parts: Array = PARTS[piece.style]
	var rhythm: Array = parts[3]
	var coda := _move >= 8
	var arrangement := _passage % 6
	var task: String = _frame.get("task", "")
	var tense: bool = not coda and (
		_frame.get("phase") == "final" or task in ["cross", "board"]
		or (int(_frame.time) >= 165 and int(_frame.time) < 180)
	)
	var study := not coda and not tense and task not in ["", "choice"]
	var outside: bool = not coda and _frame.room in ["G", "Y", "W"]
	var sparse := arrangement == 1 or study
	var limit := 2 if bar.art == "cut" else (measure - 1 if bar.art == "breath" else measure)
	if arrangement not in [1, 4] and (not study or _bar % 4 == 0):
		var lead: String = parts[1] if arrangement == 2 else ("felt" if arrangement == 5 else parts[0])
		for n in bar.melody:
			_place(lead, n[1], n[0], n[2], .096 if lead == "bow" else .121, 0, limit)
	if arrangement != 3 and (not study or _bar % 2 == 0):
		var reply: String = parts[0] if arrangement == 2 else ("glass" if outside else parts[1])
		for n in bar.reply:
			_place(reply, n[1], n[0] + .034, n[2], .072 if sparse or arrangement == 4 else .060, 1, limit)
	var occupied := []
	for pulse in rhythm:
		var i: int = pulse[1]
		if i > 1 and (sparse or bar.art == "thin" or arrangement == 4):
			continue
		if bar.art == "breath" and pulse[0] > 2:
			continue
		occupied.append(pulse[0])
		var backing: String = "pluck" if tense else ("bow" if arrangement == 4 else parts[2])
		if outside and i >= 2:
			backing = "glass"
		_place(backing, bar.chord[i], pulse[0] + i * .016, pulse[2], .076 if i == 0 else .049, 2, limit)
	if tense and bar.art == "":
		for at in range(1, measure, 2):
			if not at in occupied:
				_place("pluck", bar.chord[1 if at % 4 == 1 else 2], at, 1, .038, 1, limit)
	if (arrangement == 5 or piece.style == "coda") and not study and bar.art == "":
		_place("bow", bar.chord[0], .08, measure - .25, .038, 0, limit)


func _play(n: Dictionary):
	for c in _chairs:
		var p: AudioStreamPlayer = c.voice
		if p.playing:
			continue
		var anchor: int = ANCHORS[clampi(roundi((n.key - ANCHORS[0]) / 12.), 0, ANCHORS.size() - 1)]
		p.stream = _mix.clip(n.part + str(anchor))
		if not p.stream:
			return
		p.pitch_scale = pow(2., (n.key - anchor) / 12.)
		p.volume_linear = n.gain
		p.bus = _mix.orchestra[n.lane]
		c.until = _clock + n.length
		c.gain = n.gain
		c.fall = .28 if n.part == "bow" else .14
		p.play()
		return


func tick(dt: float, music: float, reduce: float, hold: bool):
	if _move < 0 or _book.is_empty():
		return
	var enabled := music > .001 and not hold
	if not enabled:
		if _enabled:
			AudioServer.set_bus_mute(AudioServer.get_bus_index(_mix.music), true)
			_silence()
			_enabled = false
			_gain = 0.
		return
	_enabled = true
	var target := music * reduce
	_gain = lerpf(_gain, target, 1. - exp(-dt * (19. if target < _gain else 2.5)))
	var bus := AudioServer.get_bus_index(_mix.music)
	AudioServer.set_bus_volume_linear(bus, maxf(.00001, _gain))
	AudioServer.set_bus_mute(bus, reduce <= 0.)
	_clock += dt
	for c in _chairs:
		if not c.voice.playing or _clock < c.until:
			continue
		if _clock >= c.until + c.fall:
			c.voice.stop()
		else:
			c.voice.volume_linear = c.gain * (1. - smoothstep(0., c.fall, _clock - c.until))
	if not _finished and _clock >= _next:
		var piece: Dictionary = _book[_move]
		_arrange()
		_bar += 1
		var measure: float = piece.tick * piece.length
		_next += measure
		if _bar >= piece.bars.size():
			_bar = 0
			if _move >= 8:
				_finished = true
			else:
				_next += measure * GAPS[_passage % 6]
				_passage += 1
	for i in range(_queue.size() - 1, -1, -1):
		if _queue[i].at <= _clock:
			if reduce > 0. and _clock - _queue[i].at < .18:
				_play(_queue[i])
			_queue.remove_at(i)

