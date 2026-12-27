extends Node3D
## 借火。罗伊在左边托盒，科尔从右边接过去。回忆直接从同一段交接动作切入。
const Workshop = preload("res://cinema/evidence/workshop.gd")
const Box = preload("matches/box.gd")
const Hands = preload("matches/hands.gd")
const BORROW := 7
const UNLIT := 14
const MEMORY := 40
const STRIKE := 2.50
const STROKE := .167
var _table
var _box: Box
var _roy: Hands
var _cole: Hands
var _match: Node3D


func _init(table):
	_table = table
	hide()


static func active(index: int, _local: float) -> bool:
	return index in [BORROW, UNLIT, MEMORY]


func _prepare(cast):
	global_transform = _table.global_transform
	var w := Workshop.new()
	_box = Box.new()
	add_child(_box)
	_box.build(w)
	_roy = Hands.new()
	_box.add_child(_roy)
	_roy.build(cast.nodes.detective, true)
	_match = Box.stick(w, self)
	_cole = Hands.new()
	_match.add_child(_cole)
	_cole.build(cast.nodes.writer, false)


func compose(rig, cast, _acting, _scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	var local := seconds - float(cut.start) / 30.
	if not active(index, local):
		conceal()
		return false
	_table.show_insert("draft", 0., seconds, rig)
	_table._set.draft.hide()
	if not _match:
		_prepare(cast)
	show()
	cast.hide()
	var t := local + (1.2 if index == MEMORY else 0.)
	if index == UNLIT:
		t = 4. + local
	_pose(t)
	_frame(rig.lens, t, index == UNLIT)
	return true


func _pose(t: float):
	var offer := 1. - smoothstep(.03, .91, t)
	var reach := 1. - smoothstep(.46, 1.23, t)
	var lift := smoothstep(1.42, 1.92, t)
	var turn := smoothstep(1.71, 2.38, t)
	var lower := smoothstep(1.97, 2.43, t)
	var age := snappedf(t - STRIKE, .000001)
	var scrape := smoothstep(0., STROKE, age)
	var pull := smoothstep(STROKE, .49, age)
	var settle := smoothstep(.45, 1.24, age)
	var leave := smoothstep(.36, 1.26, age)
	_box.visible = leave < 1.
	_box.position = Vector3(-.243, 1.374, -.102) + Vector3(-.68, -.15, -.24) * offer
	_box.rotation = Vector3(.083 + .17 * turn, -.15 + .09 * turn, .053 - .084 * turn)
	var free := lerpf(.25, 1., smoothstep(1.27, 1.43, t))
	_roy.release(free * (1. - smoothstep(1.81, 2.22, t)))
	_cole.release(1. - smoothstep(1.13, 1.27, t))
	# 抬起后先把药头绕到盒前，再落到擦纸上。划动全程药头与擦纸相切。
	var tip := Box.OFFER.lerp(Vector3(.034, .219, .25), lift)
	tip.x = lerpf(tip.x, Box.CONTACT.x, turn) + Box.TRAVEL * scrape
	tip.z = lerpf(tip.z, Box.CONTACT.z + .105, turn)
	tip.z -= .105 * smoothstep(2.28, 2.47, t)
	tip.y = lerpf(tip.y, Box.CONTACT.y, lower)
	tip += Vector3(.298, .138, .184) * pull - Vector3(.262, .226, .119) * settle
	_match.position = _box.transform * tip
	var pitch := .08 * lift + .23 * turn - .61 * pull - .028 * settle
	var yaw := -.83 * turn + .56 * pull + .18 * settle
	_match.basis = _box.basis * Basis(Vector3.UP, yaw) * Basis(Vector3.BACK, pitch)
	_cole.position = Vector3.RIGHT * Box.GRIP + Vector3(1.15, .17, .09) * reach
	_cole.rotation = Vector3(.39 - .13 * turn, .56 * turn - .44 * pull, -.02 - .18 * turn + .22 * pull)
	_box.scrape(age, scrape)
	# 左手单独退出，右手仍夹着同一根，指间的红头没有火光。
	_box.position += Vector3(-1.56, -.38, -.2) * leave


func _frame(camera: Camera3D, t: float, unlit: bool):
	var close := smoothstep(.38, 2.37, t)
	var follow := smoothstep(2.46, 3.39, t)
	var center := Vector3(-.048, 1.32, .012).lerp(Vector3(-.224, 1.309, .181), close)
	center = center.lerp(Vector3(.236, 1.21, .211), follow)
	var width := 4.32 - 2.45 * close - .26 * follow
	var tilt := 36. - 15. * close + 5. * follow
	if unlit:
		center = _match.position + Vector3(.275, -.103, 0.)
		width = 1.31 - .168 * smoothstep(4., 6.45, t)
		tilt = 31.
	var radius := width * 1.455
	var axis := Vector3.BACK.rotated(Vector3.RIGHT, -deg_to_rad(tilt))
	axis = axis.rotated(Vector3.UP, deg_to_rad(7. - 16. * close))
	camera.look_at_from_position(to_global(center + axis * radius), to_global(center))
	var glass := camera.attributes as CameraAttributesPractical
	glass.dof_blur_far_distance = radius + width * .128
	glass.dof_blur_near_distance = radius - width * .174
	glass.dof_blur_far_transition = width * .43
	glass.dof_blur_near_transition = width * .42


func conceal():
	if visible:
		hide()
		if is_instance_valid(_table):
			_table.conceal()


func _exit_tree():
	conceal()
