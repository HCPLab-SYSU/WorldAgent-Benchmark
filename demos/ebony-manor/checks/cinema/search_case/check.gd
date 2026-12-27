extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/search_case/check.gd
const Estate = preload("res://manor/estate.gd")
const Rig = preload("res://camera/lens.gd")
const Cast = preload("res://actors/cast.gd")
const Photography = preload("res://cinema/photography.gd")
const Acting = preload("res://cinema/performance.gd")
const Search = preload("res://cinema/episodes/search_case.gd")
var stage := Estate.new()
var cast := Cast.new()
var film := Photography.new()
var action := Search.new()
var story: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
var errors := {}
var glove := PackedVector3Array()
var closest := INF
var rim := INF


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	var view := SubViewport.new()
	view.size = Vector2i(2560, 1440)
	root.add_child(view)
	view.add_child(stage)
	stage.begin()
	view.add_child(cast)
	view.add_child(action)
	for id in story.scenes[18].actors:
		cast.add_actor(id)
	film.rig = Rig.new(view, stage)
	film.acting = Acting.new(cast)
	for i in [234, 235, 236]:
		var hold: Dictionary = story.cuts[i]
		if hold.shot != "hold" or hold.duration != [132, 111, 117][i - 234] or hold.speaker != "" or hold.text != "":
			errors["静默时长或对白错误"] = i
	var previous := {}
	for i in range(226, 238):
		film._previous[i] = previous
		if not story.cuts[i].speaker.is_empty():
			previous = story.cuts[i]
	await process_frame
	var saved := {}
	for i in range(226, 238):
		if i in [233, 235]:
			_exit_shot()
			continue
		for f in int(story.cuts[i].duration):
			saved[Vector2i(i, f)] = _sample(i, f)
	var keys := saved.keys()
	keys.reverse()
	for key in keys:
		var sample := _sample(key.x, key.y)
		for j in sample.size():
			if not saved[key][j].is_equal_approx(sample[j]):
				errors["倒放姿势不一致"] = [key, j]
	_sample(234, 104)
	_exit_shot()
	if closest < .287 or closest > .39 or rim < .54:
		errors["指尖未贴近衬布或穿过箱沿"] = [closest, rim]
	print("大厅验箱正倒各 ", saved.size(), " 帧，隐藏原提箱 ", action._parts.size(),
		" 件，手套最低点距箱底 ", snappedf(closest * 100., .1), " 毫米，异常 ", errors)
	quit(int(not errors.is_empty()))


func _exit_shot() -> void:
	var poses := action._before.duplicate()
	var yaw := action._facing
	action.conceal()
	if action._box.is_visible_in_tree() or (not poses.is_empty() and not is_equal_approx(cast.nodes.butler.rotation.y, yaw)):
		errors["退出未还原"] = true
	for part in action._parts:
		if part.visible != action._parts[part]:
			errors["合箱零件未还原"] = part.name
	for j in poses.size():
		if not poses[j].is_equal_approx(action._sk.get_bone_pose(j)):
			errors["管家骨架未还原"] = j


func _sample(i: int, f: int) -> Array:
	var cut: Dictionary = story.cuts[i]
	var scene: Dictionary = story.scenes[cut.scene]
	var t: float = (cut.start + f) / 30.
	film._people(cast, scene, cut, i, t, f / 30., cut.duration / 30., f / cut.duration)
	film.carry.update(cast, scene, cut, t)
	var roy: Transform3D = cast.nodes.detective.global_transform
	var butler: Transform3D = cast.nodes.butler.global_transform
	var sk: Skeleton3D = cast.drivers.butler._sk
	var neck := sk.find_bone("Neck")
	var elbow := sk.find_bone("ElbowL")
	var before := sk.get_bone_global_pose(neck)
	action.present(film.rig, cast, scene, cut, i, t)
	film.rig.apply()
	var lens: Camera3D = film.rig.lens
	var hero: Skeleton3D = cast.gait._sk
	var cuff := hero.global_transform * hero.get_bone_global_pose(cast.gait._l_forearm)
	var finger := cuff * (Search.Care.FINGER - hero.get_bone_global_rest(cast.gait._l_forearm).origin)
	var face := hero.global_transform * hero.get_bone_global_pose(cast.gait._head)
	if i == 232 and (f < 50 or f > 88):
		var target := Search.Care.DOOR if f < 50 else Search.Care.CASE
		if face.basis.z.normalized().dot(face.origin.direction_to(target)) < .95:
			errors["罗伊没有从门转向箱底"] = f
	if i == 237:
		var lips := face * Vector3(0., .091, .115)
		var uv := lens.unproject_position(lips) / lens.get_viewport().get_visible_rect().size
		if not Rect2(.29, .24, .42, .44).has_point(uv):
			errors["失声时嘴唇偏出画心"] = [f, uv]
	if i == 234 and f >= 35 and f <= 81:
		var aim := cuff.origin.direction_to(finger)
		if aim.dot(finger.direction_to(action._box.global_position)) < .99 or not lens.is_position_in_frustum(finger):
			errors["未指箱底"] = f
	if i in [232, 234] or i == 236 and f < 26:
		if not lens.is_position_in_frustum(action._box.global_position):
			errors["提箱不在画内"] = [i, f]
	if not action._box.is_visible_in_tree() or action._box.get_node("Shellac").is_visible_in_tree():
		errors["箱体或唱片可见性异常"] = i
	if action._parts.is_empty() or cast.nodes.detective.global_transform != roy:
		errors["侦探持物或位置异常"] = i
	for part in action._parts:
		if part.visible:
			errors["合箱零件残留"] = part.name
	if not cast.nodes.butler.visible:
		return [roy, action._box.global_transform]
	var head := sk.global_transform * sk.get_bone_global_pose(neck)
	var hand := sk.global_transform * sk.get_bone_global_pose(elbow)
	if i == 236 and f == 87:
		var dip := before.basis.z.normalized().y - sk.get_bone_global_pose(neck).basis.z.normalized().y
		if dip < .22 or not lens.is_position_in_frustum(head.origin):
			errors["未点头"] = dip
	if i == 237 or (i == 236 and f >= 106):
		if cast.nodes.butler.global_transform != butler or before != sk.get_bone_global_pose(neck):
			errors["点头后未恢复原姿"] = f
	if i in [232, 234, 236]:
		if glove.is_empty():
			var body: MeshInstance3D = sk.find_child("Tailoring", true, false)
			glove = body.mesh.surface_get_arrays(1)[Mesh.ARRAY_VERTEX]
		var xf := action._box.global_transform.affine_inverse() * hand * sk.get_bone_global_rest(elbow).affine_inverse()
		for p in xf * glove:
			if absf(p.x) > 2.27:
				continue
			if p.z >= 1.632 and p.z <= 1.808:
				rim = minf(rim, p.y)
			if i == 234 and absf(p.z) < 1.6:
				closest = minf(closest, p.y)
		if (i == 232 and f > 98) or (i == 234 and f > 70):
			var gaze := head.basis.z.normalized().dot(head.origin.direction_to(action._box.global_position))
			if gaze < .94 or head.origin.y > .82:
				errors["没有低头看箱子"] = [i, f]
	return [head, hand, cuff, face, action._box.global_transform, film.rig.lens.global_transform]
