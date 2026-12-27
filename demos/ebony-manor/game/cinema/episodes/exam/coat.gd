extends RefCounted
## 医生的原两手和袖筒缝在 Chest 上。只在验看时拆开原手掌，沿 Arm 和 Elbow 重裁白大褂。
const WRIST := Vector3(.254, .874, .025)
const CUFF := Vector3(.086, 1.092, .22)
const Wardrobe = preload("res://actors/wardrobe.gd")
const Textile = preload("res://actors/ensemble_fabric.gd")
var _body: MeshInstance3D
var _original: ArrayMesh
var _exam: ArrayMesh


func dress(driver) -> void:
	if not is_instance_valid(_body):
		_body = driver._sk.find_child("Tailoring", true, false)
		_original = _body.mesh
		_exam = _tailor(driver._sk)
	if _body.mesh != _exam:
		_swap(_exam)


func restore() -> void:
	if is_instance_valid(_body) and _body.mesh == _exam:
		_swap(_original)


func _swap(next: ArrayMesh) -> void:
	# 原布料着色器按顶点号查裁片，沿用每个表面原来的材质覆盖。
	var old := []
	for i in _original.get_surface_count():
		old.append(_body.get_surface_override_material(i))
	_body.mesh = next
	for i in old.size():
		_body.set_surface_override_material(i, old[i])


func _tailor(sk: Skeleton3D) -> ArrayMesh:
	var binds := {}
	for i in _body.skin.get_bind_count():
		var joint := _body.skin.get_bind_bone(i)
		var label: StringName = sk.get_bone_name(joint) if joint >= 0 else _body.skin.get_bind_name(i)
		binds[label] = i
	var mesh := ArrayMesh.new()
	for i in _original.get_surface_count():
		var data := _original.surface_get_arrays(i)
		var mat := _original.surface_get_material(i)
		if i == 0:
			_tuck(data)
		elif mat.resource_name == "ivory":
			# 原衬衫领保留，独立内袖环由新袖口代替。
			var indices: PackedInt32Array = data[Mesh.ARRAY_INDEX]
			var n := 0
			for j in range(0, indices.size(), 3):
				if indices[j] < 1328:
					for k in 3:
						indices[n] = indices[j + k]
						n += 1
			indices.resize(n)
			data[Mesh.ARRAY_INDEX] = indices
		elif mat.resource_name == "Clasp":
			_unfold(data, binds)
		mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, data)
		mesh.surface_set_material(i, mat)
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var count := _sleeve(st, -1., binds.Chest, binds.ArmR, binds.ElbowR, 0)
	count = _sleeve(st, 1., binds.Chest, binds.ArmL, binds.ElbowL, count)
	_front(st, binds.Chest, count)
	st.commit(mesh)
	# 与大褂共用棉麻纤维、斜纹和掠射光。新裁片用自己的顶点位置取纹理，
	# 不再把原来交握双手下方的深色烘焙阴影贴回衣襟。
	var linen := _body.get_active_material(0).duplicate() as ShaderMaterial
	if linen:
		linen.set_shader_parameter("style", Textile.Fabric.SHIRT)
		linen.set_shader_parameter("dye", Color.WHITE)
		linen.set_shader_parameter("cut_positions", Wardrobe._pattern(mesh, mesh.get_surface_count() - 1))
		mesh.surface_set_material(mesh.get_surface_count() - 1, linen)
	return mesh


static func _tuck(data: Array) -> void:
	# 交握的前臂与衣片是连通的网格。收进侧缝而不剪开胸腹，保留原领口、下摆、背褶和 UV。
	var points: PackedVector3Array = data[Mesh.ARRAY_VERTEX]
	var normals: PackedVector3Array = data[Mesh.ARRAY_NORMAL]
	for i in points.size():
		var p := points[i]
		var w := smoothstep(.909, .984, p.y) * (1. - smoothstep(1.461, 1.511, p.y))
		w *= smoothstep(.018, .065, absf(p.x))
		if w <= 0.:
			continue
		var radius := Vector3(.181, 1., .132 - .038 * smoothstep(1.34, 1.5, p.y))
		var radial := Vector3(p.x, 0., p.z - .018) / radius
		var r := radial.length()
		if r <= 1.:
			continue
		var fitted := radial.normalized() * radius + Vector3(0., p.y, .018)
		points[i] = p.lerp(fitted, w)
		normals[i] = normals[i].lerp(radial.normalized(), w * smoothstep(1., 1.18, r)).normalized()
	data[Mesh.ARRAY_VERTEX] = points
	data[Mesh.ARRAY_NORMAL] = normals


