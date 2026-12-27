extends Node3D
## 马丁从挂钟后找来的空唱片套。交接切在物证特写里，两人都用左手。
const Workshop = preload("res://cinema/evidence/workshop.gd")
const Papers = preload("res://cinema/evidence/papers.gd")
const Seals = preload("res://cinema/evidence/seals.gd")
const Reading = preload("res://cinema/episodes/reading.gd")
const Eyes = preload("res://actors/attention.gd")
var _packet: Node3D
var _give: Transform3D
var _take: Transform3D


func _ready() -> void:
	hide()


func conceal() -> void:
	hide()


func _build(butler) -> void:
	# 从手套绑定空间量出两指之间的夹角与纸角落点。罗伊从另一边捏住，印面朝自己。
	var offer := (Basis(Vector3.BACK,.228) * Reading.PAPER).scaled(Vector3.ONE * (.1 / float(butler._scale)))
	_give = Transform3D(offer, Vector3(.4134,.8664,-.124) - offer * Vector3(1.625,0.,1.625))
	var read := (Basis(Vector3.BACK,.032) * Reading.PAPER * Basis(Vector3.FORWARD,PI)).scaled(Vector3.ONE * Reading.SCALE)
	_take = Transform3D(read, Reading.CORNER - read * Vector3(-1.625,.042,1.625))
	var w := Workshop.new()
	_packet = w.group(self,"Sleeve")
	Papers.cover(w,_packet)
	Seals._split(w,w.group(_packet,"Clock"))
	for part in _packet.find_children("*","VisualInstance3D",true,false):
		part.set_layer_mask_value(8,true)


func present(_rig, cast, scene: Dictionary, _cut: Dictionary, index: int, seconds: float) -> bool:
	if index < 96 or index > 102 or index == 97:
		conceal()
		return false
	var butler = cast.drivers.butler
	if not _packet:
		_build(butler)
	show()
	var f := seconds * 30. - float(scene.arrivals.butler)
	var gait = cast.gait
	if index == 96:
		_offer(butler,f)
		_attach(butler._sk,butler._forearm[1],_give)
		var reach := smoothstep(121.,165.,f)
		_reach(gait,reach)
		_look(gait,smoothstep(63.,96.,f))
	else:
		_inspect(gait,f)
		_attach(gait._sk,gait._l_forearm,_take)
		var read := 1. - smoothstep(298.,323.,f)
		var check := smoothstep(420.,447.,f) * (1. - smoothstep(473.,496.,f))
		_look(gait,read + .83 * check)
	return true


func _attach(sk: Skeleton3D, elbow: int, offset: Transform3D) -> void:
	var hand := sk.get_bone_global_pose(elbow) * sk.get_bone_global_rest(elbow).affine_inverse()
	_packet.global_transform = sk.global_transform * hand * offset


static func _offer(butler, f: float) -> void:
	# 进门时握在身前，转过肩、站稳再递出，提到挂钟时让封口朝罗伊偏转。
	var out := smoothstep(37.,83.,f)
	var turn := smoothstep(93.,136.,f)
	var arm := Quaternion.from_euler(Vector3(-.17 - .57 * out,-.14,.07))
	var hand := Quaternion.from_euler(Vector3(-1.27 - .164 * out + .017 * sin(.068 * f),-.66 + .04 * out,.03))
	hand *= Quaternion(Vector3.UP,.19 - .15 * out - .73 * turn)
	var sk: Skeleton3D = butler._sk
	sk.set_bone_pose_rotation(butler._arm[1],arm)
	sk.set_bone_pose_rotation(butler._forearm[1],arm.inverse() * hand)


static func _reach(gait, reach: float) -> void:
	var sk: Skeleton3D = gait._sk
	var arm := Quaternion.from_euler(Vector3(-.81,-.05,.05))
	var hand := Quaternion.from_euler(Vector3(-1.37,-.59,.01))
	sk.set_bone_pose_rotation(gait._l_shoulder,sk.get_bone_pose_rotation(gait._l_shoulder).slerp(arm,reach))
	sk.set_bone_pose_rotation(gait._l_forearm,sk.get_bone_pose_rotation(gait._l_forearm).slerp(arm.inverse() * hand,reach))


static func _inspect(gait, f: float) -> void:
	# 罗伊先读编号，问到唱片时放低。马丁说到撕蜡封，罗伊再翻腕看一眼。
	var lower := smoothstep(300.,354.,f)
	var turn := smoothstep(411.,451.,f) * (1. - smoothstep(476.,523.,f))
	var rest := smoothstep(499.,551.,f)
	var arm := Quaternion.from_euler(Vector3(-.53 + .23 * lower + .14 * rest,-.05,.073))
	var hand := Quaternion.from_euler(Vector3(-1.42 + .27 * lower - .21 * turn + .25 * rest + .016 * sin(.052 * f),
		-.67 + .16 * rest,.015))
	hand *= Quaternion(Vector3.UP,.12 + .32 * turn + .04 * sin(.036 * f))
	var sk: Skeleton3D = gait._sk
	sk.set_bone_pose_rotation(gait._l_shoulder,arm)
	sk.set_bone_pose_rotation(gait._l_forearm,arm.inverse() * hand)


func _look(gait, weight: float) -> void:
	if weight <= 0.:
		return
	var sk: Skeleton3D = gait._sk
	var head := sk.get_bone_global_pose(gait._head)
	var axis := head.origin.direction_to(sk.to_local(_packet.global_position))
	var rest: Vector3 = Eyes.EYES.detective
	var aim := Quaternion.from_euler(Vector3(clampf(asin(-axis.y) - rest.z,0.,.43),atan2(axis.x,axis.z) - rest.y,0.))
	var body := sk.get_bone_global_pose(gait._spine).basis.get_rotation_quaternion()
	var base := sk.get_bone_pose_rotation(gait._head)
	sk.set_bone_pose_rotation(gait._head,base.slerp(body.inverse() * aim,.87 * weight))
