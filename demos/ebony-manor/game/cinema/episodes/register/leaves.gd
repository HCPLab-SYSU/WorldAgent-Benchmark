extends RefCounted
## 与摄影台同用分米。平摊时的书口、装订沟、折角和纸面墨迹共用高度函数。
const WIDTH := 2.13
const HALF := 1.434
const NX := 54
const NZ := 38


static func stock(w):
	# 旧纸上细密的横纤维，翻页时用纸张自身的 UV，纹理不随镜头游动。
	var paper: StandardMaterial3D = w._mats.paper.duplicate()
	paper.cull_mode = BaseMaterial3D.CULL_DISABLED
	paper.albedo_color = Color("f0ddb5")
	paper.vertex_color_use_as_albedo = true
	paper.normal_scale = .18
	paper.uv1_triplanar = false
	paper.uv1_scale = Vector3(2.3, 4.7, 1.)
	paper.roughness = .88
	var pulp := FastNoiseLite.new()
	pulp.frequency = .166
	pulp.fractal_octaves = 4
	var texture := pulp.get_seamless_image(256, 256)
	var bytes := texture.get_data()
	for i in bytes.size():
		bytes[i] = 233 + bytes[i] * 22 / 255
	texture = Image.create_from_data(256, 256, false, Image.FORMAT_L8, bytes)
	texture.generate_mipmaps()
	paper.albedo_texture = ImageTexture.create_from_image(texture)
	w._mats["rag"] = paper


static func height(x: float, z: float) -> float:
	var edge := absf(x)
	var body := .144 if x < 0. else .281
	var trough := (.193 - body) * exp(-edge * 14.)
	var bow := .015 * sin(edge * PI / WIDTH) + .002 * sin(z * 6.7 + x * 2.2)
	var corner := maxf(0., edge - z - 3.07)
	var crease := .0048 * exp(-absf(edge - z - 3.05) * 53.)
	return body + trough + bow + .28 * corner * corner + crease


static func _shade(x: float, z: float) -> Color:
	var margin := maxf(absf(z) / HALF, x / WIDTH)
	var age := .46 * exp(-x * 16.) + .22 * pow(margin, 17.)
	age += .085 * exp(-absf(x - z - 3.05) * 41.)
	return Color(1. - age * .48, .99 - age * .68, .968 - age * .79)


static func leaf(left: bool, phase := -1.) -> ArrayMesh:
	# 将每条横向纸纤维等分，逐段绕书脊旋转。页脚略滞后于页眉，弧长保持不变。
	var vertices := PackedVector3Array()
	var colors := PackedColorArray()
	var uv := PackedVector2Array()
	var indices := PackedInt32Array()
	var normal := PackedVector3Array()
	var tangents := PackedFloat32Array()
	var moving := phase >= 0.
	for j in NZ + 1:
		var v := float(j) / NZ
		var z := (2. * v - 1.) * HALF
		var arc := Vector2.ZERO
		for i in NX + 1:
			var u := float(i) / NX
			var x := u * WIDTH
			var p := Vector3(-x if left else x, 0., z)
			if moving:
				if i:
					var bend := 1.18 * (u - .5) + .32 * (.5 - v)
					var angle := phase * PI + sin(phase * PI) * bend
					arc += Vector2(cos(angle), sin(angle)) * (WIDTH / NX)
				p.x = arc.x
				p.y = .009 + arc.y + lerpf(height(x, z), height(-x, z), phase)
			else:
				p.y = height(p.x, z)
			vertices.append(p)
			colors.append(_shade(x, z))
			uv.append(Vector2(u, v))
			if i and j:
				var n := j * (NX + 1) + i
				for k in [n - NX - 2, n - NX - 1, n, n, n - 1, n - NX - 2]:
					indices.append(k)
	for j in NZ + 1:
		for i in NX + 1:
			var n := j * (NX + 1) + i
			var dx := vertices[n + int(i < NX)] - vertices[n - int(i > 0)]
			var dz := vertices[n + (NX+1) * int(j < NZ)] - vertices[n - (NX+1) * int(j > 0)]
			normal.append(dz.cross(dx).normalized())
			var tangent := dx.normalized()
			tangents.append(tangent.x)
			tangents.append(tangent.y)
			tangents.append(tangent.z)
			tangents.append(-1.)
	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = vertices
	arrays[Mesh.ARRAY_NORMAL] = normal
	arrays[Mesh.ARRAY_TANGENT] = tangents
	arrays[Mesh.ARRAY_TEX_UV] = uv
	arrays[Mesh.ARRAY_COLOR] = colors
	arrays[Mesh.ARRAY_INDEX] = indices
	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	return mesh


static func bind(w, parent: Node3D, ledger: bool):
	var cover := "wine" if ledger else "green"
	w.block(parent, cover, Vector3(0., .034, 0.), Vector3(4.41, .067, 2.958))
	for side in [-1., 1.]:
		var y := .134 if side < 0. else .272
		var count := 8 if side < 0. else 22
		var step := (y - .066) / count
		for i in count:
			var edge := .008 * cos(i * 4.14)
			w.block(parent, "paper" if i % 4 else "folio", Vector3(side * 1.165, .066 + step * (i + .5), 0.),
				Vector3(1.923 + edge, step, 2.857 + .009 * sin(i)))
		w.mesh(parent, leaf(side < 0.), "rag")
		for end in [-1., 1.]:
			w.line(parent, "brass", Vector3(side * 2.17,.068,end * 1.24),
				Vector3(side * 2.17,.068,end * 1.439), .007)
			w.line(parent, "brass", Vector3(side * 2.17,.068,end * 1.439),
				Vector3(side * 1.924,.068,end * 1.439), .007)
	w.block(parent, cover, Vector3(0., .112, 0.), Vector3(.176,.097,2.898))
	for z in [-1.28, -.76, .0, .76, 1.28]:
		w.line(parent, "seam", Vector3(-.037, .174, z), Vector3(.035, .227, z), .006)
