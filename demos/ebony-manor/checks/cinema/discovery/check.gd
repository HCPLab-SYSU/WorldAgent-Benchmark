extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/discovery/check.gd
const Cast = preload("res://actors/cast.gd")
const Acting = preload("res://cinema/performance.gd")
const Operator = preload("res://camera/lens.gd")
const Discovery = preload("res://cinema/episodes/discovery.gd")
const Timeline = preload("res://world/timeline.gd")
const Walk = preload("res://explore/promenade.gd")
var cast := Cast.new()
var play := Acting.new(cast)
var shot := Discovery.new()
var rig: Operator
var film: Dictionary
var issues := {}
var ground: Walk.Field
var frames := 0
var _skin := TriangleMesh.new()
var _fingers := PackedVector3Array()
var _bind: Transform3D
var _nearest := INF
var _farthest := 0.


func _initialize():
	_run.call_deferred()


func _check(ok: bool, what: String):
	if not ok:
		issues[what] = true


func _sample(index: int, f: float) -> bool:
	var cut: Dictionary = film.cuts[index]
	var ok := shot.compose(rig, cast, play, film.scenes[cut.scene], cut, index, (cut.start + f) / 30.)
	if ok:
		rig.apply()
	return ok


func _pose(id: String) -> Array:
	var sk: Skeleton3D = cast.drivers[id]._sk
	var result := [sk.global_transform]
	for i in sk.get_bone_count():
		result.append(sk.get_bone_global_pose(i))
	return result


func _joint(id: String, bone: String, offset := Vector3.ZERO) -> Vector3:
	var sk: Skeleton3D = cast.drivers[id]._sk
	return sk.global_transform * sk.get_bone_global_pose(sk.find_bone(bone)) * offset


func _frame(at: Vector3) -> Vector2:
	var uv := rig.lens.unproject_position(at) / root.get_visible_rect().size
	_check(not rig.lens.is_position_behind(at) and uv.x > .036 and uv.x < .964 and uv.y > .09 and uv.y < .91,
		"出画 " + str(uv.snapped(Vector2.ONE * .01)))
	return uv


func _fabric(body: MeshInstance3D) -> void:
	var outer := body.get_active_material(0) as ShaderMaterial
	var last := body.mesh.get_surface_count() - 1
	var linen := body.get_active_material(last) as ShaderMaterial
	_check(linen and outer and linen.shader == outer.shader and linen.get_shader_parameter("cut_positions")
		and linen.get_shader_parameter("fibers") == outer.get_shader_parameter("fibers"), "袖筒没有共用布纹")
	var layers := {}
	for n in [1, last]:
		var data := body.mesh.surface_get_arrays(n)
		var points: PackedVector3Array = data[Mesh.ARRAY_VERTEX]
		var faces := PackedVector3Array()
		for i in data[Mesh.ARRAY_INDEX]:
			faces.append(points[i])
		var layer := TriangleMesh.new()
		layer.create_from_faces(faces)
		layers[n] = layer
	# 听诊器胸件和领针不应被新衣襟盖住。沿领口向下检查衬衫、外套和裤腰的交接。
	for p in [Vector3(-.121, 1.304, .17), Vector3(-.003, 1.341, .183)]:
		var obstruction: Dictionary = layers[last].intersect_segment(p, p + Vector3.BACK * .15)
		_check(obstruction.is_empty(), "配饰陷入衣襟")
	var probes := 0
	for h in range(945, 1465, 5):
		for x in range(-160, 161, 5):
			if h > 1235 and abs(x) < 80:
				continue
			var ray := Vector3(x, h, 320) * .001
			var hit: Dictionary = layers[last].intersect_segment(ray, ray + Vector3.FORWARD * .35)
			if hit.is_empty() and h > 1205:
				hit = layers[1].intersect_segment(ray, ray + Vector3.FORWARD * .35)
			_check(not hit.is_empty(), "衣襟透底")
			if abs(x) < 45 and h >= 990 and h <= 1170:
				_check(hit and hit.position.z > .205, "裤腰穿过衬衫")
			probes += 1
	print("衣襟网格覆盖 %d 点" % probes)


func _contact(body: MeshInstance3D, f: int, duration: int) -> void:
	var sk: Skeleton3D = cast.drivers.doctor._sk
	var elbow := sk.find_bone("ElbowR")
	if f == 0:
		_fabric(body)
		# 以仰卧后真实颈部三角面为准，直接检测原医生右手的指尖顶点。
		var host: Skeleton3D = cast.drivers.host._sk
		var neck := host.find_bone("Neck")
		var head := host.find_child("Portrait", true, false) as MeshInstance3D
		var world := host.global_transform * host.get_bone_global_pose(neck) * host.get_bone_global_rest(neck).affine_inverse()
		var data := head.mesh.surface_get_arrays(0)
		var points: PackedVector3Array = world * data[Mesh.ARRAY_VERTEX]
		var triangles := PackedVector3Array()
		for i in data[Mesh.ARRAY_INDEX]:
			triangles.append(points[i])
		_skin.create_from_faces(triangles)
		_bind = sk.get_bone_global_rest(elbow).affine_inverse()
		var hand := body.mesh.surface_get_arrays(6)
		for i in hand[Mesh.ARRAY_VERTEX].size():
			var p: Vector3 = hand[Mesh.ARRAY_VERTEX][i]
			if p.y < .76 and body.skin.get_bind_bone(hand[Mesh.ARRAY_BONES][i * 4]) == elbow:
				_fingers.append(p)
	var xf := sk.global_transform * sk.get_bone_global_pose(elbow) * _bind
	var near := INF
	for p in xf * _fingers:
		var hit := _skin.intersect_segment(Vector3(p.x, .45, p.z), Vector3(p.x, .02, p.z))
		if hit:
			near = minf(near, p.y - hit.position.y)
	# 触颈与松手动作以切镜为零点。切镜前 30 帧仍贴颈，前 8 帧已松手。
	if f <= duration - 30:
		_nearest = minf(_nearest, near)
		_farthest = maxf(_farthest, near)
		_check(near > -.001 and near < .004, "手指未贴合颈侧")
	if f >= duration - 8:
		_check(near > .06, "起身前没有松手")


