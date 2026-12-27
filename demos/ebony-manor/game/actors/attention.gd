extends RefCounted
## 试走时跟随对话，回放时只用当前帧及观察记录中的公开事件。
const Gait = preload("res://actors/hero/gait.gd")
const Routes = preload("res://world/routes.gd")
var _sk: Skeleton3D
var _neck: int
var _chest: int
var _role: String
var _offset: float
var _lean := Vector3.ZERO
# 供同一帧的面部采样。回放每次重新求值，不依赖试走或上一帧。
var gaze := Vector2.ZERO
var focus := 0.
var closure := 0.
var accent := 0.
var strength := 1.
var listening := 0.
var dialogue := -1.
var _is_hero: bool


func _init(model: Node3D, role: String):
	_role = role
	_offset = float(role.hash() % 137) / 137.
	_is_hero = role == "detective"
	_sk = model.find_children("*", "Skeleton3D", true, false)[0]
	_neck = _sk.find_bone("Head" if _is_hero else "Neck")
	_chest = _sk.find_bone("Spine" if _is_hero else "Chest")


func reset():
	_lean = Vector3.ZERO
	_clear()


func _clear() -> void:
	gaze = Vector2.ZERO
	focus = 0.
	closure = 0.
	accent = 0.
	strength = 1.
	listening = 0.
	dialogue = -1.


static func event_times(events: Array) -> Dictionary:
	var times := {}
	for event in events:
		if not times.has(event.id):
			times[event.id] = event.time
	return times


static func _pulse(time: float, rise: float, hold: float, end: float) -> float:
	return smoothstep(0., rise, time) * (1. - smoothstep(hold, end, time))


func _glance(poses: Dictionary, rooms: Dictionary, beat: float) -> Vector3:
	# 只看同一房间内、朝向允许的驻足者。以目标距离和角度限制颈部活动。
	var p: Dictionary = poses[_role]
	var total := 0.
	var strongest := 0.
	var turn := 0.
	var pitch := 0.
	for id in poses:
		var q: Dictionary = poses[id]
		if id == _role or not EYES.has(id) or q.status in ["dead", "out"] or rooms[id] != rooms[_role]:
			continue
		var delta := Vector2(q.x - p.x, q.z - p.z)
		var angle := angle_difference(p.yaw, atan2(delta.x, delta.y))
		var weight := (1. - smoothstep(.56, 1.72, absf(angle))) * (1. - smoothstep(2., 5., delta.length()))
		weight *= 1. - smoothstep(.0, .63, q.walk)
		if weight <= 0.:
			continue
		# 短暂轮换关注对象。等权时先收回视线，避免直盯两个人中间的空处。
		weight *= .58 + .42 * sin(1.07 * beat + float(id.hash() % 57))
		var aim := _aim(angle, EYES[id].x, delta.length())
		var priority := weight * weight * weight
		total += priority
		strongest = maxf(strongest, priority)
		turn += priority * clampf(aim.x, -.914, .914)
		pitch += priority * clampf(aim.y, -.199, .199)
	if total <= 0.:
		return Vector3.ZERO
	var share := smoothstep(.45, .875, strongest / total)
	return Vector3(pitch / total, turn / total, share * smoothstep(.002, .082, strongest))


# 按虹膜中心和视线形态估算眼高（米）、静态偏航与下俯（弧度）。老妇人沿用原眼高。
const EYES := {
	"detective": Vector3(1.699, .123, .048), "butler": Vector3(1.725, .192, .101),
	"pianist": Vector3(1.641, -.106, .024), "writer": Vector3(1.664, .042, .008),
	"doctor": Vector3(1.692, -.051, .008), "nurse": Vector3(1.536, -.047, 0.),
	"hunter": Vector3(1.661, -.042, .032), "maid": Vector3(1.530, .076, -.025),
	"cook": Vector3(1.485, -.039, -.008), "merchant": Vector3(1.632, -.059, .04),
	"gardener": Vector3(1.632, .021, .024), "old_lady": Vector3(1.52, 0., 0.)
}


func _aim(yaw: float, height: float, distance: float) -> Vector2:
	var rest: Vector3 = EYES[_role]
	return Vector2(yaw - rest.y, atan2(rest.x - height, maxf(.6, distance)) - rest.z)


