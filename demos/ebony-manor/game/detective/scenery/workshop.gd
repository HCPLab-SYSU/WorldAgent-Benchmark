extends Node3D
## Miniatures built in metres. Identical forms and finishes on one prop share
## a draw, including fittings, wire, printed rules and turned knobs.
const ROOT := Vector3.ZERO
const UP := Vector3.UP
const FACE := Vector3.BACK
const BLACK := 0x221d21
const IRON := 0x353438
const OAK := 0x835137
const BURL := 0x6d3623
const DARK := 0x422424
const WALNUT := 0x4c2d23
const EMBER := 0xb55a3a
const TEAL := 0x194b4b
const MALACHITE := 0x25665b
const FLAX := 0xcaae83
const PAPER := 0xe9d4aa
const CHINA := 0xfcf4df
const SILVER := 0xb8b6ad
const BRONZE := 0x926537
const BRASS := 0xc49551
const GOLD := 0xf2cf87
const ROUGE := 0x86322a
const WINE := 0x672c35
const INK := 0x2d4045
const LINEN := 0xece6ce
const BLUE := 0x6796ad
const WOOD := 0
const METAL := 1
const MATTE := 2
const GLAZE := 3
const LIT := 4

static var _meshes := {}
static var _finishes := {}
var _batches := {}


static func _shape(form: String) -> PrimitiveMesh:
	if not _meshes.has(form):
		var mesh: PrimitiveMesh
		match form:
			"block":
				mesh = BoxMesh.new()
			"orb":
				var ball := SphereMesh.new()
				ball.radial_segments = 20
				ball.rings = 10
				mesh = ball
			"loop", "band":
				var torus := TorusMesh.new()
				var gauge := .067 if form == "loop" else .023
				torus.inner_radius = 1. - gauge
				torus.outer_radius = 1. + gauge
				torus.rings = 40
				torus.ring_segments = 8
				mesh = torus
			_:
				var rim := CylinderMesh.new()
				rim.radial_segments = 10 if form == "wire" else 36
				rim.top_radius = .5
				rim.bottom_radius = .5
				rim.height = 1.
				rim.rings = 1
				mesh = rim
		_meshes[form] = mesh
	return _meshes[form]


static func _finish(style: int) -> Material:
	if style in [WOOD, METAL, MATTE]:
		if not _finishes.has(style):
			_finishes[style] = preload("res://detective/scenery/patina.gd").material(style)
		return _finishes[style]
	if not _finishes.has(style):
		var material := StandardMaterial3D.new()
		material.vertex_color_use_as_albedo = true
		material.metallic = .02 if style == GLAZE else .0
		material.roughness = .22 if style == GLAZE else .35
		if style == LIT:
			material.emission_enabled = true
			material.emission_operator = BaseMaterial3D.EMISSION_OP_MULTIPLY
			material.emission = Color.WHITE
			material.emission_energy_multiplier = 1.24
		_finishes[style] = material
	return _finishes[style]


func _add(form: String, basis_: Basis, at: Vector3, paint: int, style: int) -> void:
	var key := form + str(style)
	if not _batches.has(key):
		_batches[key] = [_shape(form), _finish(style), [], []]
	var batch: Array = _batches[key]
	batch[2].append(Transform3D(basis_, at))
	batch[3].append(Color.hex((paint << 8) | 255).srgb_to_linear())


func bake() -> void:
	for key in _batches:
		var batch: Array = _batches[key]
		var set_ := MultiMesh.new()
		set_.transform_format = MultiMesh.TRANSFORM_3D
		set_.use_colors = true
		set_.mesh = batch[0]
		set_.instance_count = batch[2].size()
		for i in set_.instance_count:
			set_.set_instance_transform(i, batch[2][i])
			set_.set_instance_color(i, batch[3][i])
		var item := MultiMeshInstance3D.new()
		item.multimesh = set_
		item.material_override = batch[1]
		item.name = key
		add_child(item)
	_batches.clear()
	for child in get_children():
		if child.has_method("bake"):
			child.bake()


func pivot(label: String, at: Vector3, angles := ROOT):
	var piece = get_script().new()
	piece.name = label
	piece.position = at
	piece.rotation = angles
	add_child(piece)
	return piece


