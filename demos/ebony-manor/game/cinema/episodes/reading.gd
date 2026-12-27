extends Node3D
## 第八章大厅。罗伊手中只拿回收的封套。封口保持朝外，画面不替台词出示纸片。
const Papers = preload("res://cinema/evidence/papers.gd")
const Seals = preload("res://cinema/evidence/seals.gd")
const Workshop = preload("res://cinema/evidence/workshop.gd")
const Gait = preload("res://actors/hero/gait.gd")
const Lens = preload("res://cinema/lens.gd")
const SCALE := .1 / Gait.MODEL_SCALE
# 左手套在绑定空间内的拇指和食指分别位于 x=.294 和 .302 附近。
# 从右下角夹住硬纸，整张封套随袖口转动。电影台的一分米对应演员的十厘米。
const CORNER := Vector3(.2953,.806,.03)
const PAPER := Basis(Vector3.UP,Vector3.RIGHT,Vector3.FORWARD)
var _offset := Transform3D.IDENTITY
var _lens := Lens.new()
var _packet: Node3D


func _ready() -> void:
	hide()


func conceal() -> void:
	hide()


func _build() -> void:
	var grip := (Basis(Vector3.BACK,.032) * PAPER).scaled(Vector3.ONE * SCALE)
	_offset = Transform3D(grip, CORNER - grip * Vector3(1.625,0.,1.625))
	var w := Workshop.new()
	_packet = w.group(self,"Sleeve")
	Papers.cover(w,_packet)
	Seals.remnant(w,_packet)
	for mesh in _packet.find_children("*","MeshInstance3D",true,false):
		mesh.set_layer_mask_value(8,true)


func present(rig, cast, scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	if index < 353 or index > 371 or index == 367:
		conceal()
		return false
	if not _packet:
		_build()
	show()
	var gait = cast.gait
	var sk: Skeleton3D = gait._sk
	var f := seconds * 30. - float(scene.start)
	_arm(sk,gait,f)
	var cuff := sk.get_bone_global_pose(gait._l_forearm)
	var rest := sk.get_bone_global_rest(gait._l_forearm)
	_packet.global_transform = sk.global_transform * cuff * rest.affine_inverse() * _offset
	_read(sk,gait,f)
	if index == 355:
		var t := (seconds * 30. - float(cut.start)) / float(cut.duration)
		_close(rig,smoothstep(0.,1.,t))
	return true


static func _beat(t: float, start: float, raised: float, until: float, end: float) -> float:
	return smoothstep(start,raised,t) * (1. - smoothstep(until,end,t))


static func _arm(sk: Skeleton3D, gait, f: float) -> void:
	# 艾琳请他念信后抬手，停一停才念。艾琳打断时略放低，追问科尔时再把封套递向他。
	var up := _beat(f,317.,382.,1261.,1324.)
	var offer := _beat(f,1149.,1184.,1218.,1260.) + _beat(f,1573.,1623.,1975.,2030.)
	var read := _beat(f,523.,593.,797.,821.) + _beat(f,847.,874.,973.,1010.)
	var breath := sin(f * .056)
	var tilt := -.11 - .373 * up - .073 * read - .295 * offer + .013 * breath
	var sleeve := Quaternion.from_euler(Vector3(tilt,-.073 * up,.105 - .038 * up))
	var lift := -.48 - .92 * up - .092 * read - (.77 - .57 * up) * offer + .019 * breath
	var across := -.245 - .52 * up - .068 * read + .138 * offer
	across += .265 * up * smoothstep(607.,637.,f)
	var forearm := Quaternion.from_euler(Vector3(lift,across,.015))
	forearm *= Quaternion(Vector3.UP,.072 + .16 * read + .038 * sin(f * .033))
	sk.set_bone_pose_rotation(gait._l_shoulder,sleeve)
	sk.set_bone_pose_rotation(gait._l_forearm,sleeve.inverse() * forearm)


func _read(sk: Skeleton3D, gait, f: float) -> void:
	# 视线掠过封套背面，念到人名才抬头。原对白仍然驱动发音和眨眼。
	var down := _beat(f,551.,599.,683.,717.) + _beat(f,740.,758.,779.,807.)
	down += _beat(f,838.,871.,909.,942.)
	if down <= 0.:
		return
	var head := sk.get_bone_global_pose(gait._head)
	var target := sk.to_local(_packet.global_position)
	var axis := (target - head.origin).normalized()
	var look := Vector3(clampf(asin(-axis.y) - .048,0.,.43),atan2(axis.x,axis.z) - .123,0.)
	var body := sk.get_bone_global_pose(gait._spine).basis.get_rotation_quaternion()
	var delta := body.inverse() * Quaternion.from_euler(look)
	var base := sk.get_bone_pose_rotation(gait._head)
	sk.set_bone_pose_rotation(gait._head,base.slerp(delta,.89 * down))


func _close(rig, t: float) -> void:
	# 从艾琳身旁向封口推近，避开她的肩线，保留手腕抬起时的呼吸。
	var eye := Vector3(.39 - .16 * t, 1.33 - .068 * t, -.18 + .129 * t)
	var aim := Vector3(-.402 + .025 * t, 1.305 + .017 * t, .579 - .038 * t)
	_lens._place(rig,"hall",eye,aim,.615 - .064 * t)
