extends Node3D

# All exposed times are in presentation seconds. No particle state or wall clock.
const Ranges = preload("res://weather/ranges.gd")
# facade.ts 的屋面基准与烟囱高度，加上 facade-roof.ts 陶管黑色开口的 .548 m。
# 三管取中间一根，双管取偏离中心 .205 m 的一根。位置与案件状态无关。
const FLUES = [
	Vector3(-16.29, 4. + 4.809 + .548, 19.24),
	Vector3(-15.45, 8.892 + 5.33 + .548, 6.35 + .205),
	Vector3(4.638, 8.346 + 5.627 + .548, 5.652),
	Vector3(11.326, 7.128 + 5.739 + .548, 14.5 - .205),
	Vector3(18.177 + .205, 7.128 + 6.168 + .548, 24.44),
]
const RIDGES = [
	Vector3(-13., 13.112, 3.4), Vector3(14.5, 11.749, 4.3),
	Vector3(14.5, 11.749, 19.3), Vector3(20.7, 10.869, 32.),
]
const DRIFTS = [
	Vector3(-1., .06, 17.), Vector3(-2., .06, 25.3), Vector3(-6., .06, 32.8),
	Vector3(-2., .06, -13.1), Vector3(-11., .06, -16.),
]
var _env: Environment
var _sky := Sky.new()
var _snow: Array[MultiMeshInstance3D] = []
var _smoke: MultiMeshInstance3D
var _rooftops: MultiMeshInstance3D
var _court: MultiMeshInstance3D
var _landscape: Array[ShaderMaterial] = []
var _sky_material: ShaderMaterial
var _last_day := -1.0
var _last_storm := false
var _outside := false

func _shader(file: String) -> Shader:
	var result := Shader.new()
	result.code = FileAccess.get_file_as_string("res://weather/" + file + ".gdshader")
	return result

func _material(source: Shader) -> ShaderMaterial:
	var result := ShaderMaterial.new()
	result.shader = source
	_landscape.append(result)
	return result

func setup(env: Environment) -> void:
	_env = env
	var noise := FastNoiseLite.new()
	noise.seed = 1113
	noise.frequency = 0.016
	noise.fractal_octaves = 6
	noise.fractal_gain = 0.54
	var img := noise.get_seamless_image(512, 512, false, false, 0.19)
	img.generate_mipmaps()
	var cloud := ImageTexture.create_from_image(img)
	_sky_material = ShaderMaterial.new()
	_sky_material.shader = _shader("solstice")
	_sky_material.set_shader_parameter("vapour", cloud)
	_sky.sky_material = _sky_material
	_sky.radiance_size = Sky.RADIANCE_SIZE_128
	_sky.process_mode = Sky.PROCESS_MODE_INCREMENTAL

	var rock := _material(_shader("granite"))
	rock.set_shader_parameter("stone", cloud)
	Ranges.new().build(self, rock, _material(_shader("forest")))

	# Overlapping periodic volumes. Keep the small powder near the lens and
	# give the distant band a larger sprite to maintain subpixel coverage.
	var flurry := _shader("flurry")
	_snow_band(flurry, 11500, 12.0, 0.021, 0.0)
	_snow_band(flurry, 24700, 37.0, 0.047, 6.0)
	_snow_band(flurry, 29800, 88.0, 0.083, 19.0)
	# 体积噪声仅生成一次，平流在着色器中按给定时刻直接采样。
	noise.fractal_octaves = 4
	noise.frequency = .087
	var turbulence := ImageTexture3D.new()
	var slices := noise.get_seamless_image_3d(64, 64, 64, false, false, .16)
	turbulence.create(slices[0].get_format(), 64, 64, 64, false, slices)
	var eddies := _shader("eddies")
	_smoke = _volume(eddies, turbulence, FLUES, Vector3(14., 10., 10.), Vector3(5.8, 4.8, -2.))
	_smoke.material_override.set_shader_parameter("smoke", true)
	_rooftops = _volume(eddies, turbulence, RIDGES, Vector3(13., 2.2, 7.), Vector3(0., .5, 0.))
	_court = _volume(eddies, turbulence, DRIFTS, Vector3(13., 2.2, 7.), Vector3(0., .5, 0.))
	_set_outside(false)

