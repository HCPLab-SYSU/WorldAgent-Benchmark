extends RefCounted
## 对话共用一个固定机位。以最终站位和绑定眼高取景，不跟随发言人、身体或镜内时间。
const Eyes = preload("res://actors/attention.gd")
const ASPECT := 16. / 9.


func compose(rig, setup: Dictionary, actors: Array) -> void:
	var slots: Array = setup.slots
	var center: Vector3 = (slots[0] + slots[1]) * .5
	var normal: Vector3 = (slots[1] - slots[0]).cross(Vector3.UP).normalized() * setup.side
	var right := Vector3.UP.cross(normal)
	var count := actors.size()
	# 双人对谈略偏向听者一侧，留出前后层次。多人时回到主轴附近，避免两翼遮住彼此。
	var drift := .74 if count == 2 else (.145 if count == 3 else 0.)
	if setup.room in ["dining", "kitchen", "salon", "doctor"]:
		drift *= -1.
	var eye := center + normal * float(setup.distance) + right * drift + Vector3.UP * 1.553
	var left := INF
	var last := -INF
	for i in count:
		var delta: Vector3 = slots[i] - eye
		var along := delta.dot(right)
		var depth := -delta.dot(normal)
		left = minf(left, atan2(along - .315, depth))
		last = maxf(last, atan2(along + .315, depth))
	var back := normal.rotated(Vector3.UP, -(left + last) * .5)
	right = Vector3.UP.cross(back)
	var yaw := atan2(back.x, back.z)
	var frame: Vector2 = rig.lens.get_viewport().get_visible_rect().size
	var aspect := minf(ASPECT, frame.x / frame.y)
	var half_height := 0.
	var top := -INF
	var high_eye := -INF
	var outer_hand := INF
	var depth_sum := 0.
	for i in count:
		var delta: Vector3 = slots[i] - eye
		var depth := -delta.dot(back)
		var x := absf(delta.dot(right))
		var rest: Vector3 = Eyes.EYES.get(String(actors[i].name), Vector3(1.652, 0., 0.))
		var y := delta.y + rest.x
		top = maxf(top, atan2(y + .218, depth))
		high_eye = maxf(high_eye, atan2(y, depth))
		outer_hand = minf(outer_hand, atan2(y - .502, depth))
		depth_sum += depth
		# 在脸部一侧留出转头余量，袖口和手势仍在两侧头像上沿以上。
		half_height = maxf(half_height, (x + .328) / (depth * aspect * .935))
	var distance := depth_sum / count
	half_height = maxf(half_height, .758 / distance)
	var pitch := minf(atan(.886 * half_height) - top, atan(.608 * half_height) - high_eye)
	if count > 2:
		# 近侧演员站在头像上方时，抬高画面内的手势位置，仍给帽檐留空。
		for step in 10:
			if outer_hand + pitch >= -atan(.13 * half_height):
				break
			half_height *= 1.02
			pitch = minf(atan(.886 * half_height) - top, atan(.608 * half_height) - high_eye)
	var aim := eye - (back * cos(pitch) + Vector3.UP * sin(pitch)) * distance
	rig.mode = "film"
	rig.eyes = false
	rig.close = false
	rig.subject = ""
	rig.prop = ""
	rig.place(setup.room, aim, rad_to_deg(yaw), rad_to_deg(pitch), rad_to_deg(2. * atan(half_height)), distance)
