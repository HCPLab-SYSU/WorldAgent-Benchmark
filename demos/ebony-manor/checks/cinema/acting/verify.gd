extends SceneTree
## 以实际 GLB 和原始观察帧验证放映、倒退、重新入场与会客室切换。
const Timeline = preload("res://world/timeline.gd")
const Cast = preload("res://actors/cast.gd")
const Acting = preload("res://cinema/performance.gd")
const Speech = preload("res://cinema/acting/speech.gd")
const ACTIONS := ["nod", "deny", "lean", "offer", "point", "fold", "look", "turn", "flinch", "strike", "stagger", "still", "listen", "speak", "shove"]
var _cast := Cast.new()
var _play := Acting.new(_cast)
var _errors := 0
var _voices := 0
var _host_material: ShaderMaterial
var _host_finish: Variant


func _initialize() -> void:
	_run.call_deferred()


func _check(ok: bool, reason: String) -> void:
	if not ok:
		push_error(reason)
		_errors += 1


func _snapshot(id: String) -> Array:
	var rig: Skeleton3D = _cast.attention[id]._sk
	var result := [rig.global_transform, _cast.silhouettes[id].prone]
	for i in rig.get_bone_count():
		var bone := rig.get_bone_global_pose(i)
		_check(bone.is_finite(), id + " 非有限骨骼")
		result.append(bone)
	for part: MeshInstance3D in _cast.nodes[id].find_children("*", "MeshInstance3D", true, false):
		if part.mesh:
			for k in part.get_blend_shape_count():
				result.append(part.get_blend_shape_value(k))
	return result


func _costume(id: String) -> Array:
	var result := []
	for part: MeshInstance3D in _cast.nodes[id].find_children("*", "MeshInstance3D", true, false):
		if not part.mesh:
			continue
		result.append_array([part.skin, part.skeleton, part.layers])
		for s in part.mesh.get_surface_count():
			result.append_array([part.get_active_material(s), part.mesh.surface_get_array_len(s) if part.mesh is ArrayMesh else part.mesh])
	return result


func _voice(id: String) -> float:
	if id in Speech.LIPS:
		var part: MeshInstance3D = _play._mouths[id]._part
		var key := part.find_blend_shape_by_name(&"cinema_jaw")
		return part.get_blend_shape_value(key) if key >= 0 else 0.
	var face = _cast.faces[id]
	var amount := 0.
	for k in range(7, face._slots.size()):
		amount += face._mesh.get_blend_shape_value(k)
	return amount


func _pupils(arrays: Array, rest: PackedVector3Array, targets: Array) -> void:
	# 用绑定空间的正面视线穿过两眼瞳孔。闭眼时眼皮应遮住光线，睁眼转向四角也应看见瞳孔。
	var uv: PackedVector2Array = arrays[Mesh.ARRAY_TEX_UV]
	var pupils := []
	for i in uv.size():
		if uv[i].distance_to(Vector2(.2632, .932)) < .005:
			pupils.append(i)
	_check(pupils.size() == 2, "主人瞳孔 UV")
	var front := Vector3(-.104, .061, .994).normalized()
	var indices: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
	for pose in [Vector3.ZERO, Vector3.RIGHT, Vector3(1., -.42, -.38), Vector3(1., -.42, .38),
			Vector3(1., .42, -.38), Vector3(1., .42, .38)]:
		var points := rest.duplicate()
		for channel in 3:
			for i in rest.size():
				points[i] += (targets[channel][i] - rest[i]) * pose[channel]
		var faces := PackedVector3Array()
		# 眼睑三角面只有亚毫米大小。把相交测试统一换算成毫米以保留精度。
		for i in indices:
			faces.append(points[i] * 1000.)
		var surface := TriangleMesh.new()
		surface.create_from_faces(faces)
		for i in pupils:
			var centre := points[i] * 1000.
			var hit := surface.intersect_segment(centre + front * 120., centre + front * .15)
			_check(hit.is_empty() == (pose.x > 0.), "主人眼睑开合 " + str(pose))


