extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/chase/check.gd
const Chase = preload("res://cinema/episodes/chase.gd")
const Cast = preload("res://actors/cast.gd")
const Acting = preload("res://cinema/performance.gd")
const Lens = preload("res://camera/lens.gd")
const Stream = preload("res://manor/stream.gd")
const Walk = preload("res://explore/promenade.gd")
var stage := StaticBody3D.new()
var chase := Chase.new()
var cast := Cast.new()
var acting := Acting.new(cast)
var rig: Lens
var film: Dictionary
var scene: Dictionary
var issues := {}
var last := {}
var slips := 0.
var stamp_error := 0.
var impressions := 0
var final := 0
var swing := Vector2(1., -1.)
var floating := 0.
var seen := {}
var hidden := {}
var through := {}
var landings := {}
var last_frame: int
var still: Transform3D
var hart: Transform3D
var coat: MeshInstance3D
var original: Mesh
var clear := INF
var old := {}
var first_out := {}
var lowest := INF
var highest := 0.
var terrain: Walk.Field


func _initialize():
	_run.call_deferred()


class Unlit:
	extends RefCounted
	func finish(_p):
		return null


func _scenery():
	var data: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://art/estate/manor.json"))
	root.add_child(stage)
	for block in data.assets:
		if block.id not in ["garden", "pine"]:
			continue
		var bundle := Stream.build(block, Unlit.new(), data.trees)
		for part in bundle.parts:
			if part.kind == "tree":
				var tree := part.view.multimesh.mesh.create_trimesh_shape() as ConcavePolygonShape3D
				for i in data.trees.size():
					var location: Transform3D = part.view.multimesh.get_instance_transform(i)
					if absf(location.origin.x) < 7. and location.origin.z > 10.:
						_shape(tree, location)
			else:
				_shape(part.view.mesh.create_trimesh_shape(), Transform3D.IDENTITY)
		if block.id == "garden":
			rig.stage = {"sections":{"garden":bundle}}
			stage.add_child(bundle.root)
		else:
			bundle.root.free()


func _shape(mesh: ConcavePolygonShape3D, where: Transform3D):
	var collider := CollisionShape3D.new()
	mesh.backface_collision = true
	collider.transform = where
	collider.shape = mesh
	stage.add_child(collider)


func _check(condition: bool, message: String):
	if not condition:
		issues[message] = true


func _sample(i: int, frame: int) -> Array:
	var cut: Dictionary = film.cuts[i]
	var now: float = (cut.start + frame) / 30.
	_check(chase.compose(rig, cast, acting, scene, cut, i, now), "独自越门被跳过")
	rig.apply()
	var result := [rig.lens.transform, rig.lens.fov]
	for mark in chase.tracks.contacts:
		result.append(mark.print.visible)
	for id in scene.actors:
		var sk: Skeleton3D = cast.attention[id]._sk
		result.append(cast.nodes[id].transform)
		result.append(cast.nodes[id].visible)
		for b in sk.get_bone_count():
			result.append(sk.get_bone_global_pose(b))
	return result


func _ray(a: Vector3, b: Vector3) -> Dictionary:
	return root.world_3d.direct_space_state.intersect_ray(PhysicsRayQueryParameters3D.create(a, b))


func _project(point: Vector3) -> Vector2:
	return rig.lens.unproject_position(point) / root.get_visible_rect().size


func _shoes(id: String, sk: Skeleton3D):
	for key in ["ShoeL", "ShoeR"]:
		var b := sk.find_bone(key)
		var p := sk.global_transform * sk.get_bone_global_pose(b).origin
		var rest := sk.global_transform * sk.get_bone_global_rest(b).origin
		var planted := p.y - rest.y < .0005
		var tag: String = id + key
		if not planted:
			last.erase(tag)
		elif last.has(tag):
			slips = maxf(slips, p.distance_to(last[tag]))
			last[tag] = p
		else:
			landings[id] = landings.get(id, 0) + 1
			last[tag] = p
		if planted:
			var hit := _ray(p + Vector3.UP * .2, p + Vector3.DOWN * .5)
			_check(not hit.is_empty(), "雪道缺地面")
			if not hit.is_empty():
				var h: float = hit.position.y
				floating = maxf(floating, absf(h - cast.nodes[id].position.y))


