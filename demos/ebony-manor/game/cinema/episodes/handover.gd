extends Node3D
## 琴边。艾琳拿着稿纸走来，两人短暂地各执一角。微距切回时先松手，
## 罗伊答应以后才把纸举高。以所在段的帧数取样，倒放和断点进入都不用交接状态。
const Byline = preload("byline.gd")
const Sleeve = preload("handover/sleeve.gd")
const Eyes = preload("res://actors/attention.gd")
const Sets = preload("res://cinema/sets.gd")
const Lens = preload("res://cinema/lens.gd")
const ROY := Vector3(.2953, .806, .042)
const HEADER := Vector3(.066, .0, -.111)
const FOOT := Vector3(-.077, .0, .114)
var _sheet: Node3D
var _lower := []
var _costume: Sleeve
var _saved := []
var _lens := Lens.new()
var _roy: Node3D
var _mark: Vector3
var _standing: Vector3


func _init():
	hide()


func _prepare(cast):
	_costume = Sleeve.new(cast.nodes.pianist)
	_roy = cast.nodes.detective
	_mark = Sets.SETS.piano.slots[0]
	_standing = _mark.move_toward(Sets.SETS.piano.slots[1], .308)
	# 原样取用摄影台的同版纸张、英文手写体和雪花边框，换算成庄园里的实际尺寸。
	var proof := Byline.new(self)
	add_child(proof)
	proof._prepare()
	_sheet = proof._sheet
	_sheet.reparent(self, false)
	proof.free()
	for part in _sheet.get_children():
		# 按栏同步揭示文字与下划线，不依赖英文字体的基线。
		if part.has_meta("final_credit"):
			_lower.append(part)
		part.set_layer_mask_value(8, true)


func conceal():
	if not visible:
		return
	hide()
	_costume.change(false)
	if is_instance_valid(_roy) and _roy.position.is_equal_approx(_standing):
		_roy.position = _mark
	for saved in _saved:
		if is_instance_valid(saved[0]) and saved[0].get_bone_pose_rotation(saved[1]).is_equal_approx(saved[3]):
			saved[0].set_bone_pose_rotation(saved[1], saved[2])
	_saved.clear()


func _exit_tree():
	conceal()


