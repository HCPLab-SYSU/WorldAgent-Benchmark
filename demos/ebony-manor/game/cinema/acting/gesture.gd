extends RefCounted
## 头部瞄准由眼高、模型原始眼轴、胸椎和颈部分摊。动作曲线在句尾自然收束。
const Eyes = preload("res://actors/attention.gd")
# 带动手臂的一侧、动幅、听到第一拍后的反应时差。0 表示腕部固定在衣物或双手持物。
const STYLE := {
	"detective": Vector3(1., .94, .27), "writer": Vector3(-1., 1.12, .23),
	"butler": Vector3(1., .82, .43), "pianist": Vector3(0., 1.06, .31),
	"merchant": Vector3(1., .89, .51), "cook": Vector3(1., .84, .41),
	"nurse": Vector3(1., .93, .29), "gardener": Vector3(-1., .86, .38),
	"maid": Vector3(0., .87, .49), "doctor": Vector3(0., .83, .53),
	"hunter": Vector3(0., 1.02, .33), "old_lady": Vector3(0., .71, .63),
	"host": Vector3.ZERO
}
# 情绪控制下颌俯仰、肩线前倾、侧耳幅度与眉眼强度。
const MOODS := {
	"calm": Vector4(.0, .0, .0, .45), "low": Vector4(.082, .041, -.028, .52),
	"warm": Vector4(-.035, .044, .065, .92), "sharp": Vector4(-.061, .086, -.032, .85),
	"afraid": Vector4(-.045, -.076, .042, 1.12), "sad": Vector4(.125, .082, -.066, 1.),
	"think": Vector4(.064, .011, .093, .71), "firm": Vector4(-.038, .042, -.02, .71),
	"shock": Vector4(-.091, -.112, -.027, 1.19)
}
var _id: String
var _actor: Node3D
var _rig: Skeleton3D
var _body: int
var _neck: int
var _case := -1
var _shoulder := -1
var _elbow := -1
var _style: Vector3
var _seed: float


func _init(actor: Node3D, id: String) -> void:
	_actor = actor
	_id = id
	_style = STYLE[id]
	_seed = float(id.hash() % 83) * .173
	_rig = actor.find_children("*", "Skeleton3D", true, false)[0]
	var hero := id == "detective"
	_body = _rig.find_bone("Spine" if hero else "Chest")
	_neck = _rig.find_bone("Head" if hero else "Neck")
	if hero:
		_case = _rig.find_bone("Case")
	if _style.x:
		var side := "L" if _style.x > 0. else "R"
		_shoulder = _rig.find_bone("LSleeve" if hero else "Arm" + side)
		_elbow = _rig.find_bone("LCuff" if hero else "Elbow" + side)


static func _beat(t: float, rise: float, hold: float, end: float) -> float:
	return smoothstep(0., rise, t) * (1. - smoothstep(hold, end, t))


func _add(index: int, delta: Vector3) -> void:
	var base := _rig.get_bone_pose_rotation(index)
	_rig.set_bone_pose_rotation(index, base * Quaternion.from_euler(delta))


func _hand(action: String, lead: float, follow: float, stress: float, turn: float) -> void:
	if _shoulder < 0:
		return
	var side := _style.x
	# 袖先动，腕稍后跟随。无单指绑定时以整只手示意方向。
	var arm := Vector3(-.132, -.149 * side, .075 * side)
	var bend := .77
	match action:
		"offer":
			arm = Vector3(-.284, -.277 * side, .125 * side)
			bend = 1.124
		"point":
			arm = Vector3(-.968, clampf(turn - .18 * side, -.55, .55), .142 * side)
			bend = .51
		"fold":
			arm = Vector3(-.064, -.78 * side, .061 * side)
			bend = 1.41
		"deny":
			arm.y += side * .21 * stress
			bend = 1.02
		"flinch":
			arm = Vector3(-.215, -.21 * side, .238 * side)
			bend = 1.17
	_add(_shoulder, arm * lead)
	_add(_elbow, Vector3(-bend * follow, .097 * side * follow, 0.))


