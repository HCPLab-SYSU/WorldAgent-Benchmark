extends SceneTree
## Static fitting-room playback verification runs with an isolated copy of the
## game scripts and no editor or world simulation. All paths are CLI arguments.
const Performer = preload("res://actors/company/player.gd")
const Timeline = preload("res://world/timeline.gd")
var timeline := Timeline.new()
var output: String
var stage: Node3D
var frame: SubViewport
var camera: Camera3D
var members: Array[String] = []
var company: Array[Performer] = []
var actors: Array[Node3D] = []
var poses := {}
var failed := false


func _initialize() -> void:
	call_deferred("prepare")


func light(rotation: Vector3, color: Color, energy: float, shadow: bool) -> void:
	var lamp := DirectionalLight3D.new()
	stage.add_child(lamp)
	lamp.rotation_degrees = rotation
	lamp.light_color = color
	lamp.light_energy = energy
	lamp.shadow_enabled = shadow
	lamp.directional_shadow_max_distance = 19.
	lamp.shadow_normal_bias = .42
	lamp.shadow_blur = 1.83


func setup() -> void:
	frame = SubViewport.new()
	frame.size = Vector2i(1568, 790)
	frame.own_world_3d = true
	frame.msaa_3d = Viewport.MSAA_4X
	frame.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	root.add_child(frame)
	stage = Node3D.new()
	frame.add_child(stage)
	camera = Camera3D.new()
	camera.projection = Camera3D.PROJECTION_ORTHOGONAL
	camera.far = 34.
	stage.add_child(camera)
	camera.current = true
	var sky := WorldEnvironment.new()
	var env := Environment.new()
	sky.environment = env
	stage.add_child(sky)
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color("#43474b")
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color("#dddfed")
	env.ambient_light_energy = .53
	env.tonemap_mode = Environment.TONE_MAPPER_AGX
	env.tonemap_exposure = 1.06
	env.ssao_enabled = true
	env.ssao_radius = .41
	env.ssao_intensity = 2.36
	env.ssao_light_affect = .52
	env.adjustment_enabled = true
	env.adjustment_saturation = 1.14
	light(Vector3(-42,-34,0), Color('#fff0ce'), 1.9, true)
	light(Vector3(-24,151,0), Color('#f6d6ac'), 2.2, false)
	light(Vector3(-8,34,0), Color('#d6ecff'), .77, false)
	var floor_board := MeshInstance3D.new()
	var paint := StandardMaterial3D.new()
	paint.albedo_color = Color('#544944')
	floor_board.mesh = BoxMesh.new()
	floor_board.scale = Vector3(38,.12,8)
	floor_board.position.y = -.06
	floor_board.material_override = paint
	stage.add_child(floor_board)


func pose_sample(player: Performer) -> Array:
	var sk := player._sk
	var result := []
	var m := player._model.transform
	for i in sk.get_bone_count():
		var t := m * sk.get_bone_global_pose(i) * sk.get_bone_global_rest(i).affine_inverse()
		result.append([sk.get_bone_name(i), t.basis.x.x,t.basis.y.x,t.basis.z.x,t.origin.x,
			t.basis.x.y,t.basis.y.y,t.basis.z.y,t.origin.y,
			t.basis.x.z,t.basis.y.z,t.basis.z.z,t.origin.z])
	return result


func verify(player: Performer, role: String) -> void:
	var samples := {}
	var attack := timeline.event_time("writer_attack")
	var death := timeline.event_time("merchant_death_unseen")
	for time in [0., 83700., 182620., attack-1., attack, attack+86., attack+360.,
		death-1.,death,timeline.duration]:
		var pose: Dictionary = timeline.at(time).poses[role]
		player.apply(pose,time)
		var before := pose_sample(player)
		var alt:float = timeline.duration - time
		player.apply(timeline.at(alt).poses[role],alt)
		player.apply(pose,time)
		if before!=pose_sample(player) or player._model.visible!=(pose.status!="out"):
			push_error("Sampling depends on prior frame: " + role)
			failed = true
		if role == "writer" and time == attack+86.:
			samples["reach"] = before
		if pose.status=="dead":
			if samples.has("fallen") and before != samples["fallen"]:
				push_error("Postmortem movement: " + role)
				failed = true
			samples["fallen"]=before
	var label: String
	for k in 24:
		var q := float(k)/24.
		var walk := 1. if role not in ["host","old_lady"] else 0.
		player.apply({"phase":q*TAU,"walk":walk,"status":"active"},q*560.)
		label = "walk%02d" % k
		samples[label] = pose_sample(player)
	if role not in ["host","old_lady"]:
		for k in 8:
			var blend := float(k)/8.
			player.apply({"phase":blend*TAU,"walk":blend,"status":"active"},280.*blend)
			samples["blend%02d" % k] = pose_sample(player)
	poses[role] = samples
	print("Pose audit ",role,": ",player._sk.get_bone_count()," bones; ",
		player._model.find_children("*","MeshInstance3D",true,false).size()," parts")


