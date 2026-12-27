extends RefCounted
## Read just the ordinary windows tagged 33 in the compiled architectural mesh.
## The source geometry stays intact. Each room adds one tiny view-dependent
## surface; its local wall mask follows cutaway visibility at every camera turn.

const GLASS := 33
const BIAS := 0.0025

var _rooms: Dictionary = {}
var _active: MeshInstance3D
var _mask := 0

func bind(room: Node3D, parts: Array, glazing: ShaderMaterial) -> void:
	var vertices := PackedVector3Array()
	var normals := PackedVector3Array()
	var coords := PackedVector2Array()
	var sides := PackedVector2Array()
	var indices := PackedInt32Array()
	var walls: Dictionary = {}
	for part: Dictionary in parts:
		if part.kind != "wall" or not part.lights.any(func(l): return l.kind == "window"):
			continue
		var wall: MeshInstance3D = part.view
		var data := wall.mesh.surface_get_arrays(0)
		var finish: PackedByteArray = data[Mesh.ARRAY_CUSTOM0]
		var position: PackedVector3Array = data[Mesh.ARRAY_VERTEX]
		var normal: PackedVector3Array = data[Mesh.ARRAY_NORMAL]
		var uv: PackedVector2Array = data[Mesh.ARRAY_TEX_UV]
		var source: PackedInt32Array = data[Mesh.ARRAY_INDEX]
		var remap: Dictionary = {}
		var side := int(part.side)
		var transform: Transform3D = room.global_transform.affine_inverse() * wall.global_transform
		for i in position.size():
			if finish[4 * i + 3] != GLASS:
				continue
			var n := (transform.basis * normal[i]).normalized()
			remap[i] = vertices.size()
			vertices.append(transform * position[i] + BIAS * n)
			normals.append(n)
			coords.append(Vector2(uv[i].x, 1. - uv[i].y))
			sides.append(Vector2(side, 0.))
		if remap.is_empty():
			continue
		for i in range(0, source.size(), 3):
			if source[i] in remap and source[i + 1] in remap and source[i + 2] in remap:
				indices.append(remap[source[i]])
				indices.append(remap[source[i + 1]])
				indices.append(remap[source[i + 2]])
		walls[side] = wall
	if indices.is_empty():
		return
	var a := []
	a.resize(Mesh.ARRAY_MAX)
	a[Mesh.ARRAY_VERTEX] = vertices
	a[Mesh.ARRAY_NORMAL] = normals
	a[Mesh.ARRAY_TEX_UV] = coords
	a[Mesh.ARRAY_TEX_UV2] = sides
	a[Mesh.ARRAY_INDEX] = indices
	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, a)
	var panes := MeshInstance3D.new()
	panes.name = "WindowRecesses"
	panes.mesh = mesh
	panes.material_override = glazing
	panes.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	panes.gi_mode = GeometryInstance3D.GI_MODE_DISABLED
	panes.hide()
	room.add_child(panes)
	_rooms[String(room.name)] = {"panes": panes, "walls": walls}

func hide() -> void:
	if is_instance_valid(_active):
		_active.hide()
	_active = null
	_mask = 0

func display(id: String) -> bool:
	var item: Dictionary = _rooms.get(id, {})
	if item.is_empty() or not is_instance_valid(item.panes):
		if _active:
			hide()
		return false
	var mask := 0
	for side: int in item.walls:
		var face: MeshInstance3D = item.walls[side]
		if face.visible:
			mask |= 1 << side
	if _active != item.panes or mask != _mask:
		hide()
		_active = item.panes
		_mask = mask
		_active.set_instance_shader_parameter("visible_walls", mask)
		_active.visible = mask != 0
	return mask != 0

