extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/retirement/check.gd
const Estate = preload("res://manor/estate.gd")
const Rig = preload("res://camera/lens.gd")
const Cast = preload("res://actors/cast.gd")
const Acting = preload("res://cinema/performance.gd")
const Retirement = preload("res://cinema/episodes/retirement.gd")
var stage := Estate.new()
var cast := Cast.new()
var acting := Acting.new(cast)
var scene := Retirement.new()
var rig
var story = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
var wall: TriangleMesh
var errors := {}
var door: Dictionary
var sk: Skeleton3D
const Daylight = preload("res://cinema/views/daylight.gd")
var timeline := preload("res://world/timeline.gd").new()
var states := {}
var base: Dictionary


func _initialize() -> void:
	call_deferred("_run")


func _sample(f: int) -> Array:
	var index := 212 if f < story.cuts[212].duration else 213
	var cut: Dictionary = story.cuts[index]
	var seconds: float = (story.cuts[212].start + f) / 30.
	if not scene.compose(rig, cast, acting, story.scenes[cut.scene], cut, index, seconds):
		errors["镜头未接管"] = index
	if not cast.nodes.merchant.visible or cast.nodes.maid.visible or cast.nodes.old_lady.visible:
		errors["费恩应独自回房"] = f
	var view: Dictionary = rig.apply()
	base = states[index]
	view.daylight = Daylight.sample(story.scenes[cut.scene], cut, index, seconds)
	var frame := scene.frame(base, seconds)
	view.inside = true
	stage.reveal(rig.lens, frame, view)
	if not stage.present.has("rear") or (door.state[1] > 0. and not stage.present.has("merchant")):
		errors["未同时装入客房和后廊"] = f
	var pose := [rig.lens.global_transform, scene._packet.global_transform]
	for bone in ["ShoeR", "ShoeL", "Chest", "Neck", "ElbowL", "ArmL", "KneeL"]:
		pose.append(sk.global_transform * sk.get_bone_global_pose(sk.find_bone(bone)))
	return pose