func _volume(source: Shader, noise: Texture3D, anchors: Array, span: Vector3, offset: Vector3) -> MultiMeshInstance3D:
	var mesh := MultiMesh.new()
	mesh.transform_format = MultiMesh.TRANSFORM_3D
	mesh.use_custom_data = true
	var box := BoxMesh.new()
	box.size = span
	mesh.mesh = box
	mesh.instance_count = anchors.size()
	for i in anchors.size():
		var anchor: Vector3 = anchors[i]
		mesh.set_instance_transform(i, Transform3D(Basis.IDENTITY, anchor + offset))
		mesh.set_instance_custom_data(i, Color(fposmod(i * .618 + anchor.y, 1.), 0., 0., 0.))
	var layer := MultiMeshInstance3D.new()
	layer.multimesh = mesh
	layer.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var mat := _material(source)
	mat.set_shader_parameter("turbulence", noise)
	mat.set_shader_parameter("half_size", span * .5)
	mat.set_shader_parameter("offset", offset)
	layer.material_override = mat
	add_child(layer)
	return layer

func _snow_band(source: Shader, count: int, radius: float, diameter: float, inner: float) -> void:
	var mesh := MultiMesh.new()
	mesh.transform_format = MultiMesh.TRANSFORM_3D
	mesh.mesh = QuadMesh.new()
	mesh.instance_count = count
	# Positions come from INSTANCE_ID, independent of the instance transforms.
	mesh.custom_aabb = AABB(-Vector3.ONE * radius, Vector3.ONE * 2.0 * radius)
	var layer := MultiMeshInstance3D.new()
	layer.multimesh = mesh
	layer.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var mat := ShaderMaterial.new()
	mat.shader = source
	mat.set_shader_parameter("band", Vector3(radius, diameter, inner))
	layer.material_override = mat
	_snow.append(layer)
	add_child(layer)

func _set_outside(value: bool) -> void:
	_outside = value
	visible = value
	_env.fog_enabled = value
	_env.volumetric_fog_enabled = value
	if value:
		_env.sky = _sky
		_env.background_mode = Environment.BG_SKY
		_env.reflected_light_source = Environment.REFLECTION_SOURCE_SKY
		_env.fog_sky_affect = 0.0
		_env.fog_sun_scatter = 0.01
		_env.volumetric_fog_sky_affect = 0.0
		_env.volumetric_fog_length = 62.0
		_env.volumetric_fog_anisotropy = 0.28
		_env.volumetric_fog_albedo = Color("8292ab")
		_env.volumetric_fog_ambient_inject = 0.15
		_env.volumetric_fog_temporal_reprojection_enabled = false
	else:
		_env.background_mode = Environment.BG_COLOR
		_env.background_color = Color("030408")
		_env.background_energy_multiplier = 1.0
		_env.reflected_light_source = Environment.REFLECTION_SOURCE_DISABLED
		_env.sky = null

func update(camera: Camera3D, time: float, storm: bool, outside: bool, daylight: float, intact := true) -> void:
	var switched := _outside != outside
	if switched:
		_set_outside(outside)
	if not outside:
		return
	var day := clampf(daylight, 0.0, 1.0)
	if switched or _last_day != day or _last_storm != storm:
		# Avoid regenerating the sky's reflection cubemap at replay frame rate.
		var sky_day := snappedf(day, 1.0 / 96.0)
		if switched or sky_day != snappedf(_last_day, 1.0 / 96.0) or storm != _last_storm:
			_sky_material.set_shader_parameter("day", sky_day)
			_sky_material.set_shader_parameter("squall", float(storm))
		for mat in _landscape:
			mat.set_shader_parameter("day", day)
			mat.set_shader_parameter("squall", float(storm))
		_env.background_energy_multiplier = 0.88 if storm else 1.0
		_env.fog_light_color = Color("59789e").lerp(Color("a4c0de"), day)
		_env.fog_light_energy = lerpf(0.60, 0.83, day)
		_env.fog_density = 0.0052 if storm else 0.0031
		_env.volumetric_fog_density = 0.0023 if storm else 0.0011
		for flake_layer in _snow:
			flake_layer.material_override.set_shader_parameter("day", day)
		_last_day = day
		_last_storm = storm
	_smoke.visible = intact
	_rooftops.visible = intact and storm
	_court.visible = storm
	for layer in [_smoke, _rooftops, _court]:
		if layer.visible:
			layer.material_override.set_shader_parameter("clock", time)
	for layer in _snow:
		layer.visible = storm
		if storm:
			layer.global_position = camera.global_position
			layer.material_override.set_shader_parameter("clock", time)
