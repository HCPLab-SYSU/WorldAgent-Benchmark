extends RefCounted
## 科尔的五指与右袖同绑 ElbowR，右手局部握姿沿用他的指甲、掌纹、UV 和蒙皮。
const CENTER := Vector3(-.193, .789, .087)


static func bend(source: ArrayMesh) -> ArrayMesh:
	var result := ArrayMesh.new()
	var surfaces: Array = source.get("_surfaces")
	for s in source.get_surface_count():
		var material := source.surface_get_material(s)
		if not material or material.resource_name != "Hands":
			continue
		var arrays := source.surface_get_arrays(s)
		var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
		var normals: PackedVector3Array = arrays[Mesh.ARRAY_NORMAL]
		for i in vertices.size():
			if vertices[i].x < 0.:
				vertices[i] = _bend(vertices[i])
				normals[i] = Vector3.ZERO
		var index: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
		for j in range(0, index.size(), 3):
			var a := index[j]
			if vertices[a].x >= 0.:
				continue
			var b := index[j+1]
			var c := index[j+2]
			var n := (vertices[c] - vertices[a]).cross(vertices[b] - vertices[a]).normalized()
			normals[a] += n
			normals[b] += n
			normals[c] += n
		for i in vertices.size():
			if vertices[i].x < 0.:
				normals[i] = normals[i].normalized()
		var hands := ArrayMesh.new()
		hands.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
		hands.surface_set_material(0, material)
		hands.surface_set_name(0, source.surface_get_name(s))
		surfaces[s] = hands.get("_surfaces")[0]
		break
	result.set("_surfaces", surfaces)
	return result


static func _bend(p: Vector3) -> Vector3:
	# 末节从铜沿下侧扣回，拇指抵住底座。让指腹沿侧壁的圆弧贴合。
	var q := p - CENTER
	var curl := 1. - smoothstep(.727, .797, p.y)
	var thumb := smoothstep(.102, .122, p.z) * smoothstep(.792, .81, p.y) * (1. - smoothstep(.832, .86, p.y))
	var edge := Vector2(q.x, q.y).rotated(.43 * curl)
	edge.x += .012 * thumb * smoothstep(-.245, -.205, p.x)
	var radius := edge.length()
	# 贴住底座及顶面的指腹稍收紧，保留腕口的原始截面。
	q.z -= .008 * thumb + .0035 * curl * signf(q.z) * smoothstep(.022, .040, absf(q.z))
	var side := smoothstep(.028, .032, absf(q.z))
	var pad := .0583 + .0036 * smoothstep(.003, .015, absf(q.z))
	var wrap := (1. - smoothstep(.812, .858, p.y)) * smoothstep(.052, .10, p.z)
	var radial := radius - wrap * (.002 + .0038 * curl)
	radial = maxf(radial, pad + .38 * (radial - pad + .005))
	var press := maxf(thumb, side) * (1. - smoothstep(.836, .865, p.y))
	edge *= lerpf(maxf(radial, pad), radius, press) / radius
	if press > .0 and edge.length() < .0619:
		q.z = signf(q.z) * maxf(absf(q.z), .0305)
	return Vector3(edge.x, edge.y, q.z) + CENTER
