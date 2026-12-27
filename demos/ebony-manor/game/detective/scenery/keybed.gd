extends Node3D
## The same 88-key concert grand as the film. Only keys used by the playable
## score receive separate hinges. The original instrument is restored on exit.
const Keys = preload("res://cinema/episodes/keys/keyboard.gd")
const WHITE := [48, 52, 55, 72, 76, 79]
const BLACK := [66, 68, 70]
const STEPS := {48: -9.5, 52: -7.5, 55: -5.5, 66: 1., 68: 2., 70: 3., 72: 4.5, 76: 6.5, 79: 8.5}
var original: MeshInstance3D
var _pieces := {}
var _shown := false
var _was_visible := false


func prepare(hall: Node3D) -> void:
	for part: MeshInstance3D in hall.find_children("*", "MeshInstance3D", true, false):
		if part.mesh and part.mesh.get_surface_count() == 10 and part.mesh.surface_get_material(7).resource_name == "Ivory":
			original = part
			break
	var surfaces: Array = original.mesh.get("_surfaces")
	surfaces[7] = _extract(7, WHITE)
	surfaces[5] = _extract(5, BLACK)
	var body := MeshInstance3D.new()
	body.name = "Cabinet"
	body.mesh = ArrayMesh.new()
	body.mesh.set("_surfaces", surfaces)
	add_child(body)


func _extract(surface: int, notes: Array) -> Dictionary:
	var arrays := original.mesh.surface_get_arrays(surface)
	var positions: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var indices: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
	var sets := {0: PackedInt32Array()}
	for note in notes:
		sets[note] = PackedInt32Array()
	for j in range(0, indices.size(), 3):
		var center := (positions[indices[j]] + positions[indices[j + 1]] + positions[indices[j + 2]]) / 3.
		var group := 0
		if center.y > .70 and center.y < .80 and center.z > .51 and center.z < .77:
			for note in notes:
				if absf(center.x - STEPS[note] * Keys.PITCH) < Keys.PITCH * .5:
					group = note
					break
		sets[group].append_array(indices.slice(j, j + 3))
	for note in notes:
		var key := MeshInstance3D.new()
		key.name = "Note%d" % note
		key.mesh = _surface(arrays, sets[note], surface)
		add_child(key)
		_pieces[note] = key
	return _surface(arrays, sets[0], surface).get("_surfaces")[0]


func _surface(arrays: Array, indices: PackedInt32Array, index: int) -> ArrayMesh:
	var part := ArrayMesh.new()
	arrays[Mesh.ARRAY_INDEX] = indices
	part.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	part.surface_set_material(0, original.get_active_material(index))
	return part


func start() -> void:
	if _shown:
		return
	_was_visible = original.visible
	original.hide()
	_shown = true


func stop() -> void:
	if not _shown:
		return
	if is_instance_valid(original):
		original.visible = _was_visible
	for part in _pieces.values():
		part.transform = Transform3D.IDENTITY
	_shown = false


static func point(note: int) -> Vector3:
	var sharp := note in BLACK
	return Vector3(STEPS[note] * Keys.PITCH, .7825 if sharp else Keys.TOP, .624 if sharp else .714)


func depress(note: int, amount: float) -> void:
	var sharp := note in BLACK
	var pivot := point(note)
	pivot.z = .5135 if sharp else Keys.HINGE
	var turn := Basis(Vector3.RIGHT, (.055 if sharp else Keys.ANGLE) * amount)
	_pieces[note].transform = Transform3D(turn, pivot - turn * pivot)


func contact_y(note: int, z: float) -> float:
	var piece: Node3D = _pieces[note]
	var top := piece.transform * point(note)
	return top.y - tan(piece.rotation.x) * (z - top.z)

