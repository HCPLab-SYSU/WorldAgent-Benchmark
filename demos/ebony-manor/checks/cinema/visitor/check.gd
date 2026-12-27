extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/visitor/check.gd
const Estate = preload("res://manor/estate.gd")
const Rig = preload("res://camera/lens.gd")
const Cast = preload("res://actors/cast.gd")
const Acting = preload("res://cinema/performance.gd")
const Visitor = preload("res://cinema/episodes/visitor.gd")
var stage := Estate.new()
var cast := Cast.new()
var acting := Acting.new(cast)
var scene := Visitor.new()
var rig: Rig
var story: Dictionary
var wall := TriangleMesh.new()
var panel := TriangleMesh.new()
var issues := {}
var door: Dictionary
var sk: Skeleton3D
const Daylight = preload("res://cinema/views/daylight.gd")
var base: Dictionary


func _initialize() -> void:
	_run.call_deferred()


func _check(ok: bool, name: String, value) -> void:
	if not ok and not issues.has(name):
		issues[name] = value


func _sample(f: int) -> Array:
	var index := 391 if f < story.cuts[391].duration else 392
	var cut: Dictionary = story.cuts[index]
	var seconds: float = (story.cuts[391].start + f) / 30.
	var ok := scene.compose(rig, cast, acting, story.scenes[cut.scene], cut, index, seconds)
	_check(ok and cast.nodes.writer.visible and not cast.nodes.merchant.visible, "演员", f)
	var view := rig.apply()
	view.daylight = Daylight.sample(story.scenes[cut.scene], cut, index, seconds)
	view.inside = true
	stage.reveal(rig.lens, scene.frame(base, seconds), view)
	var gap: float = door.state[1] * (door.half + .014)
	_check(stage.present.has("rear") and (gap < .001 or stage.present.has("merchant")), "房间", f)
	var poses := [rig.lens.global_transform, gap, cast.attention.writer.gaze]
	for joint in ["Neck", "ArmR", "ElbowR", "ShoeR", "ShoeL", "Chest"]:
		poses.append(sk.global_transform * sk.get_bone_global_pose(sk.find_bone(joint)))
	var speech = acting._mouths.writer
	poses.append(speech._part.get_blend_shape_value(speech._start))
	return poses


func _uv(p: Vector3) -> Vector2:
	var uv := rig.lens.unproject_position(p) / Vector2(1600., 900.)
	uv.y = (uv.y - .5) * 2.18 * 9. / 16. + .5
	return uv


func _run() -> void:
	story = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	var viewport := SubViewport.new()
	viewport.size = Vector2i(1600, 900)
	root.add_child(viewport)
	viewport.add_child(stage)
	viewport.add_child(cast)
	cast.add_actor("writer")
	cast.add_actor("merchant")
	sk = cast.drivers.writer._sk
	stage.begin()
	var faces := PackedVector3Array()
	var leaves := PackedVector3Array()
	for info in stage.record.assets:
		if info.id in ["rear", "merchant"]:
			stage.install(info)
	for room in ["rear", "merchant"]:
		for node in stage.sections[room].find_children("*", "MeshInstance3D", true, false):
			var geometry: PackedVector3Array = node.global_transform * node.mesh.get_faces()
			if node.name.begins_with("door_"):
				leaves.append_array(geometry)
			else:
				faces.append_array(geometry)
	wall.create_from_faces(faces)
	panel.create_from_faces(leaves)
	door = stage.materials._doors[Vector3(21., 0., 28.).snapped(Vector3.ONE * .001)]
	rig = Rig.new(viewport, stage)
	await process_frame
	var body: MeshInstance3D = sk.find_child("Tailoring", true, false)
	var hands := PackedVector3Array()
	for v in body.mesh.surface_get_arrays(1)[Mesh.ARRAY_VERTEX]:
		if v.x < 0.:
			hands.append(v)
	var bind := sk.get_bone_global_rest(sk.find_bone("ElbowR")).affine_inverse()
	var history := []
	var contacts := []
	var speaking := 0
	var gap := 0.
	var room: Dictionary = story.scenes[story.cuts[391].scene]
	base = preload("res://world/timeline.gd").new().at(room.time)
	base.poses = {}
	_check(room.key == "room" and room.start == story.cuts[391].start and room.start == 55456, "卧室供述的第一帧", room.start)
	_check(not base.powered and base.storm and base.time == 320400., "午夜后廊风雪与供电状态", base.time)
	var call: Dictionary = story.cuts[392]
	_check(call.start == room.start + story.cuts[391].duration, "敲门与叫门应连续", call.start)
	var count := int(story.cuts[391].duration + call.duration)
	var start := int(call.start - story.cuts[391].start + call.lead)
	_check(call.id == "08_028" and call.speaker == "writer" and start > Visitor.KNOCKS.back(), "敲门后叫门", start)
	for f in count:
		var pose := _sample(f)
		history.append(pose)
		var eye: Vector3 = pose[0].origin
		var head: Vector3 = pose[3].origin + Vector3.UP * .14
		var uv := _uv(head)
		_check(stage.directory.rear.rect.grow(-.18).has_point(Vector2(eye.x, eye.z)), "机位越界", f)
		_check(Rect2(.08, .1, .84, .73).has_point(uv) and not wall.intersect_segment(eye, head), "脸出框", [f, uv])
		_check(pose[1] >= gap and (f > 181 or pose[1] == 0.), "提前开门", [f, pose[1]])
		gap = pose[1]
		if pose[-1] > .05:
			_check(f >= start and f < start + call.length, "口型越界", f)
			speaking += 1
		if f >= 54:
			for j in [6, 7]:
				_check(pose[j].origin.distance_to(history[54][j].origin) < .001, "停步后滑脚", [f, j])
		if f >= 46 and f <= 107:
			var hand: Transform3D = pose[5] * bind
			var tip := Vector3.ZERO
			for v in hand * hands:
				if v.z > tip.z:
					tip = v
			var ray := panel.intersect_segment(Vector3(tip.x, tip.y, 27.57), Vector3(tip.x, tip.y, 28.1))
			if not ray:
				issues["未对准门板"] = f
				continue
			var clearance: float = ray.position.z - tip.z
			_check(clearance >= -.001, "指尖穿门", [f, clearance])
			if clearance < .005:
				contacts.append(f)
			if f in Visitor.KNOCKS:
				print("敲门 ", f, " 接触点 ", tip, " 到门板 ", clearance, " 画内位置 ", _uv(tip))
				_check(Rect2(.04, .08, .92, .78).has_point(_uv(tip)) and not wall.intersect_segment(eye, tip), "敲门出画", f)
	_check(contacts == Visitor.KNOCKS, "触门帧", contacts)
	_check(gap > .29 and speaking > 42, "开门或对白", [gap, speaking])
	for f in range(count - 1, -1, -1):
		_check(history[f] == _sample(f), "倒放不一致", f)
	scene.conceal()
	stage.materials.update(scene.frame(base, 0.), .2, false)
	_check(door.state[1] == 0. and base.poses.is_empty(), "未复原", door.state)
	print("后廊来客双向各 ", count, " 帧，敲门 ", contacts, "，开口 ", speaking, " 帧，门缝宽 ", gap * 2., " 米，异常 ", issues)
	acting.reset()
	quit(int(not issues.is_empty()))
