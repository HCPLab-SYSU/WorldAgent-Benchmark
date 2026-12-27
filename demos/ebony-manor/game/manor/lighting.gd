extends Node3D
## Centralized lighting and exposure, with a fixed pool of virtual luminaires.
## World power and storm have independent sources. Time of day is an art direction choice.
var environment := Environment.new()
var _sun = DirectionalLight3D.new()
var _fill := OmniLight3D.new()
var _rim := SpotLight3D.new()
var _pool: Array[OmniLight3D] = []
var _bounce := OmniLight3D.new()
var _edge := OmniLight3D.new()
var _sky: Sky
var outdoor_mix := -1.
var outdoor_storm := false
var _last_mix := -2.
var _last_fog_mode := -1


func install(sky: Sky):
	_sky = sky
	var world = WorldEnvironment.new()
	world.environment = environment
	add_child(world)
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.tonemap_white = 5.
	environment.tonemap_mode = Environment.TONE_MAPPER_AGX
	add_child(_sun)
	_sun.shadow_enabled = true
	_sun.shadow_bias = .023
	_sun.shadow_normal_bias = .63
	_sun.shadow_blur = 2.18
	_sun.light_specular = .26
	_sun.directional_shadow_blend_splits = true
	_sun.directional_shadow_fade_start = .9
	_sun.directional_shadow_split_1 = .19
	add_child(_fill)
	_fill.omni_range = 7.3
	_fill.shadow_enabled = true
	_fill.shadow_normal_bias = .456
	_fill.shadow_blur = 2.68
	_fill.light_specular = .12
	_fill.light_volumetric_fog_energy = .14
	add_child(_rim)
	_rim.spot_range = 12.9
	_rim.spot_angle = 51.
	_rim.spot_angle_attenuation = .76
	_rim.light_specular = .324
	_rim.shadow_enabled = true
	_rim.shadow_blur = 2.1
	_rim.shadow_normal_bias = .415
	_rim.shadow_bias = .021
	_rim.light_volumetric_fog_energy = .225
	for soft in [_bounce, _edge]:
		add_child(soft)
		soft.visible = false
		soft.light_cull_mask = 1 << 7
		soft.light_size = .28
		soft.light_specular = .24
		soft.light_indirect_energy = 0.
		soft.light_volumetric_fog_energy = 0.
		soft.omni_range = 4.75
		soft.omni_attenuation = 1.72
	for i in 14:
		var l = OmniLight3D.new()
		add_child(l)
		l.shadow_enabled = i < 3
		l.shadow_blur = 2.12
		l.shadow_normal_bias = .319
		l.light_specular = .082
		l.light_volumetric_fog_energy = .162
		_pool.append(l)


func update(
	inside: bool, salon: bool, day: float, power: bool, eye: Vector3, lamps: Array, clock: float, overview: bool
):
	var mix_out := clampf(outdoor_mix, 0., 1.) if outdoor_mix >= 0. else float(not inside)
	_atmosphere(inside, overview, mix_out)
	var indoor_exposure := (1.139 if salon else 1.217) if power else 1.446
	environment.tonemap_exposure = lerpf(indoor_exposure, 1.052, mix_out)
	var bounce := .235 + .132 * day if power else .234 + .137 * day
	var tint := Color("868fc3").lerp(Color("bfcee8"), .51 + .46 * day)
	if not power:
		tint = Color("8599bd").lerp(Color("acbedb"), day)
	environment.ambient_light_energy = lerpf(bounce, .219 + .442 * day, mix_out)
	environment.ambient_light_color = tint.lerp(Color("91a5ce").lerp(Color("d2dff9"), day), mix_out)
	var sunlight := (.45 + 1.698 * day) if salon else (.12 + .74 * day)
	var indoor_sun := Color("97affe").lerp(Color("e7f6ff"), day)
	if salon:
		indoor_sun = Color("9cb2ff").lerp(Color("cdeaff"), day)
	_sun.rotation_degrees = Vector3(-28, -101, 0).lerp(Vector3(-32, -119, 0), mix_out)
	_sun.light_color = indoor_sun.lerp(Color("91aeff").lerp(Color("ffe8cd"), day), mix_out)
	_sun.light_energy = lerpf(sunlight, .442 + day * 1.25, mix_out)
	_sun.directional_shadow_max_distance = lerpf(22., 130., mix_out)
	_sun.directional_shadow_blend_splits = mix_out > 0.
	_sun.light_volumetric_fog_energy = lerpf(.59, .64, mix_out)
	if overview:
		environment.ambient_light_energy = .525 if power else .39
		_sun.rotation_degrees = Vector3(-61, -93, 0)
		_sun.directional_shadow_max_distance = 147.
		_sun.light_energy = .69 if power else .32
	_fill.visible = mix_out < 1. and not (salon or overview)
	_rim.visible = _fill.visible
	if _fill.visible:
		# 三米宽的长廊中，侧光不能放到隔壁。登楼时随视点上移，避免反打楼板底面。
		var deck := 3.88 * smoothstep(2.15, 5.1, eye.y)
		var height := minf(6.63, clampf(eye.y + 2.22, deck + 2.59, deck + 3.31))
		_fill.light_color = Color("#ffe0bb") if power else Color("#a6bdff")
		_fill.position = Vector3(eye.x + .92, height, eye.z + 1.32)
		_fill.light_energy = (1.51 if power else .634) * (1. - mix_out)
		_rim.position = Vector3(eye.x - 1.17, height, eye.z - 1.97)
		_rim.look_at(Vector3(eye.x, deck + .695, eye.z))
		_rim.light_color = Color("#b4dcff") if power else Color("#89b6ff")
		_rim.light_energy = ((1.04 + day * .49) if power else (1.11 + day * .59)) * (1. - mix_out)
	var active := []
	for l in lamps:
		if l.radius < .1:
			continue
		if not power and l.kind in ["bulb", "banker", "post"]:
			continue
		if salon and (l.point.y <= 5. or not l.view.is_visible_in_tree()):
			continue
		if not l.view.is_visible_in_tree() and l.kind not in ["bulb", "window"]:
			continue
		if eye.distance_squared_to(l.point) > 1370.:
			continue
		active.append(l)
	active.sort_custom(func(a, b): return eye.distance_squared_to(a.point) < eye.distance_squared_to(b.point))
	for i in _pool.size():
		var lamp := _pool[i]
		lamp.visible = i < active.size()
		if not lamp.visible:
			continue
		var l: Dictionary = active[i]
		lamp.shadow_enabled = i < 3 and l.kind not in ["banker", "flame"] and not overview
		lamp.global_position = l.point
		lamp.omni_range = l.radius
		# 降低近场尖峰，同时在地毯上保留光斑。
		lamp.omni_attenuation = 1.28
		var power_factor = clampf(l.radius / 3.7, .31, 1.73)
		match l.kind:
			"fire", "flame":
				var phase := lamp.position.x * 1.71 + lamp.position.z * .67
				var pulse := 1. + .061 * sin(clock * 7. + phase) + .033 * cos(clock * 11.41 - phase)
				lamp.light_color = Color("ff994e") if l.kind == "flame" else Color("ff833c")
				lamp.light_energy = (.36 if l.kind == "flame" else .55) * power_factor * pulse
			"banker":
				lamp.global_position.y -= .162
				lamp.light_color = Color("ffcf89")
				lamp.light_energy = .62
			"window":
				lamp.light_color = Color("a3cdff")
				lamp.light_energy = (.226 if power else .322) * power_factor * (.41 + day)
			"post":
				lamp.omni_attenuation = 2.
				lamp.light_color = Color("ffb85e")
				lamp.light_energy = 1.703 * (1. - .813 * day)
			_:
				lamp.light_color = Color("ffcf89")
				lamp.light_energy = (.282 if salon else .398) * power_factor


