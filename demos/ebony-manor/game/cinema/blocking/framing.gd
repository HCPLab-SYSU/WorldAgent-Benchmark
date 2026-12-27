extends RefCounted
## 复用对话的机位和视轴。范围只取决于整场的预定站位，换人、走动或跳时都不追着脸变焦。
const Business = preload("res://cinema/blocking/business.gd")
const Eyes = preload("res://actors/attention.gd")


static func compose(conversation, rig, setup: Dictionary, actor_nodes: Array, scene: Dictionary,
		cut: Dictionary, _index: int) -> void:
	conversation.compose(rig, setup, actor_nodes)
	var routes: Dictionary = Business.ROUTES.get(int(cut.scene), {})
	var arrivals: Dictionary = scene.get("arrivals", {})
	if routes.is_empty() and arrivals.is_empty():
		return

	# 起点和各次走动的终点在同一条直线上，透视投影的最外缘必在两个端点之一。
	var eye: Vector3 = rig.anchor + Vector3.BACK.rotated(Vector3.RIGHT, -rig.tilt).rotated(Vector3.UP, rig.yaw) * rig.radius
	var back := Vector3.BACK.rotated(Vector3.UP, rig.yaw)
	var right := Vector3.UP.cross(back)
	# 从靠近听者的一侧迎接入场，保留中间人的侧脸，也让第三人留在画内。
	match scene.key:
		"scribe": eye += right * 1.31
		"blow": eye += right * 1.53
	var limits: Array[Vector3] = []
	var left := INF
	var last := -INF
	for i in actor_nodes.size():
		var id: String = actor_nodes[i].name
		var path: Array = routes.get(i, [])
		var extent := 1. if arrivals.has(id) else 0.
		if not path.is_empty():
			extent = maxf(extent, path[0])
			for j in range(1, path.size()):
				extent = maxf(extent, path[j][1])
		var slot: Vector3 = setup.slots[i]
		var height: Vector3 = Eyes.EYES.get(id, Vector3(1.652, 0., 0.))
		for position in [slot, slot.lerp(setup.marks[i], extent)]:
			var delta: Vector3 = position + Vector3.UP * height.x - eye
			limits.append(delta)
			var x := delta.dot(right)
			var z := -delta.dot(back)
			left = minf(left, atan2(x - .25, z))
			last = maxf(last, atan2(x + .25, z))

	# 向走位更远的一侧摇少许，避免单侧留白挤占原来的画幅。
	var frame: Vector2 = rig.lens.get_viewport().get_visible_rect().size
	var aspect := minf(16. / 9., frame.aspect())
	var half := tan(deg_to_rad(rig.span * .5))
	var turn := -(left + last) * .5
	if maxf(absf(left), absf(last)) <= atan(half * aspect * .94):
		turn = 0.
	back = back.rotated(Vector3.UP, turn)
	right = Vector3.UP.cross(back)
	var top := -INF
	var high := -INF
	for delta in limits:
		var depth := -delta.dot(back)
		top = maxf(top, atan2(delta.y + .236, depth))
		high = maxf(high, atan2(delta.y, depth))
	# 俯拍时头顶比脚下更靠近镜头，沿光轴再量一次投影深度。
	var pitch: float = rig.tilt
	for step in 3:
		pitch = minf(atan(.895 * half) - top, atan(.606 * half) - high)
		for delta in limits:
			var depth := -delta.dot(back) * cos(pitch) - (delta.y + .16) * sin(pitch)
			half = maxf(half, (absf(delta.dot(right)) + .25) / (depth * aspect * .946))
	rig.yaw += turn
	rig.tilt = pitch
	rig.span = rad_to_deg(2. * atan(half))
	rig.anchor = eye - (back * cos(pitch) + Vector3.UP * sin(pitch)) * rig.radius
