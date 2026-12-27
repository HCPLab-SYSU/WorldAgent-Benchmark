extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/reading/check.gd
const Estate = preload("res://manor/estate.gd")
const Rig = preload("res://camera/lens.gd")
const Cast = preload("res://actors/cast.gd")
const Photography = preload("res://cinema/photography.gd")
const Acting = preload("res://cinema/performance.gd")
const Reading = preload("res://cinema/episodes/reading.gd")
var reading := Reading.new()
var stage := Estate.new()
var cast := Cast.new()
var film := Photography.new()
var story = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
var sk: Skeleton3D
var rig
var errors := {}


func _initialize() -> void:
	call_deferred("_run")


func _people(index: int, f: int) -> float:
	var cut: Dictionary = story.cuts[index]
	var seconds: float = (cut.start + f) / 30.
	film._people(cast, story.scenes[cut.scene], cut, index, seconds, f/30., cut.duration/30., f/cut.duration)
	return seconds


func _run() -> void:
	var view := SubViewport.new()
	view.size = Vector2i(2560,1440)
	root.add_child(view)
	view.add_child(stage)
	stage.begin()
	view.add_child(reading)
	view.add_child(cast)
	var start: int = story.scenes[30].start
	if start != 50755 or start != story.cuts[352].start:
		errors["第八章入口应为宣读场首帧"] = start
	# 抬手、插镜和继续宣读不能被独立空镜打断。
	for i in range(352, 372):
		if story.cuts[i].start != start or story.cuts[i].scene != 30:
			errors["宣读中断"] = i
		start += int(story.cuts[i].duration)
	if start != story.cuts[372].start:
		errors["宣读未接供述"] = start
	var actors: Array = story.scenes[30].actors
	if story.scenes[30].key != "letter" or actors != ["detective", "pianist", "writer"]:
		errors["宣读只应有罗伊、艾琳和科尔"] = actors
	for id in actors + ["butler"]:
		cast.add_actor(id)
	sk = cast.gait._sk
	rig = Rig.new(view,stage)
	film.rig = rig
	film.acting = Acting.new(cast)
	var previous := {}
	for i in range(353,372):
		var cut: Dictionary = story.cuts[i]
		if cut.scene != 30 or (cut.speaker != "" and cut.speaker not in actors) or (cut.peer != "" and cut.peer not in actors):
			errors["假信场次或对话人物不符"] = i
		film._previous[i] = previous
		if not story.cuts[i].speaker.is_empty():
			previous = story.cuts[i]
	await process_frame
	for block in stage.record.assets:
		if block.id == "hall":
			stage.install(block)
	var faces := PackedVector3Array()
	for m in stage.sections.hall.find_children("*","MeshInstance3D",true,false):
		faces.append_array(m.global_transform * m.mesh.get_faces())
	var shell := TriangleMesh.new()
	shell.create_from_faces(faces)
	var saved := {}
	var tight := INF
	var small := INF
	for i in range(353,372):
		if i == 367:
			reading.conceal()
			if reading._packet.is_visible_in_tree():
				errors["菜单插镜残留封套"] = i
			continue
		for f in int(story.cuts[i].duration):
			var sample := _sample(i,f)
			saved[Vector2i(i,f)] = sample
			var packet: Transform3D = sample[0]
			var chest := (sk.global_transform * sk.get_bone_global_pose(cast.gait._spine)).affine_inverse()
			var eye: Vector3 = rig.lens.global_position
			var rect := Rect2()
			for x in [-1.625,1.625]:
				for z in [-1.625,1.625]:
					var point := packet * Vector3(x,.073,z)
					tight = minf(tight, (chest * point).z)
					if i == 355:
						var uv: Vector2 = rig.lens.unproject_position(point) / Vector2(2560.,1440.)
						uv.y = (uv.y - .5) * 2.18 * 9. / 16. + .5
						rect = Rect2(uv,Vector2.ZERO) if x < 0. and z < 0. else rect.expand(uv)
						if not Rect2(.06,.073,.88,.854).has_point(uv) or shell.intersect_segment(eye, point):
							errors["特写受遮挡或裁边"] = [f,uv]
			if i == 355:
				small = minf(small,rect.size.y)
				if packet.basis.y.normalized().dot(packet.origin.direction_to(eye)) < .85:
					errors["封口背离观众"] = f
	if tight < .22 or small < .6:
		errors["纸面贴身或特写过小"] = [tight,small]
	var body: MeshInstance3D = sk.find_child("Tailoring",true,false)
	var mesh := body.mesh.surface_get_arrays(1)
	var glove: PackedVector3Array = mesh[Mesh.ARRAY_VERTEX]
	var thumb := INF
	var forefinger := INF
	var inverse := reading._offset.affine_inverse()
	for v in glove.size():
		var p := inverse * glove[v]
		if absf(p.x) > 1.625 or absf(p.z) > 1.625:
			continue
		if body.skin.get_bind_bone(mesh[Mesh.ARRAY_BONES][v*4]) != cast.gait._l_forearm:
			errors["夹纸处的手套绑定错误"] = v
		if p.y <= 0.:
			thumb = minf(thumb, -p.y * .1)
		elif p.y >= .042:
			forefinger = minf(forefinger,(p.y - .042) * .1)
		else:
			errors["手指穿过硬纸"] = v
	if maxf(thumb,forefinger) > .001 or reading._packet.has_node("Seal") or reading._packet.has_node("Dinner"):
		errors["没有夹紧或误展示封印或内页"] = [thumb,forefinger]
	var keys := saved.keys()
	keys.reverse()
	for key in keys:
		var pose := _sample(key.x,key.y)
		for n in pose.size():
			if not pose[n].is_equal_approx(saved[key][n]):
				errors["倒放不一致"] = [key,n]
	reading.conceal()
	if reading.visible:
		errors["道具未隐藏"] = true
	print("大厅宣读双向各 ",saved.size()," 帧，封套最小画高 ",snappedf(small,.001),
		" 指尖间隙 ",snappedf(thumb * 1000.,.01),"、",snappedf(forefinger * 1000.,.01)," 毫米，异常 ",errors)
	quit(int(not errors.is_empty()))


func _sample(index: int, f: int) -> Array:
	var t := _people(index,f)
	for id in cast.nodes:
		if cast.nodes[id].visible != (id in ["detective","pianist","writer"]):
			errors["宣读人物出入错误"] = [id,index,f]
	var grip := sk.get_bone_global_pose(cast.gait._r_forearm)
	var case := sk.get_bone_global_pose(cast.gait._case)
	reading.present(rig,cast,story.scenes[30],story.cuts[index],index,t)
	rig.apply()
	if not reading._packet.is_visible_in_tree() or grip != sk.get_bone_global_pose(cast.gait._r_forearm) \
			or case != sk.get_bone_global_pose(cast.gait._case):
		errors["封套不可见或提箱手受影响"] = [index,f]
	return [reading._packet.global_transform,rig.lens.global_transform,sk.get_bone_global_pose(cast.gait._head)]
