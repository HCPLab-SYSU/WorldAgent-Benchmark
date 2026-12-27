extends Node3D
## 从演员的服装网格取出前臂。罗伊左手以盒面为原点，科尔右手以指腹夹住的木梗为原点。
const LEFT := Basis(Vector3.DOWN, Vector3.LEFT, Vector3.FORWARD)
const RIGHT := Basis(Vector3.UP, Vector3.RIGHT, Vector3.FORWARD)
var _skin: MeshInstance3D


func build(actor: Node3D, roy: bool):
	var part := actor.find_child("Tailoring", true, false) as MeshInstance3D
	for surface in ([0, 3, 4, 1] if roy else [0, 4, 6, 1]):
		_extract(part, surface, 14 if roy else 7, roy, surface == 1)
	if roy:
		for trim in actor.find_children("LCuff*", "MeshInstance3D", true, false):
			_extract(trim, 0, 14, true, false)


func _extract(part: MeshInstance3D, surface: int, bone: int, roy: bool, skin: bool):
	# 只裁索引，保留原顶点编号供衣料着色器读取织纹。
	var arrays := part.mesh.surface_get_arrays(surface)
	var indices: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
	var selected := PackedInt32Array()
	for i in range(0, indices.size(), 3):
		if arrays[Mesh.ARRAY_BONES][indices[i] * 4] == bone:
			selected.append_array(indices.slice(i, i + 3))
	if selected.is_empty():
		return
	arrays[Mesh.ARRAY_INDEX] = selected
	arrays[Mesh.ARRAY_BONES] = null
	arrays[Mesh.ARRAY_WEIGHTS] = null
	var draw := MeshInstance3D.new()
	var mesh := ArrayMesh.new()
	if skin:
		_skin = draw
		_grip(mesh, arrays, roy)
	else:
		mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	draw.mesh = mesh
	draw.material_override = part.get_active_material(surface)
	draw.basis = (LEFT if roy else RIGHT).scaled(Vector3.ONE * 10.)
	draw.position = draw.basis * -(Vector3(.292, .777, .030) if roy else Vector3(-.2168, .767, .127))
	add_child(draw)


func _grip(mesh: ArrayMesh, arrays: Array, roy: bool):
	var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var normals: PackedVector3Array = arrays[Mesh.ARRAY_NORMAL]
	var motion := PackedVector3Array()
	motion.resize(vertices.size())
	for i in vertices.size():
		var p := vertices[i]
		if roy:
			# 拇指压住伸出盒外的梗，四指从下托住抽屉，松手时只抬拇指。
			var tip := 1. - smoothstep(.798, .831, p.y)
			var thumb := (1. - smoothstep(.289, .302, p.x)) * smoothstep(.018, .041, p.z) * tip
			var support := (1. - smoothstep(.772, .804, p.y)) * (1. - thumb)
			p.y -= .015 * thumb
			p.z -= .030 * thumb
			p.x = lerpf(p.x, minf(.2883, p.x + .006), thumb)
			p.x = lerpf(p.x, minf(.2883, p.x), smoothstep(.2, .5, thumb))
			p.x += .017 * support
			p.z -= .012 * tip * (1. - thumb)
			# 零位落在盒面。隔着木梗时，拇指比合盒后高约四毫米。
			motion[i] = Vector3(-.016, .012, .016) * thumb
			p -= motion[i] * .25
		elif p.x < 0.:
			# 食指在第二节回弯。其余三指再内扣，给划面让出空间。
			var thumb := smoothstep(.786, .805, p.y) * smoothstep(-.251, -.213, p.x)
			thumb *= smoothstep(.102, .122, p.z) * (1. - smoothstep(.83, .865, p.y))
			var bend := 1. - smoothstep(.77, .791, p.y)
			var curl := 1. - smoothstep(.103, .115, p.z + .28 * (p.y - .747))
			var distal := .73 * curl * (1. - smoothstep(.749, .773, p.y))
			var joint := Vector3(-.249, .758, 0.)
			p = joint + (p - joint).rotated(Vector3.BACK, distal)
			var angle := .58 * bend - .14 * curl * bend
			joint = Vector3(-.267, .781, 0.)
			p = joint + (p - joint).rotated(Vector3.BACK, angle)
			joint = Vector3(-.248, .822, 0.)
			p = joint + (p - joint).rotated(Vector3.BACK, -.32 * thumb)
			p += Vector3(.010, -.029, -.006) * thumb
			p.x -= .0007 * bend
			normals[i] = normals[i].rotated(Vector3.BACK, angle + distal - .32 * thumb)
			motion[i] = Vector3(.010 * thumb - .008 * bend, .004 * thumb, 0.)
		vertices[i] = p
	var shape := []
	shape.resize(Mesh.ARRAY_MAX)
	shape[Mesh.ARRAY_VERTEX] = motion
	shape[Mesh.ARRAY_NORMAL] = PackedVector3Array()
	shape[Mesh.ARRAY_NORMAL].resize(vertices.size())
	if arrays[Mesh.ARRAY_TANGENT] != null:
		shape[Mesh.ARRAY_TANGENT] = PackedFloat32Array()
		shape[Mesh.ARRAY_TANGENT].resize(vertices.size() * 4)
	mesh.blend_shape_mode = Mesh.BLEND_SHAPE_MODE_RELATIVE
	mesh.add_blend_shape("release")
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays, [shape])


func release(amount: float):
	_skin.set_blend_shape_value(0, amount)
