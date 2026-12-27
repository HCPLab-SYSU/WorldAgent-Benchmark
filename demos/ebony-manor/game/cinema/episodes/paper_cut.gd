extends Node3D
## 西廊的菜单。沿用特写摄影台、原蓝纸和原封套，先看剪口，待原插镜时才拉开全貌。
const Workshop = preload("res://cinema/evidence/workshop.gd")
const Whale = preload("res://cinema/evidence/whale.gd")
const Shears = preload("paper/shears.gd")
const Glove = preload("paper/glove.gd")
const MENU := 193
const START := 97.
const LENGTH := 163.
var _table
var _original: Node3D
var _paper: Node3D
var _hand: Glove
var _scissors: Shears
var _scrap: Node3D


func _init(table):
	_table = table
	hide()


static func active(index: int, local: float) -> bool:
	return index == MENU or (index == MENU - 1 and local * 30. + .00001 >= START)


func _prepare(cast):
	_original = _table.get_node("menu/Dinner/Whale")
	global_transform = _original.global_transform
	_paper = _original.duplicate(0)
	add_child(_paper)
	_paper.transform = Transform3D.IDENTITY
	var w := Workshop.new()
	_hand = Glove.new()
	add_child(_hand)
	_hand.build(cast.nodes.detective)
	_scissors = Shears.new()
	_paper.add_child(_scissors)
	_scissors.build(w)
	_scrap = w.group(self, "Offcut")
	var points := PackedVector2Array()
	for p in [Whale.UPPER, Whale.APEX, Whale.LOWER]:
		points.append(Whale.flat(p - Whale.APEX))
	w.cut(_scrap, "blue", points, 0., Whale.THICKNESS)


func compose(rig, cast, _acting, _scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	var local := seconds - float(cut.start) / 30.
	if not active(index, local):
		conceal()
		return false
	var frame := seconds * 30. - float(cut.start) - (LENGTH if index == MENU - 1 else 0.)
	# 长片时码往返换算可能略早于整帧，令退场迟一帧。只消除舍入误差，保留帧间动作。
	if absf(frame - roundf(frame)) < 1e-8:
		frame = roundf(frame)
	_table.show_insert("menu", clampf(frame / 93., 0., 1.), seconds, rig)
	if not _paper:
		_prepare(cast)
	_original.hide()
	show()
	cast.hide()
	_pose(frame)
	_frame(rig.lens, frame)
	return true


func _pose(frame: float):
	# 两次合刃之前，三角纸屑恰好嵌在原有凹口中。第二剪后才脱开，落在题字旁。
	var age := maxf(0., frame - Shears.CUTS[1])
	var fall := clampf(age / 3.25, 0., 1.)
	var drift := 1. - (1. - minf(1., age / 8.)) ** 2.
	_scrap.position = Whale.APEX + Vector3(.128 * drift, .537 - .555 * fall * fall, -.186 * drift)
	var crease := smoothstep(-43., -33., frame) * (1. - smoothstep(-7., 0., frame))
	var edge := (Whale.LOWER - Whale.APEX).normalized()
	var flutter := Vector3(-.32 * sin(PI * fall), 1.61 * drift, .19 * sin(PI * fall))
	_scrap.basis = Basis(edge, .137 * crease) * Basis.from_euler(flutter)
	_hand.sample(frame)
	_scissors.sample(frame)
	# 先抽开托纸的指头，纸片再轻轻落回菜单原位。
	var down := clampf((frame - 38.) / 3.5, 0., 1.)
	var bounce := smoothstep(41.5, 42.8, frame) * (1. - smoothstep(42.8, 45., frame))
	_paper.position.y = .546 * (1. - down * down) + .046 * bounce
	_paper.rotation.z = .067 * sin(PI * down) + .028 * bounce


func _frame(camera: Camera3D, frame: float):
	# 从剪刃与纸的交会处缓慢推近，转至菜单原镜后拉回，封套和金线随之入画。
	var punch := smoothstep(-66., -14., frame)
	var reveal := smoothstep(4., 36., frame)
	var finish := smoothstep(50., 93., frame)
	var aim := Vector3(.884, .558, -.364).lerp(Vector3(-.056, .28, -.088), reveal)
	aim.y -= .22 * smoothstep(32., 48., frame)
	var width := lerpf(1.38 - .12 * punch, 3.82 - .56 * finish, reveal)
	var axis := Vector3.BACK.rotated(Vector3.RIGHT, -deg_to_rad(48. + 15. * reveal))
	axis = axis.rotated(Vector3.UP, deg_to_rad(-16. + 28. * punch - 13. * reveal + 7. * finish))
	var radius := width * 1.455
	camera.look_at_from_position(to_global(aim + axis * radius), to_global(aim))
	var glass := camera.attributes as CameraAttributesPractical
	glass.dof_blur_far_distance = radius + width * .23
	glass.dof_blur_far_transition = width * .55
	glass.dof_blur_near_distance = radius - width * .24
	glass.dof_blur_near_transition = width * .49


func conceal():
	if visible:
		_original.show()
		hide()
		_table.conceal()


func _exit_tree():
	if is_instance_valid(_original):
		conceal()
