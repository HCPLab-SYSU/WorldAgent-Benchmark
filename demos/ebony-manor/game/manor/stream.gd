extends RefCounted


## Native little-endian surface arrays. Stream fast enough for one-room load increments.
static func build(block: Dictionary, material: RefCounted, trees: Array) -> Dictionary:
	var f := FileAccess.get_file_as_bytes("res://art/estate/" + block.id + ".bin")
	var raw := f.decompress(int(block.size), FileAccess.COMPRESSION_GZIP)
	assert(raw.size() == block.size)
	var offset := 0
	var root := Node3D.new()
	root.name = block.id
	var parts := []
	var lamps := []
	for p: Dictionary in block.parts:
		var n := int(p.vertices)
		var a := []
		a.resize(Mesh.ARRAY_MAX)
		a[Mesh.ARRAY_VERTEX] = raw.slice(offset, offset + n * 12).to_vector3_array()
		offset += n * 12
		a[Mesh.ARRAY_NORMAL] = raw.slice(offset, offset + n * 12).to_vector3_array()
		offset += n * 12
		a[Mesh.ARRAY_CUSTOM0] = raw.slice(offset, offset + n * 4)
		offset += n * 4
		a[Mesh.ARRAY_TEX_UV] = raw.slice(offset, offset + n * 8).to_vector2_array()
		offset += n * 8
		var count := int(p.indexCount) * 4
		a[Mesh.ARRAY_INDEX] = raw.slice(offset, offset + count).to_int32_array()
		offset += count
		var mesh := ArrayMesh.new()
		mesh.add_surface_from_arrays(
			Mesh.PRIMITIVE_TRIANGLES,
			a,
			[],
			{},
			Mesh.ARRAY_FORMAT_CUSTOM0 | (Mesh.ARRAY_CUSTOM_RGBA8_UNORM << Mesh.ARRAY_FORMAT_CUSTOM0_SHIFT)
		)
		if p.kind == "door":
			var extent := mesh.get_aabb().size
			p.half_width = .5 * (extent.x if int(p.side) % 2 == 0 else extent.z)
			p.height = mesh.get_aabb().end.y - p.anchor[1]
		mesh.surface_set_material(0, material.finish(p))
		var item: Node3D
		if p.kind == "tree":
			var forest := MultiMeshInstance3D.new()
			forest.multimesh = MultiMesh.new()
			forest.multimesh.transform_format = MultiMesh.TRANSFORM_3D
			forest.multimesh.mesh = mesh
			forest.multimesh.instance_count = trees.size()
			for i in trees.size():
				var t = trees[i]
				forest.multimesh.set_instance_transform(
					i, Transform3D(Basis(Vector3.UP, t[3]).scaled(Vector3.ONE * t[2]), Vector3(t[0], 0, t[1]))
				)
			item = forest
		else:
			var one := MeshInstance3D.new()
			one.mesh = mesh
			one.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_DOUBLE_SIDED
			item = one
		item.name = "%s_%03d" % [p.kind, parts.size()]
		root.add_child(item)
		p.view = item
		p.pivot = Vector3(p.anchor[0], p.anchor[1], p.anchor[2])
		parts.append(p)
		for l in p.lights:
			l.point = Vector3(l.p[0], l.p[1], l.p[2])
			l.view = item
			lamps.append(l)
	assert(offset == raw.size())
	return {"root": root, "parts": parts, "lamps": lamps}
