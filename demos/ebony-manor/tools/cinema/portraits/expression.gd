extends RefCounted
## 摄影棚表情。所有调整都在常规构图求解后叠加，画幅和衣摆不会随换脸漂移。
# 眉弓、忧虑、笑意、闭唇。钢琴师在原肖像中已有笑意，凝重版彻底收回该通道。
const LEADS := {
	"detective": [Vector4(.086, .79, 0., .91), Vector4(.19, .0, .65, .91)],
	"pianist": [Vector4(.055, .83, 0., .92), Vector4(.152, .0, .81, .955)],
	"butler": [Vector4(.065, .74, 0., .93), Vector4(.124, .0, .58, .93)]
}
const KEYS := [&"arch", &"concern", &"warm", &"press"]


static func _head(model: Node3D) -> MeshInstance3D:
	for part: MeshInstance3D in model.find_children("*", "MeshInstance3D", true, false):
		if part.find_blend_shape_by_name(&"blink") >= 0:
			return part
	return null


static func _lead(part: MeshInstance3D, id: String, warm: bool) -> void:
	var values: Vector4 = LEADS[id][int(warm)]
	for k in KEYS.size():
		part.set_blend_shape_value(part.find_blend_shape_by_name(KEYS[k]), values[k])


# 配角原有眨眼和转眼。依照各自的眉眼及唇角位置，给立绘单独加一层毫米级形变。
# 相同位置的分岛顶点使用相同偏移，不移动眼球、牙齿、睫毛与随身配件。
static func _sculpt(data: Array, eyes: Vector3, warm: bool) -> PackedVector3Array:
	var rest: PackedVector3Array = data[Mesh.ARRAY_VERTEX]
	var uv: PackedVector2Array = data[Mesh.ARRAY_TEX_UV]
	var result := rest.duplicate()
	var best := INF
	var mouth := Vector3.ZERO
	for i in uv.size():
		var weight := uv[i].distance_squared_to(Vector2(.5, .407))
		if weight < best:
			best = weight
			mouth = rest[i]
	for i in rest.size():
		var p := (rest[i] - eyes) * 1000.
		var x := absf(p.x)
		var depth := smoothstep(-18., -3., p.z)
		if x < 65. and p.y > 7. and p.y < 46. and depth > 0.:
			var area := depth * smoothstep(7., 17., p.y) * (1. - smoothstep(25., 46., p.y))
			var inner := smoothstep(5., 16., x) * (1. - smoothstep(22., 39., x))
			var outer := smoothstep(24., 42., x) * (1. - smoothstep(45., 65., x))
			var raise := .53 * outer + .25 * inner if warm else 2.18 * inner - 1.03 * outer
			var pull := 0. if warm else -.71 * signf(p.x) * inner
			result[i] += Vector3(pull, raise, .0) * area * .001
		var lip := (rest[i] - mouth) * 1000.
		if absf(lip.y) < 23. and absf(lip.x) < 52. and lip.z > -22.:
			var corner := smoothstep(6., 22., absf(lip.x)) * (1. - smoothstep(26., 52., absf(lip.x)))
			corner *= (1. - smoothstep(3., 23., absf(lip.y))) * smoothstep(-22., -7., lip.z)
			result[i] += Vector3(.65 * signf(lip.x) if warm else .0, 1.83 if warm else -1.69, .0) * corner * .001
	return result


static func _support(part: MeshInstance3D, eyes: Vector3, warm: bool) -> bool:
	var original := part.mesh as ArrayMesh
	if original.blend_shape_mode != Mesh.BLEND_SHAPE_MODE_NORMALIZED or original.get_blend_shape_count() != 3:
		return false
	# Godot 4.5.1 下离屏检查与正式渲染共用同一个 ArrayMesh 序列化接口。
	var surfaces: Array = original.get("_surfaces")
	var shaped := ArrayMesh.new()
	var values := PackedFloat32Array()
	var materials: Array[Material] = []
	var found := false
	for key in original.get_blend_shape_count():
		shaped.add_blend_shape(original.get_blend_shape_name(key))
		values.append(part.get_blend_shape_value(key))
	shaped.add_blend_shape(&"portrait_mood")
	shaped.blend_shape_mode = original.blend_shape_mode
	for i in surfaces.size():
		materials.append(part.get_surface_override_material(i))
		var s: Dictionary = surfaces[i]
		var base: PackedByteArray = s.vertex_data
		var shapes: PackedByteArray = s.blend_shapes
		if shapes.size() != 3 * base.size():
			return false
		if original.surface_get_material(i).resource_name.ends_with("_head"):
			var data := original.surface_get_arrays(i)
			var n := 12 * int(s.vertex_count)
			if base.slice(0, n) != data[Mesh.ARRAY_VERTEX].to_byte_array():
				return false
			var pose := _sculpt(data, eyes, warm)
			shapes.append_array(pose.to_byte_array())
			shapes.append_array(base.slice(n))
			found = pose != data[Mesh.ARRAY_VERTEX]
		else:
			shapes.append_array(base)
		s.blend_shapes = shapes
	if not found:
		return false
	shaped.set("_surfaces", surfaces)
	part.mesh = shaped
	for i in materials.size():
		part.set_surface_override_material(i, materials[i])
	for k in values.size():
		part.set_blend_shape_value(k, values[k])
	part.set_blend_shape_value(values.size(), 1.)
	return true


static func apply(model: Node3D, rig: Skeleton3D, id: String, eyes: Vector3, mood: String, height: float) -> bool:
	var warm := mood == "warm"
	var head := rig.find_bone("Head" if id == "detective" else "Neck")
	var point := rig.get_bone_global_rest(head).affine_inverse() * eyes
	var neutral := rig.global_transform * (rig.get_bone_global_pose(head) * point)
	var turn := Vector3(-.019, .012, -.018) if warm else Vector3(.047, -.014, .021)
	if id in ["old_lady", "host"]:
		turn *= .68
	elif id == "pianist":
		turn *= 1.13
	rig.set_bone_pose_rotation(head, rig.get_bone_pose_rotation(head) * Quaternion.from_euler(turn))
	var posed := rig.global_transform * (rig.get_bone_global_pose(head) * point)
	var shift := Vector2(posed.x - neutral.x, posed.y - neutral.y).length() * 1440. / height
	if shift > 18.:
		return false
	var part := _head(model)
	var method := "head"
	if part:
		if LEADS.has(id):
			_lead(part, id, warm)
			method = "native"
		else:
			if not _support(part, eyes, warm):
				return false
			method = "sculpt"
		var blink := part.find_blend_shape_by_name(&"blink")
		var gaze_x := part.find_blend_shape_by_name(&"gazeX")
		var gaze_y := part.find_blend_shape_by_name(&"gazeY")
		var rest := part.get_blend_shape_value(blink)
		part.set_blend_shape_value(blink, minf(.21, rest * .53 + (.071 if warm else .113)))
		part.set_blend_shape_value(gaze_x, .108 if warm else .062)
		var vertical := .036 if warm else -.137
		if id in ["writer", "detective"]:
			vertical += .1
		part.set_blend_shape_value(gaze_y, vertical)
	elif id not in ["host", "old_lady"]:
		return false
	print("Expression ", id, " ", mood, " ", method, " eye_shift_px=", snappedf(shift, .01))
	return true
