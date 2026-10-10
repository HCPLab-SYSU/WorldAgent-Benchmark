extends Node3D
## Static replay. Never execute Logic, interpolate movement, or use GT as world state.
const Kit = preload("res://scripts/kit.gd")
const HUD = preload("res://scripts/hud.gd")
const ObjectView = preload("res://scripts/object_view.gd")
var kit = Kit.new()
var object_view = ObjectView.new()
var replay = {}
var frames = []
var frame_index = 0
var playing = false
var interval = 1.5
var elapsed = 0.0
var cells = {}
var connections = {}
var objects = []
var representatives = {}
var terrain_root: Node3D
var connections_root: Node3D
var objects_root: Node3D
var detail_root: Node3D
var labels_root: Node3D
var grid_root: Node3D
var camera: Camera3D
var hud: Control
var selector: Node3D
var selected = ""
var expanded = false
var expanded_id = ""
var selected_object = ""
var camera_target = Vector3(2,0,0.7)
var camera_offset = Vector3(17,25,29)
var target_zoom = 29.0
var map_zoom_limit = 60.0
var top_view = false
const PAN_DRAG_THRESHOLD = 6.0
var drag_button = 0
var drag_start = Vector2.ZERO
var drag_previous = Vector2.ZERO
var drag_active = false
var terrain_signature = ""
var frame_count = 0
var capture_path = ""
var check_mode = false
var checks_finished = false
var capture_started = false
var capture_cell = ""
var capture_object = ""
var ark_visuals = false
var view_region = ""

func _ready():
	var path = "res://replay.json"
	var start = 0
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--replay="): path = arg.trim_prefix("--replay=")
		if arg.begins_with("--capture="): capture_path = arg.trim_prefix("--capture=")
		if arg.begins_with("--frame="): start = int(arg.trim_prefix("--frame="))
		if arg.begins_with("--expand="): capture_cell = arg.trim_prefix("--expand=")
		if arg.begins_with("--object="): capture_object = arg.trim_prefix("--object=")
		if arg == "--verify": check_mode = true
		if arg == "--top": top_view = true
	if not FileAccess.file_exists(path):
		push_error("Replay file not found: " + path)
		get_tree().quit(1)
		return
	replay = JSON.parse_string(FileAccess.get_file_as_string(path))
	if replay == null or replay.get("format") != "worldagent-static-scene-v1":
		push_error("Expected static scene protocol; legacy demos are not supported")
		get_tree().quit(1)
		return
	frames = replay.frames
	ark_visuals = str(replay.presentation.get("concrete_texture","")).contains("/Textures/Ark/")
	kit.concrete_texture = object_view.texture(replay.presentation.get("concrete_texture"))
	object_view.kit.concrete_texture = kit.concrete_texture
	_build_environment()
	terrain_root = Node3D.new()
	objects_root = Node3D.new()
	detail_root = Node3D.new()
	for root in [terrain_root,objects_root,detail_root]: add_child(root)
	camera = Camera3D.new()
	camera.projection = Camera3D.PROJECTION_ORTHOGONAL
	camera.far = 2000
	add_child(camera)
	camera.current = true
	if top_view: target_zoom = 37
	_update_camera()
	hud = HUD.new()
	hud.world = self
	var canvas = CanvasLayer.new()
	add_child(canvas)
	canvas.add_child(hud)
	set_frame(start)
	if not capture_cell.is_empty(): expand_cell(capture_cell)
	if not capture_object.is_empty(): choose_object(capture_object)
	print("REPLAY_READY | %s | %s frames | %s cells | %s connections | %s objects" % [replay.meta.run_id,frames.size(),cells.size(),connections.size(),objects.size()])