static func _unfold(data: Array, binds: Dictionary) -> void:
	var points: PackedVector3Array = data[Mesh.ARRAY_VERTEX]
	var normals: PackedVector3Array = data[Mesh.ARRAY_NORMAL]
	var bones: PackedInt32Array = data[Mesh.ARRAY_BONES]
	# tools/art/refine/clasp.py 先拼外掌再拼内掌，交叠的指尖无法用横坐标区分。
	for side in [-1., 1.]:
		var across := Vector3(-side, 0., .248).normalized()
		var local := Basis(across, Vector3.UP, across.cross(Vector3.UP))
		var axis := Basis(Vector3.DOWN, Vector3.BACK, Vector3.LEFT)
		var unroll := axis * local.transposed()
		var mirror := Vector3(side, 1., 1.)
		var elbow: int = binds.ElbowR if side < 0. else binds.ElbowL
		var first := 0 if side < 0. else 13818
		var end := 13818 if side < 0. else points.size()
		for i in range(first, end):
			points[i] = WRIST * mirror + unroll * (points[i] - CUFF * mirror)
			normals[i] = unroll * normals[i]
			bones[i * 4] = elbow
	data[Mesh.ARRAY_VERTEX] = points
	data[Mesh.ARRAY_NORMAL] = normals
	data[Mesh.ARRAY_BONES] = bones


static func _sleeve(st: SurfaceTool, side: float, chest: int, arm: int, elbow: int, base: int) -> int:
	# 截面为毫米。肩部叠入原大褂，袖筒在肘弯处留量，白衬衫再从袖口露出一截。
	const ROWS := [
		[158,1477,0,24], [182,1468,0,49], [196,1442,0,68], [200,1411,0,76],
		[206,1370,1,77], [217,1326,2,72], [224,1260,1,65], [236,1195,1,60],
		[241,1176,1,63], [246,1153,1,59], [249,1138,1,62], [250,1118,2,61],
		[251,1093,4,59], [251,1086,5,61], [252,1053,8,59], [253,988,13,54],
		[254,925,21,49], [254,912,22,50], [254,907,22,47], [254,906,22,40],
		[254,888,24,39], [254,883,24,41], [254,878,25,39], [254,878,25,19]
	]
	const STEPS := 24
	for k in ROWS.size():
		var row: Array = ROWS[k]
		var cuff := k >= 19
		var fabric := Color("fff8e9" if cuff else "f7f6f3").srgb_to_linear()
		var shoulder := smoothstep(1374., 1479., row[1]) * .63
		var lower := 1. - smoothstep(1069., 1194., row[1])
		for i in STEPS:
			var a := TAU * i / STEPS
			var n := Vector3(sin(a), 0., cos(a))
			var grain := .018 * cos(7. * a + .21 * k) + .012 * sin(4. * a - .47 * k)
			var p: Vector3 = Vector3(side * row[0], row[1], row[2]) + n * row[3] * (1. + grain)
			st.set_bones(PackedInt32Array([chest, arm, elbow, 0]))
			st.set_weights(PackedFloat32Array([shoulder, 1. - lower - shoulder, lower, 0.]))
			st.set_normal((n + Vector3.UP * (1. - smoothstep(0., 4., k))).normalized())
			st.set_color(fabric.darkened(.073 if k in [9, 12, 18, 20] else .021 + grain))
			st.add_vertex(p * .001)
			if k > 0:
				var m := base + k * STEPS
				var b := m + i
				var c := m + (i + 1) % STEPS
				for j in [b - STEPS, c - STEPS, b, c - STEPS, c, b]:
					st.add_index(j)
	return base + ROWS.size() * STEPS


