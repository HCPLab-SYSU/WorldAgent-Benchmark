extends RefCounted
## 太阳从东面雪林移向西侧屋脊。日照只改变画面，灯的通断仍由庄园决定。
## 布景的主光、曝光、环境色每次 reveal 都重新采样，镜面反射在下一镜之前单独归还。
var _glints: Dictionary = {}


func restore():
	for lamp in _glints:
		if is_instance_valid(lamp):
			lamp.light_specular = _glints[lamp]
	_glints.clear()


func expose(lights, outside: bool, day: float, hour: float, space: String, storm: bool):
	var env: Environment = lights.environment
	var sun: DirectionalLight3D = lights._sun
	var travel := smoothstep(5.6, 18.6, hour)
	var high := sin(PI * travel)
	# 暴雪时天光以漫反射为主。风停的一刻云层透出较暖的低角度光。
	var evening := smoothstep(14., 17.3, hour) * (1. - smoothstep(17.4, 19.1, hour))
	var twilight := 1. - smoothstep(.12, .4, day)
	var strength := .18 if storm else .65
	sun.rotation_degrees = Vector3(-12. - high * 25., -84. - 150. * travel, 0.)
	sun.light_color = sun.light_color.lerp(Color("ffbc7e"), strength * evening)
	if outside:
		env.ambient_light_color = env.ambient_light_color.lerp(Color("6983b2"), twilight * .52)
		env.ambient_light_color = env.ambient_light_color.lerp(Color("fed1b2"), strength * evening * .35)
		env.tonemap_exposure *= lerpf(.7, 1., smoothstep(.1, .48, day))
		sun.light_energy *= lerpf(.48, 1., smoothstep(.1, .49, day))
		if space == "lantern":
			env.tonemap_exposure *= .64
	else:
		var morning := 1. - smoothstep(.11, .53, day)
		env.ambient_light_color = env.ambient_light_color.lerp(Color("92b4f2"), morning * .39)
		if space in ["blue_table", "salon_door"]:
			env.ambient_light_energy *= 1.29
			env.tonemap_exposure *= 1.09
		if space == "east_night":
			env.tonemap_exposure *= 1. - .19 * twilight
	if space in ["lacquer", "lacquer_day"]:
		# 钢琴清漆在斜俯角把逆光反射成白斑。柔化高光，保留双金线和竖琴纹。
		for lamp in [sun, lights._rim, lights._fill] + lights._pool:
			_glints[lamp] = lamp.light_specular
			lamp.light_specular *= .012
