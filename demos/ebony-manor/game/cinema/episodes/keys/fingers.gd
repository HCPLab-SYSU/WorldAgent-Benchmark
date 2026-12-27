extends Node3D
## 取演员本人的右手、两层袖口与原材质，保留纹理接缝及指甲。坐标使用琴身局部米制。
const Keys = preload("keyboard.gd")
const PALM := Basis(Vector3.DOWN, Vector3.BACK, Vector3.LEFT)
const ORIGIN := Vector3(.127, -.202, -.046)
const CUFF := 7 # writer_rig 的 ElbowR 蒙皮槽
var skin := MeshInstance3D.new()
var tips: Array[Vector3] = []


func setup(part: MeshInstance3D):
	for s in [0, 6, 1]:
		var arrays := part.mesh.surface_get_arrays(s)
		var index: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
		var selected := PackedInt32Array()
		# 保留原来的顶点编号，呢料着色器凭它读取裁片上的织纹位置。
		for j in range(0, index.size(), 3):
			if arrays[Mesh.ARRAY_BONES][4 * index[j]] == CUFF:
				selected.append_array(index.slice(j, j+3))
		arrays[Mesh.ARRAY_INDEX] = selected
		arrays[Mesh.ARRAY_BONES] = null
		arrays[Mesh.ARRAY_WEIGHTS] = null
		var draw := skin if s == 1 else MeshInstance3D.new()
		var mesh := ArrayMesh.new()
		if s == 1:
			_articulate(mesh, arrays)
		else:
			mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
		draw.mesh = mesh
		draw.material_override = part.get_active_material(s)
		draw.transform = Transform3D(PALM, ORIGIN)
		add_child(draw)


static func _finger(p: Vector3) -> int:
	if p.y > .79:
		return 0
	var d := p.y - .747
	if p.z + .32 * d > .11775:
		return 1
	if p.z + .28 * d > .0905:
		return 2
	return 3 if p.z + .18 * d > .066 else 4


func _articulate(mesh: ArrayMesh, arrays: Array):
	var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var weights := PackedFloat32Array()
	weights.resize(vertices.size())
	var finger := PackedInt32Array()
	finger.resize(vertices.size())
	for i in 4:
		tips.append(Vector3(0., INF, 0.))
	for i in vertices.size():
		var p := vertices[i]
		if p.x > 0.:
			continue
		var digit := _finger(p)
		var thumb := smoothstep(.786, .805, p.y) * smoothstep(-.251, -.213, p.x)
		thumb *= smoothstep(.102, .122, p.z) * (1. - smoothstep(.83, .865, p.y))
		var v := PALM * p + ORIGIN
		v.y += .16 * (p.y - .81) * (1. - smoothstep(.84, .87, p.y))
		v += Vector3(-.023, 0., -.017) * thumb
		# 近端指节分摊下行，远端保持指腹厚度，指根和袖口不随指尖平移。
		var w := thumb if digit == 0 else 1. - smoothstep(.752, .783, p.y)
		if digit != 4:
			v.y += [.0101, -.00758, .00445, .00495][digit] * w
			if w > .995 and v.y < tips[digit].y:
				tips[digit] = v
			weights[i] = w
			finger[i] = digit
		vertices[i] = PALM.inverse() * (v - ORIGIN)
	mesh.blend_shape_mode = Mesh.BLEND_SHAPE_MODE_RELATIVE
	var shapes: Array[Array] = []
	for digit in 4:
		mesh.add_blend_shape("finger_%d" % digit)
		var shape := []
		shape.resize(Mesh.ARRAY_MAX)
		var offsets := PackedVector3Array()
		offsets.resize(vertices.size())
		var normals := PackedVector3Array()
		normals.resize(vertices.size())
		for i in vertices.size():
			if finger[i] == digit:
				offsets[i] = Vector3.RIGHT * weights[i] * .026
		shape[Mesh.ARRAY_VERTEX] = offsets
		shape[Mesh.ARRAY_NORMAL] = normals
		if arrays[Mesh.ARRAY_TANGENT] != null:
			var tangents := PackedFloat32Array()
			tangents.resize(vertices.size() * 4)
			shape[Mesh.ARRAY_TANGENT] = tangents
		shapes.append(shape)
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays, shapes)


func press(digit: int, touch: float, push: float):
	var travel := (tips[digit].z - Keys.HINGE) * tan(Keys.ANGLE * push)
	skin.set_blend_shape_value(digit, (tips[digit].y * touch + travel) / .026)
