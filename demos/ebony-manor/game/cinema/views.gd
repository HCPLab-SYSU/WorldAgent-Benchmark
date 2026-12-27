extends RefCounted
## 无人段落只控制摄影机。钟表、风雪、供电及飞轮状态仍由场景按影片时间采样。
const Positions = preload("res://cinema/views/positions.gd")
const Grounds = preload("res://cinema/views/grounds.gd")
const Foyer = preload("res://cinema/views/foyer.gd")
const Rooms = preload("res://cinema/views/rooms.gd")
const EXTERIOR := ["estates", "gate", "courtyard", "garden"]
const REVERSE := ["keys", "clock", "fire", "window", "salon", "kitchen", "dinner"]


static func path_for(name: String) -> Array:
	for book in [Grounds.SHOTS, Foyer.SHOTS, Rooms.SHOTS, Positions.SHOTS]:
		if book.has(name):
			return book[name]
	return []


func compose(rig, name: String, u: float, index: int) -> bool:
	if index == 291 and name == "window":
		name = "greenhouse_close"
	var path: Array = path_for(name)
	assert(not path.is_empty(), "未编排的空镜 " + name)
	var room: String = path[0]
	var t := clampf(u, 0., 1.)
	# 按时间衔接的日夜对景必须保持焦距与轴线完全一致。
	var variant := sin(2.39996 * float(index)) if Positions.SHOTS.has(name) else 0.
	var q := lerpf(t, smoothstep(0., 1., t), .38 if name == "trail" else .82)
	if name in REVERSE and variant < -.28:
		q = 1. - q
	var aim: Vector3 = path[3].lerp(path[4], q)
	var eye: Vector3 = path[1].lerp(path[2], q)
	var right := Vector3.UP.cross(eye - aim).normalized()
	# 同一景别再现时轻微改变视差及焦段，运动端点均可直接跳入。
	eye += right * float(path[6]) * (variant + .24 * sin(PI * q))
	var offset := eye - aim
	var radius := offset.length()
	var frame: Vector2 = rig.lens.get_viewport().get_visible_rect().size
	var aspect := maxf(16. / 9. / 2.18, (16. / 9.) * frame.y / frame.x)
	var half_angle := deg_to_rad(float(path[5]) * .5 * (1. - .046 * variant))
	var fov := rad_to_deg(2. * atan(tan(half_angle) * aspect))
	rig.mode = "film"
	rig.eyes = false
	rig.close = false
	rig.subject = ""
	rig.prop = ""
	rig.place(room, aim, rad_to_deg(atan2(offset.x, offset.z)), rad_to_deg(asin(offset.y / radius)), fov, radius)
	return room not in EXTERIOR
