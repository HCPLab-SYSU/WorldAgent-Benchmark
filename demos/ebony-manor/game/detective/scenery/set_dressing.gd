extends Node3D
## Only the director's public frame reaches the set. No answer keys, future
## state, or action submissions live here. Coordinates are world metres.
const Room = preload("res://detective/scenery/arrangement.gd")
const Concert = preload("res://detective/scenery/concert.gd")
const Clockwork = preload("res://manor/clockwork.gd")

signal piano_contact(kind: String, index: int, position: Vector3)

var _hall
var _cast
var _music
var _current
var _rooms := {}
var _review := {}
var _room := ""
var _elapsed := 0.
var _clock_before := INF
var _live := false


func setup(game) -> void:
	_hall = game.stage.sections.hall._hall
	_cast = game.cast


func update_frame(frame: Dictionary) -> void:
	if not _live:
		_clock_before = _hall._clock._last
	_live = true
	_room = frame.get("room", "")
	# The campaign clock advances in minutes from 18:00. Only the hall clock
	# runs seven minutes fast. The short case does not share that premise.
	var offset := 7 if frame.get("campaign", false) else 0
	_elapsed = (18 * 60 + offset + int(frame.get("time", 0))) * 60. - Clockwork.START
	play_beat({})
	if _current:
		_current.hide()
	if not _rooms.has(_room):
		var room := Room.new()
		room.name = "Inquiry_" + _room
		add_child(room)
		room.setup(_room)
		_rooms[_room] = room
	_current = _rooms[_room]
	_current.show()
	_current.update_frame(frame)
	show()


func play_beat(beat: Dictionary) -> void:
	_review = {}
	if _music:
		_music.stop()
	if not _live or not _current:
		return
	_current.play_beat(beat)
	if _room == "S" and ("主人坐在书桌旁" in beat.get("text", "") or "桌前只摆了一把椅子" in beat.get("text", "")):
		return
	if beat.is_empty():
		return
	var cue: String = beat.get("piano", "")
	if _room == "H":
		if cue in ["chord", "black", "double", "single", "hover", "score"]:
			if not _music:
				_music = Concert.new()
				add_child(_music)
				_music.setup(_hall, _cast)
				_music.contact.connect(piano_contact.emit)
			_music.begin(cue, float(beat.get("duration", 3.)))
			_review = _music.shot()
			return
		var text: String = beat.get("text", "")
		if _clock_line(text):
			var hand: Node3D = _hall._clock._minute
			var front := hand.global_basis.z.normalized()
			var target := hand.global_position - front * .007
			_review = {"eye": target + front * 1.02, "aim": target, "height": .61}
			return
	_review = _current.insert_view()


func _clock_line(text: String) -> bool:
	for term in ["看看钟", "两笔之间", "调过这座钟", "看钟面", "快七分", "钟指到", "快了七分", "大钟走"]:
		if term in text:
			return true
	return false


func tick(dt: float) -> void:
	if not _live:
		return
	if _room == "H":
		_hall._clock.set_elapsed(_elapsed)
		if _music and _music.visible:
			_music.tick(dt)
	_current.tick(dt)


func anchor(action: Dictionary) -> Vector3:
	if not _live or not _current:
		return Vector3.INF
	if _room == "H" and action.get("id") == "visit:clock":
		return _hall._clock._minute.global_position
	return _current.anchor(action)


func blockers() -> Array[Vector3]:
	if _live and _current:
		return _current.obstacles
	return []


func insert_view() -> Dictionary:
	return _review


func leave() -> void:
	if not _live:
		return
	play_beat({})
	if is_instance_valid(_hall) and is_instance_valid(_hall._clock._minute) and is_finite(_clock_before):
		_hall._clock.set_elapsed(_clock_before)
	_live = false
	_room = ""
	hide()


func _exit_tree() -> void:
	leave()