func _mouth_geometry(id: String) -> void:
	var mouth: Speech = _play._mouths[id]
	var source: Array = mouth._original.get("_surfaces")
	var data: Array = mouth._part.mesh.get("_surfaces")
	_check(data.size() == source.size(), id + " 头部表面数量不一致")
	var peak := Vector2.ZERO
	for index in source.size():
		var base: Dictionary = source[index]
		var film: Dictionary = data[index]
		for field in ["vertex_data", "skin_data", "attribute_data", "index_data"]:
			_check(base.get(field) == film.get(field), id + " 网格数据发生变化 " + field)
		var eye: PackedByteArray = base.get("blend_shapes", PackedByteArray())
		var shapes: PackedByteArray = film.blend_shapes
		var stride: int = base.vertex_data.size()
		_check(eye == shapes.slice(0, eye.size()), id + " 眼部数据发生变化")
		var count_shapes := 5 if id == "host" else 2
		_check(shapes.size() == eye.size() + count_shapes * stride, id + " 缺少面部形态")
		var mat: String = base.material.resource_name
		if not (mat.ends_with("_head") or mat == "Material_0.001"):
			_check(shapes.slice(eye.size(), eye.size() + stride) == base.vertex_data, id + " 颌动牵扯帽饰")
			_check(shapes.slice(eye.size() + stride) == base.vertex_data, id + " 圆唇牵扯帽饰")
			continue
		var count: int = base.vertex_count * 12
		var rest: PackedVector3Array = base.vertex_data.slice(0, count).to_vector3_array()
		if id == "host" and shapes.size() == 5 * stride:
			var targets := []
			for channel in 3:
				var start: int = (channel + 2) * stride
				var end := start + count
				var eyes := shapes.slice(start, end).to_vector3_array()
				targets.append(eyes)
				var movement := Vector2.ZERO
				for i in rest.size():
					var d := rest[i].distance_to(eyes[i])
					if d == 0.:
						continue
					_check(rest[i].y > 1.69 and rest[i].y < 1.74, "主人眼部形态牵动口型或衣物")
					var side := int(rest[i].x > 0.)
					movement[side] = maxf(movement[side], d)
				_check(minf(movement.x, movement.y) > .001 and maxf(movement.x, movement.y) < .011,
					"主人左右眼位移 " + str(movement))
			_pupils(mouth._part.mesh.surface_get_arrays(index), rest, targets)
		var moved := 0
		var drift := 0.
		for slot in 2:
			var offset := eye.size() + slot * stride
			var vertices := shapes.slice(offset, offset + count).to_vector3_array()
			var twins := {}
			for i in rest.size():
				var delta := vertices[i].distance_to(rest[i])
				peak[slot] = maxf(peak[slot], delta)
				if rest[i].y * 1000. > Speech.LIPS[id].y + 18.:
					drift = maxf(drift, delta)
				if delta > .001:
					moved += 1
				if twins.has(rest[i]):
					_check(vertices[i] == twins[rest[i]], id + " 唇部接缝开裂")
				twins[rest[i]] = vertices[i]
		_check(moved > 100 and is_zero_approx(drift), id + " 口型位移或位置不正确")
	_check(peak.x > .005 and peak.x < .019 and peak.y > .002 and peak.y < .009, id + " 口型幅度异常")


func _host_eyes(cue: Dictionary) -> void:
	var part: MeshInstance3D = _play._mouths.host._part
	var slot := part.find_blend_shape_by_name(&"cinema_open")
	_check(slot == 2 and part.get_blend_shape_count() == 5, "主人缺少睁眼和注视")
	if slot < 0:
		return
	_check(_host_material.get_shader_parameter(&"eye_surface") == Vector2(.62, .072), "主人虹膜反光未收束")
	var poses := []
	var lids := 0
	var open := 0
	var row := cue.duplicate()
	for i in 300:
		row.seconds = i / 30.
		_play.apply("host", row)
		var gaze := Vector3(part.get_blend_shape_value(slot),
			part.get_blend_shape_value(slot + 1), part.get_blend_shape_value(slot + 2))
		poses.append(gaze)
		lids += int(gaze.x < .05)
		open += int(gaze.x > .95)
	_check(lids >= 2 and open > 250, "主人生前眨眼节拍或常态睁眼")
	row.status = "dead"
	_play.apply("host", row)
	_check(_host_material.get_shader_parameter(&"eye_surface") == _host_finish, "主人倒地后未恢复原材质")
	for i in part.get_blend_shape_count():
		_check(is_zero_approx(part.get_blend_shape_value(i)), "主人倒地未恢复原来的闭眼造型")
	row.status = "active"
	for i in range(299, -1, -1):
		row.seconds = i / 30.
		_play.apply("host", row)
		for j in 3:
			_check(part.get_blend_shape_value(slot + j) == poses[i][j], "主人倒放眼神不一致")


func _fall(id: String, cue: Dictionary, corpse: Array) -> void:
	var falling := cue.duplicate()
	falling.status = "active"
	falling.speech = 0.
	falling.action = "fall"
	var rig: Skeleton3D = _cast.attention[id]._sk
	var carrier: Node3D = _cast.nodes[id]
	var positions := {}
	var poses := {}
	for frame in range(-2, 91):
		falling.local = frame / 60.
		falling.seconds = 17. + falling.local
		_play.apply(id, falling)
		var local := carrier.global_transform.affine_inverse() * rig.global_transform
		for bone in ["Neck", "Pelvis", "HeelL", "HeelR"]:
			var center := local * rig.get_bone_global_pose(rig.find_bone(bone)).origin
			_check(center.y > -.003, id + " 倒地穿过地面 " + bone)
			if positions.has(bone):
				_check(positions[bone].distance_to(center) < .082, id + " 倒地轨迹突变 " + bone)
			positions[bone] = center
		if frame == 0:
			_check(positions.Neck.y > 1.4 and not _cast.silhouettes[id].prone, id + " 失衡前未站立")
		if frame == 57:
			_check(positions.Pelvis.y < .2 and _cast.silhouettes[id].prone, id + " 落地时机错误")
		if frame in [12, 39, 57]:
			poses[frame] = _snapshot(id)
	_check(corpse == _snapshot(id), id + " 落地与原倒地姿态不一致")
	for frame in [39, 12, 57]:
		falling.local = frame / 60.
		falling.seconds = 17. + falling.local
		_play.apply(id, falling)
		_check(poses[frame] == _snapshot(id), id + " 回到失衡中段时姿态不一致")


