extends Node3D
## 露西的两段回忆。中间留给报时和厨师的插话，证物台不承担主放映的演员调度。
const Workshop = preload("res://cinema/evidence/workshop.gd")
const Linen = preload("sleeve/linen.gd")
const Laundry = preload("sleeve/laundry.gd")
const Cuff = preload("sleeve/cuff.gd")
const SHIRT := 77
const NAME := 81
const FIRST := 32
const SIGN := 84
var _table
var _laundry: Node3D
var _coin: Node3D
var _jacket: Node3D
var _cuff: Node3D
var _ink: Node3D


func _init(table):
	_table = table
	hide()


static func active(index: int, local: float) -> bool:
	var frame := local * 30. + .00001
	return (index == SHIRT and frame >= 0. and frame < 162.) or (
		index == NAME and frame >= FIRST and frame < 140.)


func _prepare():
	global_transform = _table.global_transform
	var w := Workshop.new()
	Linen.materials(w)
	_laundry = w.group(self, "Pressing")
	_coin = Laundry.build(w, _laundry)
	_jacket = w.group(self, "Jacket")
	_cuff = Cuff.build(w, _jacket)
	_ink = _jacket.get_node("HalfSheet/Signature")


func compose(rig, cast, _acting, _scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	var local := seconds - float(cut.start) / 30.
	if not active(index, local):
		conceal()
		return false
	# 借用纸封所在摄影台的布光、镜头参数及返回现场的恢复逻辑。纸封本身留在画外。
	_table.show_insert("packet", 0., seconds, rig)
	_table.get_node("packet").hide()
	if not _laundry:
		_prepare()
	show()
	cast.hide()
	var frame := local * 30.
	_laundry.visible = index == SHIRT
	_jacket.visible = index == NAME
	_ink.visible = index == NAME and frame + .00001 >= SIGN
	if index == SHIRT:
		_press(rig.lens, frame)
	else:
		_uncover(rig.lens, frame)
	return true


func _press(camera: Camera3D, frame: float):
	Laundry.drop(_coin, frame)
	var shift := smoothstep(15., 79., frame)
	var reveal := smoothstep(86., 159., frame)
	var aim := Vector3(-.42, .15, .02).lerp(Vector3(.427, .157, .05), shift)
	aim = aim.lerp(Vector3(.546, .29, -.02), reveal)
	var width := 1.87 + 1.11 * shift + 1.29 * reveal
	_shot(camera, aim, width, 57. - 12. * reveal, -9. + 14. * shift - 11. * reveal)


func _uncover(camera: Camera3D, frame: float):
	var drift := smoothstep(FIRST, 103., frame)
	var close := smoothstep(90., 126., frame)
	# 英文第 79 帧、中文第 84 帧念到名字。共用较晚的起音，换声轨时袖口不跳动。
	var release := smoothstep(SIGN - 4., SIGN + 11., frame)
	_cuff.position = Vector3(.023 * release, 0., .445 - .053 * drift - .459 * release)
	var focus := Vector3(-.083, .138, .296).lerp(Vector3(.011, .079, .291), drift)
	focus = focus.lerp(Vector3(.063, .043, .219), close)
	_shot(camera, focus, 2.566 - .569 * drift - .629 * close, 46. + 14. * drift + 8. * close, -17. + 14. * drift + 6. * close)


func _shot(camera: Camera3D, aim: Vector3, width: float, pitch: float, yaw: float):
	var axis := Vector3.BACK.rotated(Vector3.RIGHT, -deg_to_rad(pitch)).rotated(Vector3.UP, deg_to_rad(yaw))
	var radius := width * 1.455
	camera.look_at_from_position(to_global(aim + axis * radius), to_global(aim))
	var glass := camera.attributes as CameraAttributesPractical
	glass.dof_blur_far_distance = radius + width * .194
	glass.dof_blur_far_transition = width * .416
	glass.dof_blur_near_distance = radius - width * .21
	glass.dof_blur_near_transition = width * .433


func conceal():
	if visible:
		hide()
		_table.conceal()


func _exit_tree():
	if is_instance_valid(_table):
		conceal()