func _build_environment():
	var environment = Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = Color("28363e")
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color("b2c6d1")
	environment.ambient_light_energy = 0.38
	environment.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	environment.ssao_enabled = true
	environment.ssao_radius = 1.6
	environment.ssao_intensity = 1.7
	environment.ssao_power = 1.4
	environment.glow_enabled = true
	environment.glow_intensity = 0.3
	environment.glow_bloom = 0.03
	environment.fog_enabled = true
	environment.fog_density = 0.001
	environment.fog_light_color = Color("849ca7")
	environment.fog_sky_affect = 0.0
	var we = WorldEnvironment.new()
	we.environment = environment
	add_child(we)
	var sun = DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48,-38,0)
	sun.light_color = Color("e1e7e8")
	sun.light_energy = 1.1
	sun.shadow_enabled = true
	sun.directional_shadow_max_distance = 75
	sun.shadow_bias = 0.025
	add_child(sun)
	var fill = DirectionalLight3D.new()
	fill.rotation_degrees = Vector3(-30,140,0)
	fill.light_color = Color("7396aa")
	fill.light_energy = 0.25
	add_child(fill)
	kit.box(self,Vector3(0,-2.1,0),Vector3(1000,0.1,1000),Color("29373d"))


func _clear(root: Node):
	for child in root.get_children():
		root.remove_child(child)
		child.queue_free()

func _build_terrain(values: Array, connection_values: Array):
	_clear(terrain_root)
	cells.clear()
	connections.clear()
	grid_root = Node3D.new()
	labels_root = Node3D.new()
	connections_root = Node3D.new()
	terrain_root.add_child(grid_root)
	terrain_root.add_child(connections_root)
	terrain_root.add_child(labels_root)
	for value in values:
		var look = value.appearance
		var height = float(look.height)
		var radius = float(value.cell_size)
		var display = value.display_position
		var pos = Vector3(float(display.x),0,float(display.z))
		var root = Node3D.new()
		terrain_root.add_child(root)
		root.position = pos
		kit.mesh_node(root,kit.hex_mesh(radius*0.999,height-0.035,-1.8),Vector3.ZERO,kit.material(Color("505a5e")))
		var material = kit.water_material(Color(look.tint)) if look.surface == "river" else kit.material(Color(look.tint))
		kit.mesh_node(root,kit.hex_mesh(radius*0.997,height,height-0.055),Vector3.ZERO,material)
		var outline = kit.outline(grid_root,radius*0.998,height+0.015,Color("46585a"),maxf(0.008,radius*0.008))
		outline.position = pos
		var decoration = look.get("decoration")
		if decoration in ["hall","clinic","warehouse","tower"]:
			var building = Node3D.new()
			root.add_child(building)
			building.position.y = height
			building.scale = Vector3.ONE * radius / Kit.R
			kit.facility(building,decoration,ark_visuals)
			kit.label(labels_root,value.name,pos+Vector3(0,(5.0 if decoration=="tower" else 3.5)*radius/Kit.R,0),24,Color("d4ddda"))
		elif str(value.get("asset_path","")).begins_with("Assets/terrain/Ark/"):
			kit.ark_surface(root,str(value.asset_path).get_file().get_basename(),radius,height,Color(look.tint))
		elif look.surface == "ground":
			kit.rng.seed = int(value.q)*73856093 + int(value.r)*19349663 + hash(value.parent_id)
			for i in range(5):
				kit.rock(root,Vector3(kit.rng.randf_range(-0.6*radius,0.6*radius),height,kit.rng.randf_range(-0.52*radius,0.52*radius)),kit.rng.randf_range(0.07*radius,0.21*radius))
		elif look.surface == "road":
			for i in range(3): kit.box(root,Vector3((-0.48+i*0.48)*radius,height+0.01,0),Vector3(0.24*radius,0.018,0.035*radius),Color("bdb896"))
		cells[value.id] = {"data":value,"height":height,"radius":radius,"position":pos,"root":root}
		var body = StaticBody3D.new()
		body.set_meta("cell_id",value.id)
		root.add_child(body)
		var shape = ConvexPolygonShape3D.new()
		var points = Kit.corners(radius,height)
		points.append_array(Kit.corners(radius,-1.8))
		shape.points = points
		var collider = CollisionShape3D.new()
		collider.shape = shape
		body.add_child(collider)
	_build_connections(connection_values)
	selector = Node3D.new()
	terrain_root.add_child(selector)
	selector.visible = false
	kit.batch_static(terrain_root,[grid_root,labels_root,selector])
	kit.batch_static(grid_root)
	_fit_map_camera()