func _run() -> void:
	var viewport := SubViewport.new()
	viewport.size = Vector2i(2560, 1440)
	root.add_child(viewport)
	viewport.add_child(stage)
	viewport.add_child(cast)
	for id in story.scenes[16].actors:
		cast.add_actor(id)
	sk = cast.drivers.merchant._sk
	stage.begin()
	var faces := PackedVector3Array()
	for block in stage.record.assets:
		if block.id in ["rear", "merchant"]:
			stage.install(block)
	for room in ["rear", "merchant"]:
		for node in stage.sections[room].find_children("*", "MeshInstance3D", true, false):
			if not node.name.begins_with("door_"):
				faces.append_array(node.global_transform * node.mesh.get_faces())
	wall = TriangleMesh.new()
	wall.create_from_faces(faces)
	door = stage.materials._doors[Vector3(21., 0., 28.).snapped(Vector3.ONE * .001)]
	rig = Rig.new(viewport, stage)
	await process_frame
	var body: MeshInstance3D = sk.find_child("Tailoring", true, false)
	var hands: PackedVector3Array = body.mesh.surface_get_arrays(1)[Mesh.ARRAY_VERTEX]
	var attire := body.mesh.surface_get_arrays(0)
	var records := []
	var openings := []
	var max_grip := 0.
	var min_gap := INF
	var min_paper := INF
	var last := 0.
	var contact := 0
	# 晨光空镜单独计时，不能把由早餐到后廊的过渡算入过门动作。
	var transition: Array = story.spaces.filter(func(s): return s.before == 212)
	if transition.size() != 1 or transition[0].space != "backlight" or transition[0].start + transition[0].duration != story.cuts[212].start:
		errors["后廊晨光未接回房"] = true
	for i in [212, 213]:
		var cut: Dictionary = story.cuts[i]
		var state := timeline.at(cut.world_time)
		state.poses = {}
		states[i] = state
		if state.powered or not state.storm or state.time != (273600. if i == 212 else 274200.):
			errors["回房时刻、风雪或断电状态错误"] = i
	if story.cuts[212].start + story.cuts[212].duration != story.cuts[213].start:
		errors["过门动作被截断"] = true
	var count := int(story.cuts[212].duration + story.cuts[213].duration)
	for f in count:
		var sample := _sample(f)
		var opening: float = door.state[1] * (door.half + .014)
		records.append(sample)
		openings.append(opening)
		var hand: Transform3D = sample[6] * sk.get_bone_global_rest(sk.find_bone("ElbowL")).affine_inverse()
		var packet: Transform3D = sample[1]
		var local := packet.affine_inverse()
		var tip := Vector3(21.101 + opening, 1.16, 28. + (.239 if f > 240 else -.239))
		var distance := INF
		var closest := INF
		for p in hand * hands:
			distance = minf(distance, p.distance_to(tip))
			var q := local * p
			if absf(q.x) < 1.625 and absf(q.z) < 1.625:
				closest = minf(closest, q.y * .1)
		min_paper = minf(min_paper, closest)
		if f < 145 and closest > .014:
			errors["手没有护住封套"] = [f, closest]
		if absf(opening - last) > .0005:
			contact += 1
			max_grip = maxf(max_grip, distance)
			if distance > .018:
				errors["手离开把手"] = [f, distance]
		last = opening
		var eye: Vector3 = sample[0].origin
		if not stage.directory.rear.rect.grow(-.18).has_point(Vector2(eye.x, eye.z)):
			errors["机位越界"] = f
		var face: Vector3 = sample[5].origin + Vector3.UP * .15
		var uv: Vector2 = rig.lens.unproject_position(face) / Vector2(2560., 1440.)
		uv.y = (uv.y - .5) * 2.18 * 9. / 16. + .5
		if not Rect2(.08,.085,.84,.8).has_point(uv) or wall.intersect_segment(eye, face):
			errors["人物被墙面遮挡或出框"] = [f, uv]
		var width: float = rig.radius * tan(deg_to_rad(rig.lens.fov * .5)) * 16. / 9.
		for x in [-.8, 0., .8]:
			for y in [-.7, 0., .7]:
				var end: Vector3 = rig.anchor + width * (rig.lens.global_basis.x * x + rig.lens.global_basis.y * y / 2.18)
				var hit := wall.intersect_segment(eye, end)
				if hit and hit.position.distance_to(eye) < .35:
					errors["前景遮挡"] = [f, hit.position]
		if f >= 226 and f <= 265:
			var shoe: Vector3 = sample[2].origin - Vector3.UP * .096
			var lower: float = rig.lens.unproject_position(shoe).y / 1440.
			if (lower - .5) * 2.18 * 9. / 16. + .5 > 1.:
				errors["过门裁脚"] = f
		if f >= 196 and f <= 267:
			# 每个衣装顶点按实际骨骼权重转到世界坐标。另查封套四角，避免只测人物根。
			var skin: Array[Transform3D] = []
			for j in body.skin.get_bind_count():
				var bone := body.skin.get_bind_bone(j)
				skin.append(sk.global_transform * sk.get_bone_global_pose(bone) * body.skin.get_bind_pose(j))
			var vertices: PackedVector3Array = attire[Mesh.ARRAY_VERTEX]
			var weights: PackedFloat32Array = attire[Mesh.ARRAY_WEIGHTS]
			var joints: PackedInt32Array = attire[Mesh.ARRAY_BONES]
			for k in vertices.size():
				var point := Vector3.ZERO
				for b in range(k*4, k*4+4):
					if weights[b] > 0.:
						point += (skin[joints[b]] * vertices[k]) * weights[b]
				if absf(point.z - 28.) < .141:
					min_gap = minf(min_gap, opening - absf(point.x - 21.))
			for x in [-1.625,1.625]:
				for z in [-1.625,1.625]:
					var corner: Vector3 = packet * Vector3(x,.08,z)
					if absf(corner.z - 28.) < .21:
						min_gap = minf(min_gap, opening - absf(corner.x - 21.))
	if min_gap < .01 or not is_finite(min_gap) or min_paper < .004:
		errors["穿门或手穿纸面"] = [min_gap, min_paper]
	if openings.front() > .001 or openings.back() > .001 or contact < 48:
		errors["门扇起止"] = [openings.front(), openings.back(), contact]
	for f in range(count - 1,-1,-1):
		var again := _sample(f)
		if not is_equal_approx(door.state[1] * (door.half + .014), openings[f]):
			errors["倒放开度不同"] = f
		for i in again.size():
			if not again[i].is_equal_approx(records[f][i]):
				errors["倒放姿态不同"] = [f,i]
	scene.conceal()
	stage.materials.update(base, .8, false)
	if scene._packet.visible or door.state[1] > .001 or not base.poses.is_empty():
		errors["没有还原"] = true
	print("费恩回房双向各 ",count," 帧，门扇移动 ",contact," 帧，手到把手最大距离 ",max_grip,
		" 米，最小过门净距 ",min_gap," 米，手到纸面最小距离 ",min_paper," 米，异常 ",errors)
	quit(int(not errors.is_empty()))