static func _front(st: SurfaceTool, chest: int, start: int) -> void:
	# 衬衫在领带末端下方续接，沿腰线收入裤腰。两片白大褂从原驳领下方接至贴袋上沿，
	# 上半身全沿用原来胸骨权重，俯身时不会把腰线从衣襟上拉开。
	const SHIRT := [
		[1211, 193], [1181, 205], [1152, 213], [1092, 215], [1039, 215],
		[1002, 216], [983, 213], [968, 209], [958, 199]
	]
	const WAIST := [[982, 208], [980, 216], [976, 218], [950, 218], [946, 215], [937, 198]]
	const PANELS := [
		# 高度、内沿横距、前幅深度、侧缝横距、侧缝深度，单位为毫米。
		[1503, 72, 61, 111, -18], [1487, 73, 85, 157, -11],
		[1461, 74, 107, 204, -15], [1426, 73, 129, 215, -21],
		[1390, 69, 146, 209, -24], [1342, 66, 169, 200, -27],
		[1305, 63, 181, 195, -29], [1263, 61, 190, 193, -31],
		[1210, 58, 198, 191, -35], [1193, 57, 201, 191, -39],
		[1142, 56, 219, 190, -42], [1104, 54, 220, 191, -44],
		[1062, 53, 221, 192, -44], [1027, 52, 221, 194, -43],
		[988, 52, 222, 196, -40], [949, 54, 221, 198, -39],
		[924, 56, 216, 197, -37], [906, 58, 205, 189, -35], [890, 61, 188, 181, -34]
	]
	const STEPS := 32
	for section in [SHIRT, WAIST]:
		var belt: bool = section == WAIST
		var tone := Color("30363e" if belt else "fff8e9").srgb_to_linear()
		for row in section:
			for i in STEPS + 1:
				var u := (i - STEPS * .5) / (STEPS * .5)
				var p := Vector3(83. * u, row[0], row[1] - 9. * u * u)
				st.set_normal(Vector3(.21 * u, 0., 1.).normalized())
				st.set_color(tone.darkened(.095 if i in [14, 18] and not belt else .008))
				st.set_bones(PackedInt32Array([chest, 0, 0, 0]))
				st.set_weights(PackedFloat32Array([1., 0., 0., 0.]))
				st.add_vertex(p * .001)
	for side in [-1., 1.]:
		for row in PANELS:
			for i in STEPS + 1:
				var a := i * PI * .5 / STEPS
				var x := lerpf(row[1], row[3], sin(a))
				var z := lerpf(row[4], row[2], cos(a))
				# 驳领和听诊器是另外的实物网格，驳口向腋下收窄，在金属管后留出厚度。
				var tuck := smoothstep(1140., 1260., row[0]) * (1. - smoothstep(1420., 1480., row[0]))
				z -= 25. * tuck * sin(2. * a)
				var seam := 1. - smoothstep(0., .12, a)
				z += 1.6 * seam + .83 * sin(a * 14. + row[0] * .012) * sin(a * 2.)
				var normal := Vector3(side * (sin(a) * (row[2] - row[4]) + 50. * tuck * cos(2. * a)),
					79. * smoothstep(1170., 1470., row[0]) * cos(a), cos(a) * (row[3] - row[1]))
				st.set_normal(normal.normalized())
				var tone := Color("f7f6f3").srgb_to_linear()
				st.set_color(tone.darkened(.12 if i == 1 else .017 + .018 * sin(a * 11.)))
				st.set_bones(PackedInt32Array([chest, 0, 0, 0]))
				st.set_weights(PackedFloat32Array([1., 0., 0., 0.]))
				st.add_vertex(Vector3(side * x, row[0], z) * .001)
	var sections := [SHIRT, WAIST, PANELS, PANELS]
	for n in sections.size():
		var section: Array = sections[n]
		for k in range(1, section.size()):
			for i in STEPS:
				var b := start + k * (STEPS + 1) + i
				var face := [b - STEPS - 1, b - STEPS, b, b - STEPS, b + 1, b]
				if n == 2:
					face.reverse()
				for j in face:
					st.add_index(j)
		start += section.size() * (STEPS + 1)