func _build_connections(values: Array):
	for value in values:
		connections[value.id] = value
		if not value.state.get("visible",true): continue
		if not cells.has(value.a_id) or not cells.has(value.b_id): continue
		var first = cells[value.a_id]
		var second = cells[value.b_id]
		var a = first.position + Vector3(0,first.height+0.07,0)
		var b = second.position + Vector3(0,second.height+0.07,0)
		var color = Color("8b9996")
		if value.form == "road": color = Color("aaa891")
		elif value.form == "detail": color = Color("8799bb")
		elif value.form == "bridge": color = Color("c1aa78")
		var cross_region = first.data.parent_id != second.data.parent_id
		var width = maxf(0.025,minf(first.radius,second.radius)*(0.055 if cross_region else 0.035))
		var line = kit.beam(connections_root,a,b,width,color)
		line.material_override = kit.glow(color,0.08 if cross_region else 0.03)
		line.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF

func _fit_map_camera(region_id: String = ""):
	if cells.is_empty():
		camera_target = Vector3.ZERO
		target_zoom = 20
		_update_camera()
		return
	var min_x = INF
	var max_x = -INF
	var min_z = INF
	var max_z = -INF
	for id in cells:
		var cell = cells[id]
		if not region_id.is_empty() and cell.data.parent_id != region_id: continue
		min_x = minf(min_x,cell.position.x-cell.radius)
		max_x = maxf(max_x,cell.position.x+cell.radius)
		min_z = minf(min_z,cell.position.z-cell.radius)
		max_z = maxf(max_z,cell.position.z+cell.radius)
	if min_x == INF:
		view_region = ""
		_fit_map_camera()
		return
	camera_target = Vector3((min_x+max_x)*0.5,0,(min_z+max_z)*0.5)
	target_zoom = maxf(16.0,maxf(max_x-min_x,max_z-min_z)*1.2)
	map_zoom_limit = maxf(60.0,target_zoom*1.2)
	_update_camera()

func region_ids() -> Array:
	var result = []
	for id in cells:
		var region = str(cells[id].data.parent_id)
		if region not in result: result.append(region)
	result.sort()
	return result

func focus_region(id: String):
	if not id.is_empty() and id not in region_ids(): return
	if expanded: close_detail()
	view_region = id
	_fit_map_camera(view_region)
	hud.refresh()

func objects_in(cell_id: String) -> Array:
	var result = []
	for object in objects:
		if str(object.cell_id if object.cell_id != null else "") == cell_id: result.append(object)
	result.sort_custom(func(a,b):
		if a.appearance.priority == b.appearance.priority: return a.id < b.id
		return a.appearance.priority < b.appearance.priority)
	return result

func _build_objects():
	_clear(objects_root)
	representatives.clear()
	for id in cells:
		var inhabitants = objects_in(id)
		if inhabitants.is_empty(): continue
		var object = inhabitants[0]
		representatives[id] = object.id
		var cell = cells[id]
		var pos = cell.position + Vector3(0,maxf(cell.height,0.18),0)
		var scale_factor = clampf(cell.radius/Kit.R,0.5,1.35)
		if cell.data.appearance.get("decoration") != null: pos += Vector3(-0.06*cell.radius,0,0.8*cell.radius)
		var model = object_view.create(objects_root,object,pos,top_view)
		model.scale = Vector3.ONE*scale_factor
		var title = object.name
		if inhabitants.size()>1: title += " · 共 %d 个对象" % inhabitants.size()
		kit.label(objects_root,title,pos+Vector3(0,2.75*scale_factor,0),20,Color("d8c796"))

