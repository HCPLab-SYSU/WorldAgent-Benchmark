extends Node3D
## West-facing glazing of the upstairs reading room. All scene time belongs
## to the caller; _process(), particle simulation and shader TIME are unused.

const GLASS := "res://snowglass/glass.gdshader"
const SPRUCES := "res://snowglass/spruces.webp"
const WALL_X := -5.485
const LOW := 0.736
const HIGH := 3.823
const HALF_WIDTH := 1.119
const CENTRES := [-2.365, 0.355, 3.075]

var _ground = preload("res://snowglass/ground.gd").new()
var _panes: MeshInstance3D
var _surface: ShaderMaterial
var _ordinary: ShaderMaterial
var _height := 0.0

func setup(hdr: Texture2D) -> void:
	if not _surface:
		_surface = ShaderMaterial.new()
		_surface.shader = Shader.new()
		_surface.shader.code = FileAccess.get_file_as_string(GLASS)
		var trees := Image.load_from_file(SPRUCES)
		if trees and not trees.is_empty():
			trees.generate_mipmaps()
			_surface.set_shader_parameter("crowns", ImageTexture.create_from_image(trees))
			_surface.set_shader_parameter("has_spruces", true)
		_panes = MeshInstance3D.new()
		_panes.name = "WestWindows"
		_panes.mesh = _openings()
		_panes.material_override = _surface
		_panes.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		_panes.gi_mode = GeometryInstance3D.GI_MODE_DISABLED
		add_child(_panes)
	_surface.set_shader_parameter("panorama", hdr)
	_surface.set_shader_parameter("has_panorama", hdr != null)
	if _ordinary:
		_ordinary.set_shader_parameter("panorama", hdr)
		_ordinary.set_shader_parameter("has_panorama", hdr != null)
	_track_floor()

func _track_floor() -> void:
	var y := global_position.y if is_inside_tree() else position.y
	if not is_equal_approx(y, _height):
		_height = y
		_surface.set_shader_parameter("floor_y", y)

func _openings() -> ArrayMesh:
	var vertices := PackedVector3Array()
	var normals := PackedVector3Array()
	var coords := PackedVector2Array()
	var indices := PackedInt32Array()
	for centre: float in CENTRES:
		var v := vertices.size()
		for uv in [Vector2.ZERO, Vector2.RIGHT, Vector2.ONE, Vector2.DOWN]:
			vertices.append(Vector3(WALL_X, lerpf(HIGH, LOW, uv.y), centre + HALF_WIDTH * (1. - 2. * uv.x)))
			normals.append(Vector3.RIGHT)
			coords.append(uv)
		indices.append_array(PackedInt32Array([v, v+1, v+2, v, v+2, v+3]))
	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = vertices
	arrays[Mesh.ARRAY_NORMAL] = normals
	arrays[Mesh.ARRAY_TEX_UV] = coords
	arrays[Mesh.ARRAY_INDEX] = indices
	var result := ArrayMesh.new()
	result.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	return result

## A shared material for ground-floor glazing. The normals of those panes
## point into the room; the receiving mesh must not cast a shadow.
func material() -> ShaderMaterial:
	if not _surface:
		setup(null)
	if not _ordinary:
		_ordinary = _surface.duplicate() as ShaderMaterial
		_ordinary.set_shader_parameter("floor_y", 0.0)
	return _ordinary

## Bind once just after Room.install. Never keep more than the focused
## ground-floor room live, even in the full-building view.
func bind_room(room: Node3D, parts: Array) -> void:
	_ground.bind(room, parts, material())

## Called after room.expose. Both shader layers use the same world clock;
## first-floor glazing remains independent from upstairs root visibility.
func display_ground(active: String, seconds: float, day: float, storm: bool) -> void:
	if _ground.display(active) and _ordinary:
		_sample(_ordinary, seconds, day, storm)

func update(_camera: Camera3D, seconds: float, day: float, storm: bool) -> void:
	_ground.hide()
	if not _surface:
		return
	_track_floor()
	_sample(_surface, seconds, day, storm)
	if _ordinary:
		_sample(_ordinary, seconds, day, storm)

func _sample(target: ShaderMaterial, seconds: float, day: float, storm: bool) -> void:
	target.set_shader_parameter("seconds", seconds)
	target.set_shader_parameter("day", clampf(day, 0., 1.))
	target.set_shader_parameter("storm", storm)