func _role(id: String) -> void:
	var actor: Node3D = _cast.nodes[id]
	actor.visible = true
	var mark := actor.transform
	var costume := _costume(id)
	var cue := {
		"seconds": 17.83, "local": .83, "speech": 2.1, "duration": 3.4, "mouth": .93,
		"mood": "warm", "action": "offer", "target": actor.global_position + Vector3(.58, 1.7, .93),
		"distance": 1., "walk": 0., "turn": 0., "status": "active"
	}
	_play.apply(id, cue)
	_check(_costume(id) == costume, id + " 材质或绑定丢失")
	if id in Speech.LIPS:
		_mouth_geometry(id)
	if id == "host":
		_host_eyes(cue)
		_play.apply(id, cue)
	var sample := _snapshot(id)
	var peak := 0.
	for i in ACTIONS.size():
		var at := cue.duplicate()
		at.local = .13 + .079 * i
		at.seconds = 17. + at.local
		at.action = ACTIONS[i]
		at.mood = Acting.AFFECT.keys()[i % Acting.AFFECT.size()]
		at.walk = float(i % 3) * .5
		at.distance += at.local
		at.turn = sin(i * .71)
		if at.action in ["strike", "stagger", "shove"]:
			at.local = .58
			at.walk = 0.
		_play.apply(id, at)
		if id == "butler":
			var rig: Skeleton3D = _cast.attention[id]._sk
			_check(rig.get_bone_global_pose(rig.find_bone("Chest")).basis.y.angle_to(Vector3.UP) < .003, "托盘未保持水平")
		peak = maxf(peak, _voice(id))
		at.speech = 0.
		_play.apply(id, at)
		_check(is_zero_approx(_voice(id)), id + " 听者出现口型")
	if peak > .35:
		_voices += 1
	_check(peak > .35, id + " 发音幅度异常")
	if id == "merchant" or id == "host":
		var down := cue.duplicate()
		down.status = "dead"
		_play.apply(id, down)
		var corpse := _snapshot(id)
		# 两人都有生前的对白。回到发现现场，动作和语音不应继续驱动倒地的模型。
		for action in ACTIONS:
			down.seconds += .49
			down.action = action
			down.walk = .7
			down.turn = .27
			_play.apply(id, down)
			_check(is_zero_approx(_voice(id)), id + " 倒地后仍有口型")
			_check(_cast.silhouettes[id].prone and corpse == _snapshot(id), id + " 倒地或阴影不稳定")
		_fall(id, cue, corpse)
	_play.apply(id, cue)
	_check(mark == actor.transform, id + " 根节点被表演层改写")
	_check(_snapshot(id) == sample, id + " 跳转姿态不一致")
	_play.apply(id, cue)
	_check(_snapshot(id) == sample, id + " 暂停姿态发生变化")


func _run() -> void:
	root.add_child(_cast)
	var world := Timeline.new()
	_cast.cues(world.events)
	var places := {}
	var bookmark := {}
	for id in world.order:
		_cast.add_actor(id)
		places[id] = "garden"
	var host: MeshInstance3D = _cast.nodes.host.find_child("Portrait", true, false)
	_host_material = host.get_active_material(0)
	_host_finish = _host_material.get_shader_parameter(&"eye_surface")
	var frame := world.at(0.)
	_cast.frame_at(frame, {}, places, true)
	for id in world.order:
		bookmark[id] = _snapshot(id)
	for id in world.order:
		_role(id)
	_play.reset()
	_check(host.get_active_material(0) == _host_material
		and _host_material.get_shader_parameter(&"eye_surface") == _host_finish, "主人退出后未恢复原材质")
	for mouth in _play._mouths.values():
		_check(mouth._part.mesh == mouth._original, "离场未恢复原始网格")
	_cast.frame_at(frame, {}, places, true)
	for id in world.order:
		_check(bookmark[id] == _snapshot(id), id + " 放映污染了原观察帧")
	_cast.stand_in_salon()
	_cast.walk(Vector2.ZERO, 0., .26, .012, 1./60., 1., "butler", "warm", "butler")
	_cast.frame_at(frame, {}, places, true)
	for id in world.order:
		_check(bookmark[id] == _snapshot(id), id + " 试走退出后未还原")
	print("Cinema acting: %d actors, %d voices, %d errors" % [world.order.size(), _voices, _errors])
	_cast.free()
	quit(1 if _errors else 0)