# 眼先行，头颈跟进。头随说话点动时，眼球反向补偿一部分俯仰。
func _fixate(aim: Vector2, neck: Vector3, weight: float) -> void:
	var error := aim - Vector2(neck.y, neck.x)
	var offset := Vector2(error.x * 2.05, -error.y * 4.15)
	gaze = gaze.lerp(offset.clamp(Vector2(-.42, -.34), Vector2(.42, .34)), weight)
	focus = lerpf(focus, 1., weight)


func replay(driver, frame: Dictionary, rooms: Dictionary, events: Dictionary, strike: float) -> String:
	_clear()
	var p: Dictionary = frame.poses[_role]
	var t: float = frame.time
	var d := t - strike if strike >= 0. else -INF
	if _is_hero:
		# 观察轨道已按角色的米制步幅求得相位。让鞋底使用同一标尺，保留原相位及脚步声。
		driver.sample(p.phase, p.walk, t, Gait.reaction(d), d, p.get("turn", 0.),
			p.get("accel", 0.), p.yaw, Routes.GAIT[_role].y / Gait.MODEL_SCALE,
			p.status not in ["dead", "out"])
	else:
		driver.apply(p, t)
	if p.status in ["dead", "out"]:
		return p.status

	var beat := t / (418. + 65. * _offset) + TAU * _offset
	var still := 1. - smoothstep(.0, .58, p.walk)
	var neck := _sk.get_bone_pose_rotation(_neck).get_euler()
	var chest := _sk.get_bone_pose_rotation(_chest).get_euler()
	var constrained := _role in ["old_lady", "butler", "cook"]
	var expression := "normal"
	var turn := clampf(p.get("turn", 0.), -.8, .8)
	var accel := clampf(p.get("accel", 0.), -1., 1.)
	gaze = Vector2(.33 * turn, -.101 * absf(accel))
	focus = maxf(1. - still, absf(turn))
	if still > 0.:
		var look := _glance(frame.poses, rooms, beat)
		var phase := sin(.83 * beat + .48 * sin(beat * .37))
		var eyes := still * look.z * smoothstep(-.45, .21, phase)
		var glance := still * look.z * smoothstep(-.31, .6, phase)
		var follow := .0 if constrained else .17
		chest.y += follow * glance * look.y
		neck.y = lerpf(neck.y, clampf(.84 * look.y - chest.y, -.69, .69), glance)
		neck.x += .036 * still * sin(beat * 1.37 + .4)
		neck.x = lerpf(neck.x, .78 * look.x - chest.x, glance)
		neck.z -= .057 * glance * look.y
		_fixate(Vector2(look.y, look.x), chest + neck, eyes)

	# 断电后的短暂停顿。各人抬眼的时间错开，室外不响应。
	if events.has("lights_off") and rooms[_role] not in ["garden", "gate", "courtyard"]:
		var dark: float = t - events.lights_off - (22. + 171. * _offset)
		var pause := _pulse(dark, 137., 290., 844.) * still
		var startle := _pulse(dark, 40., 48., 123.) * still
		# 管家低头稳住托盘，钢琴师侧耳，侦探先抬眼再转头。
		var pitch := .121 if _role == "butler" else -.14 - .094 * _offset
		neck.x += pitch * pause + .049 * startle
		neck.y *= 1. - .7 * pause
		if _role == "pianist":
			neck.z += .119 * _pulse(dark, 193., 394., 702.) * still
		if not constrained:
			chest.x -= .043 * pause
		gaze = gaze.lerp(Vector2(0., -pitch * 1.56), maxf(pause, startle))
		closure = startle * (.64 + .36 * _offset)
		accent = pause
		if pause > 0.:
			strength = pause
			expression = "worried"

	if _is_hero or _role == "writer":
		# 对峙时先跟随真实走位，出手时锁住上身的基础动作，避免改变接触点。
		var lock := _pulse(d + 615., 399., 905., 1225.)
		if lock > 0.:
			var partner := "writer" if _is_hero else "detective"
			var other: Dictionary = frame.poses[partner]
			var delta := Vector2(other.x - p.x, other.z - p.z)
			var angle := angle_difference(p.yaw, atan2(delta.x, delta.y))
			var aim := _aim(angle, EYES[partner].x, delta.length())
			chest = chest.lerp(_sk.get_bone_pose_rotation(_chest).get_euler(), lock)
			neck.y = lerpf(neck.y, clampf(aim.x - chest.y, -.62, .62), lock)
			neck.x = lerpf(neck.x, aim.y - .54 * chest.x, lock)
			_fixate(aim, chest + neck, lock)
		if _is_hero and d >= 54. and d < 1005.:
			closure = _pulse(d - 54., 24., 55., 123.)
			strength = _pulse(d - 54., 112., 392., 951.)
			expression = "worried"
	if _role == "merchant" and events.has("merchant_retire"):
		var ease := _pulse(t - events.merchant_retire, 180., 298., 590.)
		if events.has("merchant_retired"):
			ease += .73 * smoothstep(.0, 432., t - events.merchant_retired)
		chest.x += .069 * ease
		neck.x += .124 * ease
		gaze.y -= .137 * ease
		closure = .163 * ease
	if _role == "writer" and p.status == "fleeing" and events.has("writer_flee_on_storm"):
		var ready := _pulse(t - events.writer_flee_on_storm, 213., 442., 802.)
		chest.x += .081 * ready
		neck.x -= .113 * ready
		neck.y *= 1. - ready
		focus = maxf(focus, ready)
		gaze = gaze.lerp(Vector2(0., .165), ready)
	_sk.set_bone_pose_rotation(_chest, Quaternion.from_euler(chest))
	_sk.set_bone_pose_rotation(_neck, Quaternion.from_euler(neck))
	if _is_hero:
		driver.fit_coat()
	return expression


