extends SceneTree
## Fixture-only room survey. No model, save or local API connections.
## Use --headless for transforms. For the contact sheets set EBONY_WORK to
## a fresh external folder and use --disable-render-loop --audio-driver Dummy.
const Estate = preload("res://manor/estate.gd")
const Actors = preload("res://actors/cast.gd")
const Ward = preload("res://detective/scenery/set_dressing.gd")
const Room = preload("res://detective/scenery/arrangement.gd")
const Venue = preload("res://detective/stage/venues.gd")
const Clock = preload("res://manor/clockwork.gd")
const Lens = preload("res://detective/stage/photography.gd")
const Blocking = preload("res://detective/stage/blocking.gd")
const Cues = preload("res://detective/sound/piano_cues.gd")
const Keys = preload("res://detective/scenery/keybed.gd")
var stage := Estate.new()
var cast := Actors.new()
var dressing := Ward.new()
var lens := Lens.new()
var block := Blocking.new()
var output := ""
var filters: PackedStringArray
var render := false
var count := 0
var failures := 0
var _sheet: Image
var _captured := 0
var _chart := PackedStringArray()


func _initialize() -> void:
	if AudioServer.get_driver_name() != "Dummy":
		quit(2)
		return
	call_deferred("_check")


func _verify(condition: bool, label: String) -> void:
	if not condition:
		printerr("FAILED ", label)
		failures += 1


func _check() -> void:
	render = DisplayServer.get_name() != "headless"
	if render:
		output = OS.get_environment("EBONY_WORK")
		if output.is_empty() or DirAccess.make_dir_recursive_absolute(output) != OK:
			printerr("Please provide a writable EBONY_WORK folder.")
			quit(2)
			return
		if OS.get_environment("EBONY_VIEWPORT").is_empty():
			OS.set_environment("EBONY_VIEWPORT", "%dx%d" % [root.size.x, root.size.y])
		if not await preload("../../cinema/window.gd").prepare(self):
			quit(2)
			return
		filters = OS.get_environment("EBONY_SAMPLE").split(",", false)
		root.positional_shadow_atlas_size = 2048
	root.add_child(stage)
	stage.begin(0.)
	for info in stage.record.assets:
		if render or info.id == "hall":
			stage.install(info)
	root.add_child(cast)
	cast.add_actor("pianist")
	cast.hide()
	root.add_child(dressing)
	dressing.setup(self)
	block.setup(stage)
	lens.setup(dressing, block)
	lens.camera.current = true
	var hall = stage.sections.hall._hall
	var prior: float = hall._clock._last
	for room in Venue.ROOMS:
		var frame := {"room":room, "campaign":true, "lights":true, "chapter":8, "lamp":"hall"}
		dressing.update_frame(frame)
		var room_set = dressing._current
		lens.set_room(room)
		block.install(frame, {}, dressing.blockers(), lens.yaw)
		for id in Room.SITES.get(room, {}):
			var p := dressing.anchor({"id":"visit:" + id})
			_verify(p.is_finite(), "missing visible prop for %s · %s" % [room, id])
			if p.is_finite():
				_verify(block.venue.area.grow(.36).has_point(Vector2(p.x, p.z)), "outside room %s · %s" % [room, id])
		for key in room_set._sites:
			var tag := "%s-%s" % [room, key]
			var shot: Dictionary = room_set._sites[key]
			var beat := {"text":"", "target":"", "shot":"detail", "duration":3.}
			if room == "H" and key == "signal":
				beat.piano = "signal"
			if room == "G" and key == "test":
				beat.text = "按下拱起的铜钮"
			dressing.play_beat(beat)
			await _take(tag, shot, beat)
			if room == "H" and key == "signal":
				_verify(room_set.phone._pilot.visible, "hall signal did not light")
				dressing.play_beat({})
				_verify(not room_set.phone._pilot.visible, "pilot remained on after cue")
			if room == "G" and key == "test":
				_verify(room_set.phone._switch.position.z < .15, "station key not depressed")
				dressing.play_beat({})
				_verify(room_set.phone._switch.position.z > .16, "station key failed to reset")
		if room == "H":
			var clock := {"text":"看看钟", "shot":"detail", "duration":3.}
			dressing.play_beat(clock)
			await _take("H-clock", dressing.insert_view(), clock)
			_verify(absf(hall._clock._last + Clock.START - 1087. * 60.) < .01, "seven minute offset")
			await _hands()
			dressing.update_frame({"room":"H", "campaign":false, "time":30, "lamp":"held"})
			dressing.tick(.0)
			_verify(absf(hall._clock._last + Clock.START - 1110. * 60.) < .01, "no offset for short case")
			_verify(not room_set.props.lamp.visible, "borrowed lamp still on desk")
		if room in ["M", "G"]:
			dressing.update_frame({"room":room, "lamp":room, "sealed":true})
			_verify(room_set.props.lamp.visible, "hung lamp hidden")
			if room == "G":
				_verify(room_set.props.lock.visible, "gate latch missing")
	dressing.leave()
	_verify(not dressing.visible and hall._clock._last == prior, "cinema state not restored")
	if render and _captured % 12 != 0:
		_finish_sheet()
	print("Surveyed %d insets across %d rooms. Captured %d, errors %d." % [count, Venue.ROOMS.size(), _captured, failures])
	dressing.free()
	cast.free()
	stage.free()
	await process_frame
	quit(int(failures > 0))


