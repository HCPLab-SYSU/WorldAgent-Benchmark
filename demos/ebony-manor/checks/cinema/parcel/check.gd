extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/parcel/check.gd
const Estate = preload("res://manor/estate.gd")
const Rig = preload("res://camera/lens.gd")
const Eyes = preload("res://actors/attention.gd")
const Cast = preload("res://actors/cast.gd")
const Photography = preload("res://cinema/photography.gd")
const Acting = preload("res://cinema/performance.gd")
const Parcel = preload("res://cinema/episodes/parcel.gd")
var parcel := Parcel.new()
var stage := Estate.new()
var cast := Cast.new()
var film := Photography.new()
var story = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
var rig
var errors := {}


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var view := SubViewport.new()
	view.size = Vector2i(2560,1440)
	root.add_child(view)
	view.add_child(stage)
	stage.begin()
	view.add_child(parcel)
	view.add_child(cast)
	for id in story.scenes[8].actors:
		cast.add_actor(id)
	rig = Rig.new(view,stage)
	film.rig = rig
	film.acting = Acting.new(cast)
	var previous := {}
	for i in range(96,103):
		film._previous[i] = previous
		if not story.cuts[i].speaker.is_empty():
			previous = story.cuts[i]
	await process_frame

	var poses := {}
	var closest := INF
	var low := INF
	for i in range(96,103):
		if i == 97:
			parcel.present(rig,cast,story.scenes[8],story.cuts[i],i,story.cuts[i].start/30.)
			if parcel._packet.is_visible_in_tree() or story.cuts[i].shot != "prop:packet":
				errors["交接特写串镜"] = i
			continue
		var sk: Skeleton3D = cast.drivers.butler._sk if i == 96 else cast.gait._sk
		var bone := sk.find_bone("ElbowL" if i == 96 else "LCuff")
		var anchor := Transform3D.IDENTITY
		for f in int(story.cuts[i].duration):
			var pose := _sample(i,f)
			poses[Vector2i(i,f)] = pose
			# 还原绑定空间，两端都必须随手走，整段不滑移。
			var hand := sk.global_transform * sk.get_bone_global_pose(bone) * sk.get_bone_global_rest(bone).affine_inverse()
			var local := hand.affine_inverse() * pose
			if f == 0:
				anchor = local
				if i in [96,98]:
					_grip(sk,anchor)
			elif not local.is_equal_approx(anchor):
				errors["封套离手"] = [i,f]
			if not is_equal_approx(pose.basis.x.length(),.1):
				errors["封套尺寸变化"] = [i,f]
			var rect := Rect2()
			for x in [-1.625,1.625]:
				for z in [-1.625,1.625]:
					var point := pose * Vector3(x,.073,z)
					var uv: Vector2 = rig.lens.unproject_position(point) / Vector2(2560.,1440.)
					rect = Rect2(uv,Vector2.ZERO) if x < 0. and z < 0. else rect.expand(uv)
			low = minf(low,rect.size.y)
			for id in story.scenes[8].actors:
				var eye: Vector3 = cast.nodes[id].global_position + Vector3.UP * Eyes.EYES[id].x
				var face: Vector2 = rig.lens.unproject_position(eye) / Vector2(2560.,1440.)
				var gap := face - face.clamp(rect.position,rect.end)
				closest = minf(closest,Vector2(gap.x * 16./9.,gap.y).length())
			var camera: Vector3 = rig.lens.global_position
			if pose.basis.y.normalized().dot(pose.origin.direction_to(camera)) < .33 and (i != 96 or f > 45):
				errors["封口背向观众"] = [i,f]
	if poses[Vector2i(96,81)].origin.y - poses[Vector2i(96,32)].origin.y < .105 or \
			poses[Vector2i(98,34)].origin.y - poses[Vector2i(100,96)].origin.y < .18:
		errors["没有递出或收回"] = true
	if closest < .09 or low < .1:
		errors["封套遮脸或太小"] = [closest,low]
	var labels := parcel._packet.find_children("*","Label3D",true,false)
	if labels.size() != 1 or labels[0].text != "XIII" or not parcel._packet.has_node("Clock/Shard"):
		errors["撕裂蜡封或编号错误"] = true
	var keys := poses.keys()
	keys.reverse()
	for key in keys:
		if not _sample(key.x,key.y).is_equal_approx(poses[key]):
			errors["倒放不一致"] = key
	parcel.conceal()
	if parcel._packet.is_visible_in_tree():
		errors["离场未收起封套"] = true
	film.carry.reset()
	print("递交唱片套双向各 ",poses.size()," 帧，最小画高 ",snappedf(low,.001),
		" 距眼高参考点最近画高 ",snappedf(closest,.001),"，异常 ",errors)
	quit(int(not errors.is_empty()))


func _grip(sk: Skeleton3D, offset: Transform3D):
	var body: MeshInstance3D = sk.find_child("Tailoring",true,false)
	var mesh := body.mesh.surface_get_arrays(1)
	var glove: PackedVector3Array = mesh[Mesh.ARRAY_VERTEX]
	var back := INF
	var front := INF
	var inverse := offset.affine_inverse()
	for v in glove.size():
		var p := inverse * glove[v]
		if absf(p.x) > 1.625 or absf(p.z) > 1.625:
			continue
		if p.y <= 0.:
			back = minf(back, -p.y * .1)
		elif p.y >= .042:
			front = minf(front,(p.y - .042) * .1)
		else:
			errors["手指穿过硬纸"] = v
	if maxf(back,front) > .001:
		errors["手指没有夹紧封套"] = [back,front]
	print("纸面两侧间隙 ",snappedf(back * 1000.,.01),"、",snappedf(front * 1000.,.01)," 毫米")


func _sample(index: int, f: int) -> Transform3D:
	var cut: Dictionary = story.cuts[index]
	var scene: Dictionary = story.scenes[cut.scene]
	var seconds: float = (cut.start + f) / 30.
	film._people(cast, scene, cut, index, seconds, f/30., cut.duration/30., f/cut.duration)
	film.carry.update(cast, scene, cut, seconds)
	var sk: Skeleton3D = cast.gait._sk
	var grip := sk.get_bone_global_pose(cast.gait._r_forearm)
	var case := sk.get_bone_global_pose(cast.gait._case)
	parcel.present(rig,cast,scene,cut,index,seconds)
	rig.apply()
	if not parcel._packet.is_visible_in_tree() or grip != sk.get_bone_global_pose(cast.gait._r_forearm) \
			or case != sk.get_bone_global_pose(cast.gait._case):
		errors["封套不可见或提箱手受影响"] = [index,f]
	return parcel._packet.global_transform
