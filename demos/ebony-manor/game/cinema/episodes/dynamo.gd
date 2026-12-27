extends Node3D
## 正片在机房停留到飞轮停稳。供电仍由原案在 48 小时处切断。
const Lens = preload("res://cinema/lens.gd")
const Views = preload("res://cinema/views.gd")
const Belt = preload("res://cinema/episodes/dynamo/belt.gd")
const SPEED := 4.2 # 与 Room.expose 的角速度相同
const COAST := 2.14
const BULB := Vector3(-16.972, 1.969, 21.222)
const FOOT := Vector3(-17.298, 1.307, 20.768)
var _lens := Lens.new()
var _views := Views.new()
var _belt := Belt.new()
var _bounce := SpotLight3D.new()
var _shade: MeshInstance3D
var _glass: ShaderMaterial
var _original: Material
var _wheel: Node3D
var _rest: Transform3D
var _fixture: Transform3D
var _time := -INF
var _angle := 0.


func _init() -> void:
	name = "Dynamo"
	add_child(_belt)
	add_child(_bounce)
	_bounce.name = "InspectionLamp"
	_bounce.position = BULB + Vector3(.11, -.094, .298)
	_bounce.spot_range = 3.25
	_bounce.spot_angle = 53.
	_bounce.spot_attenuation = .82
	_bounce.light_color = Color("ffbb74")
	_bounce.light_specular = .46
	_bounce.light_volumetric_fog_energy = .39
	_bounce.shadow_enabled = true
	_bounce.shadow_bias = .027
	_bounce.basis = Basis.looking_at(Vector3(1.24, -.68, -.41), Vector3.UP)
	hide()


func conceal() -> void:
	if not visible:
		return
	if is_instance_valid(_wheel):
		_wheel.transform = _rest
		_wheel = null
	if is_instance_valid(_shade):
		_shade.transform = _fixture
		_shade.material_override = _original
	hide()


func compose(rig, stage, _scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	if index not in [94, 95, 143, 150, 151, 154, 155] or not stage.sections.has("generator"):
		return false
	show()
	var t := seconds - float(cut.start) / 30.
	var duration := float(cut.duration) / 30.
	var u := clampf(t / duration, 0., 1.)
	match index:
		150: _time = t - duration
		151: _time = t
		_: _time = -INF if index < 150 else INF
	# 从庄园的最终角度反推断电瞬间。转速在接缝处连续，最后半秒完全静止。
	var stop: float = stage._motor_stop * SPEED
	_angle = seconds * SPEED if index < 150 else stop
	if index in [150, 151]:
		var left := 1. - clampf(_time / COAST, 0., 1.)
		_angle += SPEED * (minf(0., _time) - .5 * COAST * left * left)
	_belt.drive((_angle - stop) * Belt.LARGE)
	_camera(rig, index, u)
	return true


# Estate.reveal 已经按原案布好灯并定好轮位。仅在该次曝光内借用这两个独立网格。
func settle(stage) -> void:
	if not visible:
		return
	var engine = stage.sections.generator
	if is_finite(_time) and _time < COAST:
		var part: Dictionary = engine._wheel
		_wheel = part.view
		_rest = _wheel.transform
		var basis := Basis(Vector3.BACK, fmod(_angle, TAU))
		_wheel.transform = Transform3D(basis, part.pivot - basis * part.pivot)
	if not is_instance_valid(_shade):
		for lamp in engine.lamps:
			if lamp.kind == "bulb" and lamp.point.distance_to(BULB) < .16:
				_shade = lamp.view
				_glass = _shade.get_active_material(0).duplicate()
				break
	if not _shade:
		return
	_fixture = _shade.transform
	_original = _shade.material_override
	# 检修灯悬臂随曲轴轻颤。断电时反光先红后暗，振动比灯光多留几拍。
	var heat := 1. if _time < 0. else 0.
	var shake := .0038 * sin(4. * _angle) * heat
	if is_finite(_time):
		var dip := smoothstep(-.74, -.48, _time) * (1. - smoothstep(-.48, -.28, _time))
		heat = (1. - .76 * dip) * (1. - smoothstep(-.16, .17, _time))
		shake = .0038 * sin(4. * _angle) * (1. - smoothstep(0., 1.2, _time))
		shake += .019 * sin(22. * maxf(0., _time)) * exp(-3.7 * maxf(0., _time))
		_glass.set_shader_parameter("light_level", heat)
		_shade.material_override = _glass
	var sway := Basis(Vector3.BACK, shake)
	_shade.transform = Transform3D(sway, FOOT - sway * FOOT) * _fixture
	_bounce.light_color = Color("ff6b30").lerp(Color("ffbb74"), heat)
	_bounce.light_energy = 1.63 * heat
	_bounce.visible = heat > .001


func _camera(rig, index: int, u: float) -> void:
	rig.mode = "film"
	rig.eyes = false
	rig.close = false
	rig.subject = ""
	rig.prop = ""
	var q := smoothstep(0., 1., u)
	match index:
		94, 143:
			_views.compose(rig, "engine" if index == 94 else "wheel", u, index)
		95:
			# 沿着上行的皮带从右侧的从动轮跟回飞轮。
			var eye := Vector3(-13.61, 2.54, 22.91).lerp(Vector3(-14.39, 1.54, 23.71), q)
			var aim := Vector3(-14.496, 1.73, 21.221).lerp(Vector3(-15.151, 1.43, 21.243), q)
			_lens._place(rig, "generator", eye, aim, 1.12 + .88 * q)
		150, 151:
			# 同一机位越过电灯熄灭的剪辑点，不能在黑场里把轮轴移回大厅。
			q = smoothstep(-3.8, .83, _time)
			var eye := Vector3(-14.584, 1.165, 23.011).lerp(Vector3(-14.836, 1.455, 24.161), q)
			var aim := Vector3(-15.351, 1.221, 21.278).lerp(Vector3(-15.759, 1.327, 21.231), q)
			_lens._place(rig, "generator", eye, aim, 1.023 + 1.125 * q)
		154:
			# 接头停在上缘。冷光下可以看清皮带扣与飞轮的相对位置。
			var eye := Vector3(-15.682, 2.604, 22.254).lerp(Vector3(-15.826, 2.435, 22.525), q)
			var aim := Vector3(-14.831, 1.955, 21.225).lerp(Vector3(-14.968, 1.884, 21.23), q)
			_lens._place(rig, "generator", eye, aim, .58 + .24 * q)
		155:
			# 回到上一章的全景，机组和灯都已静止，窗外的雪还在下。
			_views.compose(rig, "engine", 1. - u, 94)
