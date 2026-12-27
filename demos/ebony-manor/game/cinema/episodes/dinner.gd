extends Node3D
## 艾琳的回忆。先从高处看清两列各六席，再顺着桌旗看向独坐一端的第十三席。
const Banquet = preload("dinner/banquet.gd")
var _item: MeshInstance3D
var _original: ArrayMesh
var _long: ArrayMesh


func _init() -> void:
	hide()


func compose(rig, stage, _scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	if index != 27 or cut.shot != "view:dinner":
		conceal()
		return false
	if not is_instance_valid(_item):
		_item = Banquet.furniture(stage)
		if not _item:
			return false
		_original = _item.mesh
		_long = Banquet.extend(_original)
	if not _long:
		return false
	if not visible:
		_item.mesh = _long
		show()

	var f := seconds * 30. - float(cut.start)
	# 第一句的收音后留了半拍，切镜落在第二句开口之前。
	if f < 82. - .00001:
		var t := smoothstep(-15., 88., f)
		_frame(rig, Vector3(-.15 + .29 * t, 3.54, 2.52 - .22 * t), Vector3(.25, .77, 0.), 46.7 - .8 * t)
	else:
		var t := smoothstep(76., 167., f)
		_frame(rig, Vector3(.53 + .22 * t, 1.57 - .12 * t, .72 - .23 * t),
			Vector3(2.338, .934 + .034 * t, 0.), 23. - 1.2 * t)
	return true


func _frame(rig, eye: Vector3, aim: Vector3, fov: float) -> void:
	var frame: Vector2 = rig.lens.get_viewport().get_visible_rect().size
	var aspect := maxf(16. / 9. / 2.18, (16. / 9.) * frame.y / frame.x)
	var angle := rad_to_deg(2. * atan(tan(deg_to_rad(fov) * .5) * aspect))
	var ray := eye - aim
	rig.mode = "film"
	rig.eyes = false
	rig.close = false
	rig.subject = ""
	rig.prop = ""
	rig.place("dining", Banquet.CENTER + aim, rad_to_deg(atan2(ray.x, ray.z)),
		rad_to_deg(asin(ray.y / ray.length())), angle, ray.length())


func conceal() -> void:
	if is_instance_valid(_item) and _item.mesh == _long:
		_item.mesh = _original
	hide()


func _exit_tree() -> void:
	conceal()
