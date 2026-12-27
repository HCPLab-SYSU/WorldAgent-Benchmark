extends SceneTree
## Run in an isolated copy of the native project with --script and a writable
## absolute output directory as the argument after --.
const Windows = preload("res://snowglass/windows.gd")
const Stream = preload("res://manor/stream.gd")
const Materials = preload("res://manor/materials.gd")
const Salon = preload("res://manor/salon.gd")
const Lighting = preload("res://manor/lighting.gd")

var writes_ok := true
var output: String
var stage := Node3D.new()
var frame := SubViewport.new()
var camera := Camera3D.new()

func _initialize():
	output = OS.get_cmdline_user_args()[0]
	call_deferred("_review")

func _focus(target: Vector3, yaw: float, pitch: float, span: float, ortho: bool = true):
	var eye := Vector3.BACK.rotated(Vector3.RIGHT, -deg_to_rad(pitch)).rotated(Vector3.UP, deg_to_rad(yaw))
	camera.position = target + eye * (10.0 if ortho else 3.66)
	if ortho:
		camera.projection = Camera3D.PROJECTION_ORTHOGONAL
		camera.size = span
	else:
		camera.projection = Camera3D.PROJECTION_PERSPECTIVE
		camera.fov = rad_to_deg(2.0 * atan(.5 * span / 3.66))
	camera.look_at(target)

func _take(label: String) -> Image:
	for i in 5:
		await RenderingServer.frame_post_draw
	var img := frame.get_texture().get_image()
	if img.save_png(output.path_join(label + ".png")) != OK:
		writes_ok = false
		push_error("Image output failed")
	return img

