extends SceneTree
## Static fit and seam review in an isolated, muted Forward+ test stage.

const Artist = preload("res://actors/artist.gd")
const VIEWS = {
	"whole": [Vector3(0, 0.97, 0), [0, 34, 98, 192], 7, 2.1],
	"iso": [Vector3(0, 0.994, 0), [-48, 39, 118, 178], 32, 1.99],
	"close": [Vector3(0, 1.507, 0), [0, 30, 98], 4, 0.672],
	"face": [Vector3(0, 1.663, 0), [0, 51, -54], 7, 0.541],
	"sleeve": [Vector3(0, 1.269, 0), [-22, 88], 15, 0.931],
	"neck": [Vector3(0, 1.549, 0), [-41, 39], 25, 0.442],
	"back": [Vector3(0, 1.3, 0), [160, 210], 25, 1.19],
	"hands": [Vector3.ZERO, [-23, 27], 16, 0.611],
	"shoes": [Vector3(0, 0.154, 0), [0, 63], 12, 0.492],
}
const WRISTS = {
	"pianist": Vector3(0, 1.112, 0),
	"butler": Vector3(-0.101, 1.35, 0),
	"detective": Vector3(-0.232, 0.758, 0),
}

var stage: Node3D
var frame: SubViewport
var cam: Camera3D
var role := OS.get_environment("LEAD_ROLE")
var output := OS.get_environment("LEAD_OUTPUT")
var models: Array[Node3D] = []


func _initialize() -> void:
	call_deferred("install")


func key(rot: Vector3, tint: Color, energy: float) -> void:
	var light := DirectionalLight3D.new()
	stage.add_child(light)
	light.rotation_degrees = rot
	light.light_color = tint
	light.light_energy = energy
	light.shadow_enabled = true
	light.directional_shadow_max_distance = 15.0
	light.shadow_normal_bias = 0.35
	light.shadow_blur = 1.63


func setup_stage() -> void:
	print(RenderingServer.get_video_adapter_name(), " ", RenderingServer.get_current_rendering_method())
	frame = SubViewport.new()
	frame.size = Vector2i(1640, 900)
	frame.own_world_3d = true
	frame.msaa_3d = Viewport.MSAA_4X
	frame.screen_space_aa = Viewport.SCREEN_SPACE_AA_FXAA
	frame.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	root.add_child(frame)
	stage = Node3D.new()
	frame.add_child(stage)
	cam = Camera3D.new()
	stage.add_child(cam)
	cam.projection = Camera3D.PROJECTION_ORTHOGONAL
	cam.current = true
	cam.far = 22.0
	var env := Environment.new()
	var sky := WorldEnvironment.new()
	sky.environment = env
	stage.add_child(sky)
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color("#3c4346")
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color("#eff2ff")
	env.ambient_light_energy = 0.46
	env.tonemap_mode = Environment.TONE_MAPPER_AGX
	env.tonemap_exposure = 1.15
	env.ssao_enabled = true
	env.ssao_power = 1.32
	env.ssao_intensity = 1.9
	env.ssao_radius = 0.147
	env.ssao_light_affect = 0.31
	env.adjustment_enabled = true
	env.adjustment_contrast = 1.077
	env.adjustment_saturation = 1.11
	key(Vector3(-48, -34, 0), Color("#ffead6"), 1.62)
	key(Vector3(-33, 138, 0), Color("#ffe0c1"), 2.15)
	key(Vector3(-16, 28, 0), Color("#d6eaff"), 0.41)


func install() -> void:
	setup_stage()
	var state := GLTFState.new()
	var doc := GLTFDocument.new()
	if doc.append_from_file(output.path_join(role + ".glb"), state) != OK:
		quit(1)
		return
	var model := doc.generate_scene(state) as Node3D
	if not model:
		quit(1)
		return
	Artist.dress(model, role)
	if role == "butler":
		model.position = Vector3(-0.129, 0, 0.191)
	for i in 4:
		var wrap := Node3D.new()
		stage.add_child(wrap)
		wrap.add_child(model if i == 0 else model.duplicate())
		models.append(wrap)
	for label in OS.get_environment("LEAD_SHOTS").split(","):
		if not VIEWS.has(label):
			push_error("Unrecognized test view " + label)
			quit(2)
			return
		var view: Array = VIEWS[label]
		var aim: Vector3 = WRISTS[role] if label == "hands" else view[0]
		if not await plate(label, aim, view[1], view[2], view[3]):
			quit(3)
			return
	quit()


func plate(label: String, aim: Vector3, rotations: Array, pitch: float, span: float) -> bool:
	cam.size = span
	cam.position = Vector3(0, aim.y + 4.8 * tan(deg_to_rad(pitch)), 4.8)
	cam.look_at(Vector3(0, aim.y, 0))
	for i in models.size():
		var actor := models[i]
		actor.visible = i < rotations.size()
		if actor.visible:
			actor.rotation.y = deg_to_rad(rotations[i])
			var offset := ((i + 0.5) / rotations.size() - 0.5) * span * frame.size.aspect()
			actor.position = Vector3(offset - aim.x, 0, 0)
	for _step in 4:
		await RenderingServer.frame_post_draw
	var img := frame.get_texture().get_image()
	var path := output.path_join(role + "-" + label)
	if img.save_png(path + ".png") != OK:
		return false
	img.resize(1000, 548, Image.INTERPOLATE_LANCZOS)
	print("Rendered ", label)
	return img.save_png(path + "-s.png") == OK