func add_role(id: String, path: String) -> bool:
	var doc := GLTFDocument.new()
	var state := GLTFState.new()
	if doc.append_from_file(path,state)!=OK:return false
	var mesh := doc.generate_scene(state) as Node3D
	if not mesh:return false
	var actor := Node3D.new()
	actor.name = id
	stage.add_child(actor)
	actor.add_child(mesh)
	for part in mesh.find_children("*","MeshInstance3D",true,false):
		for i in part.mesh.get_surface_count():
			var mat := part.mesh.surface_get_material(i) as StandardMaterial3D
			if not mat: continue
			if "_opacity" in mat.resource_name:
				mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
				mat.alpha_scissor_threshold = .4
			if part.mesh.surface_get_format(i) & Mesh.ARRAY_FORMAT_COLOR:
				mat.vertex_color_use_as_albedo = true
	var player := Performer.new(id,mesh)
	if not player._sk: return false
	player.set_attack_time(timeline.event_time("writer_attack"))
	verify(player, id)
	members.append(id)
	actors.append(actor)
	company.append(player)
	return true


func render(label: String, angle: float, phase: float, elevation: float, span: float,
		center: float, lie: bool=false) -> void:
	var count := actors.size()
	for i in count:
		var actor := actors[i]
		actor.position.x = (i - float(count-1)/2.)*span*.485
		actor.rotation.y = deg_to_rad(angle)
		var status := "dead" if lie and members[i] in ["host","merchant"] else "active"
		var pose := {"phase":TAU*maxf(0.,phase), "walk":1. if phase>=0 else 0., "status":status}
		if label == "reach":
			var time := timeline.event_time("writer_attack")+86.
			company[i].apply(timeline.at(time).poses[members[i]],time)
		else:
			company[i].apply(pose,1500. + 400.*phase)
	var end := Vector3(0,center,0)
	camera.size = span
	camera.position = end+Vector3.BACK.rotated(Vector3.RIGHT, -deg_to_rad(elevation))*8.
	camera.look_at(end)
	for i in 4:await RenderingServer.frame_post_draw
	var img := frame.get_texture().get_image()
	var filename := output.path_join("-".join(members)+"-"+label+".png")
	if img.save_png(filename)!=OK:
		failed = true
		push_error("Unable to save "+filename)


func prepare() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size()<3:
		push_error("Expected output folder, GLB folder and one or more roles.")
		quit(1)
		return
	output=args[0]
	print("Backend ", RenderingServer.get_video_adapter_name())
	setup()
	for k in range(2,args.size()):
		if not add_role(args[k],args[1].path_join(args[k]+"_rig.glb")):
			push_error("Bad role "+args[k])
			quit(1)
			return
	var dump:=FileAccess.open(output.path_join("-".join(members)+".json"),FileAccess.WRITE)
	dump.store_string(JSON.stringify(poses))
	dump.close()
	if DisplayServer.get_name()!="headless":
		await render("front",13.,-1.,7.,2.03,.939)
		await render("profile",90.,.667,6.,2.03,.939)
		await render("angle",47.,.15,30.,2.12,.925)
		await render("reverse",-106.,.50,7.,2.12,.925)
		await render("back",172.,.351,15.,2.14,.925)
		if "writer" in members:
			await render("reach",75.,-1.,15.,2.38,.926)
		if "host" in members or "merchant" in members:
			await render("fallen",26.,-1.,33.,2.37,.492,true)
			await render("ground",95.,-1.,2.,3.93,.574,true)
		await render("face",17.,-1.,6.,.95,1.462)
		await render("face-side",69.,-1.,6.,.95,1.462)
	quit(int(failed))

