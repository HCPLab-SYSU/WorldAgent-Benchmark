extends RefCounted
## 第一章的四场实景。镜头锁在站位上，两次借火用同一条轴线。
const Marks = preload("res://cinema/blocking/marks.gd")
const Sight = preload("opening/sight.gd")
const Hands = preload("opening/hands.gd")
const Supper = preload("opening/supper.gd")
const PIANO := [Vector3(-1.32, 0., 4.89), Vector3(-2.22, 0., 4.19),
	Vector3(-1.41, 0., 3.46), Vector3(-.64, 0., 5.56)]


static func _active(index: int, t: float) -> bool:
	if index == 0:
		var frame := t * 30. + .00001
		return frame >= 90. and frame < 136.
	return index in [1, 2, 3, 4, 6, 8, 9, 17, 18, 19, 20, 21, 23, 26,
		28, 29, 30, 31, 32, 34, 35, 37, 38, 39, 42, 43, 44, 45]


static func reset(cast) -> void:
	Hands.reset(cast.nodes.values())
	Supper.reset(cast.nodes.get("host"))


static func block(setup: Dictionary, nodes: Array, motion: Array, index: int, local: float, duration: float) -> void:
	if not _active(index, local):
		return
	if index >= 28 and index <= 35:
		# 从挡琴直接跳到晚宴时，两场都有艾琳，仍需换回原礼服。
		Hands.reset([nodes[1]])
	var slots: Array = setup.slots.duplicate()
	var piano := index <= 9 or index >= 37
	if piano:
		# 从琴身右端留出裙摆与琴凳的间隙。先让科尔从北侧过来，问到茶杯才带出马丁。
		for i in nodes.size():
			slots[i] = PIANO[i] + Vector3.UP * slots[i].y
		if index == 0:
			slots[1] = Vector3(-2.427, slots[1].y, 4.163)
		nodes[2].visible = index >= 6
		if nodes.size() > 3:
			nodes[3].visible = index >= 43
	elif index <= 26:
		# 马丁向前端稳托盘，艾琳退在两人连线后面，罗伊能看清两只杯子。
		slots[1] += Vector3(-.21, 0., .02)
		slots[2] = slots[2].lerp(setup.marks[2], .16)
		# 科尔在后面听见七点零七分，回到钢琴旁才问起借火。
		slots[3] = Vector3(-4.61, slots[3].y, -1.73)
	else:
		for i in nodes.size():
			slots[i] = Supper.POSITIONS[i] + Vector3.UP * slots[i].y
	for i in nodes.size():
		var actor: Node3D = nodes[i]
		actor.position = slots[i]
		if index == 0 and i == 0:
			var path := {"slots":[slots[i]], "marks":[setup.marks[0] + Vector3(.33, 0., -.04)]}
			var enter := {"action":"look", "shot":"enter", "speaker":"detective"}
			motion[i] = Marks.travel(path, enter, actor, 0, local - 2.91, 1.75)
			motion[i].distance = motion[i].length * motion[i].progress
		elif index == 6 and i == 2:
			var path := {"slots":[slots[i]], "marks":[Vector3(-.89, slots[i].y, 1.89)]}
			var enter := {"action":"look", "shot":"enter", "speaker":"writer"}
			motion[i] = Marks.travel(path, enter, actor, 0, local, duration)
		motion[i].opening = {"slots":slots, "duration":duration, "role":i}


static func face(node: Node3D, motion: Dictionary, target: Vector3, index: int, local: float) -> Vector3:
	if not motion.has("opening"):
		return target
	return Sight.aim(node, motion, index, local)


static func apply(cast, who_id: String, index: int, local: float, duration: float) -> void:
	if _active(index, local):
		if index in [8, 9] and who_id == "pianist":
			Supper.reset(cast.nodes.get("host"))
			Hands.reset([cast.nodes.host])
		Hands.play(cast, who_id, index, local, duration)


static func compose(_conversation, lens, rig, setup: Dictionary, nodes: Array,
		index: int, local: float, _duration: float) -> bool:
	if not _active(index, local):
		return false
	rig.mode = "film"
	rig.eyes = false
	rig.close = false
	rig.subject = ""
	rig.prop = ""
	if index == 0:
		lens._place(rig, setup.room, Vector3(-2.79, 1.724, 1.894), Vector3(-2.148, 1.24, 4.321), 1.28)
	elif index <= 4:
		lens._place(rig, setup.room, Vector3(1.58, 1.54, 2.44), Vector3(-1.78, 1.27, 4.55), 1.32)
	elif index <= 9 or (index >= 37 and index <= 42):
		lens._place(rig, setup.room, Vector3(2., 1.585, 4.12), Vector3(-1.63, 1.09, 4.18), 1.55)
	elif index == 21:
		lens._place(rig, setup.room, Vector3(-1.712, 1.605, -1.042), Vector3(-3.451, 1.47, -2.434), .726)
	elif index <= 26:
		lens._place(rig, setup.room, Vector3(.04, 1.59, -.47), Vector3(-3.24, 1.148, -2.265), 1.70)
	elif index <= 35:
		Supper.dress(nodes[0], rig.stage)
		if index in [30, 31]:
			lens._place(rig, setup.room, Vector3(15.83, 1.914, 6.54), Vector3(15.864, 1.085, 3.398), 1.462)
		else:
			lens._place(rig, setup.room, Vector3(14.99, 1.846, 4.365), Vector3(17.072, 1.094, 5.94), 1.442)
	else:
		lens._place(rig, setup.room, Vector3(2.82, 1.53, 3.08), Vector3(-1.23, 1.06, 4.64), 1.93)
	return true
