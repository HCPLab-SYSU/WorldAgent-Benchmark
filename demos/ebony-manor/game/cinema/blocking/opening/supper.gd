extends RefCounted
## 接十三席的空桌。主人刚起身，拉开桌首的椅子，桌布、餐垫和原有八席保留原位。
const Banquet = preload("res://cinema/episodes/dinner/banquet.gd")
const TABLE := &"opening_table"
const POSITIONS := [Vector3(17.602, 0., 5.062), Vector3(16.518, 0., 6.708),
	Vector3(15.036, 0., 3.397), Vector3(16.637, 0., 3.383)]


static func _vacate(source: ArrayMesh) -> ArrayMesh:
	var seating := Banquet.extend(source)
	if not seating:
		return null
	var data := seating.surface_get_arrays(0)
	var points: PackedVector3Array = data[Mesh.ARRAY_VERTEX]
	# 最后一席的前 2343 个点是桌面餐具，后半段为扇背椅。往后抽开，斜放在主人右后方。
	var normals: PackedVector3Array = data[Mesh.ARRAY_NORMAL]
	var center := Banquet.CENTER + Vector3(2.71, 0., .0)
	for i in range(points.size() - (Banquet.NEXT - Banquet.NORTH) + 2343, points.size()):
		points[i] = center + (points[i] - center).rotated(Vector3.UP, .31) + Vector3(.39, 0., .926)
		normals[i] = normals[i].rotated(Vector3.UP, .31)
	data[Mesh.ARRAY_NORMAL] = normals
	data[Mesh.ARRAY_VERTEX] = points
	data[Mesh.ARRAY_TANGENT] = null
	var display := ArrayMesh.new()
	display.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, data, [], {}, Banquet.FORMAT)
	display.surface_set_material(0, seating.surface_get_material(0))
	return display


static func dress(host: Node3D, stage) -> void:
	if not stage or (stage is Dictionary and not stage.has("sections")):
		return
	if not host.has_meta(TABLE):
		var furniture := Banquet.furniture(stage)
		if not furniture:
			return
		var clear := _vacate(furniture.mesh)
		if not clear:
			return
		host.set_meta(TABLE, [furniture, furniture.mesh, clear])
	var scene: Array = host.get_meta(TABLE)
	if scene[0].mesh != scene[2]:
		scene[0].mesh = scene[2]


static func reset(host: Node3D) -> void:
	if host and host.has_meta(TABLE):
		var scene: Array = host.get_meta(TABLE)
		if is_instance_valid(scene[0]) and scene[0].mesh == scene[2]:
			scene[0].mesh = scene[1]
