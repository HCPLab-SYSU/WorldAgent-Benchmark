extends Node3D
## 《冬园》第二十七页和登记册。两本书都借用微距台的桌面、照明与相机复原逻辑。
const Workshop = preload("res://cinema/evidence/workshop.gd")
const Leaf = preload("register/leaves.gd")
const Press = preload("register/press.gd")
const PAGE_IN := 100.
var _table
var _novel: Node3D
var _ledger: Node3D
var _turn: MeshInstance3D
var _phase := -1.


func _init(table):
	_table = table
	hide()


static func active(index: int, local: float) -> bool:
	return index in [114, 120] or (index == 113 and local * 30. + .00001 >= PAGE_IN)


func _prepare():
	global_transform = _table.global_transform
	var w := Workshop.new()
	Leaf.stock(w)
	_novel = w.group(self, "WinterGarden")
	Leaf.bind(w, _novel, false)
	Press.new(w, _novel).novel()
	_turn = w.mesh(_novel, Leaf.leaf(false, 1.), "rag")
	_phase = 1.
	_ledger = w.group(self, "Ledger")
	Leaf.bind(w, _ledger, true)
	Press.new(w, _ledger).ledger()


func compose(rig, cast, _acting, _scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	var local := seconds - float(cut.start) / 30.
	if not active(index, local):
		conceal()
		return false
	var entry := index == 120
	var slot := "draft" if entry else "book"
	_table.show_insert(slot, 0., seconds, rig)
	_table._set[slot].hide()
	if not _novel:
		_prepare()
	show()
	cast.hide()
	_novel.visible = not entry
	_ledger.visible = entry
	if entry:
		_record(rig.lens, local * 30.)
	elif index == 113:
		# 从玛莎低头切入至罗伊开口前，双语共用这一段剪辑时间。
		var u := clampf((local * 30. - PAGE_IN) / (float(cut.duration) - PAGE_IN), 0., 1.)
		# 入画时纸边已抬起，中点越过书脊，随后加速落下，留出末尾静帧。
		var sweep := u + .2 * pow(1. - 2. * u, 2.)
		_page(rig.lens, lerpf(-73., 0., u), smoothstep(0., 1., sweep))
	else:
		_page(rig.lens, local * 30., 1.)
	return true


func _page(camera: Camera3D, f: float, progress: float):
	if _phase != progress:
		_phase = progress
		_turn.mesh = Leaf.leaf(false, progress)
	var close := smoothstep(-63., 12., f)
	var read := smoothstep(4., 172., f)
	var aim := Vector3(.143, .445, -.22).lerp(Vector3(1.074, .289, -.756 + .045 * read), close)
	var width := lerpf(5.42, 2.658 - .246 * read, close)
	_frame(camera, aim, width, 48. + 24. * close + 4. * read, -12. + 9. * close + 4.3 * read)


func _record(camera: Camera3D, f: float):
	# 前半句停在圈记，后半句向右移，停住让观众读完批注。
	var circle := smoothstep(0., 38., f)
	var note := smoothstep(48., 84., f)
	var hold := smoothstep(84., 135., f)
	var aim := Vector3(.552 + .012 * circle, .294, -.816 + .104 * circle)
	aim = aim.lerp(Vector3(1.11 + .028 * hold, .294, -.684), note)
	_frame(camera, aim, lerpf(1.218 - .044 * circle, 2.535 - .078 * hold, note),
		65. + 9. * note, -5. + 5.8 * note)


func _frame(camera: Camera3D, aim: Vector3, width: float, tilt: float, pan: float):
	var center := to_global(aim)
	var radius := width * 1.455
	var ray := Vector3.BACK.rotated(Vector3.RIGHT, -deg_to_rad(tilt)).rotated(Vector3.UP, deg_to_rad(pan))
	camera.look_at_from_position(center + ray * radius, center)
	var glass := camera.attributes as CameraAttributesPractical
	glass.dof_blur_far_distance = radius + width * .19
	glass.dof_blur_near_distance = radius - width * .27
	glass.dof_blur_far_transition = width * .45
	glass.dof_blur_near_transition = width * .54


func conceal():
	if visible:
		hide()
		if is_instance_valid(_table):
			_table.conceal()


func _exit_tree():
	conceal()