func _review():
	print("Rendering with ", RenderingServer.get_video_adapter_name())
	frame.own_world_3d = true
	frame.size = Vector2i(1360, 765)
	frame.msaa_3d = Viewport.MSAA_2X
	frame.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	root.add_child(frame)
	frame.add_child(stage)
	stage.add_child(camera)
	camera.current = true
	camera.far = 80.
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color("#0f1010")
	var sky := WorldEnvironment.new()
	sky.environment = env
	stage.add_child(sky)
	var glass := Windows.new()
	stage.add_child(glass)
	glass.position = Salon.OFFSET
	var hdr := ImageTexture.create_from_image(Image.load_from_file("res://art/winter.hdr"))
	glass.setup(hdr)
	glass.setup(hdr)
	var material := glass.material()
	var ok := glass.get_child_count() == 1 and material == glass.material()
	_focus(Salon.OFFSET + Vector3(-5.48,2.28,.355), 90., 0., 5.04)
	glass.update(camera, 28.1, 1., true)
	var a := await _take("storm")
	glass.update(camera, 29.1, 1., true)
	var b := await _take("moved")
	glass.update(camera, 28.1, 1., true)
	var c := await _take("restored")
	glass.update(camera, 28.1, 0., false)
	var d := await _take("night")
	glass.update(camera, 53., 0., false)
	var e := await _take("night2")
	var different := 0
	var escaped := 0
	for y in range(0, a.get_height(), 2):
		for x in range(0, a.get_width(), 2):
			if a.get_pixel(x,y) == b.get_pixel(x,y): continue
			different += 1
			var px := (.5 - (x + .5) / frame.size.x) * camera.size * frame.size.x / frame.size.y + .355
			var py := (.5 - (y + .5) / frame.size.y) * camera.size + 2.28
			var enclosed := false
			for cx: float in Windows.CENTRES:
				if abs(px - cx) <= Windows.HALF_WIDTH + .01 and py >= Windows.LOW - .01 and py <= Windows.HIGH + .01:
					enclosed = true
			if not enclosed: escaped += 1
	print("Moving samples ", different, " outside apertures ", escaped, " restore stable ", a.get_data() == c.get_data(), " clear stable ", d.get_data() == e.get_data())
	ok = ok and different > 100 and escaped == 0 and a.get_data() == c.get_data() and d.get_data() == e.get_data()
	ok = ok and material.get_shader_parameter("floor_y") == 0.0 and material.get_shader_parameter("storm") == false
	glass.free()
	sky.free()
	var room = Salon.new()
	var key = Lighting.new()
	stage.add_child(key)
	stage.add_child(room)
	room.load_stage(key.environment)
	key.install(room.sky)
	for sample in [
		['west', -5.48,2.24,.355,90.,0.,4.95, true,.95,true],
		['portrait', -5.48,2.15,.355,72.,6.,1.93,false,.92,true],
		['cut', -3.6,1.62,-.42,42.,30.5,6.2,true,.68,true],
		['blue_hour', -3.4,1.72,.02,63.,21.,4.8,true,.0,true],
		['clear', -3.4,1.72,.02,63.,21.,4.8,true,.79,false],
		['edge', -4.4,1.5,-1.3,23.,31.5,5.24,true,.37,true],
		['room', -.241,.997,-.397,39.,30.5,5.146,true,.71,true]
	]:
		var pos := Salon.OFFSET + Vector3(sample[1],sample[2],sample[3])
		_focus(pos,sample[4],sample[5],sample[6],sample[7])
		key.update(true,true,sample[8],true,camera.position,[],28.1,false)
		room.display(camera,28.1,true,sample[8],sample[9])
		await _take(sample[0])
	room.hide()
	var elapsed := 0
	var estate: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://art/estate/manor.json"))
	var finishes := Materials.new()
	var rooms := {}
	var count := 0
	var expected := 0
	for info in estate.assets:
		if info.id in ["pine", "estates", "garden"]: continue
		var section := Stream.build(info, finishes, estate.trees)
		stage.add_child(section.root)
		rooms[info.id] = section
		for part in section.parts:
			if part.kind != "wall":
				continue
			var values: PackedByteArray = part.view.mesh.surface_get_arrays(0)[Mesh.ARRAY_CUSTOM0]
			for n in range(3,values.size(),4):
				if values[n] == 33:
					expected += 1
		var start := Time.get_ticks_usec()
		room._window.bind_room(section.root, section.parts)
		elapsed += Time.get_ticks_usec() - start
		var overlay: MeshInstance3D = section.root.get_node_or_null("WindowRecesses")
		if overlay:
			count += overlay.mesh.surface_get_array_len(0)/4
		section.root.hide()
	print("Ordinary windows ", count, " parsed in ", elapsed/1000., " ms")
	ok = ok and count > 0 and count * 4 == expected
	for sample in [
		["study", "north_west", Vector3(-14.5,1.4,-2),42.,[0,3],false,true],
		["study", "facing_north", Vector3(-14.5,1.4,-2),-35.,[0,1],true,false],
		["study", "away", Vector3(-14.5,1.4,-2),-121.,[1,2],true,false],
		["merchant", "east_south", Vector3(24.5,1.4,32.),-121.,[1,2],false,true]
	]:
		var id: String = sample[0]
		var power: bool = sample[5]
		var storm: bool = sample[6]
		var section: Dictionary = rooms[id]
		_focus(sample[2],sample[3],28.,6.84)
		key.update(true,false,.59,power,camera.position,section.lamps,25.,false)
		finishes.update({"time":25.,"poses":{},"powered":power}, .59, false)
		section.root.show()
		for p in section.parts:
			if p.kind in ["wall", "door"]:
				p.view.visible = int(p.side) in sample[4]
			elif p.kind == "high":
				p.view.hide()
		room._window.display_ground(id,25.,.59,storm)
		var active := 0
		for entry in rooms.values():
			var pane: MeshInstance3D = entry.root.get_node_or_null("WindowRecesses")
			if pane and pane.visible:
				active += 1
		ok = ok and active == (0 if sample[1] == "away" else 1)
		await _take("ordinary_"+sample[1])
		section.root.hide()
	room._window.display_ground("all", 53., .59, false)
	ok = ok and not rooms["merchant"].root.get_node("WindowRecesses").visible
	ok = ok and writes_ok
	print('Snowglass verification passed: ',ok)
	quit(0 if ok else 1)

