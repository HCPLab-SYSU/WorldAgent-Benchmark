extends RefCounted
## 电影机位。镜头参数在 2.18:1 有效画幅内标定，最后一步换算成 Camera3D 的垂直视角。
const Eyes = preload("res://actors/attention.gd")
const Rail = preload("res://cinema/lenses/rail.gd")
const ASPECT := 2.18
# 镜内有效画高、视线高于画心的比例、摄影机相对眼高、与演员的水平距离。
const FRAMING := {
	"close": Vector4(.69, .166, -.048, 2.16),
	"listen": Vector4(.81, .176, .033, 2.31),
	"over": Vector4(.98, .177, -.063, 2.6),
	"low": Vector4(1.15, .20, -.62, 2.04),
	"profile": Vector4(.84, .155, -.105, 2.25),
	"follow": Vector4(1.58, .235, -.36, 2.08),
	"eyes": Vector4(.483, .112, .025, 1.79),
	"hands": Vector4(.716, 0., .28, 1.73),
	"grip": Vector4(.89, 0., -.294, 1.94),
	"push": Vector4(1.38, .191, -.166, 2.48),
	"detail": Vector4(.411, 0., .116, 1.52)
}
var _rail := Rail.new()


func compose(rig, setup: Dictionary, actors: Array, cue: Dictionary) -> void:
	var axis: Vector3 = setup.slots[1] - setup.slots[0]
	var normal := axis.cross(Vector3.UP).normalized() * float(setup.side)
	var right := Vector3.UP.cross(normal)
	var focus: int = cue.focus
	var other: int = cue.partner
	if other < 0 or other >= actors.size() or other == focus:
		other = 1 if focus == 0 else 0
	var delta: Vector3 = setup.slots[other] - setup.slots[focus]
	var side := signf(delta.dot(right))
	var phase := smoothstep(0., 1., cue.u)
	var variation := sin(float(cue.index) * 2.39996)
	var shot: String = cue.shot
	var actor: Node3D = actors[focus]
	var origin := actor.global_position
	_rail.bounds = Rect2()
	if setup.room not in ["gate", "courtyard"] and rig.stage != null:
		_rail.bounds = rig.stage.directory[setup.room].rect.grow(-.24)
	rig.mode = "film"
	rig.eyes = false
	rig.close = false
	rig.subject = ""
	rig.prop = ""
	if shot in ["wide", "high", "pair", "side"]:
		_group(rig, setup, actors, cue, normal, right, other, phase, variation)
		return
	if focus == cue.dead:
		_fallen(rig, setup, actors, cue, normal, phase)
		return
	var style: Vector4 = FRAMING.get(shot, FRAMING.close)
	var look_angle := rad_to_deg(atan2(delta.dot(right), delta.dot(normal)))
	# 从站位轴向正面收进来。反打只换视线方向，摄影机始终在轴的同一侧。
	var angle := side * (55. + 6. * variation)
	match shot:
		"over":
			# 站距改变时保持前景肩缘距光轴约四十厘米，避免反打时肩膀忽然消失。
			angle = side * rad_to_deg(acos(clampf(.408 / delta.length(), 0., .65)))
			style.w = delta.length() + 1.04
		"profile": angle = side * (11. + 4. * variation)
		"listen": angle = side * (44. + 5. * variation)
		"eyes": angle = side * 62.
		"low": angle = side * 36.
		"follow": angle = side * 23.
	if focus > 1 or other > 1:
		angle = clampf(look_angle - (90. - absf(angle)) * side, -63., 63.)
	var ray := _rail.select(setup, cue, actors.size(), normal, angle, style.w)
	var height := style.x * (1. - (.07 + .034 * variation) * phase)
	var dolly := (.065 + .035 * variation) * phase
	if shot == "push":
		# 重音前短停，迅速推至脸部，尾端收速留给反应。
		var hit := smoothstep(.083, .774, cue.u)
		dolly = .405 * hit + .028 * phase
		height = lerpf(style.x, .548, hit) - .034 * phase
		style.y = lerpf(style.y, .13, hit)
		style.z = lerpf(style.z, -.026, hit)
	elif shot == "grip":
		height = lerpf(style.x, .463, phase)
		dolly = .21 * phase
	elif shot == "follow":
		# 在狭窄过道从腰景收成胸像，保持正常透视。
		height = minf(height + .13 * (1. - float(cue.move)), ray.length() * .918)
		style.z = -.226 * height
	var eye_level := _eyes(actor)
	var aim := origin + Vector3.UP * (eye_level - height * style.y)
	var lead := .128 if shot == "over" else .104
	if shot == "eyes":
		lead = .066
	if shot in ["hands", "detail", "grip"]:
		aim = _insert(actor, shot)
		eye_level = aim.y - origin.y
		lead = .018
	if shot == "follow":
		lead = .082
	# 固定轨道上缓推，留白落在视线一侧。构图以演员根为基准，不追逐眨眼与点头。
	var eye := origin + ray * (1. - dolly)
	eye.y += eye_level + style.z
	var across := Vector3.UP.cross(ray).normalized()
	aim += across * side * height * ASPECT * lead
	_place(rig, setup.room, eye, aim, height)


