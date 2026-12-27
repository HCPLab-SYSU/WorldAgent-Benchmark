extends MeshInstance3D
## 车道上积了约七厘米雪。雪面和庄园庭园共用同一片晶体纹理与光照。
## 南边是信箱，鞋跟在南，鞋尖向北。镜头靠近时能看到鞋腰和皮鞋后跟的分界。
const LEVEL := .072
const FIRST := Vector3(.49, LEVEL, 21.57)
const STEP := .485
const COUNT := 10


static func center(i: int) -> Vector3:
	var inward := .26 * smoothstep(0., 6., i)
	return FIRST - Vector3(inward + (.165 if i % 2 else 0.), 0., i * STEP)


# 局部坐标以米计。前掌略宽，足弓内侧收窄，后跟一端平切。
static func impression(p: Vector2, side: float) -> Vector2:
	p.x += .003 * sin(158. * p.y) + .002 * sin(237. * p.x)
	var toe := Vector2((p.x + .005 * side) / .056, (p.y + .067) / .09).length()
	var heel := Vector2(p.x / .044, (p.y - .098) / .053).length()
	var arch := Vector2((p.x - .012 * side) / .029, (p.y - .015) / .077).length()
	var d := minf(minf(toe, maxf(heel, 1. + (.055 - p.y) * 20.)), arch + .25)
	var rim := 1. - smoothstep(.04, .62, absf(d - 1.23))
	var depth := 1. - smoothstep(.7, 1.24, d)
	var press := depth * (1. - .47 * smoothstep(.0, .035, p.y) * (1. - smoothstep(.045, .069, p.y)))
	return Vector2(.009 * rim - .037 * press, press)


func _init():
	name = "Snowdrift"
	# 只有足迹通道需要毫米网格。车道两侧和尽头的积雪渐渐没入原地面。
	var xs := PackedFloat32Array()
	var zs := PackedFloat32Array()
	for i in range(-24, 0):
		xs.append(-.13 + i * .112)
	for i in 101:
		xs.append(-.13 + i * .008)
	for i in range(1, 21):
		xs.append(.67 + i * .112)
	for i in range(-18, 0):
		zs.append(16.96 + i * .16)
	for i in 487:
		zs.append(16.96 + i * .01)
	for i in range(1, 67):
		zs.append(21.82 + i * .16)
	var w := xs.size()
	var h := zs.size()
	var pts := PackedVector3Array()
	var normals := PackedVector3Array()
	var colors := PackedByteArray()
	var uvs := PackedVector2Array()
	var indices := PackedInt32Array()
	colors.resize(4 * w * h)
	normals.resize(w * h)
	indices.resize((w - 1) * (h - 1) * 6)
	for row in h:
		var z := zs[row]
		var step := roundi((FIRST.z - z) / STEP)
		var side := 1. if step % 2 == 0 else -1.
		var mark := center(step)
		var end := smoothstep(14.56, 15.71, z) * (1. - smoothstep(28., 32., z))
		var border := 2.26 + .136 * sin(z * 1.7) + .079 * sin(z * 2.9)
		for col in w:
			var x := xs[col]
			var k := row * w + col
			var verge := smoothstep(1.49, border, absf(x))
			var y := LEVEL - (1. - end) * .119 - .151 * verge
			y += .003 * sin(x * 5. + z * 2.1) + .002 * cos(z * 9. - x * 3.)
			var tint := 0.
			if step >= 0 and step < COUNT and absf(x - mark.x) < .15:
				var p := Vector2(x - mark.x, z - mark.z).rotated(-side * .088 - .059)
				var pit := impression(p, side)
				y += pit.x
				tint = pit.y
			pts.append(Vector3(x, y, z))
			uvs.append(Vector2(x, z) * .128)
			colors[k * 4] = 255 - roundi(137. * tint)
			colors[k * 4 + 1] = 255 - roundi(113. * tint)
			colors[k * 4 + 2] = 255 - roundi(85. * tint)
			colors[k * 4 + 3] = 36
			if row and col:
				var n := ((row - 1) * (w - 1) + col - 1) * 6
				indices[n] = k - w - 1
				indices[n + 1] = k - w
				indices[n + 2] = k - 1
				indices[n + 3] = k - w
				indices[n + 4] = k
				indices[n + 5] = k - 1
	for k in pts.size():
		var dx := pts[k + 1] - pts[k - 1] if k % w > 0 and k % w < w - 1 else Vector3.RIGHT
		var dz := pts[k + w] - pts[k - w] if k >= w and k + w < pts.size() else Vector3.BACK
		normals[k] = dz.cross(dx).normalized()
	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = pts
	arrays[Mesh.ARRAY_NORMAL] = normals
	arrays[Mesh.ARRAY_CUSTOM0] = colors
	arrays[Mesh.ARRAY_TEX_UV] = uvs
	arrays[Mesh.ARRAY_INDEX] = indices
	var surface := ArrayMesh.new()
	surface.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays, [], {},
		Mesh.ARRAY_FORMAT_CUSTOM0 | (Mesh.ARRAY_CUSTOM_RGBA8_UNORM << Mesh.ARRAY_FORMAT_CUSTOM0_SHIFT))
	mesh = surface