func _run():
	root.content_scale_size = Vector2i(1600, 900)
	root.add_child(cast)
	root.add_child(shot)
	rig = Operator.new(root, null)
	for id in ["host", "doctor", "merchant", "writer", "detective"]:
		cast.add_actor(id)
	var body := cast.nodes.doctor.find_child("Tailoring", true, false) as MeshInstance3D
	var original := body.mesh
	var textile := body.get_active_material(0)
	var timeline := Timeline.new()
	var file := FileAccess.open(Walk.DATA, FileAccess.READ)
	ground = Walk.Field.new(file)
	file.close()
	film = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	var refs := {}
	var feet := {}
	var edge := []
	var rise := 0.
	var initial := 0.
	var exam := int(film.scenes[1].index)
	_check(film.scenes[1].key == "news" and film.cuts[exam].shot == "view:study"
		and film.cuts[exam + 1].shot == "view:study" and film.cuts[exam].duration > 30, "书房检查时段")
	for index in [exam, exam + 1, 245]:
		var merchant: bool = index == 245
		var id := "merchant" if merchant else "host"
		var cut: Dictionary = film.cuts[index]
		var place: Dictionary = timeline.at(film.scenes[cut.scene].time).poses[id]
		_check(place.status == "dead", id + " 时间错误")
		for f in range(int(cut.duration) + 1):
			_check(_sample(index, f), "未接管镜头")
			frames += 1
			var actor: Node3D = cast.nodes[id]
			_check(actor.position.is_equal_approx(Vector3(place.x, .018, place.z)) and is_equal_approx(actor.rotation.y, place.yaw), id + " 位置偏差")
			_check(rig.room == ("merchant" if merchant else "study"), "房间")
			var camera := rig.lens.position
			_check(ground.sample(Vector2(camera.x, camera.z)) > .16, "摄影机碰布景")
			for role in cast.nodes:
				_check(cast.nodes[role].visible == (role == id or (role == "doctor" and not merchant)), "意外演员 " + role)
			if not refs.has(id):
				refs[id] = _pose(id)
			_check(refs[id] == _pose(id) and cast.silhouettes[id].prone, id + " 卧姿变化")
			if index != exam + 1:
				_frame(_joint(id, "Neck"))
				_frame(_joint(id, "Pelvis"))
				_frame(_joint(id, "ToeR"))
			if merchant:
				_check(body.mesh == original and body.get_active_material(0) == textile, "切卧室未恢复原衣装")
				for i in 8:
					var edge_point := Vector3.FORWARD.rotated(Vector3.UP, PI * .25 * i) * .18
					_frame(shot._clock.global_position + Vector3.UP * .067 + edge_point)
				_check(shot._clock.is_visible_in_tree(), "落钟未出镜")
				for key in ["Hour", "Minute"]:
					var hand := shot._clock.get_node(key) as Node3D
					var turn := .05 if key == "Hour" else .6
					_check(absf(angle_difference(hand.rotation.y, -TAU * turn)) < .00001, "停表时间 " + key)
			else:
				if index == exam:
					_contact(body, f, int(cut.duration))
				var right := _joint("doctor", "ElbowR", Vector3(0., -.33, .018))
				var left := _joint("doctor", "ElbowL", Vector3(0., -.33, .018))
				_check(right.distance_to(left) > .36, "医生手掌重新交叠")
				if index == exam:
					_frame(right)
				_check(not shot._clock or not shot._clock.is_visible_in_tree(), "书房串景")
				var height := _joint("doctor", "Neck", Vector3(0., .14, .09))
				_frame(height)
				if index == exam and f == 0:
					initial = height.y
				rise = maxf(rise, height.y - initial)
				for bone in ["HeelL", "ToeL", "HeelR", "ToeR"]:
					var foot := _joint("doctor", bone)
					if not feet.has(bone):
						feet[bone] = foot
					_check(foot.distance_to(feet[bone]) < .001, "起身滑步")
				if index == exam and f == cut.duration:
					edge = _pose("doctor")
				if index == exam + 1 and f == 0:
					_check(edge == _pose("doctor"), "切换机位时医生跳动")
	_check(rise > .41, "起身幅度")
	_sample(exam, film.cuts[exam].duration)
	_check(_pose("doctor") == edge and not shot._clock.is_visible_in_tree(), "跳时还原")
	_check(not _sample(246, 0.) and not shot.visible, "抢占下一句")
	shot.conceal()
	_check(body.mesh == original and body.get_active_material(0) == textile, "离场未恢复原衣装")
	print("医生指尖到颈侧 %.2f 至 %.2f 毫米" % [_nearest * 1000., _farthest * 1000.])
	print("发现现场 %d 帧，医生抬头 %.3f 米，异常 " % [frames, rise], issues.keys())
	play.reset()
	shot.free()
	cast.free()
	quit(int(not issues.is_empty()))
