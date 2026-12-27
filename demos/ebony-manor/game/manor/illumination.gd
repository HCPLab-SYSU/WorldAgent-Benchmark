extends RefCounted
var root: Node3D
var sources = []


func light(
	p: Vector3, c: Color, power: float, r: float, size: float = .14, shadow: bool = false
) -> OmniLight3D:
	var l := OmniLight3D.new()
	l.light_color = c
	l.light_energy = power * .084
	l.light_specular = .038
	l.position = p
	l.omni_range = r
	l.light_size = 0. if shadow else minf(size, .24)
	l.omni_attenuation = 1.64
	l.shadow_enabled = shadow
	l.shadow_bias = .026
	l.shadow_normal_bias = .72
	l.light_volumetric_fog_energy = .18
	root.add_child(l)
	sources.append([l, l.light_energy, p])
	return l


func spot(
	p: Vector3, aim: Vector3, c: Color, power: float, r: float, angle: float, shadow: bool
) -> SpotLight3D:
	var l := SpotLight3D.new()
	root.add_child(l)
	l.position = p
	l.look_at(root.to_global(aim))
	l.light_color = c
	l.light_energy = power * .185
	l.light_specular = .157
	l.spot_range = r
	l.spot_angle = angle
	l.spot_angle_attenuation = 1.3
	l.light_size = 0.
	l.shadow_blur = 2.3
	l.shadow_enabled = shadow
	l.shadow_bias = .015
	l.shadow_normal_bias = .67
	l.light_volumetric_fog_energy = .17
	sources.append([l, l.light_energy, p])
	return l


func design(env: Environment, stage: Node3D):
	root = stage
	var panorama = Image.load_from_file("res://art/winter.hdr")
	if panorama:
		var sky = Sky.new()
		var mat = PanoramaSkyMaterial.new()
		mat.panorama = ImageTexture.create_from_image(panorama)
		sky.sky_material = mat
		env.sky = sky
		env.background_mode = Environment.BG_COLOR
		env.background_color = Color("090c13")
		env.sky_rotation = Vector3(deg_to_rad(-17.), deg_to_rad(61.), 0.)
		env.background_energy_multiplier = .312
		env.reflected_light_source = Environment.REFLECTION_SOURCE_SKY
	env.ambient_light_color = Color("#b6c9e2")
	env.ambient_light_energy = .282
	env.ambient_light_sky_contribution = .18
	env.tonemap_mode = Environment.TONE_MAPPER_AGX
	env.tonemap_exposure = 1.139
	env.tonemap_white = 5.
	env.ssao_radius = .653
	env.ssao_power = 1.5
	env.ssao_intensity = 2.73
	env.ssao_detail = .98
	env.ssao_light_affect = .39
	env.ssil_enabled = true
	env.ssil_radius = .92
	env.ssil_intensity = .59
	env.glow_enabled = true
	env.glow_hdr_threshold = 1.48
	env.glow_bloom = .018
	env.glow_intensity = .294
	env.glow_strength = .91
	env.glow_blend_mode = Environment.GLOW_BLEND_MODE_ADDITIVE
	env.adjustment_enabled = true
	env.adjustment_contrast = 1.029
	env.adjustment_saturation = 1.048
	env.volumetric_fog_enabled = true
	env.volumetric_fog_density = .0105
	env.volumetric_fog_albedo = Color("#e1dfec")
	env.volumetric_fog_sky_affect = 0.
	env.volumetric_fog_length = 22.
	env.volumetric_fog_anisotropy = .43
	# Blue window light and warmer bounce at the seats
	for z in [-2.4, .28, 2.8]:
		light(Vector3(-4.92, 2.16, z), Color("#a9cbff"), 2.43, 6., .72)
	light(Vector3(0, .47, -3.155), Color("#ff893e"), 4.46, 3.9, .18, true)
	for i in [-1., 1.]:
		light(Vector3(i * .89, 1.96, -3.479), Color("#ffb95e"), 1.37, 2.21, .14, true)
		light(Vector3(i * 3.14, 2.72, -2.73), Color("#ffcd7b"), 3.2, 3.31, .33)
	spot(Vector3(-1.245, 3.42, 1.732), Vector3(-1.023, 1.4, -1.22), Color("#fff0d9"), 4.15, 4.0, 26., false)
	spot(Vector3(1.8, 4.6, 1.38), Vector3(.2, .84, 0), Color("#ffdeb2"), 14., 8.3, 52., true)
	spot(Vector3(-2.82, 4.2, -2.98), Vector3(-.2, .48, .74), Color("#ffcb90"), 50., 9.29, 54., true)
	spot(Vector3(3.82, 2.533, -1.97), Vector3(.585, .81, -.142), Color("#ffe2bb"), 10., 6., 48., true)
	light(Vector3(-3.726, 1.418, -1.371), Color("#ffb469"), 1.42, 3.66, .11, false)
	light(Vector3(4.031, 1.275, 1.291), Color("#ffe5ae"), 1.7, 2.36, .16, false)
	light(Vector3(3.92, 2.452, -1.35), Color("#ffdbad"), 6.84, 2.74, .11, false)
	spot(Vector3(3.645, 3.034, -.828), Vector3(3.565, .616, -2.642), Color("#fff0d4"), 9.36, 4.72, 38., true)
	light(Vector3(.136, 2.784, 3.664), Color("#f3d3a9"), 4.8, 4.265, .32, false)
	spot(Vector3(-2.97, 3.04, 2.74), Vector3(.05, .51, -.21), Color("#c4d9ff"), 16.5, 6.3, 42., true)
	light(Vector3(1., 2.15, 2.38), Color("#ffce9e"), 1.12, 5., .74)
	spot(Vector3(.713, 3.54, -2.223), Vector3(-.283, .915, .846), Color("#ffd4a5"), 8., 5.83, 48., true)