func set_frame(index: int):
	frame_index = clampi(index,0,frames.size()-1)
	var frame = frames[frame_index]
	objects = frame.view.objects
	var signature = JSON.stringify({"cells":frame.view.cells,"connections":frame.view.connections})
	if signature != terrain_signature:
		terrain_signature = signature
		_build_terrain(frame.view.cells,frame.view.connections)
		if not view_region.is_empty(): _fit_map_camera(view_region)
	_build_objects()
	if frame_index == frames.size()-1: playing = false
	if expanded:
		if not expanded_id.is_empty() and not cells.has(expanded_id): close_detail()
		else: _build_detail()
	if cells.has(selected): select_cell(selected)
	elif not cells.is_empty(): select_cell(cells.keys()[0])
	else: selected = ""
	hud.refresh()

func select_cell(id: String):
	if not cells.has(id): return
	selected = id
	_clear(selector)
	kit.outline(selector,cells[id].radius*0.98,0,Color("e6c78f"),maxf(0.018,cells[id].radius*0.022))
	selector.visible = true
	selector.position = cells[id].position + Vector3(0,cells[id].height+0.04,0)

func expand_cell(id: String):
	if not id.is_empty() and not cells.has(id): return
	expanded = true
	expanded_id = id
	selected_object = ""
	if not id.is_empty(): select_cell(id)
	terrain_root.hide()
	objects_root.hide()
	_build_detail()
	hud.refresh()

func _build_detail():
	_clear(detail_root)
	detail_root.show()
	var entries = objects_in(expanded_id)
	var columns = maxi(1,ceili(sqrt(entries.size())))
	var rows = maxi(1,ceili(float(entries.size())/columns))
	var radius = maxf(3.7,float(maxi(columns,rows))*2.0)
	var base = Vector3.ZERO
	# Inspection arrangement is not additional Graph cells or world coordinates.
	if not expanded_id.is_empty():
		kit.mesh_node(detail_root,kit.hex_mesh(radius,0,-0.45),base,kit.material(Color("4b6062")))
	for i in range(entries.size()):
		var pos = base + Vector3((float(i%columns)-float(columns-1)*0.5)*3.4,0.04,(float(i/columns)-float(rows-1)*0.5)*3.4)
		var model = object_view.create(detail_root,entries[i],pos,top_view)
		if entries[i].appearance.render == "bridge": model.scale = Vector3.ONE*0.55
		kit.label(detail_root,entries[i].name,pos+Vector3(0,2.75,0),22,Color("d6dfdc"))
	camera_target = base
	target_zoom = maxf(13.0,radius*2.8)
	_update_camera()

func close_detail():
	expanded = false
	selected_object = ""
	detail_root.hide()
	terrain_root.show()
	objects_root.show()
	reset_camera()
	hud.refresh()

func choose_object(id: String):
	selected_object = id
	hud.refresh()

func current_object() -> Dictionary:
	for object in objects:
		if object.id == selected_object: return object
	return {}

func move_frame(amount: int):
	playing = false
	elapsed = 0
	set_frame(frame_index+amount)

func current_scope() -> String:
	var frame = frames[frame_index]
	if frame.operation_type == "initial": return "__initial__"
	if frame.operation_type == "run_end" and frame.round_id == null: return "__complete__"
	return str(frame.round_id if frame.round_id != null else "__initial__")

func jump_scope(id: String):
	if id == "__initial__":
		playing = false
		set_frame(0)
		return
	if id == "__complete__":
		for i in range(frames.size()-1,-1,-1):
			if frames[i].operation_type == "run_end":
				playing = false
				set_frame(i)
				return
	for i in range(frames.size()):
		if frames[i].round_id == id:
			playing = false
			set_frame(i)
			return

func toggle_play():
	if frame_index == frames.size()-1: set_frame(0)
	playing = not playing
	elapsed = 0
	hud.refresh()

