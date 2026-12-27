extends RefCounted
## 让听者在一段话之后停一会儿。普通谈话保持同一机位，只在证词转折、沉默和告别时靠近。
## 每项依次为景别、本场演员序号、视线落点。用剪辑帧定位，顺放和反复拖动得到同一构图。
const Arrivals = preload("res://cinema/blocking/arrivals.gd")
const FRAMES := {
	68: ["listen", 2, 1],
	82: Arrivals.FRAMES[82],
	91: ["listen", 1, 0],
	103: ["high", 0, 1],
	110: ["listen", 1, 2],
	117: Arrivals.FRAMES[117],
	130: ["close", 1, 2],
	131: ["close", 1, 2],
	134: ["pair", 1, 2],
	135: ["pair", 1, 2],
	136: ["listen", 1, 2],
	142: ["listen", 0, 1],
	146: ["listen", 1, 2],
	162: ["listen", 2, 1],
	164: ["close", 2, 1],
	166: ["listen", 1, 2],
	189: ["hands", 0, 1],
	206: ["listen", 2, 0],
	226: ["pair", 2, 0],
	227: Arrivals.FRAMES[227],
	252: ["listen", 0, 2],
	253: Arrivals.FRAMES[253],
	258: ["listen", 1, 2],
	282: ["listen", 0, 1],
	296: ["listen", 0, 1],
	311: ["listen", 1, 0],
	328: ["listen", 0, 1],
	342: ["follow", 0, 1],
	351: ["listen", 1, 0],
	354: ["follow", 0, 1],
	363: ["listen", 2, 0],
	372: ["wide", 0, 1],
	401: ["listen", 2, 1],
	402: ["listen", 1, 2],
	403: ["close", 2, 1],
	417: ["pair", 0, 1]
}
# 「半句」到「面包」留在科尔脸上。「第一架琴」和艾琳的回答共享双人镜。
const CONTINUATION := {131: 130, 135: 134}
const WING_SIDE := {134: 1., 162: -1., 164: -1., 354: -1., 401: 1., 403: 1.}


static func _confidences(lens, rig, setup: Dictionary, index: int, u: float) -> void:
	# 三人几乎成直线。两处都从侧面收近，给视线留出右侧空间，让罗伊退到左画框外。
	var origin: Vector3 = setup.slots[1]
	var phase := smoothstep(0., 1., u)
	var eye: Vector3
	var aim: Vector3
	var height: float
	if index == 130:
		var back := Vector3.BACK.rotated(Vector3.UP, deg_to_rad(153.))
		eye = origin + back * (2.49 - .10 * phase) + Vector3.UP * 1.63
		aim = origin + Vector3.UP * 1.58 + Vector3.UP.cross(back) * .213
		height = .57 - .025 * phase
	else:
		var back := Vector3.BACK.rotated(Vector3.UP, deg_to_rad(52.))
		eye = origin + back * (2.14 - .06 * phase) + Vector3.UP * 1.65
		aim = origin + Vector3.UP * 1.57 + Vector3.UP.cross(back) * .205
		height = .55 - .02 * phase
	rig.mode = "film"
	rig.eyes = false
	rig.close = false
	rig.subject = ""
	rig.prop = ""
	lens._place(rig, setup.room, eye, aim, height)


static func compose(lens, rig, setup: Dictionary, nodes: Array, index: int, seconds: float, u: float) -> bool:
	if not FRAMES.has(index):
		return false
	# 跨句不重置推轨或机位偏角。用同一条轨道的前后半程，跳播也能接上。
	if CONTINUATION.has(index):
		index = CONTINUATION[index]
		u = .5 + u * .5
	elif CONTINUATION.has(index + 1):
		u *= .5
	var beat: Array = FRAMES[index]
	var subject: int = beat[1]
	if not nodes[subject].visible:
		return false
	if index in [130, 166]:
		_confidences(lens, rig, setup, index, u)
		return true
	# 视线转向侧翼时，把这一对人临时作为主轴。仍在原对话机位同一侧。
	if WING_SIDE.has(index):
		var order := [subject, int(beat[2])]
		for i in nodes.size():
			if not order.has(i):
				order.append(i)
		setup = {
			"room":setup.room, "side":WING_SIDE[index], "distance":setup.distance,
			"slots":order.map(func(i): return setup.slots[i]),
			"marks":order.map(func(i): return setup.marks[i])
		}
		nodes = order.map(func(i): return nodes[i])
		beat = [beat[0], 0, 1]
		subject = 0
	lens.compose(rig, setup, nodes, {
		"shot":beat[0], "focus":subject, "partner":beat[2], "index":index,
		"u":u, "seconds":seconds, "move":smoothstep(0., .52, u), "dead":-1
	})
	return true
