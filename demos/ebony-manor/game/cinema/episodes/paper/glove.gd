extends MeshInstance3D
## 侦探的左手套。掌心向下，拇指搭在纸面，食指和中指从下方托住。
const PALM := Basis(Vector3.DOWN, Vector3.LEFT, Vector3.FORWARD)


func build(actor: Node3D):
	# 侦探的右手是单独制作的握把，左手在服装的第二块裁片。
	var part := actor.find_child("Tailoring", true, false) as MeshInstance3D
	var arrays := part.mesh.surface_get_arrays(1)
	arrays[Mesh.ARRAY_BONES] = null
	arrays[Mesh.ARRAY_WEIGHTS] = null
	var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var normals: PackedVector3Array = arrays[Mesh.ARRAY_NORMAL]
	for i in vertices.size():
		var p := vertices[i]
		var finger := Vector3(7.205, 2.988, .405) + PALM * (p * 10.)
		var pressure := smoothstep(-1.08, -.86, finger.x)
		if p.x < .298 and p.y > .78:
			finger.y = lerpf(finger.y, maxf(.018, finger.y - .046), pressure)
		else:
			finger.y = lerpf(finger.y, minf(0., finger.y + .024), pressure)
		vertices[i] = finger
		normals[i] = PALM * normals[i]
	mesh = ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	material_override = part.get_active_material(1)


func sample(frame: float):
	var leave := smoothstep(31., 55., frame)
	position = Vector3(-2.68 * leave, .546 + .03 * leave, -.4 * leave)
	rotation.x = -.23 * leave
	visible = frame < 55.
