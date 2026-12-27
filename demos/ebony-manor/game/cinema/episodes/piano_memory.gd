extends Node3D
## 艾琳两遍把 D5 弹低半音。科尔弹对了，仍留着 C5 不弹。
const Pianist = preload("keys/pianist.gd")
const Fingers = preload("keys/fingers.gd")
const Keys = preload("keys/keyboard.gd")
const Lens = preload("res://cinema/lens.gd")
const ONSETS := [76., 95., 115.]
const HOLD := [10., 10., 12.]
const DIGITS := [0, 2, 3]
const WRITER_FRAMES := 127. # production/rhythm.py 固定了第一句，第二句可以直接跳入。
var _keyboard: Keys
var _hand: Fingers
var _pianist: Pianist
var _lens := Lens.new()


func _init():
	hide()


func _prepare(stage):
	_keyboard = Keys.new()
	add_child(_keyboard)
	_keyboard.setup(stage.sections.hall._hall)
	global_transform = _keyboard.concert.global_transform
	# 侧上方的暖光只照到琴键和指尖，接触阴影随指尖离开而变软。
	var key := SpotLight3D.new()
	add_child(key)
	key.position = Vector3(-.065, 1.206, .824)
	key.look_at(to_global(Vector3(.142, .75, .706)))
	key.light_color = Color("ffe2be")
	key.light_energy = .35
	key.light_specular = .24
	key.spot_range = .92
	key.spot_angle = 37.
	key.spot_attenuation = 1.2
	key.shadow_enabled = true
	key.shadow_bias = .012
	key.shadow_normal_bias = .18
	key.shadow_blur = 1.32
	key.light_size = .029
	key.light_bake_mode = Light3D.BAKE_DISABLED


func compose(rig, cast, _acting, _scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	var opening := index == 0
	var frame := seconds * 30. - float(cut.start)
	var glance := opening and frame + .00001 >= 90. and frame + .00001 < 136.
	if glance or (not opening and cut.id not in ["07_013", "07_014"] and index not in [319, 320]):
		conceal()
		return false
	if not _keyboard:
		_prepare(rig.stage)
	if opening and not _pianist:
		_pianist = Pianist.new()
		add_child(_pianist)
		_pianist.setup(cast.drivers.pianist._sk)
	if not opening and not _hand:
		_hand = Fingers.new()
		add_child(_hand)
		_hand.setup(cast.drivers.writer._sk.find_child("Tailoring", true, false))
	if _pianist:
		_pianist.visible = opening
	if _hand:
		_hand.visible = not opening
	if not visible:
		_keyboard.play()
		show()
	rig.mode = "film"
	rig.eyes = false
	rig.close = false
	rig.subject = ""
	rig.prop = ""
	if opening:
		_opening(rig, frame)
		return true
	# 即使从片头直跳到科尔的回答，也要将黑键完全放回。
	_keyboard.press(Keys.SHARP, 0.)
	if cut.id == "07_014" or index == 320:
		frame += WRITER_FRAMES
	_perform(frame)
	var u := smoothstep(0., 190., frame)
	var focus := Vector3(.11952, .762, .704)
	var aim := focus + Vector3(-.008 - .008 * u, .011 - .003 * u, .040 - .021 * u)
	var eye := focus + Vector3(-.16 - .11 * u, .455 - .088 * u, -.112 + .07 * u)
	_lens._place(rig, "hall", to_global(eye), to_global(aim), .256 - .041 * u)
	return true


func _opening(rig, frame: float):
	_keyboard.press(1, 0.)
	var second := frame + .00001 >= 136.
	_pianist.play(_keyboard, frame - 112. if second else frame, second)
	# 沿第一次落键的同侧斜线回来，压低、收近，错音结束再给松开的手指留出余量。
	var u := smoothstep(136., 238., frame) if second else smoothstep(0., 89., frame)
	var focus := Vector3(.122, .767, .710)
	var eye := Vector3(-.068 - .035 * u, .448 - .048 * u, -.179 + .016 * u)
	var height := .255 - .045 * u
	if second:
		eye = Vector3(-.086 - .018 * u, .364 + .028 * u, -.155 + .01 * u)
		height = .193 + .021 * smoothstep(186., 235., frame)
		focus += Vector3(-.007, .005, -.009 + .019 * u)
	_lens._place(rig, "hall", to_global(focus + eye), to_global(focus), height)


func _perform(frame: float):
	var enter := 1. - smoothstep(2., 62., frame)
	var lift := smoothstep(0., 22., frame) * (1. - smoothstep(22., 59., frame))
	var stop := smoothstep(131., 151., frame)
	var back := smoothstep(157., 193., frame)
	var position_x := -.0246 + .022 * smoothstep(89., 92., frame) + .006 * stop
	_hand.position = Vector3(Keys.C5 + position_x + .047 * enter + .025 * back,
		Keys.TOP + .018 * enter + .035 * lift + .054 * back,
		.112 * enter + .071 * back)
	# 掌心以着键点为轴微微提腕，在换指和收手时卸下重量。
	var pivot := _hand.tips[0].z if frame < 90. else _hand.tips[2].z
	if frame > 105.:
		pivot = _hand.tips[3].z if frame < 131. else _hand.tips[1].z
	var press := smoothstep(74., 82., frame) * (1. - smoothstep(83., 89., frame))
	press += smoothstep(93., 99., frame) * (1. - smoothstep(100., 105., frame))
	press += smoothstep(113., 120., frame) * (1. - smoothstep(121., 129., frame))
	_hand.basis = Basis(Vector3.RIGHT, -.091 * lift + .046 * press - .079 * back)
	_hand.position += Vector3.BACK * pivot - _hand.basis.z * pivot
	for i in 3:
		var t: float = frame - ONSETS[i]
		var release: float = HOLD[i]
		var touch := smoothstep(-9., -2.6, t) * (1. - smoothstep(release + 3., release + 8., t))
		var push := smoothstep(-2.6, 0., t) * (1. - smoothstep(release, release + 3., t))
		_hand.press(DIGITS[i], touch, push)
		_keyboard.press(i, push)
	_hand.press(1, .74 * stop * (1. - back), 0.)


func conceal():
	if visible:
		_keyboard.restore()
		hide()


func _exit_tree():
	conceal()
