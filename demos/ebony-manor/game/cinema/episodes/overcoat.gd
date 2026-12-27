extends Node3D
## 第五天回厅。沿用现场两副骨架，马丁托起毛巾，科尔空着的右手回护袋口。
const Tailor = preload("overcoat/tailor.gd")
const Thaw = preload("overcoat/thaw.gd")
const OFFSET := Vector3(-.234, 0., .208)
var _towel: Node3D
var _pocket: Node3D
var _thaw := Thaw.new()
var _martin: Node3D
var _mark: Vector3
var _poses := {}


func _ready():
	hide()


func present(rig, cast, scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	if index < 253 or index > 262:
		conceal()
		return false
	if not _towel:
		_towel = Tailor.towel(self)
		_pocket = Tailor.pocket(self)
		_thaw.prepare(self, cast.nodes.writer)
	show()
	# 按原步长平移马丁整条进路，让指尖够到袖前。没有额外一步，也不改变脚步声。
	_martin = cast.nodes.butler
	_mark = _martin.position
	_martin.position = _mark + OFFSET
	# 以「别碰」开头为零。倒带或直接选句都沿用同一条手势曲线。
	var local := seconds - float(cut.start) / 30.
	var f := local * 30.
	if index == 257:
		f -= float(cut.duration)
	elif index < 257:
		f = -200.
	elif index == 259:
		f += 91.
	elif index > 259:
		f = 240.
	_poses.clear()
	_offer(cast.drivers.butler, f, seconds)
	_pocket.visible = index != 253
	if index == 253:
		_thaw.restore()
		return true
	var writer = cast.drivers.writer
	_guard(writer, f)
	_pocket.global_transform = _joint(writer._sk, writer._chest)
	var wrist := _joint(writer._sk, writer._forearm[0])
	var entry := seconds * 30. - float(scene.arrivals.writer)
	_thaw.sample(wrist, _joint(writer._sk, writer._forearm[1]), entry)
	# 与 Player.ui 的字幕切换同帧，起点不随上一句的留白或段长漂移。
	var frame := local * 30. + .00001
	if (index == 257 and frame >= 65.) or (index == 258 and frame < 22.):
		_detail(rig, f)
	return true


static func _joint(sk: Skeleton3D, bone: int) -> Transform3D:
	return sk.global_transform * sk.get_bone_global_pose(bone) * sk.get_bone_global_rest(bone).affine_inverse()


func _pose(sk: Skeleton3D, bone: int, q: Quaternion, weight: float):
	var base := sk.get_bone_pose_rotation(bone)
	var end := base.slerp(q, weight)
	sk.set_bone_pose_rotation(bone, end)
	if not _poses.has(sk):
		_poses[sk] = {}
	_poses[sk][bone] = [base, end]


func _offer(butler, f: float, seconds: float):
	var lift := smoothstep(-135., -89., f) * (1. - smoothstep(14., 59., f))
	var extend := smoothstep(-79., -5., f) * (1. - smoothstep(4., 28., f))
	var hold := smoothstep(3., 12., f) * (1. - smoothstep(17., 37., f))
	var arm := Quaternion.from_euler(Vector3(-.18 - .24 * lift - .30 * extend, .03, .045 - .185 * extend))
	var hand := Quaternion.from_euler(Vector3(-1.22 - .09 * lift + .11 * extend - .073 * hold + .019 * sin(seconds * 1.8),
		-.43 + .24 * lift + .245 * extend, .0))
	var sk: Skeleton3D = butler._sk
	_pose(sk, butler._arm[1], arm, 1.)
	_pose(sk, butler._forearm[1], arm.inverse() * hand, 1.)
	# 毛巾跨过左腕，织边始终朝下。转臂和收手时两端稍后才跟上。
	var wrist := _joint(sk, butler._forearm[1])
	var fore := -wrist.basis.y.normalized()
	var yaw := atan2(fore.x, fore.z)
	var sway := .098 * hold - .041 * sin(PI * lift)
	_towel.global_transform = Transform3D(Basis(Vector3.UP, yaw) * Basis(Vector3.RIGHT, sway),
		wrist * Vector3(.446, .966, -.167))


func _guard(writer, f: float):
	var active := smoothstep(-138., -82., f) * (1. - smoothstep(102., 138., f))
	if active <= 0.:
		return
	# 先把滴水的手腕送出。听到「别碰」时肘部后撤，掌心翻回，贴住右前袋。
	var tense := smoothstep(-4., 10., f)
	var bend := smoothstep(-70., -9., f)
	var arm := Quaternion.from_euler(Vector3(-.235 - .215 * bend, .0, -.022 + .037 * bend))
	var hand := Quaternion.from_euler(Vector3(-.93 - .25 * bend, .26 + .33 * bend, .0))
	arm = arm.slerp(Quaternion.from_euler(Vector3(.141, .0, -.12)), tense)
	hand = hand.slerp(Quaternion.from_euler(Vector3(-.89, .56, .0)), tense)
	var sk: Skeleton3D = writer._sk
	_pose(sk, writer._arm[0], arm, active)
	_pose(sk, writer._forearm[0], arm.inverse() * hand, active)


static func _detail(rig, f: float):
	# 沿用大厅光线和左右关系。给水珠留下降空间，手收回时跟到口袋，再切回科尔的脸。
	var close := smoothstep(-89., -12., f)
	var away := smoothstep(1., 30., f)
	var aim := Vector3(1.14, .991, .30).lerp(Vector3(1.172, 1.031, .328), close)
	# 马丁抽回左手时指尖上抬，退步末段稍放宽，给画面上沿留出余量。
	aim += Vector3(.025, -.139, .314) * away
	rig.place("hall", aim, 36. - 6. * close + 14. * away, 9., 24. - 3. * close + 4.2 * away, 1.36)


func conceal():
	if not visible:
		return
	hide()
	_thaw.restore()
	if is_instance_valid(_martin) and _martin.position.is_equal_approx(_mark + OFFSET):
		_martin.position = _mark
	for sk in _poses:
		if not is_instance_valid(sk):
			continue
		for bone in _poses[sk]:
			var pair: Array = _poses[sk][bone]
			if sk.get_bone_pose_rotation(bone).is_equal_approx(pair[1]):
				sk.set_bone_pose_rotation(bone, pair[0])
	_poses.clear()


func _exit_tree():
	conceal()