func reset_camera():
	if expanded:
		_build_detail()
		return
	view_region = ""
	_fit_map_camera()
	if is_instance_valid(hud): hud.refresh()

func toggle_top():
	top_view = not top_view
	_build_objects()
	if expanded: _build_detail()
	reset_camera()

func _update_camera():
	camera.size = target_zoom
	camera.position = camera_target+(Vector3(0,40,0.001) if top_view else camera_offset)
	camera.look_at(camera_target,Vector3.UP)

func _ground_at_screen(screen_position: Vector2) -> Vector3:
	var origin = camera.project_ray_origin(screen_position)
	var direction = camera.project_ray_normal(screen_position)
	if absf(direction.y) < 0.0001: return camera_target
	return origin + direction * ((camera_target.y-origin.y)/direction.y)

func _pan_camera(previous: Vector2, current: Vector2):
	if previous == current: return
	var shift = _ground_at_screen(previous) - _ground_at_screen(current)
	shift.y = 0
	camera_target += shift
	_update_camera()

func _pick_scene(screen_position: Vector2):
	var origin = camera.project_ray_origin(screen_position)
	var hit = get_world_3d().direct_space_state.intersect_ray(PhysicsRayQueryParameters3D.create(origin,origin+camera.project_ray_normal(screen_position)*2000))
	if not hit.is_empty():
		if expanded and hit.collider.has_meta("object_id"): choose_object(hit.collider.get_meta("object_id"))
		elif not expanded and hit.collider.has_meta("cell_id"):
			var id = hit.collider.get_meta("cell_id")
			if id != null: expand_cell(id)

func _input(event):
	# A drag must keep receiving motion and release even if the pointer crosses a HUD panel.
	if event is InputEventMouseMotion and drag_button != 0:
		if not drag_active and event.position.distance_to(drag_start) >= PAN_DRAG_THRESHOLD:
			drag_active = true
		if drag_active:
			_pan_camera(drag_previous,event.position)
			drag_previous = event.position
	if event is InputEventMouseButton and not event.pressed and event.button_index == drag_button:
		var pick = drag_button == MOUSE_BUTTON_LEFT and not drag_active
		drag_button = 0
		drag_active = false
		if pick: _pick_scene(event.position)

func _process(delta):
	if frames.is_empty(): return
	frame_count += 1
	if playing:
		elapsed += delta
		if elapsed >= interval:
			elapsed = 0
			set_frame(frame_index+1)
	if frame_count==40 and check_mode: _run_checks()
	if frame_count>=100 and not capture_path.is_empty() and not capture_started and (not check_mode or checks_finished):
		capture_started = true
		_capture.call_deferred()

func _unhandled_input(event):
	if event is InputEventMouseButton:
		if event.button_index==MOUSE_BUTTON_WHEEL_UP and event.pressed:
			target_zoom = maxf(8,target_zoom-maxf(1.5,target_zoom*0.055))
			_update_camera()
		if event.button_index==MOUSE_BUTTON_WHEEL_DOWN and event.pressed:
			target_zoom = minf(map_zoom_limit,target_zoom+maxf(1.5,target_zoom*0.055))
			_update_camera()
		if drag_button == 0 and event.pressed and event.button_index in [MOUSE_BUTTON_LEFT,MOUSE_BUTTON_RIGHT,MOUSE_BUTTON_MIDDLE]:
			drag_button = event.button_index
			drag_start = event.position
			drag_previous = event.position
			drag_active = event.button_index != MOUSE_BUTTON_LEFT
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_SPACE: toggle_play()
			KEY_LEFT: move_frame(-1)
			KEY_RIGHT: move_frame(1)
			KEY_R: reset_camera()
			KEY_T: toggle_top()
			KEY_G: grid_root.visible = not grid_root.visible
			KEY_L: labels_root.visible = not labels_root.visible
			KEY_ESCAPE:
				if expanded: close_detail()
				else: get_tree().quit()

