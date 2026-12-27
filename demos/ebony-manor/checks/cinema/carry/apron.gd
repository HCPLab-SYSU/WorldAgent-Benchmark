extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/carry/apron.gd
## 对真实空手裁片沿正面逐行投射。肩带末端、原袖下的残片、腰封都应收在前片以内。
const Cast = preload("res://actors/cast.gd")
const Carry = preload("res://cinema/blocking/carry.gd")


func _initialize():
	_run.call_deferred()


static func _surface(mesh: Mesh, i: int) -> TriangleMesh:
	var data := mesh.surface_get_arrays(i)
	var points: PackedVector3Array = data[Mesh.ARRAY_VERTEX]
	var faces := PackedVector3Array()
	for vertex in data[Mesh.ARRAY_INDEX]:
		faces.append(points[vertex])
	var skin := TriangleMesh.new()
	skin.create_from_faces(faces)
	return skin


static func _clearance(apron: TriangleMesh, uniform: TriangleMesh, trim: TriangleMesh) -> float:
	var gap := INF
	for section in [[960, 1014, 150], [1015, 1169, 136], [1170, 1198, 122], [1199, 1218, 107], [1219, 1226, 90]]:
		for y in range(section[0], section[1] + 1, 2):
			for x in range(-section[2], section[2] + 1, 2):
				var from := Vector3(x, y, 500) * .001
				var outer := apron.intersect_ray(from, Vector3.FORWARD)
				if outer.is_empty():
					push_error("围裙前片漏缝 %s" % from)
					return -INF
				for under in [uniform, trim]:
					var inner: Dictionary = under.intersect_ray(from, Vector3.FORWARD)
					if not inner.is_empty():
						gap = minf(gap, outer.position.z - inner.position.z)
	return gap


func _run():
	var cast := Cast.new()
	root.add_child(cast)
	cast.add_actor("maid")
	var actor: Node3D = cast.nodes.maid
	actor.visible = true
	var carry := Carry.new()
	var film: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	var body := actor.find_child("Tailoring", true, false) as MeshInstance3D
	var trim := actor.find_child("Adornments", true, false) as MeshInstance3D
	var original := body.mesh
	var worn: Mesh
	var ok := true
	for index in [70, 82, 85, 156, 231, 70, 231]:
		var cut: Dictionary = film.cuts[index]
		carry.update(cast, {"actors":["maid"]}, cut, (cut.start + cut.duration * .5) / 30.)
		if index == 70:
			ok = ok and body.mesh == original
		elif not worn:
			worn = body.mesh
		else:
			ok = ok and body.mesh == worn
	if worn and worn.get_surface_count() == original.get_surface_count() + 2:
		var panel := worn.get_surface_count() - 1
		var gap := _clearance(_surface(worn, panel), _surface(worn, 0), _surface(trim.mesh, 0))
		print("露西空手围裙与衣料的最小采样间隔 %.3f 毫米" % (gap * 1000.))
		ok = ok and gap >= .0005 and is_finite(gap)
	else:
		ok = false
	carry.reset()
	ok = ok and body.mesh == original
	cast.free()
	quit(0 if ok else 1)
