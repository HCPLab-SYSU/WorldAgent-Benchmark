extends "res://cinema/evidence/workshop.gd"
## 检查台与剧情摄影台共用木纹、金属、皮革、旋制剖面和切边工艺。
## 新增沿曲线拉制的铜丝、编绳及细缝，均不改动剧情中已装配的材质。


func _init():
	super()
	_tint("bronze", "brass", "bc7741", .68, .40)
	_tint("alloy", "brass", "cc9855", .66, .34)
	_tint("bright", "gold", "ffe6a0", .45, .26)
	_tint("verdigris", "paper", "407669", .16, .68)
	_tint("lime", "paper", "bbd3bf", .02, .95)
	_tint("indigo", "blue", "244b92", .025, .54)
	_tint("cobalt", "ivory", "143978", .025, .27)
	_tint("china", "ivory", "fff9ec", .03, .23)
	_tint("biscuit", "paper", "996b47", .025, .81)
	_tint("hide_dark", "hide", "46251e", .01, .52)
	_tint("tawny", "hide", "80402a", .035, .49)
	_tint("pitch", "hide", "241818", .01, .76)
	_tint("gilt", "gold", "efd390", .48, .4)
	_tint("twine", "paper", "f5e9cf", .01, .7)
	_tint("flax", "paper", "b99161", .02, .74)
	_tint("thread", "wax", "d3372a", .02, .6)
	_tint("teal", "green", "135052", .045, .44)
	_tint("iron", "brass", "627884", .76, .39)
	_tint("nickel", "steel", "cedbd7", .73, .31)
	_tint("cinnabar", "red", "dc3827", .06, .43)
	_age_materials()


## 以相同的细粒图调制铜、铁和皮革的色泽与粗糙度。贴图随局部坐标转动。
func _age_materials():
	const N := 192
	var noise := FastNoiseLite.new()
	noise.seed = 214
	noise.frequency = .041
	noise.fractal_octaves = 6
	noise.fractal_gain = .623
	var surface := noise.get_seamless_image(N, N)
	var tone := Image.create(N, N, false, Image.FORMAT_RGB8)
	var grain := Image.create(N, N, false, Image.FORMAT_L8)
	for y in N:
		for x in N:
			var q := surface.get_pixel(x, y).r
			var v := .864 + .136 * smoothstep(.11, .67, q)
			tone.set_pixel(x, y, Color(v, v, v))
			var m := .732 + .268 * smoothstep(.137, .73, q)
			grain.set_pixel(x, y, Color(m, m, m))
	tone.generate_mipmaps()
	grain.generate_mipmaps()
	var tint := ImageTexture.create_from_image(tone)
	var wear := ImageTexture.create_from_image(grain)
	for key in ["bronze", "patina", "alloy", "tawny", "hide_dark", "pitch", "iron", "nickel"]:
		var m: StandardMaterial3D = _mats[key]
		m.albedo_texture = tint
		m.roughness_texture = wear
		m.roughness = minf(1., m.roughness * 1.13)
		m.uv1_triplanar = true
		m.uv1_scale = Vector3(.91, 1.41, .91)


func _tint(id: String, source: String, hex: String, metal: float, rough: float):
	var mat: StandardMaterial3D = _mats[source].duplicate()
	mat.albedo_color = Color(hex)
	mat.metallic = metal
	mat.roughness = rough
	_mats[id] = mat


## 方向参数是局部 Y 轴。分组后可以在装饰面平放细工，再把整组转到工件表面。
func mount(parent, tag: String, p: Vector3, normal: Vector3) -> Node3D:
	var node := group(parent, tag, p)
	node.quaternion = Quaternion(Vector3.UP, normal.normalized())
	return node


## 沿曲线平行移动截面，依据下一段切向投影上一截面的径向轴，防止编线突然翻面。
func tube(parent, finish: String, knots: PackedVector3Array, radius: float,
		subdivisions := 4, sides := 10, end_scale := 1.) -> MeshInstance3D:
	var path := PackedVector3Array()
	var n := knots.size()
	for j in n - 1:
		var a := knots[maxi(0, j - 1)]
		var b := knots[j]
		var c := knots[j + 1]
		var d := knots[mini(j + 2, n - 1)]
		for k in subdivisions:
			path.append(b.cubic_interpolate(c, a, d, float(k) / subdivisions))
	path.append(knots[-1])
	var out := SurfaceTool.new()
	out.begin(Mesh.PRIMITIVE_TRIANGLES)
	var u := Vector3.BACK
	for j in path.size():
		var tangent := path[mini(j + 1, path.size() - 1)] - path[maxi(j - 1, 0)]
		tangent = tangent.normalized()
		if j == 0 and absf(tangent.dot(u)) > .94:
			u = Vector3.RIGHT
		u = (u - tangent * tangent.dot(u)).normalized()
		var v := tangent.cross(u)
		var r := radius * lerpf(1., end_scale, float(j) / (path.size() - 1))
		for i in sides:
			var angle := TAU * i / sides
			var radial := u * cos(angle) + v * sin(angle)
			out.set_normal(radial)
			out.add_vertex(path[j] + radial * r)
			if j > 0:
				var index := j * sides + i
				var next := j * sides + (i + 1) % sides
				for t in [index - sides, index, next, next, next - sides, index - sides]:
					out.add_index(t)
	return mesh(parent, out.commit(), finish)


## 细针脚使用单位圆柱，长度变化留在变换中，便于合批。
func stitch(parent, finish: String, a: Vector3, b: Vector3, r: float):
	var node := disk(parent, finish, (a + b) * .5, .05, 1.)
	node.quaternion = Quaternion(Vector3.UP, a.direction_to(b))
	node.scale = Vector3(r / .05, a.distance_to(b), r / .05)


func arc(parent, finish: String, radius: float, y: float, thickness: float, start: float,
		stop: float, steps := 36) -> MeshInstance3D:
	var points := PackedVector3Array()
	for k in steps + 1:
		var a := lerpf(start, stop, float(k) / steps)
		points.append(Vector3(sin(a) * radius, y, cos(a) * radius))
	return tube(parent, finish, points, thickness, 1)


func petal(parent, finish: String, p: Vector3, extent: Vector3, angle: float) -> MeshInstance3D:
	var node := ball(parent, finish, p, extent)
	node.rotation.y = angle
	return node


## 静止的工件只有一个旋转轴；重复出现的小针脚、点纹和滚花按材质与几何合批。
func collect(root: Node3D):
	var repeat := {}
	_gather(root, Transform3D.IDENTITY, repeat)
	for by_material in repeat.values():
		for items in by_material.values():
			if items.size() < 4:
				continue
			var first: MeshInstance3D = items[0][0]
			var shapes := MultiMesh.new()
			shapes.transform_format = MultiMesh.TRANSFORM_3D
			shapes.mesh = first.mesh
			shapes.instance_count = items.size()
			var batch := MultiMeshInstance3D.new()
			batch.multimesh = shapes
			batch.material_override = first.material_override
			root.add_child(batch)
			for i in items.size():
				shapes.set_instance_transform(i, items[i][1])
				items[i][0].free()


func _gather(node: Node3D, pose: Transform3D, groups: Dictionary):
	for child in node.get_children():
		var relative: Transform3D = pose * child.transform
		if child is MeshInstance3D and not child.get_child_count():
			if not groups.has(child.mesh):
				groups[child.mesh] = {}
			var by_material: Dictionary = groups[child.mesh]
			if not by_material.has(child.material_override):
				by_material[child.material_override] = []
			by_material[child.material_override].append([child, relative])
		elif child is Node3D:
			_gather(child, relative, groups)

