extends Node3D
## 从大厅原琴分出 A4、D5、E5 与升 C5。白键和黑键有不同的键高、支点和行程。
const PITCH := .02656
const C5 := 4.5 * PITCH
const TOP := .7475
const HINGE := .521
const ANGLE := .038
const SHARP := 3
const POSITIONS := [C5 - 2. * PITCH, C5 + PITCH, C5 + 2. * PITCH, C5 + .5 * PITCH]
const HEIGHTS := [TOP, TOP, TOP, .7825]
const PIVOTS := [HINGE, HINGE, HINGE, .5135]
const ANGLES := [ANGLE, ANGLE, ANGLE, .055]
var concert: MeshInstance3D
var _keys: Array[MeshInstance3D] = []
var _prior: bool


func setup(hall: Node3D):
	for part: MeshInstance3D in hall.find_children("*", "MeshInstance3D", true, false):
		if part.mesh and part.mesh.get_surface_count() == 10 and part.mesh.surface_get_material(7).resource_name == "Ivory":
			concert = part
			break
	var surfaces: Array = concert.mesh.get("_surfaces")
	surfaces[7] = _separate(7, [0, 1, 2])
	surfaces[5] = _separate(5, [SHARP])
	var cabinet := MeshInstance3D.new()
	cabinet.mesh = ArrayMesh.new()
	cabinet.mesh.set("_surfaces", surfaces)
	add_child(cabinet)


func _separate(surface: int, slots: Array) -> Dictionary:
	var arrays := concert.mesh.surface_get_arrays(surface)
	var points: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var index: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
	var pieces: Array[PackedInt32Array] = []
	for i in slots.size() + 1:
		pieces.append(PackedInt32Array())
	for j in range(0, index.size(), 3):
		var center := (points[index[j]] + points[index[j+1]] + points[index[j+2]]) / 3.
		var group := slots.size()
		if center.y < .8 and center.y > .70 and center.z > .51 and center.z < .77:
			for i in slots.size():
				if absf(center.x - POSITIONS[slots[i]]) < PITCH * .5:
					group = i
					break
		pieces[group].append_array(index.slice(j, j+3))
	for i in pieces.size():
		var mesh := ArrayMesh.new()
		arrays[Mesh.ARRAY_INDEX] = pieces[i]
		mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
		mesh.surface_set_material(0, concert.get_active_material(surface))
		if i == slots.size():
			return mesh.get("_surfaces")[0]
		var key := MeshInstance3D.new()
		key.mesh = mesh
		add_child(key)
		_keys.append(key)
	return {}


func press(i: int, push: float):
	var hinge := Vector3(POSITIONS[i], HEIGHTS[i], PIVOTS[i])
	var rotation := Basis(Vector3.RIGHT, ANGLES[i] * push)
	_keys[i].transform = Transform3D(rotation, hinge - rotation * hinge)


func play():
	_prior = concert.visible
	concert.hide()


func restore():
	if is_instance_valid(concert):
		concert.visible = _prior
