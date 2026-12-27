extends Node3D
## 钥匙与来信共用一个连续镜头，后来在手提箱夹层再见同一把钥匙。
const Workshop = preload("res://cinema/evidence/workshop.gd")
const Stationery = preload("letter/stationery.gd")
const Key = preload("letter/key.gd")
var _host
var _post: Node3D
var _key: Node3D
var _lock: Node3D


func _ready() -> void:
	hide()


func _build() -> void:
	var w := Workshop.new()
	_post = w.group(self,"Invitation")
	var cover := Stationery.build(w,_post)
	_key = Key.make(w,cover)
	_key.position = Vector3(-.464,.036,.061)
	_key.rotation.y = .293
	_lock = Key.fitting(w,self)


func compose(rig, _cast, _acting, _scene: Dictionary, cut: Dictionary, index: int, seconds: float, table) -> bool:
	if index not in [24,25,184]:
		return false
	if not _post:
		_build()
	# 借用原摄影台的桌面、布光、反射环境和相机交还逻辑。信件占用空桌，不改原箱体。
	_host = table
	table.show_insert("case",0.,seconds,rig)
	global_transform = table.global_transform
	var fitted := index == 184
	table._set.case.visible = fitted
	_post.visible = not fitted
	_lock.visible = fitted
	show()
	var local := seconds - float(cut.start) / 30.
	if fitted:
		var phase := smoothstep(0.,float(cut.duration) / 30.,local)
		_frame(rig.lens,Vector3(.024,.67,-.65).lerp(Vector3(-.038,.53,-.537),phase),
			lerpf(1.36,2.47,phase),lerpf(26.,41.,phase),lerpf(-8.,8.,phase))
	else:
		# 开头先沿匙管靠近。罗伊读信前抬高机位，读到“声音”时基本停稳。
		var t := local + (5.1 if index == 25 else 0.)
		var close := smoothstep(0.,2.46,t)
		var read := smoothstep(2.13,5.64,t)
		var ease := smoothstep(4.65,8.5,t)
		var center := Vector3(-.331 - .054*close,.056,.733)
		center = center.lerp(Vector3(.006 + .007*ease,.019,.011),read)
		_frame(rig.lens,center,lerpf(1.132 - .092*close,2.39 - .171*ease,read),
			lerpf(40. + 5.5*close,68. + 4.1*ease,read),lerpf(-7. + 3.6*close,2.3 - 2.3*ease,read))
	return true


func _frame(camera: Camera3D, center: Vector3, width: float, tilt: float, yaw: float) -> void:
	var aim := to_global(center)
	var radius := width * 1.455
	var direction := Vector3.BACK.rotated(Vector3.RIGHT,-deg_to_rad(tilt)).rotated(Vector3.UP,deg_to_rad(yaw))
	var glass := camera.attributes as CameraAttributesPractical
	camera.look_at_from_position(aim + direction * radius,aim)
	glass.dof_blur_far_distance = radius + width*.154
	glass.dof_blur_near_distance = radius - width*.147
	glass.dof_blur_far_transition = width*.47
	glass.dof_blur_near_transition = width*.43


func conceal() -> void:
	hide()
	if is_instance_valid(_host):
		_host.conceal()
	_host = null


func _exit_tree() -> void:
	conceal()