func listen(
	body: Node3D, other: Node3D, active: bool, voice: float, beat: float, dt: float, speaker := false
):
	if _neck < 0 or (_is_hero and dt <= 0.):
		return
	var previous_gaze := gaze
	var previous_focus := focus
	_clear()
	var target := Vector3.ZERO
	var aim := Vector2.ZERO
	var base := _sk.get_bone_pose_rotation(_neck).get_euler()
	var parent := _sk.get_bone_global_pose(_sk.get_bone_parent(_neck)).basis.get_euler()
	if active:
		var delta := other.position - body.position
		var angle := angle_difference(body.rotation.y, atan2(delta.x, delta.z))
		var height: float = EYES.get(String(other.name), EYES.detective).x + delta.y
		aim = _aim(angle, height, Vector2(delta.x, delta.z).length()) - Vector2(parent.y, parent.x)
		dialogue = beat
		strength = smoothstep(0., .224, beat)
		var nod := 0.
		var tilt := 0.
		if speaker or voice > 0.:
			# 句首抬眉，重音稍后落下。停顿不会切换成听者。
			var stress := _pulse(beat, .17, .26, .59) + .69 * _pulse(beat - 1.14 - .32 * _offset, .18, .23, .52)
			accent = stress * voice
			nod = .045 * accent - .024 * _pulse(beat - .39, .16, .28, .58)
			tilt = -.061 * accent if _role == "pianist" else .017 * accent
		else:
			# 听完第一小节再颔首，抬头比点头稍慢。
			var delay := .61 if _is_hero else (.39 if _role == "pianist" else .84)
			listening = smoothstep(0., .22, beat)
			accent = .76 * _pulse(beat - delay + .24, .172, .236, .573)
			nod = .078 * _pulse(beat - delay, .173, .204, .573)
			tilt = (.083 if _role == "pianist" else -.042) * _pulse(beat, .42, 1.22, 2.53)
		target = Vector3(.86 * aim.y + nod, .856 * aim.x, tilt - .082 * aim.x) - base
		target = target.clamp(Vector3(-.28, -.49, -.16), Vector3(.28, .49, .16))
	_lean = _lean.lerp(target, 1. - exp(-dt * 12.8))
	var neck := base + _lean
	if active:
		_fixate(aim, neck, 1.)
	# 试走中换人时眼睛先于头颈转向；结束交谈时逐步交回自然扫视。
	var eye_weight := 1. - exp((-35. if active else -17.) * dt)
	gaze = previous_gaze.lerp(gaze, eye_weight)
	focus = lerpf(previous_focus, focus, eye_weight)
	if _lean.length_squared() > .0000003:
		_sk.set_bone_pose_rotation(_neck, Quaternion.from_euler(neck))