# 只给近景中的演员补少量侧前方反射和肩线轮廓，灯具与墙面仍按房间光照显示。
func portrait(camera: Camera3D, view: Dictionary, power: bool, day: float) -> void:
	var aim: Vector3 = view.aim
	var range_m := camera.global_position.distance_to(aim)
	var height := camera.size
	if camera.projection == Camera3D.PROJECTION_PERSPECTIVE:
		height = 2. * range_m * tan(deg_to_rad(camera.fov * .5))
	var weight := (1. - smoothstep(2.46, 4.67, height)) * smoothstep(.5, 1.32, range_m)
	var enabled: bool = view.mode in ["film", "follow", "walk"] and weight > .001
	_bounce.visible = enabled
	_edge.visible = enabled
	if not enabled:
		return
	var forward := Vector3(sin(view.yaw), 0., cos(view.yaw))
	var side := Vector3(forward.z, 0., -forward.x)
	var marker := aim + Vector3.UP * .27
	_bounce.global_position = marker + forward * 1.69 - side * 1.14 + Vector3.UP * .59
	_edge.global_position = marker - forward * 1.43 + side * 1.27 + Vector3.UP * .97
	_bounce.light_color = Color("ffdfc3") if power else Color("bbccef")
	_edge.light_color = Color("add4fe")
	_bounce.light_energy = weight * (.93 if power else .49)
	_edge.light_energy = weight * (.63 + .71 * day) * (1. if power else .71)


func _atmosphere(inside: bool, overview: bool, mix_out: float):
	# 有外景时保留冬季天空。雾按固定端点混合，暂停、倒播均不依赖上一帧。
	var mode := int(inside) + 2 * int(overview) + 4 * int(outdoor_storm)
	if _last_mix == outdoor_mix and _last_fog_mode == mode:
		return
	_last_mix = outdoor_mix
	_last_fog_mode = mode
	if inside and outdoor_mix < 0.:
		environment.background_mode = Environment.BG_COLOR
		environment.background_color = Color("080910")
		environment.background_energy_multiplier = .273
		environment.sky = _sky
		environment.reflected_light_source = Environment.REFLECTION_SOURCE_SKY
	# 从门口直接切换到外景机位时，天气模块仍处于室外，需在这里还原整套雾参数。
	environment.fog_enabled = mix_out > 0.
	environment.fog_density = mix_out * (.0052 if outdoor_storm else .0031)
	environment.volumetric_fog_enabled = true
	var winter_fog := .0023 if outdoor_storm else .0011
	environment.volumetric_fog_density = lerpf(.0002 if overview else .0082, winter_fog, mix_out)
	environment.volumetric_fog_anisotropy = lerpf(.43, .28, mix_out)
	environment.volumetric_fog_albedo = Color("e1dfec").lerp(Color("8292ab"), mix_out)
	environment.volumetric_fog_length = lerpf(30., 62., mix_out)
	environment.volumetric_fog_temporal_reprojection_enabled = inside and outdoor_mix < 0.
	environment.volumetric_fog_ambient_inject = lerpf(1., .15, mix_out)
