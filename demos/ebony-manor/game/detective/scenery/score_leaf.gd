extends MeshInstance3D
## Hinged music leaf with two engraved faces. The staff marks are decoration,
## not a source of puzzle answers.
var _tool: SurfaceTool
var _paper: Color = Color("ecd5a7").srgb_to_linear()
var _ink: Color = Color("50332c").srgb_to_linear()


func setup() -> void:
	_tool = SurfaceTool.new()
	_tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	for side in [-1., 1.]:
		_mark(.142, 0., .283, .349, side * .0004, _paper)
		_mark(.142, .143, .062, .0025, side * .0009, _ink)
		for system in 5:
			var y := .096 - system * .055
			for line in 5:
				_mark(.143, y + .0042 * line, .237, .0005, side * .0010, _ink)
			for bar in 4:
				_mark(.0245 + bar * .079, y + .0084, .0008, .017, side * .0011, _ink)
			for i in 15:
				var rise := .0021 * (1 + (i * 7 + system * 3) % 9)
				var x := .04 + i * .015
				_mark(x, y + rise, .0054, .0036, side * .00125, _ink)
				_mark(x + .00245, y + rise + .0065, .00075, .014, side * .00125, _ink)
	mesh = _tool.commit()
	_tool = null
	var paper := StandardMaterial3D.new()
	paper.vertex_color_use_as_albedo = true
	paper.roughness = .86
	paper.cull_mode = BaseMaterial3D.CULL_DISABLED
	material_override = paper
	position = Vector3(0., 1.095, .487)
	turn(0.)


func _mark(x: float, y: float, w: float, h: float, z: float, color: Color) -> void:
	var corners := [Vector2(-1., -1.), Vector2(-1., 1.), Vector2(1., 1.), Vector2(1., -1.)]
	for i in [0, 1, 2, 0, 2, 3]:
		var c: Vector2 = corners[i]
		_tool.set_color(color)
		_tool.set_normal(Vector3.BACK)
		_tool.add_vertex(Vector3(x + c.x * w * .5, y + c.y * h * .5, z))


func turn(amount: float) -> void:
	basis = Basis(Vector3.RIGHT, -.296) * Basis(Vector3.UP, lerpf(.101, -PI - .101, amount))