func _eyes(actor: Node3D) -> float:
	var rest: Vector3 = Eyes.EYES.get(String(actor.name), Vector3(1.62, 0., 0.))
	return rest.x


func _insert(actor: Node3D, shot: String) -> Vector3:
	var local := Vector3(0., _eyes(actor) - .295, .141)
	if shot in ["hands", "grip"]:
		local = Vector3(.048, 1.014, .16)
		match String(actor.name):
			"detective": local = Vector3(-.137, .858, .126)
			"butler": local = Vector3(-.134, 1.254, .328)
			"pianist": local = Vector3(.006, .96, .231)
	return actor.global_position + actor.global_basis.orthonormalized() * local


func _fallen(rig, setup, actors, cue, normal: Vector3, phase: float) -> void:
	var actor: Node3D = actors[cue.focus]
	var ray := _rail.select(setup, cue, actors.size(), normal, 12., 1.84)
	var neck := actor.global_position - actor.global_basis.z.normalized() * .61
	var aim := neck + Vector3.UP * .203
	var height := .9
	if cue.shot in ["detail", "hands", "grip"]:
		aim += actor.global_basis.z.normalized() * .31
		height = .68
	var eye := actor.global_position + ray * (1. - .09 * phase) + Vector3.UP * 1.54
	_place(rig, setup.room, eye, aim, height * (1. - .07 * phase))


func _group(rig, setup, actors, cue, normal: Vector3, right: Vector3, other: int, phase: float, variation: float) -> void:
	var shot: String = cue.shot
	var all_cast := shot in ["wide", "high"]
	var middle: Vector3 = (setup.slots[0] + setup.slots[1]) * .5
	var level := 1.62 if shot == "wide" else 1.47
	var drift := .13 * (variation + phase - .5)
	if shot == "high":
		level = 2.97 - .24 * phase
	if shot == "side":
		drift += .325 if variation > 0. else -.325
		level = 1.18
	var eye := middle + Vector3.UP * level + right * drift
	eye += normal * float(setup.distance) * (1. - .044 * phase)
	var selected: Array = range(actors.size()) if all_cast else [cue.focus, other]
	var points := PackedVector3Array()
	var center := Vector3.ZERO
	for i in selected:
		var actor: Node3D = actors[i]
		var p := actor.global_position
		if i == cue.dead:
			var along := actor.global_basis.z.normalized()
			points.append(p - along * .91 + Vector3.UP * .21)
			points.append(p + along * .94 + Vector3.UP * .14)
			center += p + Vector3.UP * .19
		else:
			var eyes := _eyes(actor)
			points.append(p + Vector3.UP * (eyes + .217))
			points.append(p + Vector3.UP * (.025 if all_cast else eyes - .77))
			center += p + Vector3.UP * (.98 if all_cast else eyes - .266)
	center /= float(selected.size())
	# 将前排和后排分别投射到焦平面。靠近镜头的客人会占据更多画面。
	var back := (eye - center).normalized()
	var across := Vector3.UP.cross(back).normalized()
	var up := back.cross(across)
	var radius := eye.distance_to(center)
	var height := 2.27 if all_cast else 1.11
	for p in points:
		var d := p - center
		var scale := radius / maxf(.25, radius - d.dot(back))
		height = maxf(height, scale * absf(d.dot(up)) / .434)
		height = maxf(height, scale * (absf(d.dot(across)) + .31) / (.457 * ASPECT))
	_place(rig, setup.room, eye, center, height * (1.04 - .04 * phase))


func _place(rig, room: String, eye: Vector3, aim: Vector3, height: float) -> void:
	var back := eye - aim
	var radius := back.length()
	var frame: Vector2 = rig.lens.get_viewport().get_visible_rect().size
	var span := height * maxf(1., ASPECT * frame.y / frame.x)
	var fov := rad_to_deg(2. * atan(span * .5 / radius))
	var yaw := rad_to_deg(atan2(back.x, back.z))
	var tilt := rad_to_deg(asin(back.y / radius))
	rig.place(room, aim, yaw, tilt, fov, radius)
