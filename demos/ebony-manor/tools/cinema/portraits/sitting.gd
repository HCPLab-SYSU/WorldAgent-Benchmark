extends RefCounted
## 只改摄影棚中临时加载的肖像网格，原 GLB 和案件中的绑定姿态保持不变。
const Props = preload("res://manor/props.gd")


static func _head(actor: Node3D, material: String) -> MeshInstance3D:
	for part: MeshInstance3D in actor.find_children("*", "MeshInstance3D", true, false):
		if part.mesh.surface_get_material(0).resource_name == material:
			return part
	return null


static func pupils_visible(actor: Node3D, xf: Transform3D) -> bool:
	# 以正投影摄影机的两道视线验证瞳孔没有被上下眼皮遮住。
	var face := _head(actor, "m012_head")
	var data := face.mesh.surface_get_arrays(0)
	var points: PackedVector3Array = data[Mesh.ARRAY_VERTEX]
	var atlas: PackedVector2Array = data[Mesh.ARRAY_TEX_UV]
	var triangles: PackedInt32Array = data[Mesh.ARRAY_INDEX]
	var forward := xf.basis.inverse() * Vector3.FORWARD
	var count := 0
	for i in points.size():
		if atlas[i].distance_to(Vector2(.2632, .932)) > .005:
			continue
		var pupil := points[i]
		var origin := pupil - forward * .15
		for j in range(0, triangles.size(), 3):
			var hit = Geometry3D.ray_intersects_triangle(origin, forward,
				points[triangles[j]], points[triangles[j+1]], points[triangles[j+2]])
			if hit != null and origin.distance_to(hit) < .1497:
				push_error("瞳孔仍受遮挡 " + str(i))
				return false
		count += 1
	print("Portrait host visible pupils ", count)
	return count == 2


static func _open_eyes(data: Array) -> bool:
	# 主人原模型在制作时固化了闭眼姿态。商人的同拓扑眼睑保有眨眼通道，
	# 只借用这个通道的升降量，保留主人自己的眼球、脸部结构、五官与贴图。
	var donor := Props.open("res://art/people/merchant_rig.glb")
	var source := _head(donor, "m015_head")
	if not source or source.mesh.get_blend_shape_name(0) != &"blink":
		donor.free()
		return false
	var record: Dictionary = source.mesh.get("_surfaces")[0]
	var vertices: PackedVector3Array = source.mesh.surface_get_arrays(0)[Mesh.ARRAY_VERTEX]
	var blink: PackedVector3Array = record.blend_shapes.slice(0, vertices.size() * 12).to_vector3_array()
	var uv: PackedVector2Array = source.mesh.surface_get_arrays(0)[Mesh.ARRAY_TEX_UV]
	var skin: PackedVector3Array = data[Mesh.ARRAY_VERTEX]
	var atlas: PackedVector2Array = data[Mesh.ARRAY_TEX_UV]
	var moved := {}
	var counts := Vector2i.ZERO
	for i in vertices.size():
		var raise := vertices[i].y - blink[i].y
		if raise < .00001:
			continue
		var key := uv[i]
		# 两张贴图的右侧 UV 岛相差约 0.203 个千分点。
		if key.x > .5:
			key.x -= .000203186
		var index := -1
		var best := .000004 * .000004
		for j in atlas.size():
			var distance := key.distance_squared_to(atlas[j])
			if distance < best:
				best = distance
				index = j
		if index < 0:
			continue
		moved[index] = true
		skin[index] += Vector3(0., .96, -.06) * raise
		counts[int(key.x > .5)] += 1
	donor.free()
	if mini(counts.x, counts.y) < 180:
		return false
	# 重建眼睑的光滑法线。原边界外的脸部、头发、眼球法线继续沿用自身数据。
	var normals: PackedVector3Array = data[Mesh.ARRAY_NORMAL]
	var triangles: PackedInt32Array = data[Mesh.ARRAY_INDEX]
	var smoothed := PackedVector3Array()
	smoothed.resize(skin.size())
	for i in range(0, triangles.size(), 3):
		var a := triangles[i]
		var b := triangles[i+1]
		var c := triangles[i+2]
		if not (moved.has(a) or moved.has(b) or moved.has(c)):
			continue
		var normal := (skin[c] - skin[a]).cross(skin[b] - skin[a])
		smoothed[a] += normal
		smoothed[b] += normal
		smoothed[c] += normal
	for i in moved:
		var n := smoothed[i].normalized()
		if n.length_squared() > .99:
			normals[i] = n
	data[Mesh.ARRAY_VERTEX] = skin
	data[Mesh.ARRAY_NORMAL] = normals
	print("Portrait host eyelids ", counts)
	return true


static func _tailor(id: String, material: String, data: Array) -> void:
	var points: PackedVector3Array = data[Mesh.ARRAY_VERTEX]
	for i in points.size():
		var p := points[i]
		if id == "writer" and material == "claret":
			# 让左襟下沿包住衬衫开口，别针和领巾正面的垂片保持原位。
			var left := 1. - smoothstep(-.054, -.018, p.x)
			var hem := smoothstep(1.39, 1.425, p.y) * (1. - smoothstep(1.437, 1.479, p.y))
			var wrap := left * hem * smoothstep(-.011, .044, p.z)
			p += Vector3(-.003, -.033, .014) * wrap
		if id == "merchant" and material == "ivory" and p.y > 1.35:
			# 压低立领并略收向颈后，衬衫尖角移至领带结下方。
			var collar := smoothstep(1.389, 1.472, p.y)
			p.y -= .013 * collar
			p.z -= .005 * collar
		if id == "merchant" and material == "pine":
			p.y += .005 * smoothstep(1.36, 1.42, p.y)
		if id == "old_lady" and material == "heather":
			# 后领向肩线收拢，领前留给珍珠与胸针。
			var gather := (1. - smoothstep(1.342, 1.408, p.y)) * (1. - smoothstep(-.027, .013, p.z))
			p.x *= 1. - .283 * gather
			p.z *= 1. - .28 * gather
			p.y -= .032 * gather
		if id == "host" and material == "ivory":
			# 使衬衣的前片覆盖腹部的贴身底衫，保留两侧驳领。
			var front := smoothstep(.085, .122, p.z) * (1. - smoothstep(1.37, 1.445, p.y))
			p.z += .006 * front * (1. - smoothstep(.073, .091, absf(p.x)))
		points[i] = p
	data[Mesh.ARRAY_VERTEX] = points


static func prepare(model: Node3D, id: String) -> bool:
	if id not in ["writer", "merchant", "old_lady", "host"]:
		return true
	var opened := id != "host"
	for part: MeshInstance3D in model.find_children("*", "MeshInstance3D", true, false):
		var original := part.mesh as ArrayMesh
		if not original or original.get_blend_shape_count() > 0:
			continue
		var copy := ArrayMesh.new()
		for index in original.get_surface_count():
			var data := original.surface_get_arrays(index)
			var mat := original.surface_get_material(index)
			if id == "host" and mat.resource_name == "m012_head":
				opened = _open_eyes(data)
			else:
				_tailor(id, mat.resource_name, data)
			copy.add_surface_from_arrays(original.surface_get_primitive_type(index), data)
			copy.surface_set_material(index, mat)
			copy.surface_set_name(index, original.surface_get_name(index))
		part.mesh = copy
	return opened
