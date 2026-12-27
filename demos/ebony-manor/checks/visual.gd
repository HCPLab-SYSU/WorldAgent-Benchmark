extends SceneTree
const Level = preload("res://manor/estate.gd")
const ActorPool = preload("res://actors/cast.gd")
const Sampler = preload("res://world/timeline.gd")
var root3: Node3D
var sample
var stage
var cast
var cam: Camera3D
var target: SubViewport
var output = OS.get_environment("EBONY_WORK")


func _initialize():
	call_deferred("capture")


func capture():
	var spec = JSON.parse_string(FileAccess.get_file_as_string(output + "/shoot.json"))
	target = SubViewport.new()
	target.own_world_3d = true
	target.size = Vector2i(spec.width, int(spec.width * 9 / 16))
	target.msaa_3d = Viewport.MSAA_4X
	target.render_target_update_mode = SubViewport.UPDATE_DISABLED
	root.add_child(target)
	root3 = Node3D.new()
	target.add_child(root3)
	sample = Sampler.new()
	cam = Camera3D.new()
	cam.current = true
	cam.near = .095
	root3.add_child(cam)
	stage = Level.new()
	cast = ActorPool.new()
	root3.add_child(stage)
	root3.add_child(cast)
	stage.begin(sample.event_time("lights_off"))
	for info in stage.record.assets:
		stage.install(info)
	cast.cues(sample.events)
	for role in sample.order:
		cast.add_actor(role)
	print("Cast & rooms ready. ", RenderingServer.get_video_adapter_name())
	target.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	for shot in spec.shots:
		var pos = Vector3(shot[2], shot[3], shot[4])
		var yaw = deg_to_rad(shot[5])
		var pitch = deg_to_rad(shot[6])
		var span = shot[7]
		var radius: float = shot[8]
		cam.projection = Camera3D.PROJECTION_ORTHOGONAL if radius <= 0 else Camera3D.PROJECTION_PERSPECTIVE
		cam.size = span
		cam.fov = span
		cam.far = (
			540.
			if shot[1] in ["garden", "gate", "courtyard", "estates"]
			else (maxf(32., maxf(10., span * 1.65) + span * 1.7) if radius <= 0 else 52.)
		)
		if radius <= 0:
			radius = maxf(10., span * 1.65)
		cam.position = pos + Vector3.BACK.rotated(Vector3.RIGHT, -pitch).rotated(Vector3.UP, yaw) * radius
		cam.look_at(pos)
		var frame = sample.at(shot[9] * 3600)
		var walking: bool = shot[1] == "salon"
		var view = {
			"room": shot[1], "mode": "walk" if walking else "explore", "aim": pos, "yaw": yaw, "inside": false
		}
		stage.reveal(cam, frame, view)
		if walking:
			cast.position = Level.WALK_PLANE
			cast.stand_in_salon()
			cast.walk(Vector2(-.136, .697), .021, PI * .5, 0., .016, .425, "", "normal")
		else:
			cast.position = Vector3.ZERO
			cast.frame_at(frame, stage.present, stage.occupants(frame), false)
		for i in range(8):
			await RenderingServer.frame_post_draw
		var img = target.get_texture().get_image()
		img.save_png(output + "/" + shot[0] + ".png")
		print("SAVED ", shot[0])
	target.free()
	quit()
