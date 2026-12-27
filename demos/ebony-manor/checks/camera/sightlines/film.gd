extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/camera/sightlines/film.gd
## 检测全知放映人物的头胸视线。房间用实际三角面，其他演员用骨骼间的胶囊近似。
## 这项几何检查不估算整个人的可见像素比例，后者见 checks/sightlines.gd。
const Operator = preload("res://camera/lens.gd")
const Director = preload("res://camera/director.gd")
const Timeline = preload("res://world/timeline.gd")
const Cast = preload("res://actors/cast.gd")
const Reconstruction = preload("res://cinema/reconstruction.gd")
const SAMPLES := 96
const ENSEMBLE = {
	"approach": ["detective"], "attack": ["detective"], "death": ["writer"],
	"hall": ["detective", "writer"], "blackout": ["detective", "writer"],
	"kitchen": ["cook", "maid"], "dinner": ["old_lady"], "desk": ["writer"]
}
var stage = Operator.Level.new()
var rig
var recording = Timeline.new()
var cast = Cast.new()
var acting = Reconstruction.new()
var director = Director.new()
var meshes := {}
var triangles := {}
var bodies := {}
var failures := 0
var rays := 0


func _initialize():
	call_deferred("_run")


func _prepare():
	root.add_child(stage)
	stage.begin(recording.event_time("lights_off"))
	for block in stage.record.assets:
		stage.install(block)
	# 委托模型替换掉的占位网格要等到这一帧结束才释放。
	await process_frame
	root.add_child(cast)
	cast.cues(recording.events)
	for id in recording.order:
		cast.add_actor(id)
	rig = Operator.new(root, stage)
	rig.mode = "film"
	for room in stage.sections:
		meshes[room] = []
		for node in stage.sections[room].find_children("*", "MeshInstance3D", true, false):
			# 窗景是与墙面重合的贴层，剖切侧由顶点着色器折叠。只测它对应的实体墙。
			if node.mesh and node.name != "WindowRecesses":
				meshes[room].append(node)


func _compose(hour: float):
	director.select(hour * 3600.)
	var frame = recording.at(hour * 3600.)
	director.compose(rig, frame)
	stage.reveal(rig.lens, frame, rig.apply())
	cast.frame_at(frame, stage.present, stage.occupants(frame), false)
	acting.apply(cast, frame, frame.time)
	bodies.clear()
	for id in cast.nodes:
		if not cast.nodes[id].visible:
			continue
		var pose = cast.attention[id]
		var sk: Skeleton3D = pose._sk
		var neck := sk.global_transform * sk.get_bone_global_pose(pose._neck)
		var chest := sk.global_transform * sk.get_bone_global_pose(pose._chest)
		var hip := sk.global_transform * sk.get_bone_global_pose(sk.find_bone("Pelvis"))
		bodies[id] = [neck.origin + neck.basis.y.normalized() * .143,
			chest.origin.lerp(neck.origin, .5), hip.origin]


func _obstacle(node: MeshInstance3D, start: Vector3, point: Vector3) -> bool:
	var mesh := node.mesh
	if not triangles.has(mesh):
		var surface := TriangleMesh.new()
		if not surface.create_from_faces(mesh.get_faces()):
			return false
		triangles[mesh] = surface
	var hit: Dictionary = triangles[mesh].intersect_segment(node.to_local(start), node.to_local(point))
	if hit.is_empty():
		return false
	var at := node.to_global(hit.position)
	var mat := node.get_active_material(0) as ShaderMaterial
	if not mat or mat.shader != stage.materials._shader:
		return true
	# 与 finish.gdshader 一致，门板向左右平移，按这一帧的开度检查门缝。
	if node.name.begins_with("door"):
		var center: Vector3 = mat.get_shader_parameter("door_center")
		var door = stage.materials._doors[center.snapped(Vector3.ONE * .001)]
		var offset := Vector2(at.x - center.x, at.z - center.z)
		if absf(offset.dot(door.axis)) < door.state[1] * (door.half + .014):
			return false
	# 跟拍时镜头前的陈设会局部淡出，忽略可见度低于约一半的采样点。
	if stage.materials._tracking and at.y > .11:
		var rel: Vector3 = rig.lens.global_basis.inverse() * (at - rig.anchor)
		var height := maxf(0., absf(rel.y) - .601 * cos(rig.tilt))
		if rel.z > .348 and Vector2(rel.x, height).length() < .65:
			return false
	return true


func _blocked(id: String, point: Vector3) -> String:
	rays += 1
	var lens: Camera3D = rig.lens
	var p := lens.to_local(point)
	var ortho := lens.projection == Camera3D.PROJECTION_ORTHOGONAL
	var half := lens.size * .5 if ortho else -p.z * tan(deg_to_rad(lens.fov) * .5)
	if -p.z < lens.near or -p.z > lens.far or absf(p.x) > half * 16. / 9. or absf(p.y) > half:
		return "画幅外"
	var start := lens.to_global(Vector3(p.x, p.y, -lens.near) if ortho else p * (lens.near / -p.z))
	for other in bodies:
		if other == id:
			continue
		var body = bodies[other]
		for i in 2:
			var pair := Geometry3D.get_closest_points_between_segments(start, point, body[i], body[i + 1])
			if pair[0].distance_to(pair[1]) < [.119, .162][i]:
				return other
	for room in meshes:
		if not stage.sections[room].visible:
			continue
		for node: MeshInstance3D in meshes[room]:
			if not node.is_visible_in_tree():
				continue
			var box := node.global_transform * node.get_aabb()
			if box.intersects_segment(start, point) != null and _obstacle(node, start, point):
				return room + "/" + str(node.name)
	return ""


func _sample(hour: float):
	_compose(hour)
	var key: String = director.REELS[director.index][3]
	var people: Array = ENSEMBLE.get(key, []).duplicate()
	if director.focus():
		people.append(director.focus())
	if key == "doorway" and hour >= 88.8:
		people.append("merchant")
	if key == "return" and hour >= 98.:
		people.append("detective")
	if key == "dinner" and hour < 7.1:
		people.append("merchant")
	if key == "dinner" and hour >= 50.34 and hour < 52.15:
		people.append_array(["cook", "pianist"])
	if key == "study" and hour >= 66.27 and hour < 68.11:
		people.append_array(["writer", "butler"])
	for id in people:
		# 倒地后还要看到腰部。行走时允许与前景人物短暂擦身。
		for i in (3 if id == "host" or key in ["death", "escape", "gate"] else 2):
			var obstacle := _blocked(id, bodies[id][i]) if bodies.has(id) else "未显示"
			if obstacle:
				failures += 1
				if failures < 15:
					printerr("FAIL ", hour, " ", key, " ", id, " ", ["头", "胸", "腰"][i], " ", obstacle)


func _run():
	await _prepare()
	for shot in director.REELS:
		for i in SAMPLES:
			_sample(lerpf(shot[0], shot[1], float(i) / SAMPLES))
	for hour in [29.14, 59.115, 79.41, 80., 88.9999, 89., 89.055, 98., 154. - 1. / 3600.]:
		_sample(hour)
	_compose(154.)
	if bodies.has("writer"):
		failures += 1
		printerr("FAIL 作家在终幕未离场")
	print("EBONY_SIGHTLINES shots=", director.REELS.size(), " rays=", rays, " failures=", failures)
	quit(int(failures > 0))