func _inspect(i: int, frame: int):
	_check(not cast.nodes.hunter.visible and cast.nodes.hunter.transform == hart, "哈特出现在雪道或被挪动")
	_check(coat.mesh == original, "哈特换了猎装")
	_check(cast.visible == cast.nodes.writer.visible, "科尔出画后全组仍可见")
	if frame == last_frame - 24:
		still = rig.lens.transform
	if frame >= last_frame - 24:
		_check(not cast.visible and rig.lens.transform == still, "雪印空镜没有停稳")
	for mark in chase.tracks.contacts:
		_check(mark.id == "writer", "雪道留下第二人的脚印")
		var lag: float = frame / 30. - mark.time
		_check(mark.print.visible == (lag >= 0.), "脚印与鞋底不同步")
		if lag >= 0. and lag < 1. / 30.:
			var sk: Skeleton3D = cast.attention[mark.id]._sk
			var ankle := sk.global_transform * sk.get_bone_global_pose(mark.bone).origin
			stamp_error = maxf(stamp_error, ankle.distance_to(mark.ankle))
			impressions += 1
			var mesh: Array = mark.print.mesh.surface_get_arrays(0)
			var points: PackedVector3Array = mesh[Mesh.ARRAY_VERTEX]
			var color: PackedByteArray = mesh[Mesh.ARRAY_CUSTOM0]
			var ink := 0
			for k in points.size():
				if color[4 * k] < 160:
					ink += 1
					var hit := _ray(points[k] + Vector3.UP * .17, points[k] - Vector3.UP * .11)
					_check(not hit.is_empty() and absf(hit.position.y - points[k].y) < .0025, "印迹未贴合雪层")
			_check(ink > 70, "鞋底轮廓不完整")
		if frame == last_frame and mark.print.visible:
			var on_screen := _project(mark.print.get_aabb().get_center())
			if Rect2(.035, .15, .93, .78).has_point(on_screen):
				final += 1
	_runner(i, frame)


func _runner(i: int, frame: int):
	var id := "writer"
	var actor: Node3D = cast.nodes[id]
	var sk: Skeleton3D = cast.attention[id]._sk
	var p := actor.position
	if not actor.visible and not hidden.has(id):
		hidden[id] = frame
	if p.z >= 14.5 and not through.has(id):
		through[id] = frame
	var head := sk.global_transform * sk.get_bone_global_pose(cast.attention[id]._neck).origin + Vector3.UP * .135
	var face := _project(head)
	var pitch := sk.get_bone_pose_rotation(sk.find_bone("ArmR")).get_euler().x
	swing = Vector2(minf(swing.x, pitch), maxf(swing.y, pitch))
	if frame in [44, 60, 88]:
		var turn := sk.get_bone_global_pose(sk.find_bone("Neck")).basis.get_euler().y
		var elbow := sk.get_bone_pose_rotation(sk.find_bone("ElbowL")).get_euler().x
		if frame == 60:
			_check(turn > .75 and elbow < -.9, "越门后没有回望收肘")
		else:
			_check(absf(turn) < .25 and elbow > -.8, "回望动作未收束")
	if frame < 21:
		_check(face.y < 0. and Rect2(.14, .4, .72, .55).has_point(_project(p)), "起跑鞋跟特写出画")
	if i < 410 and frame >= 43:
		highest = maxf(highest, face.y)
		lowest = minf(lowest, face.y)
		_check(face.x > .065 and face.x < .935 and face.y > .049 and face.y < .67, "脸部出画 " + id + str(i))
	if old.has(id):
		_check(p.z >= old[id] and p.z - old[id] < .087, "倒退或跳步")
		if frame > 42:
			_check(p.z > old[id] + .057, "中途停步")
	old[id] = p.z
	var edge := INF
	for bone in sk.get_bone_count():
		var at := sk.global_transform * sk.get_bone_global_pose(bone).origin
		edge = minf(edge, _project(at - rig.lens.global_basis.x * .31).x)
	if edge < 1.:
		_check(actor.visible, "提前隐藏")
		_check(not first_out.has(id), "出画后重现")
		seen[id] = frame
		for at in [head, p + Vector3.UP * .98, p + Vector3.UP * .24]:
			_check(_ray(rig.lens.global_position, at).is_empty(), "被布景挡住 " + id + str(i))
		clear = minf(clear, terrain.sample(Vector2(p.x, p.z)))
		_shoes(id, sk)
	elif not first_out.has(id):
		first_out[id] = frame


