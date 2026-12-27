extends RefCounted
## 露西道谢后沿茶几前方走向门厅。走出画框才隐去，下一句切回双人。
const Marks = preload("res://cinema/blocking/marks.gd")
const EXIT := Vector3(.20, 0., 5.43)
const OUT := 3.03


static func present(index: int, local: float) -> bool:
	return index < 86 or index > 93 or (index == 86 and local < OUT)


static func block(setup: Dictionary, nodes: Array, motion: Array, index: int, local: float) -> void:
	if index != 86:
		return
	# 露西在厅里放开步幅。按原步长的节奏取相位，再把落脚点拉开到每步约 54 厘米。
	# 收步点落在剪辑段结束以后，避免画边刹停。
	var start: Vector3 = setup.slots[2]
	var path := {"marks":[start], "slots":[start.lerp(EXIT, .71)]}
	var cue := {"shot":"enter", "action":"look", "speaker":"maid"}
	var step := Marks.travel(path, cue, nodes[2], 0, local - .16, 3.48)
	step.length = start.distance_to(EXIT)
	nodes[2].position = start.lerp(EXIT, step.progress)
	step.departure = local
	motion[2] = step


static func face(actor: Node3D, motion: Dictionary, target: Vector3) -> Vector3:
	if not motion.has("departure"):
		return target
	# 先移开视线，肩膀在第一步换重时转向门厅。起步的鞋尖保留道谢时的朝向。
	var t: float = motion.departure
	var change := angle_difference(actor.rotation.y, motion.heading)
	var turn := smoothstep(.16, .89, t)
	motion.start_yaw = actor.rotation.y
	motion.turn = change * turn * (1. - turn)
	actor.rotation.y += change * turn
	var ahead := actor.position + Vector3(sin(motion.heading) * 2., 1.30, cos(motion.heading) * 2.)
	return target.lerp(ahead, smoothstep(.04, .70, t))


static func compose(conversation, rig, setup: Dictionary, nodes: Array, index: int, _local: float) -> bool:
	if index < 87 or index > 93 or index == 91:
		return false
	conversation.compose(rig, setup, nodes.slice(0, 2))
	return true
