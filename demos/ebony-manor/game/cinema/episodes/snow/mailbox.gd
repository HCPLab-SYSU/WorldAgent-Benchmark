extends Node3D
## 大门外的酒红色铸铁信箱。正面朝南偏西，铜质投信口下是一枚信封浮雕。
const SITE := Vector3(1.34, .066, 21.78)
var _iron := _finish("262b32", .46, .58)
var _red := _finish("992f29", .22, .37)
var _gold := _finish("daa45d", .68, .32)
var _snow := _finish("dee9f6", .0, .91)


func _init():
	name = "LetterBox"
	position = SITE
	rotation.y = -.65
	_round(_iron, .074, .221, .197, .188)
	_round(_iron, .218, .178, .101, .142)
	_round(_gold, .283, .112, .112, .025)
	_round(_iron, .468, .091, .078, .349)
	_round(_iron, .646, .095, .191, .112)
	_round(_gold, .705, .186, .192, .022)
	_box(_iron, Vector3(0, .737, 0), Vector3(.498, .053, .389))
	_box(_red, Vector3(0, 1.012, 0), Vector3(.462, .503, .348))
	_box(_iron, Vector3(0, 1.268, 0), Vector3(.539, .045, .427))
	_box(_gold, Vector3(0, 1.24, 0), Vector3(.485, .017, .374))
	for side in [-1., 1.]:
		_box(_gold, Vector3(.211 * side, 1., .176), Vector3(.012, .467, .012))
		_box(_red, Vector3(0, 1.328, .093 * side), Vector3(.548, .043, .253), .32 * side)
		_box(_snow, Vector3(0, 1.366, .095 * side), Vector3(.555, .061, .258), .32 * side)
		_box(_gold, Vector3(.054 * side, .94, .188), Vector3(.126, .011, .01), 0., .53 * side)
		_box(_gold, Vector3(.109 * side, .913, .187), Vector3(.01, .13, .01))
	for y in [.85, .975]:
		_box(_gold, Vector3(0, y, .187), Vector3(.224, .01, .01))
	_box(_gold, Vector3(0, 1.122, .181), Vector3(.359, .099, .019))
	_box(_iron, Vector3(0, 1.119, .194), Vector3(.315, .054, .009))
	_box(_gold, Vector3(0, 1.175, .211), Vector3(.38, .018, .089), .22)
	_box(_snow, Vector3(-.032, 1.189, .213), Vector3(.302, .018, .074), .22)


func _finish(tone: String, metal: float, rough: float) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(tone)
	mat.metallic = metal
	mat.roughness = rough
	return mat


func _round(mat: Material, y: float, base: float, top: float, height: float):
	var form := CylinderMesh.new()
	form.bottom_radius = base
	form.top_radius = top
	form.height = height
	_add(form, mat, Vector3.UP * y)


func _box(mat: Material, p: Vector3, size: Vector3, pitch := 0., roll := 0.):
	var form := BoxMesh.new()
	form.size = size
	_add(form, mat, p).rotation = Vector3(pitch, 0., roll)


func _add(form: PrimitiveMesh, mat: Material, p: Vector3) -> MeshInstance3D:
	var part := MeshInstance3D.new()
	form.material = mat
	part.mesh = form
	part.position = p
	add_child(part)
	return part
