extends RefCounted
## 每行是镜内各人的视线落点，数字沿用场次的演员顺序。双语共用句尾留白。
const Eyes = preload("res://actors/attention.gd")
const DOOR := Vector3(-7.46, 1.56, .22)
const KEYS := Vector3(-2.89, .77, 3.99)
const WAIT := Vector3(-1.682, 1.086, -.66)
const STICK := Vector3(-1.636, 1.24, 3.918)
const TRAY := Vector3(-2.67, 1.244, -2.87)
const CUP := Vector3(17.316, 1.222, 5.505)
const LOOK := {
	0:[1, KEYS], 1:[1, 0], 2:[1, DOOR], 3:[1, 0], 4:[1, DOOR],
	6:[2, 2, 0], 8:[1, 2, 1], 9:[DOOR, DOOR, DOOR],
	17:[1, TRAY, TRAY, 1], 18:[2, TRAY, 0, 2], 19:[2, 2, 0, 2], 20:[2, TRAY, TRAY, TRAY],
	21:[1, WAIT, 1, 1], 23:[1, 0, 1, 1], 26:[1, WAIT, TRAY, 1],
	28:[1, 0, 0, 0], 29:[1, 0, 1, 1], 30:[3, 3, 3, 0], 31:[2, 2, 3, 2],
	32:[2, 0, 0, 0], 34:[2, 0, 0, 0], 35:[1, 0, 1, 1],
	37:[1, 0, 1], 38:[1, STICK, 1], 39:[2, 2, 0], 42:[2, 0, 0],
	43:[Vector3(-.91, 1.26, 5.25), 3, 3, 0], 44:[3, 3, 3, 0], 45:[3, 0, 0, 0]
}
const PREVIOUS := {6:4, 8:6, 34:32, 42:39}


static func _point(key, slots: Array) -> Vector3:
	if key is Vector3:
		return key
	return slots[key] + Vector3.UP * 1.665


static func _direction(point: Vector3, node: Node3D, front: float) -> Vector2:
	var delta := point - node.position
	var height: float = Eyes.EYES.get(String(node.name), Vector3(1.65, 0., 0.)).x
	var azimuth := angle_difference(front, atan2(delta.x, delta.z))
	return Vector2(azimuth, atan2(height - delta.y, Vector2(delta.x, delta.z).length()))


static func aim(node: Node3D, motion: Dictionary, index: int, t: float) -> Vector3:
	var role: int = motion.opening.role
	var slots: Array = motion.opening.slots
	var duration: float = motion.opening.duration
	var before: Array = LOOK.get(PREVIOUS.get(index, index - 1), LOOK[index])
	var to: Vector3 = _point(LOOK[index][role], slots)
	var start := _point(before[role], slots) if role < before.size() else to
	var delay := .078 + .073 * role
	var span := .67
	# 跨过 ±π 的时候不绕背。脚尖保留一点正面，视线比肩早到。
	var front := PI * .5
	if index <= 9 or index >= 37:
		front = [3.67, 2.44, -.37, -2.1][role]
		if index == 0 and role == 1:
			delay = 3.085
			span = .677
			start = Vector3(-2.949, .764, 4.026)
			to = DOOR
		elif index == 1 and role == 1:
			delay = .29
			span = 1.26
		elif index in [2, 4] and role == 1:
			delay = maxf(.45, duration - 1.97)
			span = 1.34
		elif index == 3 and role == 1:
			span = 1.18
		elif index == 6:
			delay += .19
		elif index == 8:
			start = STICK
			delay += .23 if role == 2 else .01
		elif index == 9:
			delay = maxf(.44, duration - [1.96, 2.31, 1.61][role])
			span = .96
		elif index == 43:
			span = 1.48
	elif index <= 26:
		front = [2.45, 1.93, -.18, 1.61][role]
		if index == 17:
			start = _point([2, 2, 1, 2][role], slots)
			delay = maxf(.2, duration - [4.66, 3.64, 4.13, 3.44][role])
			span = 1.08
		elif index == 18 and role == 3:
			# 等马丁念出时刻，科尔才从艾琳身上移开目光。
			delay = 1.04
			span = .86
		elif index == 21 and role == 1:
			delay = maxf(.49, duration - 2.42)
			span = 1.54
		elif index == 26 and role == 1:
			delay = maxf(.25, duration - 2.35)
			start = TRAY
			span = 1.45
	else:
		front = [-1.84, 3.43, .741, -.41][role]
		if index == 28 and role == 1:
			start = CUP
		if index == 30 and role == 0:
			span = 1.21
		if index == 31 and role == 0:
			span = 1.28
	var a := _direction(start, node, front)
	var b := _direction(to, node, front)
	if (index <= 9 or index >= 37) and role == 2:
		# 把肩线让给同伴，侧脸仍向画面内侧。
		a.x = maxf(a.x, -.06)
		b.x = maxf(b.x, -.06) if index != 9 else b.x
	span = maxf(span, absf(b.x - a.x) * .41)
	var eyes := smoothstep(delay, delay + span * .82, t)
	var turn := smoothstep(delay + .11, delay + span, t)
	var look := a.lerp(b, eyes)
	if index == 21 and role == 1:
		# 说到“热的”抬眼找马丁，意识到再不用添茶了，眼睛先落回杯中。
		look.y -= .32 * smoothstep(.62, 1.69, t) * (1. - smoothstep(2.06, 2.91, t))
		look.y += .13 * smoothstep(duration - 1.27, duration - .4, t)
	var shoulders := clampf(a.x, -.59, .59)
	var end := clampf(b.x, -.59, .59)
	var yaw := front + lerpf(a.x - shoulders, b.x - end, turn)
	var angle := front + look.x
	if index == 0 and role == 1:
		yaw = 4.32 - .082 * turn
	# 回话前再看一眼杯子。争执末尾是女儿先移开眼睛，父亲晚一拍才看手。
	if (index == 29 and role == 1) or (index == 35 and role == 0):
		var down := smoothstep(.15, .77, t) * (1. - smoothstep(1.04, 1.79, t))
		if index == 35:
			down = smoothstep(duration - 1.12, duration - .035, t)
		look.y += .405 * down
	if index == 35 and role == 1:
		var away := smoothstep(duration - 1.56, duration - .18, t)
		angle += 1.24 * away
		yaw += .59 * away
		look.y += .27 * away
	motion.turn = clampf((b.x - a.x) * turn * (1. - turn), -.72, .72)
	if motion.has("steps"):
		motion.end_yaw = yaw
		var settle := smoothstep(.51, 1., motion.u)
		yaw = lerp_angle(motion.heading, yaw, settle)
		angle = lerp_angle(motion.heading, angle, smoothstep(.17, .76, motion.u))
	node.rotation.y = yaw
	angle = yaw + clampf(angle_difference(yaw, angle), -1.08, 1.08)
	var level: float = Eyes.EYES.get(String(node.name), Vector3(1.65, 0., 0.)).x
	return node.position + Vector3(sin(angle), level - tan(look.y), cos(angle))
