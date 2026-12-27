extends Node3D
## 晚宴。杯脚先支住斜杯，碰桌的是杯肚。摄影台沿用分米，时间来自剪辑。
const Workshop = preload("res://cinema/evidence/workshop.gd")
const Place = preload("spill/place.gd")
const Crystal = preload("spill/crystal.gd")
const Grip = preload("spill/grip.gd")
const Pour = preload("spill/pour.gd")
const IMPACT := 1.53
const RELEASE := 1.17
const EDGE := -.25
const GRASP := Vector3(0., .616, 0.)
var _table
var _cup: Node3D
var _place := Place.new()
var _grip := Grip.new()
var _pour := Pour.new()
var _crystal := Crystal.new()


func _init(table):
	_table = table
	hide()


static func active(index: int, _local: float) -> bool:
	return index == 36


func _prepare():
	global_transform = _table.global_transform
	var w := Workshop.new()
	Place.Linen.materials(w)
	_grip.build(w, self)
	_place.build(w, self)
	_cup = w.group(self, "Goblet")
	_crystal.build(w, _cup)
	_pour.build(w, self)


func compose(rig, cast, _acting, _scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	var t := seconds - float(cut.start) / 30.
	if not active(index, t):
		conceal()
		return false
	_table.show_insert("draft", 0., seconds, rig)
	_table._set.draft.hide()
	if not _cup:
		_prepare()
	show()
	cast.hide()
	_pose(t)
	_frame(rig.lens, t)
	return true


static func _tremor(t: float) -> float:
	return (sin(t * 35.1) + .37 * sin(t * 58.9)) * (1. - smoothstep(.91, RELEASE, t))


static func _tilt(t: float) -> float:
	if t < RELEASE:
		return .032 + .029 * _tremor(t) + .196 * smoothstep(.846, 1.22, t)
	if t < IMPACT:
		var u := (t - RELEASE) / (IMPACT - RELEASE)
		return lerpf(_tilt(RELEASE - .00001), Crystal.REST, .26 * u + .74 * u * u)
	# 杯肚触桌后反弹两次，幅度随桌布的缓冲迅速衰减。
	var age := t - IMPACT
	return Crystal.REST - absf(sin(20. * age)) * .157 * exp(-10.4 * age)


static func _travel(t: float) -> float:
	var u := clampf((t - IMPACT) / 1.98, 0., 1.)
	return .478 * (1. - (1. - u) ** 3.) - .027 * smoothstep(3.18, 3.91, t)


static func _base(t: float) -> Vector3:
	var theta := _tilt(t)
	var tremor := _tremor(t)
	var raised := 1. - smoothstep(.704, 1.158, t)
	var pivot := Vector3(Crystal.FOOT, .013, 0.).rotated(Vector3.FORWARD, theta)
	var move := Vector3(.023 * tremor - .074, .213 + tremor * .029, tremor * .019)
	return Vector3(EDGE, Crystal.support(theta), _travel(t)) + raised * move - Vector3.RIGHT * pivot.x


static func _lip(t: float) -> Vector3:
	return _base(t) + Vector3(.331, 1.78, 0.).rotated(Vector3.FORWARD, _tilt(t))


func _pose(t: float):
	var theta := _tilt(t)
	_cup.position = _base(t)
	_cup.basis = Basis(Vector3.FORWARD, theta)
	_crystal.sample(t, theta, -_travel(t) / .396)
	var hold := minf(RELEASE, t)
	var angle := _tilt(hold)
	_grip.sample(t, _base(hold) + GRASP.rotated(Vector3.FORWARD, angle), angle)
	_pour.sample(t, _lip)
	_place.sample(t, _cup.transform)


func _frame(camera: Camera3D, t: float):
	var follow := smoothstep(1.012, 1.886, t)
	var settle := smoothstep(1.937, 4.19, t)
	var aim := Vector3(-.768, 1.002 - .139 * smoothstep(.64, 1.19, t), 0.)
	aim = aim.lerp(Vector3(1.121 + .036 * settle, .369, .067 + .099 * settle), follow)
	var width := lerpf(5.24 - .27 * smoothstep(0., 1., t), 4.225 - .438 * settle, follow)
	var axis := Vector3.BACK.rotated(Vector3.RIGHT, -deg_to_rad(18. + 11. * follow + 3. * settle))
	axis = axis.rotated(Vector3.UP, deg_to_rad(-6. - 6. * follow))
	var radius := width * 1.455
	camera.look_at_from_position(to_global(aim + axis * radius), to_global(aim))
	var lens := camera.attributes as CameraAttributesPractical
	lens.dof_blur_far_distance = radius + width * .151
	lens.dof_blur_near_distance = radius - width * .157
	lens.dof_blur_far_transition = width * .315
	lens.dof_blur_near_transition = width * .328


func conceal():
	if visible:
		hide()
		if is_instance_valid(_table):
			_table.conceal()


func _exit_tree():
	conceal()
