extends SceneTree
## Assemble all phases side by side in a single native Godot viewport.
const Gait = preload("res://gait.gd")
const Artist = preload("res://actors/artist.gd")
const FacePose = preload("res://actors/face/expression.gd")
const N := 10
var stage: SubViewport
var actors: Array[Node3D] = []
var gait: Array = []
var faces: Array = []
var camera: Camera3D
var result_dir := ProjectSettings.globalize_path("res://")


func _initialize():
	_run.call_deferred()


func _run():
	stage = SubViewport.new()
	stage.size = Vector2i(2060, 636)
	stage.msaa_3d = Viewport.MSAA_4X
	stage.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	root.add_child(stage)
	camera = Camera3D.new()
	stage.add_child(camera)
	camera.projection = Camera3D.PROJECTION_ORTHOGONAL
	camera.current = true
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color("#5f5956")
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color("#ece2dc")
	env.ambient_light_energy = .395
	env.ssao_enabled = true
	env.ssao_radius = .36
	env.ssao_power = 1.523
	env.ssao_intensity = 2.38
	env.ssao_detail = .93
	env.ssao_light_affect = .48
	env.tonemap_mode = Environment.TONE_MAPPER_AGX
	env.tonemap_exposure = 1.238
	camera.environment = env
	key(Vector3(-42, -25, 0), Color("#ffe3b7"), 1.54, true)
	key(Vector3(-30, 133, 0), Color("#bfc7f6"), 1.613, false)
	var floor_mesh = MeshInstance3D.new()
	floor_mesh.mesh = PlaneMesh.new()
	floor_mesh.scale = Vector3(95, 1, 25)
	var surface := StandardMaterial3D.new()
	surface.albedo_color = Color("#78685f")
	floor_mesh.material_override = surface
	stage.add_child(floor_mesh)
	var state := GLTFState.new()
	var doc := GLTFDocument.new()
	var result := doc.append_from_file("res://detective_rig.glb", state)
	if result != OK:
		quit(1)
		return
	var source := doc.generate_scene(state) as Node3D
	Artist.dress(source, "detective")
	for i in N:
		var actor := source.duplicate() as Node3D
		var root3d := Node3D.new()
		stage.add_child(root3d)
		root3d.scale = Vector3.ONE * Gait.MODEL_SCALE
		root3d.add_child(actor)
		var control := Gait.new(actor)
		faces.append(FacePose.new(actor, "detective"))
		actors.append(root3d)
		gait.append(control)
		control.sample(float(i) * TAU / N, 1., i * 42.)
	source.free()
	for keyname in [
		"right",
		"left",
		"front",
		"back",
		"normal",
		"face",
		"profile",
		"brake",
		"impact",
		"grip",
		"sleeve",
		"turn",
		"pivot"
	]:
		await shot(keyname)
	quit()


func key(r: Vector3, c: Color, power: float, shadow: bool):
	var light := DirectionalLight3D.new()
	stage.add_child(light)
	light.rotation_degrees = r
	light.light_color = c
	light.light_energy = power
	light.shadow_enabled = shadow


func shot(label: String):
	var turn: float = {
		"right": -90.,
		"left": 90.,
		"front": 0.,
		"back": 180.,
		"normal": -36.,
		"face": -5.,
		"profile": -92.,
		"brake": 27.,
		"impact": 32.,
		"grip": 65.,
		"sleeve": -97.,
		"turn": -51.,
		"pivot": -90.
	}[label]
	var close := label in ["face", "profile", "sleeve", "grip"]
	var pitch := 30. if label == "normal" else 6. if close else 3.
	var count := 3 if close else N
	var width := 1.87 if close else 11.06
	stage.size = Vector2i(1480, 580) if close else Vector2i(2070, 434)
	camera.size = .73 if close else 2.43
	var look := Vector3(0, 1.541 if close else .939, 0)
	if label == "sleeve":
		look.y = 1.154
	if label == "grip":
		look.y = .716
	camera.position = look + Vector3.BACK.rotated(Vector3.RIGHT, -deg_to_rad(pitch)) * 8.
	camera.look_at(look)
	for i in N:
		var actor := actors[i]
		actor.visible = i < count
		if not actor.visible:
			continue
		actor.position.x = (float(i) - float(count - 1) * .5) * width / count
		actor.rotation.y = deg_to_rad(turn + (-26. + i * 26. if close else 0.))
		var feeling := "worried" if label == "impact" else "normal"
		faces[i].update(.239 * i, .0, feeling)
		if label == "brake":
			gait[i].reset()
			for k in range(100):
				gait[i].update(2.807 / 100. * Gait.STRIDE * Gait.MODEL_SCALE, 1.45, .021)
			for k in i * 2:
				gait[i].update(0, 0, .017)
		if label == "impact":
			gait[i].sample(0., 0., i * 50., sin(i * PI / 9.))
		if label == "turn":
			gait[i].reset()
			for k in i * 3:
				actor.rotation.y += .115
				gait[i].update(1.45 / 75., 1.45, 1. / 75.)
		if label == "pivot":
			gait[i].reset()
			for k in i * 3:
				actor.rotation.y += PI / 27.
				gait[i].update(0., 0., 1. / 75.)
		if label in ["face", "profile"]:
			gait[i].sample(0., 0., i * 199.)
		if label == "sleeve":
			gait[i].sample(0., 0., 0., 1.)
		if label == "grip":
			gait[i].sample(TAU * i / 3., 1., 0.)
	for i in 6:
		await RenderingServer.frame_post_draw
	var err := stage.get_texture().get_image().save_png(result_dir.path_join(label + ".png"))
	if err != OK:
		push_error("Could not write " + label)
	print(label, " ", err)
