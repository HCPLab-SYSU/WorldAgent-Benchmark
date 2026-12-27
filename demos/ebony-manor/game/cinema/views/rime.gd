extends Node3D
## 外侧霜窗与建筑 facade-detail.ts 的 sash、facade.ts 的 conservatory 共用尺寸。
## 局部 X 沿窗向右，Y 是离地高度，Z 朝室外，单位为米。

const BIAS := .002
const FIR := "res://snowglass/spruces.webp"
const SURFACE := "res://cinema/views/rime/ice.gdshader"
const WINDOWS := {
	"frost": "Rear", "greenhouse": "Conservatory", "greenhouse_close": "Conservatory",
	"cold_glass": "Study", "glass_morrow": "Study"
}

var _ice := ShaderMaterial.new()
var _active: MeshInstance3D


func _ready() -> void:
	hide()
	_ice.shader = Shader.new()
	_ice.shader.code = FileAccess.get_file_as_string(SURFACE)
	var trees := Image.load_from_file(FIR)
	trees.generate_mipmaps()
	_ice.set_shader_parameter("crowns", ImageTexture.create_from_image(trees))
	var arched := _arched()
	_mount("Rear", Vector3(22.895, 0., -3.), PI / 2., arched)
	_mount("Study", Vector3(-11.6, 0., -6.395), PI, arched)
	_mount("Conservatory", Vector3(-9.194, 0., 13.5), PI / 2., _winter_garden())


func sample(key: String, day: float, seconds: float) -> void:
	if not WINDOWS.has(key):
		conceal()
		return
	var window := get_node(WINDOWS[key]) as MeshInstance3D
	if window != _active:
		conceal()
		_active = window
		window.show()
		show()
	_ice.set_shader_parameter("day", clampf(day, 0., 1.))
	_ice.set_shader_parameter("seconds", seconds)


func conceal() -> void:
	if _active:
		_active.hide()
		_active = null
		hide()


func _mount(label: String, base: Vector3, yaw: float, mesh: ArrayMesh) -> void:
	var window := MeshInstance3D.new()
	window.name = label
	window.mesh = mesh
	window.material_override = _ice
	window.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	window.gi_mode = GeometryInstance3D.GI_MODE_DISABLED
	window.transform = Transform3D(Basis(Vector3.UP, yaw), base)
	window.hide()
	add_child(window)


# UV.x 分别标记木格窗、扇窗、暖房直窗、暖房弧顶和积雪。纹理按米取样。
func _quad(tool: SurfaceTool, kind: float, a: Vector3, b: Vector3, c: Vector3, d: Vector3) -> void:
	tool.set_uv(Vector2(kind, 0.))
	for v: Vector3 in [a, b, c, a, c, d]:
		tool.add_vertex(v)


func _casement(tool: SurfaceTool, centre: float, garden: bool) -> void:
	var low := .824 if garden else .716
	var high := 3.37 if garden else 2.23
	var radius := 1.14 if garden else .96
	var x := centre - radius
	var end := centre + radius
	_quad(tool, 2. if garden else 0., Vector3(x, low, BIAS), Vector3(x, high, BIAS),
		Vector3(end, high, BIAS), Vector3(end, low, BIAS))
	# 横档宽 85 mm，薄雪落在横档上。
	var rows := 4 if garden else 3
	for i in range(1, rows):
		var top := lerpf(low, high, float(i) / rows) + (.032 if i == rows - 1 else .015)
		_drift(tool, x, end, top, .005, .089, .022 if garden else .016)


func _arched() -> ArrayMesh:
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	_casement(tool, 0., false)
	var centre := Vector3(0., 2.23, .002 + BIAS)
	tool.set_uv(Vector2(1., 0.))
	for i in 16:
		tool.add_vertex(centre)
		for j in [i + 1, i]:
			var angle: float = PI * j / 16.
			tool.add_vertex(centre + Vector3(cos(angle), sin(angle), 0.) * .96)
	_drift(tool, -1.25, 1.25, .735, .007, .319, .077)
	_drift(tool, -1.215, 1.215, 2.299, .021, .245, .041)
	return tool.commit()


func _winter_garden() -> ArrayMesh:
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	for centre in [-1.57, 1.57]:
		_casement(tool, centre, true)
	var angle := acos(1. - 2.075 / 3.866)
	var z := .184 + BIAS
	for i in range(-8, 8):
		var a := i * angle / 8.
		var b := (i + 1) * angle / 8.
		var p := Vector3(3.866 * sin(a), 1.997 + 3.866 * cos(a), z)
		var q := Vector3(3.866 * sin(b), 1.997 + 3.866 * cos(b), z)
		_quad(tool, 3., Vector3(p.x, 3.753, z), p, q, Vector3(q.x, 3.753, z))
	_drift(tool, -3.42, 3.42, .812, .005, .213, .06)
	_drift(tool, -3.42, 3.42, 3.868, z, .275, .044)
	return tool.commit()


# 雪脊的起伏由窗格高度决定，重入保持相同轮廓。UV.y 记录雪面向外的坡度位置。
func _drift(tool: SurfaceTool, left: float, right: float, y: float, back: float,
		front: float, height: float) -> void:
	var steps := ceili((right - left) * 30.)
	var previous := PackedVector3Array()
	for i in steps + 1:
		var x := lerpf(left, right, float(i) / steps)
		var h := height * (.72 + .23 * sin(7.3 * x + y) + .12 * cos(19. * x - y * 14.)
			+ .065 * sin(48. * x + y * 9.) + .038 * cos(85. * x + y))
		h *= smoothstep(0., .055, minf(x - left, right - x))
		var row := PackedVector3Array()
		for j in 7:
			var u := float(j) / 6.
			var crest := pow(maxf(0., sin(PI * u)), .56) * h
			row.append(Vector3(x, y + crest - .001, lerpf(back, front, u)))
			if i > 0 and j > 0:
				for k in [0, 1, 2, 0, 2, 3]:
					var edge: int = j if k == 1 or k == 2 else j - 1
					tool.set_uv(Vector2(4., float(edge) / 6.))
					tool.add_vertex(previous[edge] if k < 2 else row[edge])
		previous = row
