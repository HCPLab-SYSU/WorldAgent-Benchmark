extends SceneTree

# 在独立副本中以 --script res://preview.gd 运行。加 -- --render 复核回放及昼夜画面。
const Winter = preload("res://weather/winter.gd")

func _initialize() -> void:
	run.call_deferred()

func run() -> void:
	var view := SubViewport.new()
	view.size = Vector2i(2560,1440)
	view.msaa_3d = Viewport.MSAA_2X
	view.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	root.add_child(view)
	var env := Environment.new()
	env.tonemap_mode = Environment.TONE_MAPPER_AGX
	env.tonemap_exposure = 1.07
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color("a3c2ed")
	env.ambient_light_energy = .4
	var world := WorldEnvironment.new()
	world.environment = env
	view.add_child(world)
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-32., -119., 0.)
	view.add_child(sun)
	var floor_mesh := MeshInstance3D.new()
	var plane := PlaneMesh.new()
	plane.size = Vector2(245.,245.)
	floor_mesh.mesh = plane
	floor_mesh.position.y = 4.
	view.add_child(floor_mesh)
	var camera := Camera3D.new()
	camera.far = 600.
	camera.fov = 43.
	view.add_child(camera)
	var weather := Winter.new()
	view.add_child(weather)
	var start := Time.get_ticks_msec()
	weather.setup(env)
	print("setup_ms=", Time.get_ticks_msec() - start)
	camera.position = Vector3(-40.,22.,53.)
	camera.look_at(Vector3(1.,5.,7.))
	weather.update(camera, 83.2, true, true, .34)
	assert(weather.visible and env.fog_enabled and env.sky)
	var volumes := [weather._smoke, weather._rooftops, weather._court]
	for layer in volumes:
		assert(layer.is_visible_in_tree())
		assert(is_equal_approx(layer.material_override.get_shader_parameter("clock"), 83.2))
	# 门内看见室外，屋顶网格已被剖去。
	weather.update(camera, 83.2, true, true, .34, false)
	assert(not weather._smoke.visible and not weather._rooftops.visible and weather._court.visible)
	weather.update(camera, 42.2, true, false, .01)
	assert(not weather.visible and not env.fog_enabled and not env.sky)
	assert(not env.volumetric_fog_enabled and env.background_mode == Environment.BG_COLOR)
	for layer in volumes:
		assert(not layer.is_visible_in_tree())
	weather.update(camera, 83.2, true, true, .34)
	assert(weather._snow.size() == 3)
	weather.update(camera, 102., false, true, .34)
	assert(weather._smoke.visible and not weather._rooftops.visible and not weather._court.visible)
	assert(is_zero_approx(weather._smoke.material_override.get_shader_parameter("squall")))
	for layer in weather._snow:
		assert(not layer.visible)
	camera.position += Vector3(3.,2.,4.)
	weather.update(camera, 83.2, true, true, .34)
	for layer in volumes:
		assert(layer.is_visible_in_tree())
		assert(is_equal_approx(layer.material_override.get_shader_parameter("clock"), 83.2))
		assert(is_equal_approx(layer.material_override.get_shader_parameter("squall"), 1.))
	for layer in weather._snow:
		assert(layer.visible and layer.global_position == camera.global_position)
		assert(is_equal_approx(layer.material_override.get_shader_parameter("clock"), 83.2))
	camera.position -= Vector3(3.,2.,4.)
	weather.update(camera, 83.2, true, true, .34)
	if "--render" in OS.get_cmdline_user_args():
		sun.light_energy = .74
		var dusk := await capture(view, "dusk")
		weather.update(camera, 83.2, true, true, .34)
		assert((await capture(view)).get_data() == dusk.get_data())
		weather.update(camera, 85., true, true, .34)
		assert((await capture(view)).get_data() != dusk.get_data())
		weather.update(camera, 83.2, true, true, .34)
		assert((await capture(view)).get_data() == dusk.get_data())
		camera.position = Vector3(0.,12.,14.)
		camera.look_at(Vector3(12.,22.,-51.))
		sun.light_energy = .4
		weather.update(camera, 130., false, true, 0.)
		await capture(view, "night")
		camera.position = Vector3(-5.,23.,23.)
		camera.look_at(Vector3(-29.,20.,-36.))
		sun.light_energy = 1.4
		weather.update(camera, 8., true, true, 1.)
		await capture(view, "morning")
	print("Weather preview complete")
	quit()

func capture(view: SubViewport, label := "") -> Image:
	for i in 9:
		await RenderingServer.frame_post_draw
	var frame := view.get_texture().get_image()
	if label:
		print("save ", label, " ", frame.save_png("res://" + label + ".png"))
	return frame
