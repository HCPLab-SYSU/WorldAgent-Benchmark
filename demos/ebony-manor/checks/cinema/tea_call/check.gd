extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/tea_call/check.gd
const Estate = preload("res://manor/estate.gd")
const Rig = preload("res://camera/lens.gd")
const Cast = preload("res://actors/cast.gd")
const Acting = preload("res://cinema/performance.gd")
const Tea = preload("res://cinema/episodes/tea_call.gd")
var stage := Estate.new()
var cast := Cast.new()
var acting := Acting.new(cast)
var rig
var story = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
var wall: TriangleMesh
var errors := {}


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var viewport := SubViewport.new()
	viewport.size = Vector2i(2560, 1440)
	root.add_child(viewport)
	viewport.add_child(stage)
	viewport.add_child(cast)
	cast.add_actor("butler")
	stage.begin()
	for block in stage.record.assets:
		if block.id == "west":
			stage.install(block)
	var faces := PackedVector3Array()
	for node in stage.sections.west.find_children("*", "MeshInstance3D", true, false):
		faces.append_array(node.global_transform * node.mesh.get_faces())
	wall = TriangleMesh.new()
	wall.create_from_faces(faces)
	rig = Rig.new(viewport, stage)
	await process_frame
	var sk: Skeleton3D = cast.drivers.butler._sk
	var boot: MeshInstance3D = cast.nodes.butler.find_child("Tailoring", true, false)
	var mesh := boot.mesh.surface_get_arrays(0)
	var heel := PackedVector3Array()
	for i in mesh[Mesh.ARRAY_VERTEX].size():
		var point: Vector3 = mesh[Mesh.ARRAY_VERTEX][i]
		if point.y < .17 and point.x > .2 and mesh[Mesh.ARRAY_WEIGHTS][4*i] > .999:
			if boot.skin.get_bind_bone(mesh[Mesh.ARRAY_BONES][4*i]) == sk.find_bone("ShoeL"):
				heel.append(point)
	var count := 0
	var strikes := 0
	var closest := INF
	var max_gap := 0.
	var poses := {}
	var settled := {}
	var replay := {}
	var reply_pose := []
	var west: Array = story.spaces.filter(func(s): return s.before == 10)
	if west.size() != 1 or west[0].space != "westpass" or west[0].start + west[0].duration != story.cuts[10].start:
		errors["西廊空镜未接敲门"] = true
	for i in [10, 11, 12, 13, 383, 384]:
		if story.cuts[i].start + story.cuts[i].duration != story.cuts[i + 1].start:
			errors["敲击、茶杯和回答之间不应插镜"] = i
	for index in [10, 12, 13, 57, 383]:
		var cut: Dictionary = story.cuts[index]
		if index == 10 and (cut.duration != 108 or cut.offset != 42):
			errors["首场敲门时长或声轨起点"] = [cut.duration, cut.offset]
		if index == 12 and (cut.id != "01_001" or not cut.record):
			errors["隔门回答"] = cut.id
		var support := Vector3.INF
		var touching := false
		var contacts := 0
		var frames: Array = range(int(cut.duration))
		if cut.foley == "knock":
			for onset in [.04, .32, .96]:
				frames.append(cut.offset + onset * 30.)
		for f in frames:
			var seconds: float = (cut.start + f) / 30.
			var pose := _sample(index, seconds)
			if f is int:
				count += 1
				poses[seconds] = [index, pose]
			var eye: Vector3 = rig.lens.global_position
			var right: Transform3D = pose[1]
			var left: Transform3D = pose[2]
			var chest: Transform3D = pose[3]
			var head: Transform3D = pose[4]
			if index == 12:
				if reply_pose.is_empty():
					reply_pose = pose
				for i in [1, 2, 3, 5, 7]:
					if not pose[i].is_equal_approx(reply_pose[i]):
						errors["听门时移动脚或托盘"] = [f, i]
			if index == 13:
				if f == 0 and not chest.is_equal_approx(reply_pose[3]):
					errors["转身前肩线跳变"] = f
				if f == cut.duration - 1 and (chest.origin.z > -1.9 or chest.basis.z.normalized().dot(Vector3.FORWARD) < .99):
					errors["未沿西廊转身离开"] = f
			if chest.basis.y.normalized().dot(Vector3.UP) < .99999:
				errors["茶盘倾斜"] = [index, f]
			if not stage.directory.west.rect.grow(-.185).has_point(Vector2(eye.x,eye.z)):
				errors["机位越界"] = [index, f]
			var face := head.origin + Vector3.UP * .154
			if index == 12:
				var normal := head.basis.orthonormalized() * Vector3(.192,-.101,1.).normalized()
				var angle := rad_to_deg(normal.angle_to(face.direction_to(eye)))
				if (f == 30 and (angle < 68. or angle > 90.)) or (f == 73 and angle > 45.):
					errors["侧耳或垂眼"] = [f, angle]
			var target := left.origin if index in [57, 383] else face
			var uv: Vector2 = rig.lens.unproject_position(target) / Vector2(2560., 1440.)
			uv.y = (uv.y - .5) * 2.18 * 9. / 16. + .5
			if not Rect2(.08,.07,.84,.86).has_point(uv) or wall.intersect_segment(eye, target):
				errors["主体遮挡或出框"] = [index, f, uv]
			if cut.foley != "knock":
				continue
			var beat: float = (f - cut.offset) / 30.
			if beat >= 1.6:
				if not settled.has(index):
					settled[index] = pose
				for i in [3, 5, 7]:
					if not pose[i].is_equal_approx(settled[index][i]):
						errors["收脚后手或茶盘漂移"] = [index, f, i]
			if f is int and beat >= -.39 and beat <= 1.58:
				var relative: int = f - int(cut.offset)
				if index == 10:
					replay[relative] = pose
				else:
					for i in [1, 2, 3, 5, 6, 7]:
						if not pose[i].is_equal_approx(replay[relative][i]):
							errors["重演与首场动作错位"] = [index, f, i]
			if beat < -.4 or beat > 1.58:
				continue
			if support.is_finite() and support.distance_to(right.origin) > .0005:
				errors["支撑脚滑动"] = [index, f, right.origin - support]
			support = right.origin
			var point := Vector3.INF
			for p in left * sk.get_bone_global_rest(sk.find_bone("ShoeL")).affine_inverse() * heel:
				if p.x < point.x:
					point = p
			var hit := wall.intersect_segment(point + Vector3.RIGHT * .22, point + Vector3.LEFT * .6)
			if hit.is_empty():
				errors["未找到门板"] = [index, f, point]
				continue
			var gap: float = point.x - hit.position.x
			closest = minf(closest, gap)
			if gap < -.001:
				errors["鞋跟穿门"] = [index, f, gap]
			if f is int:
				if not touching and gap < .005:
					contacts += 1
				touching = gap < .005
			if f is float:
				max_gap = maxf(max_gap, absf(gap))
				strikes += 1
				if absf(gap) > .002 or absf(hit.position.x + 9.411) > .001:
					errors["拟音落点"] = [index, f, point, gap]
		if cut.foley == "knock" and contacts != 3:
			errors["落点之间未收脚"] = [index, contacts]
	# 按反向跳时重采样全部镜头，排除姿态、机位或 IK 累加。
	var keys := poses.keys()
	keys.reverse()
	for time in keys:
		var entry: Array = poses[time]
		var again := _sample(entry[0], time)
		for i in again.size():
			if not again[i].is_equal_approx(entry[1][i]):
				errors["跳时不一致"] = [entry[0], time, i]
	if strikes != 9 or settled.size() != 3 or Tea.compose(rig, cast, acting, {}, story.cuts[11], 11, story.cuts[11].start / 30.):
		errors["敲门次数或茶具插镜"] = strikes
	print("西廊正反采样各 ", count, " 帧，叩门 ", strikes, " 次，命中最大间距 ", max_gap, " 米，最小净距 ", closest, " 米，异常 ", errors)
	quit(int(not errors.is_empty()))


func _sample(index: int, seconds: float) -> Array:
	var cut: Dictionary = story.cuts[index]
	if not Tea.compose(rig, cast, acting, story.scenes[cut.scene], cut, index, seconds):
		errors["镜头未接管"] = index
	rig.apply()
	var sk: Skeleton3D = cast.drivers.butler._sk
	var pose := [rig.lens.global_transform]
	for bone in ["ShoeR", "ShoeL", "Chest", "Neck", "ElbowL", "KneeL", "ElbowR"]:
		pose.append(sk.global_transform * sk.get_bone_global_pose(sk.find_bone(bone)))
	return pose
