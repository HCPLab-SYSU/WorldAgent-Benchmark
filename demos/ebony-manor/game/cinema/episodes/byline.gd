extends Node3D
## 报馆用的署名纸。先读题名和作者，等艾琳说完「再往下念」才切到同页下一栏。
const Workshop = preload("res://cinema/evidence/workshop.gd")
const Leaf = preload("register/leaves.gd")
const TITLE := 412
const LAST_LINE := 415
const INK := "2a201c"
const PEN := "192938"
var _table
var _sheet: Node3D


func _init(table):
	_table = table
	hide()


static func active(index: int, _local: float) -> bool:
	return index == TITLE or index == LAST_LINE


func _prepare():
	global_transform = _table.global_transform
	var w := Workshop.new()
	Leaf.stock(w)
	_sheet = w.group(self, "WinterGardenByline")
	w.block(_sheet, "rag", Vector3(0., .004, 0.), Vector3(2.06, .008, 2.74))
	# 与《冬园》封面相同的六枝雪花，改用单色印墨。
	var rule := StandardMaterial3D.new()
	rule.albedo_color = Color("883e2e")
	rule.roughness = .96
	w._mats["rule"] = rule
	for side in [-1., 1.]:
		_rule(w, Vector2(.915 * side, -1.245), Vector2(.915 * side, 1.245), .005)
		_rule(w, Vector2(-.915, 1.245 * side), Vector2(.915, 1.245 * side), .005)
		_rule(w, Vector2(-.856, 1.214 * side), Vector2(.856, 1.214 * side), .0025)
		_rule(w, Vector2(.101 * side, -.609), Vector2(.655 * side, -.609), .0035)
	var center := Vector2(0., -.609)
	for i in 6:
		var twig := Vector2.UP.rotated(i * PI / 3.)
		_rule(w, center, center + twig * .071, .005)
		for side in [-1., 1.]:
			var joint := center + twig * .037
			_rule(w, joint, joint + twig.rotated(side * .84) * .029, .004)
	_print(w, "Winter Garden", 0., -.906, .239, INK, "roman")
	_credit(w, "By", "Vera", -.385)
	var first := _sheet.get_child_count()
	_credit(w, "Last line by", "Cole", .627)
	for i in range(first, _sheet.get_child_count()):
		_sheet.get_child(i).set_meta("final_credit", true)


func _credit(w, role: String, writer: String, z: float):
	var long_credit := role == "Last line by"
	_print(w, role, -.32, z + .018, .146 if long_credit else .178, INK, "roman")
	var x := .424 if long_credit else .155
	_print(w, writer, x, z, .221, PEN, "script")
	_rule(w, Vector2(x - .31, z + .132), Vector2(x + .31, z + .132), .003)


func _print(w, words: String, x: float, z: float, size: float, tint: String, face := "song"):
	var label: Label3D = w.lettering(_sheet, words, Vector3(x, .011, z), size, tint, face)
	label.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC


func _rule(w, a: Vector2, b: Vector2, width: float):
	var mid := (a + b) * .5
	var mark: MeshInstance3D = w.block(_sheet, "rule", Vector3(mid.x, .0086, mid.y),
		Vector3(a.distance_to(b), .001, width))
	mark.rotation.y = -(b - a).angle()
	mark.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF


func compose(rig, cast, _acting, _scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	if not active(index, seconds - float(cut.start) / 30.):
		conceal()
		return false
	_table.show_insert("draft", 0., seconds, rig)
	_table._set.draft.hide()
	if not _sheet:
		_prepare()
	show()
	cast.hide()
	_frame(rig.lens, index == LAST_LINE)
	return true


func _frame(camera: Camera3D, lower: bool):
	# 固定俯角，第二次取景稍紧，给字幕留出页脚。限制窄屏上下视野，防止提前看见末句。
	var aim := to_global(Vector3(0., .011, .749 if lower else -.619))
	var width := 2.31 if lower else 2.64
	var radius := width * 1.455
	var viewport := camera.get_viewport().get_visible_rect().size
	var height := width / clampf(viewport.aspect(), 1.48, _table.ASPECT)
	camera.fov = rad_to_deg(2. * atan(height * .5 / radius))
	var axis := Vector3.BACK.rotated(Vector3.RIGHT, -deg_to_rad(73.)).rotated(Vector3.UP, deg_to_rad(-3.))
	camera.look_at_from_position(aim + axis * radius, aim)
	var glass := camera.attributes as CameraAttributesPractical
	glass.dof_blur_far_distance = radius + width * .15
	glass.dof_blur_near_distance = radius - width * .16
	glass.dof_blur_far_transition = width * .36
	glass.dof_blur_near_transition = width * .36


func conceal():
	if visible:
		hide()
		if is_instance_valid(_table):
			_table.conceal()


func _exit_tree():
	conceal()