func _run():
	film = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	scene = film.scenes[36]
	terrain = Walk.Field.new(FileAccess.open(Walk.DATA, FileAccess.READ))
	root.size = Vector2i(2560, 1440)
	root.add_child(cast)
	root.add_child(chase)
	rig = Lens.new(root, null)
	for id in scene.actors:
		cast.add_actor(id)
	_scenery()
	await physics_frame
	await physics_frame
	coat = cast.nodes.hunter.find_child("Tailoring", true, false)
	original = coat.mesh
	var tail: Dictionary = film.cuts[410]
	var release: Dictionary = film.spaces.back()
	last_frame = int(tail.start + tail.duration - scene.start) - 1
	_check(scene.start == 57377 and last_frame == 492, "越门段首尾帧")
	_check(release.space == "release" and release.before == 411 and release.start == tail.start + tail.duration
		and release.duration == 174 and release.start + release.duration == film.cuts[411].start, "门灯空镜应在越门和署名之间")
	hart = Transform3D(Basis(Vector3.UP, .27), Vector3(-1., .4, 3.))
	cast.nodes.hunter.transform = hart
	cast.nodes.hunter.show()
	cast.nodes.writer.hide()
	var entry: Transform3D = cast.nodes.writer.transform
	var sk: Skeleton3D = cast.attention.writer._sk
	var elbow := sk.find_bone("ElbowL")
	var before := Quaternion(Vector3.RIGHT, -.48)
	sk.set_bone_pose_rotation(elbow, before)
	cast.nodes.writer.get_child(0).hide()
	var began := Time.get_ticks_usec()
	var cold := _sample(410, int(film.cuts[410].duration) - 1)
	print("首次直达末帧微秒 ", Time.get_ticks_usec() - began)
	_check(not cast.visible, "直达末帧演员未退场")
	chase.conceal()
	_check(cast.nodes.hunter.visible and not cast.nodes.writer.visible and cast.nodes.writer.transform == entry, "直达末帧后走位未还原")
	_check(sk.get_bone_pose_rotation(elbow).is_equal_approx(before) and not cast.nodes.writer.get_child(0).visible, "手稿侧肘部或演员显隐未复原")
	var samples := {}
	for i in range(408, 411):
		for f in int(film.cuts[i].duration):
			var frame: int = int(film.cuts[i].start - scene.start) + f
			samples[frame] = _sample(i, f)
			_inspect(i, frame)
	for i in [410, 409, 408]:
		for f in range(int(film.cuts[i].duration) - 1, -1, -1):
			var frame: int = int(film.cuts[i].start - scene.start) + f
			_check(samples[frame] == _sample(i, f), "倒放姿态不一致")
	_check(stamp_error < .008, "脚印与鞋底脱离")
	_check(samples[last_frame] == cold, "直达片尾和顺播不一致")
	_check(final >= 4 and impressions == chase.tracks.contacts.size(), "末帧看不清科尔的脚印")
	_check(swing.y - swing.x > 1., "奔跑时没有摆臂")
	chase.conceal()
	_check(not chase.tracks.is_visible_in_tree(), "退场后足迹仍在")
	_check(coat.mesh == original and cast.nodes.hunter.visible and cast.nodes.hunter.transform == hart, "哈特未复原")
	_check(not cast.nodes.writer.visible and cast.nodes.writer.transform == entry, "科尔未复原")
	_check(through.writer > 30 and through.writer < 60, "过门时间错误")
	_check(first_out.size() == 1 and last_frame - first_out.writer >= 60, "未留足空镜")
	_check(hidden.size() == 1 and hidden.writer >= first_out.writer, "显隐切换错误")
	_check(landings.writer > 35, "步态未持续到出画")
	_check(clear > .32, "撞栏")
	_check(slips < .007, "支撑脚滑动")
	_check(floating < .034, "鞋离开雪面")
	print("独自越门 ", samples.size(), " 帧，过门 ", through, "，最后可见 ", seen, "，出画 ", first_out, "，关掉模型 ", hidden,
		"，落脚 ", landings, "，头部投影 ", [lowest, highest],
		"，净空 ", clear, "，滑动 ", slips, "，离地误差 ", floating, "，问题 ", issues.keys())
	print("压雪 ", impressions, " 末帧可见 ", final, " 印迹与鞋底偏差 ", stamp_error, " 右肩屈伸 ", swing)
	chase.free()
	acting.reset()
	stage.free()
	cast.free()
	quit(int(not issues.is_empty()))