func box(at: Vector3, size: Vector3, paint: int, style := WOOD, angles := ROOT) -> void:
	_add("block", Basis.from_euler(angles) * Basis.from_scale(size), at, paint, style)


func orb(at: Vector3, size: Vector3, paint: int, style := GLAZE, angles := ROOT) -> void:
	_add("orb", Basis.from_euler(angles) * Basis.from_scale(size), at, paint, style)


func disk(at: Vector3, radius: float, height: float, paint: int, axis := UP, style := METAL) -> void:
	var turn := Basis(Quaternion(UP, axis.normalized()))
	_add("disc", turn * Basis.from_scale(Vector3(2. * radius, height, 2. * radius)), at, paint, style)


func ring(at: Vector3, radius: float, paint: int, axis := UP, fine := false, style := METAL) -> void:
	var turn := Basis(Quaternion(UP, axis.normalized()))
	_add("band" if fine else "loop", turn.scaled(Vector3.ONE * radius), at, paint, style)


func rod(a: Vector3, b: Vector3, radius: float, paint: int, style := METAL) -> void:
	var line := b - a
	if line.length_squared() < .0000000001:
		return
	var turn := Basis(Quaternion(UP, line.normalized()))
	_add("wire", turn * Basis.from_scale(Vector3(radius * 2., line.length(), radius * 2.)), (a + b) * .5, paint, style)


func cord(points: Array, radius: float, paint: int, style := MATTE) -> void:
	# Round the joins rather than intersecting independent wire ends.
	for i in range(1, points.size()):
		rod(points[i - 1], points[i], radius, paint, style)
		if i < points.size() - 1:
			orb(points[i], Vector3.ONE * radius * 2., paint, style)


func frame(at: Vector3, w: float, h: float, edge: float, paint := BRASS, style := METAL) -> void:
	for sign_ in [-1., 1.]:
		box(at + Vector3(0., sign_ * (h - edge) * .5, 0.), Vector3(w, edge, edge), paint, style)
		box(at + Vector3(sign_ * (w - edge) * .5, 0., 0.), Vector3(edge, h - 2. * edge, edge), paint, style)


func studs(at: Vector3, w: float, h: float, radius := .008) -> void:
	for i in [-1., 1.]:
		for j in [-1., 1.]:
			disk(at + Vector3(i * w * .5, j * h * .5, 0.), radius, radius * .61, GOLD, FACE)
			rod(at + Vector3(i * w * .5 - radius * .65, j * h * .5, radius * .34), at + Vector3(i * w * .5 + radius * .65, j * h * .5, radius * .34), radius * .11, BRONZE)


func turn(at: Vector3, profile: Array, paint: int, style := METAL, axis := UP, segments := 32) -> void:
	# Turned pieces use radius, height pairs. A reversed taper also models
	# the inside of a vessel. Keep the horizontal seam exactly closed.
	var verts := PackedVector3Array()
	var colors := PackedColorArray()
	var normals := PackedVector3Array()
	var tris := PackedInt32Array()
	var color := Color.hex((paint << 8) | 255).srgb_to_linear()
	for i in range(1, profile.size()):
		var r0 := Vector2(profile[i - 1][0], profile[i - 1][1])
		var r1 := Vector2(profile[i][0], profile[i][1])
		var normal := Vector2(r1.y - r0.y, r0.x - r1.x).normalized()
		var base := verts.size()
		for k in segments:
			var az := TAU * k / segments
			var n := Vector3(cos(az), 0., sin(az))
			for r: Vector2 in [r0, r1]:
				verts.append(n * r.x + UP * r.y)
				normals.append(n * normal.x + UP * normal.y)
				colors.append(color)
			var a := base + k * 2
			var b := base + ((k + 1) % segments) * 2
			if r0.x > 0.:
				tris.append_array([a, b, a + 1])
			if r1.x > 0.:
				tris.append_array([a + 1, b, b + 1])
	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = verts
	arrays[Mesh.ARRAY_NORMAL] = normals
	arrays[Mesh.ARRAY_COLOR] = colors
	arrays[Mesh.ARRAY_INDEX] = tris
	var item := MeshInstance3D.new()
	item.mesh = ArrayMesh.new()
	item.mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	item.material_override = _finish(style)
	item.transform = Transform3D(Basis(Quaternion(UP, axis.normalized())), at)
	add_child(item)
