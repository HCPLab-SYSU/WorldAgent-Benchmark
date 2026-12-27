extends Node3D
## Local close-up unit. The gloves and dress cuffs come from the first-stage
## pianist, and the hammer cue and the visible key travel share a single clock.
signal contact(kind: String, index: int, position: Vector3)
const Cues = preload("res://detective/sound/piano_cues.gd")
const Keyboard = preload("res://detective/scenery/keybed.gd")
const Glove = preload("res://detective/scenery/chord_hand.gd")
const Leaf = preload("res://detective/scenery/score_leaf.gd")
const FINGERS := [0, 2, 4]
var _events := []
var _kind := ""
var _age := 0.
var _span := 3.
var _next := 0
var _keys := Keyboard.new()
var _right := Glove.new()
var _left := Glove.new()
var _leaf := Leaf.new()
var _cover := preload("res://detective/scenery/cabinet.gd").new()


func setup(hall: Node3D, cast) -> void:
	add_child(_keys)
	_keys.prepare(hall)
	global_transform = _keys.original.global_transform
	add_child(_right)
	_right.setup(cast.drivers.pianist._sk)
	# Share each glove mesh and keep per-hand blend weights independent.
	add_child(_left)
	_left.tips.assign(_right.tips)
	_left.skin.mesh = _right.skin.mesh
	_left.skin.material_override = _right.skin.material_override
	_left.add_child(_left.skin)
	for child in _right.get_children():
		if child != _right.skin:
			_left.add_child(child.duplicate())
	add_child(_leaf)
	_leaf.setup()
	add_child(_cover)
	_cover.box(Vector3(.0, .817, .642), Vector3(1.423, .042, .281), 0x261c23)
	_cover.box(Vector3(.0, .769, .779), Vector3(1.423, .093, .019), 0x261c23)
	for z in [.534, .754]:
		_cover.box(Vector3(.0, .839, z), Vector3(1.38, .001, .004), 0xb98852, _cover.METAL)
	for x in [-.689, .689]:
		_cover.box(Vector3(x, .839, .644), Vector3(.004, .001, .224), 0xb98852, _cover.METAL)
	_cover.box(Vector3(.0, .80, .792), Vector3(1.415, .007, .009), 0xb98852, _cover.METAL)
	_cover.bake()
	var lamp := SpotLight3D.new()
	add_child(lamp)
	lamp.position = Vector3(-.02, 1.266, .875)
	lamp.look_at(to_global(Vector3(.03, .75, .69)))
	lamp.light_color = Color("ffe5c7")
	lamp.light_energy = .48
	lamp.light_specular = .16
	lamp.spot_range = 1.10
	lamp.spot_angle = 43.
	lamp.spot_attenuation = 1.25
	lamp.shadow_enabled = true
	lamp.shadow_bias = .012
	lamp.shadow_normal_bias = .17
	lamp.light_size = .027
	lamp.light_bake_mode = Light3D.BAKE_DISABLED
	hide()


func begin(cue: String, span: float) -> void:
	_kind = cue
	_span = span if span > 0. and is_finite(span) else 3.
	_events = Cues.events(cue, _span)
	_age = 0.
	_next = 0
	_keys.start()
	_left.visible = cue in ["chord", "hover"]
	_leaf.visible = cue == "score"
	_cover.visible = _leaf.visible
	show()
	tick(0.)


func shot() -> Dictionary:
	var target := Vector3(.105, .769, .713)
	var delta := Vector3(-.122, .441, -.096)
	var scale_y := .260
	match _kind:
		"score":
			target = Vector3(0., 1.062, .503)
			delta = Vector3(-.198, .282, .868)
			scale_y = .668
		"black":
			target = Vector3(.057, .80, .631)
			delta = Vector3(.096, .465, .070)
			scale_y = .268
		"chord", "hover":
			target = Vector3(-.015, .767, .694)
			delta = Vector3(.074, .604, .151)
			scale_y = .433
	return {"eye": to_global(target + delta), "aim": to_global(target), "height": scale_y}


