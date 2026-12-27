extends Node3D
## 大厅的提箱和科尔的回忆共用同一个夹层。马丁摸到提带后才露出唱片。
const Workshop = preload("res://cinema/evidence/workshop.gd")
const Key = preload("letter/key.gd")
const Pull = preload("lining/pull.gd")
const HINGE := Vector3(0., .37, -1.59)
const FOUND := 235
var _table
var _case: Node3D
var _lid: Node3D
var _lining: Node3D
var _backing: MeshInstance3D
var _pull: Pull


func _init(table):
	_table = table
	hide()


static func active(index: int, _local: float) -> bool:
	return index in [224, 233, FOUND, 389, 390]


func _prepare(cast):
	global_transform = _table.global_transform
	var w := Workshop.new()
	_case = _table._set.case.duplicate(0)
	add_child(_case)
	_lid = _case.get_node("Lid")
	var panel := install(w, _case, cast)
	_lining = panel.hinge
	_backing = panel.backing
	_pull = panel.pull


# 大厅地面与摄影台用同一套机关。远景只用马丁自己的手。
static func install(w: Workshop, box: Node3D, cast) -> Dictionary:
	var lining := w.group(box, "FalseBottom", HINGE)
	var panel := w.group(lining, "Panel", -HINGE)
	# 箱底深度 3.264，宽 4.193。留出转轴间隙，衬板抬到唱片的烫金圈上方。
	var pocket := box.get_node("Lining") as Node3D
	pocket.reparent(panel, false)
	pocket.position.y = .036
	pocket.scale = Vector3(.968, 1., .958)
	w.block(panel, "lining", Vector3(0., .35, -1.11), Vector3(4.12, .051, .98))
	# 覆上整块背布，随衬板一起翻面。沿用西廊的锁座，钥匙早已拔走。
	var backing := w.block(panel, "wine", Vector3(0., .321, 0.), Vector3(4.12, .01, 3.20))
	var lock := Key.fitting(w, panel)
	lock.position = Vector3(0., .45, -.621)
	lock.get_node("Cylinder/CabinetKey").free()
	var pull := Pull.new()
	panel.add_child(pull)
	pull.build(w, cast)
	pull.hold(false)
	return {"hinge":lining, "backing":backing, "pull":pull}


func compose(rig, cast, _acting, _scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	var local := seconds - float(cut.start) / 30.
	if not active(index, local):
		conceal()
		return false
	_table.show_insert("case", 0., seconds, rig)
	if not _case:
		_prepare(cast)
	_table._set.case.hide()
	show()
	cast.hide()
	var frame := seconds * 30. - float(cut.start)
	var u := smoothstep(0., float(cut.duration), frame)
	_lid.rotation.x = 1.03
	_lining.rotation.x = 0.
	_pull.hold(index == FOUND)
	match index:
		224, 389:
			# 两次相同的落地声对同一次开盖。冲到限位，轻回一下才停稳。
			var open := 1. - pow(1. - clampf(frame / 22., 0., 1.), 2.)
			var settle := smoothstep(19., 25., frame) - smoothstep(25., 34., frame)
			_lid.rotation.x += 1.53 * (1. - open) + .075 * settle
			_frame(rig.lens, Vector3(.02, .45, -.31), 6.75 - .39 * u, 39., -13.)
		233:
			_frame(rig.lens, Vector3(0., .40, -.16), 6.80 - .68 * u, 50. + 3. * u, 5.)
		FOUND:
			# 3.7 秒无声特写。提起、停住让观众认出唱片，轻放回去后再切抽手。
			var lift := smoothstep(3., 43., frame) - smoothstep(77., 108., frame)
			_lining.rotation.x = -1.06 * lift
			var read := smoothstep(12., 58., frame) - smoothstep(81., 111., frame)
			var aim := Vector3(.28, .51, .53).lerp(Vector3(-.304, .29, .145), read)
			_frame(rig.lens, aim, 4.85 - 1.22 * read, 49. + 10. * read, -9. + 6. * read)
		390:
			# 科尔只翻了外层。停在马丁后来找到的那条缝边，不切进夹层。
			var aim := Vector3(.02, .45, -.31).lerp(Vector3(0., .42, -.52), u)
			_frame(rig.lens, aim, 6.36 - 3.10 * u, 39. + 17. * u, -13. + 21. * u)
	return true


func _frame(camera: Camera3D, center: Vector3, width: float, tilt: float, yaw: float):
	var aim := to_global(center)
	var radius := width * 1.455
	var axis := Vector3.BACK.rotated(Vector3.RIGHT, -deg_to_rad(tilt)).rotated(Vector3.UP, deg_to_rad(yaw))
	camera.look_at_from_position(aim + axis * radius, aim)
	var glass := camera.attributes as CameraAttributesPractical
	glass.dof_blur_far_distance = radius + width * .22
	glass.dof_blur_near_distance = radius - width * .24
	glass.dof_blur_far_transition = width * .39
	glass.dof_blur_near_transition = width * .37


func conceal():
	if visible:
		hide()
		if is_instance_valid(_table):
			_table.conceal()


func _exit_tree():
	conceal()