func present(rig, cast, _scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	if index not in [411, 413, 414, 416, 417]:
		conceal()
		return false
	if not _sheet:
		_prepare(cast)
	if not visible:
		_costume.change(true)
		show()
	for mark in _lower:
		mark.visible = index > Byline.LAST_LINE
	var f := seconds * 30. - float(cut.start)
	var axis := _mark.direction_to(Sets.SETS.piano.slots[1])
	var near := axis.cross(Vector3.UP)
	var partner: Node3D = cast.nodes.pianist
	# 罗伊在琴前等她，向原对话轴的里侧收半步。艾琳继续沿原来的走道进画。
	_roy.position = _standing
	var center: Vector3 = (_standing + Sets.SETS.piano.slots[1]) * .5
	var movement := f if index == 411 else 131.
	var extend := smoothstep(65., 116., movement)
	var accept := smoothstep(88., 123., movement)
	var take := f if index == 413 else (0. if index == 411 else 111.)
	var release := smoothstep(3., 42., take)
	var read := smoothstep(19., 51., take)
	var after := f if index == 416 else (145. + f if index == 417 else 0.)
	var lower := smoothstep(28., 111., after)
	var wait := smoothstep(159., 211., after)
	var breath := sin(seconds * 1.87)
	var down := smoothstep(29., 51., f) if index == 414 else 0.
	var off := .129 * read + .057 * lower
	var lift := 1.158 + .128 * read - .172 * lower - .061 * wait + .006 * breath
	var page := center + Vector3.UP * lift - axis * off + near * (.031 + .036 * read)
	var rest := partner.to_global(Vector3(.002, 1.104, .349))
	page = rest.lerp(page, extend)
	var angle := .39 + .41 * read - .22 * lower + .114 * down + .014 * breath
	var top := axis * cos(angle) + Vector3.UP * sin(angle)
	var basis3 := Basis(near, near.cross(top), -top)
	basis3 = basis3.rotated(Vector3.UP, .17 + .22 * read + .016 * breath)
	var carried := partner.global_basis.orthonormalized() * Basis(Vector3.RIGHT, .38)
	basis3 = carried.slerp(basis3, extend)
	_sheet.global_transform = Transform3D(basis3.scaled(Vector3.ONE * .1), page)
	_saved.clear()
	var hero = cast.gait
	var pianist = cast.drivers.pianist
	var bag := partner.to_global(Vector3(.133, 1.041 + .003 * breath, .21))
	var return_to := (page + basis3 * HEADER).lerp(bag, release)
	return_to += near * (.092 * sin(PI * release))
	var palm := basis3.y.lerp(Vector3.UP - partner.global_basis.x * .67, release)
	_arm(pianist._sk, pianist._arm[1], pianist._forearm[1], _costume.grip,
		return_to, palm, Vector3.FORWARD, 1.)
	_arm(hero._sk, hero._l_shoulder, hero._l_forearm, ROY, page + basis3 * FOOT,
		basis3.y, Vector3.LEFT, accept)
	var reading := smoothstep(77., 111., movement) * (1. - smoothstep(1., 10., take))
	reading += smoothstep(26., 50., take) * (1. - smoothstep(14., 56., after))
	var answer := smoothstep(22., 55., movement) * (1. - smoothstep(99., 128., movement))
	if index == 414:
		answer = .57 * smoothstep(8., 35., f)
	if index == 416:
		answer = .52 * (1. - smoothstep(0., 36., f))
	# 听完母亲的话，先等对方抬眼。垂下稿纸后，艾琳的视线才沿纸边落回去。
	if index == 417:
		answer = .63 * smoothstep(21., 52., f) * (1. - smoothstep(57., 87., f))
		reading = .23 * smoothstep(41., 61., f) * (1. - smoothstep(61., 86., f))
	_look(hero._sk, hero._head, page + top * (.068 - .124 * down), reading, Eyes.EYES.detective)
	_look(pianist._sk, pianist._head, page, answer, Eyes.EYES.pianist)
	_frame(rig, center, axis, near, smoothstep(0., cut.duration, f) if index == 417 else -1.)
	return true


func _rotate_bone(sk: Skeleton3D, bone: int, target: Quaternion, weight: float):
	var original := sk.get_bone_pose_rotation(bone)
	var pose := original.slerp(target, weight)
	_saved.append([sk, bone, original, pose])
	sk.set_bone_pose_rotation(bone, pose)


func _arm(sk: Skeleton3D, shoulder: int, elbow: int, point: Vector3,
		target: Vector3, normal: Vector3, thumb: Vector3, weight: float):
	# 以实际两节臂长求解腕部。肘向下略向外，拇指沿前臂转向纸面。
	if weight <= 0.:
		return
	var start := sk.get_bone_global_pose(shoulder).origin
	var arm := sk.get_bone_rest(elbow).origin
	var fore := point - sk.get_bone_global_rest(elbow).origin
	var line := sk.to_local(target) - start
	var length := clampf(line.length(), absf(arm.length() - fore.length()) + .001,
		arm.length() + fore.length() - .001)
	var forward := line.normalized()
	var along := (length * length + arm.length_squared() - fore.length_squared()) / (2. * length)
	var pole := Vector3(.41, -1., -.16).slide(forward).normalized()
	var joint := along * forward + pole * sqrt(maxf(0., arm.length_squared() - along * along))
	var upper := Quaternion(arm.normalized(), joint.normalized())
	var axis := (forward * length - joint).normalized()
	var cuff := Quaternion(fore.normalized(), axis)
	var aim := sk.global_basis.inverse() * normal
	var turn := (cuff * thumb).slide(axis).signed_angle_to(aim.slide(axis), axis)
	cuff = Quaternion(axis, turn) * cuff
	var body := sk.get_bone_global_pose(sk.get_bone_parent(shoulder)).basis.get_rotation_quaternion()
	_rotate_bone(sk, shoulder, body.inverse() * upper, weight)
	_rotate_bone(sk, elbow, upper.inverse() * cuff, weight)


func _look(sk: Skeleton3D, head: int, target: Vector3, weight: float, eyes: Vector3):
	if weight <= 0.:
		return
	var aim := sk.to_local(target) - sk.get_bone_global_pose(head).origin
	var pitch := clampf(atan2(-aim.y, Vector2(aim.x, aim.z).length()) - eyes.z, .02, .51)
	var yaw := clampf(atan2(aim.x, aim.z) - eyes.y, -.68, .68)
	var body := sk.get_bone_global_pose(sk.get_bone_parent(head)).basis.get_rotation_quaternion()
	_rotate_bone(sk, head, body.inverse() * Quaternion.from_euler(Vector3(pitch, yaw, -.035)), weight * .94)


func _frame(rig, center: Vector3, axis: Vector3, near: Vector3, hold: float):
	# 对话共用一个双人中景，给手稿让出字幕上方的空间。只有最后的静默推近。
	var closing := hold >= 0.
	var aim := center + Vector3.UP * (1.312 if closing else 1.217) + axis * (.0 if closing else .085)
	var eye := center + near * (2.48 - .168 * hold if closing else 3.07)
	eye += Vector3.UP * 1.722 - axis * (.68 if closing else .55)
	var height := 1.15 - .09 * hold if closing else 1.42
	_lens._place(rig, "hall", eye, aim, height)