func tick(dt: float) -> void:
	_age += dt
	var phase := clampf(_age / _span, 0., 1.)
	if _kind == "score":
		_page(phase)
		return
	var pressure := 0.
	var reach := 0.
	var key := 72
	for event in _events:
		var since: float = _age - event[0]
		var hold: float = event[1]
		var strike := smoothstep(-.061, 0., since) * (1. - smoothstep(hold, hold + .117, since))
		var touch := smoothstep(-.220, -.061, since) * (1. - smoothstep(hold + .089, hold + .266, since))
		for note in event[2]:
			_keys.depress(note, strike)
		pressure = maxf(pressure, strike)
		reach = maxf(reach, touch)
		if since > -.119:
			key = event[2][0]
	# Two beats at C5 share a physical key. Reapply the max depression so a
	# future onset cannot lift the key from under a resting finger.
	if _kind == "double":
		_keys.depress(72, pressure)
	var lift := .028 * (1. - reach) + .010 * smoothstep(_span * .89, _span, _age)
	if _kind == "hover":
		lift = .022 + .055 * smoothstep(.12, .48, phase) - .041 * smoothstep(.74, .94, phase)
	if _kind in ["hover", "chord"]:
		_triad(_left, [55, 52, 48], -1., reach, pressure, lift)
		_triad(_right, [72, 76, 79], 1., reach, pressure, lift)
	else:
		_melody(key, reach, pressure, lift)
	while _next < _events.size() and _age >= _events[_next][0]:
		var notes: Array = _events[_next][2]
		contact.emit(_kind, _next, to_global(Keyboard.point(notes[notes.size() >> 1])))
		_next += 1


func _triad(hand: Glove, notes: Array, sign_x: float, touch: float, push: float, lift: float) -> void:
	var target := Keyboard.point(notes[1])
	var drift := .024 * (1. - touch)
	var palm := Vector3(hand.tips[2].x, 0., .69)
	hand.basis = Basis(Vector3.RIGHT, -.041 * (1. - touch) + .036 * push).scaled(Vector3(sign_x, 1., 1.))
	hand.position = target + Vector3(0., lift, drift - .024) - hand.basis * palm
	for n in 3:
		_finger(hand, FINGERS[n], notes[n], touch, lift)
	hand.skin.set_blend_shape_value(1, .11 * push)
	hand.skin.set_blend_shape_value(3, .09 * push)


func _melody(note: int, touch: float, push: float, lift: float) -> void:
	var target := Keyboard.point(note)
	if _kind == "black":
		target = Keyboard.point(66)
		for i in [1, 2]:
			var slide: float = _age - _events[i][0]
			target.x += (Keyboard.point(_events[i][2][0]).x - Keyboard.point(_events[i - 1][2][0]).x) * smoothstep(-.154, -.039, slide)
	var palm := Vector3(_right.tips[2].x, 0., _right.tips[2].z)
	_right.basis = Basis(Vector3.RIGHT, -.065 * (1. - touch) + .017 * push) * Basis(Vector3.BACK, -.032 * push)
	_right.position = target + Vector3(0., lift + .003, .045 * (1. - touch)) - _right.basis * palm
	for i in 5:
		_right.skin.set_blend_shape_value(i, -.14 * touch)
	_finger(_right, 2, note, touch, lift)


func _finger(hand: Glove, digit: int, note: int, touch: float, lift: float) -> void:
	var contact_pos := hand.transform * hand.tips[digit]
	var bend := (contact_pos.y - lift - _keys.contact_y(note, contact_pos.z)) / (Glove.TRAVEL * hand.basis.y.y)
	hand.skin.set_blend_shape_value(digit, clampf(bend, -.2, 1.) * touch)


func _page(phase: float) -> void:
	_leaf.turn(smoothstep(.224, .718, phase))
	var target := _leaf.transform * Vector3(.244, -.138, .009)
	target += Vector3(.07, -.035, .211) * (1. - smoothstep(.0, .208, phase))
	target += Vector3(.024, -.044, .193) * smoothstep(.748, .975, phase)
	_right.basis = Basis(Vector3.RIGHT, .942) * Basis(Vector3.BACK, -.23 + phase * .345)
	_right.position = target - _right.basis * _right.tips[1]
	for i in 5:
		_right.skin.set_blend_shape_value(i, .33 if i == 1 else -.32)


func stop() -> void:
	_keys.stop()
	_kind = ""
	hide()


func _exit_tree() -> void:
	stop()