func _run_checks():
	var failures = []
	var saved = frame_index
	playing = false
	var points = Kit.corners(1,0)
	if not points[0].is_equal_approx(Vector3.RIGHT) or not is_equal_approx(points[1].z,points[2].z): failures.append("flat-top geometry")
	for i in range(frames.size()):
		set_frame(i)
		# Rebuilds queue old meshes, labels and picking bodies for frame-end deletion.
		# Yield for every recorded frame so a long replay does not retain them all.
		await get_tree().process_frame
		if cells.size() != frames[i].view.cells.size(): failures.append("fabricated/missing Graph")
		if connections.size() != frames[i].view.connections.size(): failures.append("fabricated/missing Connection")
		if objects.size() != frames[i].view.objects.size(): failures.append("fabricated/missing Item")
		for connection in frames[i].view.connections:
			if not cells.has(connection.a_id) or not cells.has(connection.b_id): failures.append("Connection endpoint missing")
		for id in cells:
			if not is_equal_approx(cells[id].radius,float(cells[id].data.cell_size)): failures.append("cell_size ignored")
		for id in representatives:
			if not objects_in(id).any(func(o): return o.id==representatives[id]): failures.append("wrong holder rendering")
		if hud.round_selector.get_item_metadata(hud.round_selector.selected) != current_scope(): failures.append("Round selector drift")
	set_frame(saved)
	var original_region = view_region
	var original_counts = Vector3i(cells.size(),connections.size(),objects.size())
	for region_id in region_ids():
		focus_region(region_id)
		if hud.region_selector.get_item_metadata(hud.region_selector.selected) != region_id: failures.append("region selector drift")
		if Vector3i(cells.size(),connections.size(),objects.size()) != original_counts: failures.append("region focus changed world content")
	focus_region(original_region)
	hud.play_button.pressed.emit()
	if not playing: failures.append("play button signal")
	hud.play_button.pressed.emit()
	set_frame(saved)
	# Wait until rebuilt picking bodies have reached the physics server. These
	# bodies are solely for mouse picking; they never constrain Engine actions.
	await get_tree().physics_frame
	await get_tree().physics_frame
	if not cells.is_empty():
		var target_id = cells.keys()[0]
		var target_cell = cells[target_id]
		var click = InputEventMouseButton.new()
		click.button_index = MOUSE_BUTTON_LEFT
		click.pressed = true
		click.position = camera.unproject_position(target_cell.position+Vector3(0,target_cell.height,0))
		_unhandled_input(click)
		click.pressed = false
		_input(click)
		if not expanded or expanded_id != target_id: failures.append("ray-pick cell expansion")
		close_detail()
	var crowded = ""
	for id in cells:
		if objects_in(id).size()>1:
			crowded = id
			break
	if not crowded.is_empty():
		expand_cell(crowded)
		var actual = 0
		for child in detail_root.get_children():
			if child.has_meta("object_id"): actual += 1
		if actual != objects_in(crowded).size(): failures.append("detail omitted objects")
		choose_object(objects_in(crowded)[0].id)
		if hud.state_text.text != JSON.stringify(current_object().state,"  "): failures.append("state-only inspector")
		close_detail()
	if not capture_cell.is_empty(): expand_cell(capture_cell)
	if not capture_object.is_empty(): choose_object(capture_object)
	if failures.is_empty(): print("REPLAY_CHECKS_PASS | exact frames, cell_size/layout, recorded Connections, holder/detail, Round/region selectors")
	else:
		push_error(str(failures))
		get_tree().quit(1)
		return
	checks_finished = true
	if capture_path.is_empty(): get_tree().quit()

func _capture():
	await RenderingServer.frame_post_draw
	var image = get_viewport().get_texture().get_image()
	DirAccess.make_dir_recursive_absolute(capture_path.get_base_dir())
	var result = image.save_png(capture_path)
	print("CAPTURE_SAVED | %s | code=%s" % [capture_path,result])
	get_tree().quit(0 if result==OK else 1)