func pose(
	eyes: Eyes, target: Vector3, seconds: float, local: float, duration: float,
	speech: float, walk: float, mood: String, action: String, phrasing := Vector3.ZERO
) -> void:
	var rest: Vector3 = Eyes.EYES.get(_id, Vector3(1.65, 0., 0.))
	var delta := _actor.global_basis.orthonormalized().inverse() * (target - _actor.global_position)
	var flat := Vector2(delta.x, delta.z).length()
	var yaw := clampf(atan2(delta.x, delta.z) - rest.y, -1.21, 1.21)
	var pitch := clampf(atan2(rest.x - delta.y, maxf(.29, flat)) - rest.z, -.46, .69)
	var feeling: Vector4 = MOODS.get(mood, MOODS.calm)
	var speaker := speech > 0.
	var reaction := .035 if speaker else _style.z
	var release := smoothstep(0., .38, duration - local)
	var live := smoothstep(0., .32, local) * release
	var still := action == "still"
	var energy := _style.y * (1. - .57 * walk) * release
	if still:
		energy *= .14
	# 重读节奏比发音慢，长句中提手、收手和下一拍之间保留空档。
	var t := local - reaction
	var cycle := 2.54 + .32 * sin(_seed)
	var r := fposmod(maxf(t, 0.), cycle)
	var pulse := _beat(r, .31, .59, 1.19)
	var response := _beat(r - 1.14, .24, .37, .93)
	var stress := (pulse + .52 * response) * energy
	var emphasis := _beat(t, .47, minf(1.46, duration * .6), maxf(1.61, minf(duration, 2.21))) * energy
	var settle := _beat(t - .28, .2, .24, .64) * energy
	var rhythm := sin(seconds * .89 + _seed)
	var side := 1. if sin(_seed) > 0. else -1.
	var shift := Vector3(feeling.y, .0, .0) * live
	var nod := Vector3(feeling.x, .0, feeling.z) * live
	var glance := Vector2.ZERO
	var blink := 0.
	var lead := 0.
	var follow := 0.
	var sway := .04 * rhythm + .031 * sin(1.71 * seconds + _seed)
	var impact := action in ["strike", "stagger", "shove"]
	if impact:
		# 保留原出手轨迹和提箱重心，只让头部继续锁定对手。
		shift = Vector3.ZERO
		nod = Vector3.ZERO
		blink = _beat(t + reaction - .58, .049, .12, .246) if action == "stagger" else 0.
	else:
		shift.y = (.25 - .13 * walk) * yaw + .81 * sway * (1. - walk)
		shift.z = .021 * rhythm + side * .038 * stress
		shift.x += (.044 if speaker else .032) * stress
		nod.x += .055 * settle - .025 * stress
		nod.z -= side * .036 * stress
		if speaker:
			var speaking := 1. - smoothstep(speech - .14, speech + .37, local)
			lead = .56 * stress * speaking
			follow = .58 * energy * speaking * (_beat(r - .084, .29, .59, 1.17) + .47 * response)
		else:
			# 先看说话人的眼睛，短暂下移至口部，再抬头。
			glance.y += .053 * stress
			shift.y += .066 * side * stress
		match action:
			"nod":
				nod.x += .179 * settle - .039 * emphasis + .084 * response * energy
			"deny":
				nod.y += .185 * sin(12.6 * t) * _beat(t, .12, .82, 1.34) * energy
				shift.y -= .07 * side * emphasis
			"lean":
				shift.x += .153 * emphasis
				shift.y += .084 * side * emphasis
			"offer", "point", "fold":
				lead = maxf(lead, emphasis)
				follow = maxf(follow, _beat(t - .082, .39, 1.23, 2.04) * energy)
				shift.y -= .17 * emphasis * (_style.x if _style.x else side)
				shift.x += .091 * emphasis
				nod.x += .071 * settle
			"look", "turn":
				var away := _beat(t, .13, .74, 1.45) * energy
				glance.x += .29 * side * away
				shift.y += side * (.203 if action == "turn" else .074) * emphasis
				nod.z -= side * .105 * emphasis
			"flinch":
				var jolt := _beat(local, .145, .24, .77) * energy
				blink = _beat(local, .067, .11, .24)
				shift += Vector3(-.141, .118 * side, -.068 * side) * jolt
				nod.x += .157 * jolt
				lead = jolt
				follow = _beat(local - .064, .154, .29, .96) * energy
		if phrasing != Vector3.ZERO:
			var ease := energy * (1. - walk)
			if speaker:
				lead *= 1. - .72 * phrasing.x
				follow *= 1. - .61 * phrasing.y
				shift.x -= .037 * phrasing.x * ease
				nod.x += .046 * phrasing.y * ease
			else:
				# 轻微侧耳，不以点头替证人表示同意。
				shift.x += .039 * phrasing.z * ease
				nod.z += side * .054 * phrasing.z * ease
				glance.y -= .035 * phrasing.y * ease
		if mood in ["think", "sad", "low"]:
			glance += Vector2(.102 * side, .123) * emphasis
		if _id == "butler":
			# 茶具和持盘手都在胸骨上，任何俯仰均转交颈部。
			nod.x += .41 * shift.x
			shift = Vector3(0., shift.y, 0.)
		if _id == "old_lady":
			shift *= .56
		_add(_body, shift)
		if _case >= 0:
			_add(_case, Vector3(-shift.x, 0., -shift.z))
		_hand(action, lead, follow, response, yaw)
	var parent := _rig.get_bone_global_pose(_body).basis.get_euler()
	var aim := Vector2(yaw, pitch) + glance
	var natural := _rig.get_bone_pose_rotation(_neck).get_euler()
	var neck := Vector3(.84 * aim.y - parent.x, .84 * aim.x - parent.y, -.066 * yaw)
	neck += natural * (.51 if impact else .22) + nod
	neck = neck.clamp(Vector3(-.39, -.81, -.21), Vector3(.53, .81, .21))
	_rig.set_bone_pose_rotation(_neck, Quaternion.from_euler(neck))
	eyes.dialogue = local if speaker else -1.
	eyes.listening = 0. if speaker else live
	eyes.strength = live * feeling.w
	eyes.accent = clampf(stress * .83 + .18 * settle, 0., 1.)
	eyes.closure = maxf(blink, .128 * live if mood in ["sad", "low"] else 0.)
	eyes.focus = .974
	eyes.gaze = Vector2(
		clampf((aim.x - parent.y - neck.y) * 2.05, -.41, .41),
		clampf((parent.x + neck.x - aim.y) * 3.74, -.35, .35)
	)