func _hands() -> void:
	for cue in ["double", "single", "chord", "black", "hover", "score"]:
		var beat := {"piano":cue, "duration":3.2, "text":"", "shot":"detail"}
		dressing.play_beat(beat)
		var events := Cues.events(cue, 3.2)
		var at: float = 1.6 if events.is_empty() else events[0][0] + .036
		await _take("H-glove-" + cue, dressing.insert_view(), beat, at)
		var music = dressing._music
		var keys = music._keys
		for key in keys._pieces:
			var down: bool = keys._pieces[key].rotation.x > .0001
			var required: bool = not events.is_empty() and key in events[0][2]
			_verify(required == down, "key %d in %s" % [key, cue])
		if not events.is_empty():
			var chord: bool = cue == "chord"
			for hand in [music._left, music._right]:
				if not hand.visible:
					continue
				for digit in ([0, 2, 4] if chord else [2]):
					var p: Vector3 = hand.tips[digit]
					p.y -= hand.skin.get_blend_shape_value(digit) * hand.TRAVEL
					p = hand.transform * p
					var note: int = events[0][2][0]
					if chord:
						note = [55, 52, 48][digit >> 1] if hand == music._left else [72, 76, 79][digit >> 1]
					_verify(absf(p.x - Keys.point(note).x) < .005, "finger off centre %d" % note)
					_verify(absf(p.y - keys.contact_y(note, p.z)) < .001, "finger missed key %d" % note)
		dressing.play_beat({})
		_verify(keys.original.visible and not music.visible, "film piano not returned")


func _take(label: String, shot: Dictionary, beat: Dictionary, seconds := .68) -> void:
	count += 1
	if shot.is_empty():
		_verify(false, label)
		return
	lens.line(beat, shot)
	var view := lens.tick(beat, seconds, seconds)
	var eye: Vector3 = shot.eye
	var aim: Vector3 = shot.aim
	_verify(eye.is_finite() and aim.is_finite() and eye.distance_to(aim) > .1, "invalid camera at " + label)
	var selected := render and (filters.is_empty() or label in filters)
	if selected:
		var frame := {"poses":{}, "time":1080. * 60. - Clock.START, "powered":true, "storm":true}
		view.daylight = .38
		view.ambience = seconds
		stage.reveal(lens.camera, frame, view)
	dressing.tick(seconds)
	if not selected:
		return
	await process_frame
	await process_frame
	RenderingServer.force_draw(true, 1. / 30.)
	OS.delay_msec(59)
	RenderingServer.force_draw(true, 1. / 30.)
	var frame_image := root.get_texture().get_image()
	_verify(frame_image.save_png(output.path_join(label + ".png")) == OK, "save " + label)
	if _captured % 12 == 0:
		_sheet = Image.create(3 * 440, 4 * 248, false, frame_image.get_format())
	var index := _captured % 12
	frame_image.resize(440, 248, Image.INTERPOLATE_LANCZOS)
	_sheet.blit_rect(frame_image, Rect2i(0, 0, 440, 248), Vector2i(index % 3, int(index / 3.)) * Vector2i(440, 248))
	_chart.append(label)
	_captured += 1
	if _captured % 12 == 0:
		_finish_sheet()
	OS.delay_msec(58)


func _finish_sheet() -> void:
	var page := "sheet-%02d" % ceili(_captured / 12.)
	print(page, " ", ", ".join(_chart))
	_verify(_sheet.save_png(output.path_join(page + ".png")) == OK, page)
	_chart.clear()
