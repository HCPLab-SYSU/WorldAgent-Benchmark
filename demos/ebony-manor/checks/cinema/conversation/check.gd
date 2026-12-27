extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/conversation/check.gd
const Conversation = preload("res://cinema/conversation.gd")
const Sets = preload("res://cinema/sets.gd")
const Estate = preload("res://manor/estate.gd")
const Camera = preload("res://camera/lens.gd")
var stage := Estate.new()
var rig
var operator := Conversation.new()
var cache := {}
var geometry := []
var issues := {}
var frames := 0
var faces := 0
var lowest := 0.
var highest := 1.
var smallest := 1.
var margin := 1.


func _initialize() -> void:
	call_deferred("_run")


func _geometry() -> void:
	geometry.clear()
	for part: MeshInstance3D in stage.find_children("*", "MeshInstance3D", true, false):
		if not part.is_visible_in_tree() or not part.mesh or stage.weather.is_ancestor_of(part):
			continue
		if part.mesh is QuadMesh:
			continue
		if not cache.has(part.mesh):
			cache[part.mesh] = part.mesh.generate_triangle_mesh()
		if cache[part.mesh]:
			geometry.append([part.global_transform * part.mesh.get_aabb(),
				part.global_transform.affine_inverse(), cache[part.mesh], part.get_path()])


func _project(p: Vector3) -> Vector2:
	var local: Vector3 = rig.lens.to_local(p)
	var h := -2. * local.z * tan(deg_to_rad(rig.lens.fov * .5))
	return Vector2(.5 + local.x / (h * Conversation.ASPECT), .5 - local.y / h)


func _measure(place: String, roles: Array, nodes: Dictionary) -> void:
	var setup: Dictionary = Sets.SETS[place]
	var actors := []
	for id in roles:
		actors.append(nodes[id])
	operator.compose(rig, setup, actors)
	var view: Dictionary = rig.apply()
	var frame := {"time": 15000., "storm": true, "powered": true, "poses": {}}
	view.inside = setup.room not in ["gate", "courtyard"]
	stage.reveal(rig.lens, frame, view)
	_geometry()
	var eye: Vector3 = rig.lens.global_position
	var key := "%s/%d" % [place, roles.size()]
	if view.inside and not stage.directory[setup.room].rect.grow(-.18).has_point(Vector2(eye.x,eye.z)):
		issues[key + "/bounds"] = eye
	frames += 1
	var previous: Transform3D = rig.lens.global_transform
	var fov: float = rig.lens.fov
	var across: Vector3 = rig.lens.global_basis.x
	for i in roles.size():
		var rest: Vector3 = Conversation.Eyes.EYES.get(roles[i], Vector3(1.652, 0., 0.))
		var p: Vector3 = setup.slots[i] + Vector3.UP * rest.x
		var at := _project(p)
		var crown := _project(p + Vector3.UP * .215)
		var chin := _project(p - Vector3.UP * .141)
		var hand := _project(p - Vector3.UP * .50)
		var mark := "%s/%d" % [key, i]
		highest = minf(highest, at.y)
		lowest = maxf(lowest, at.y)
		margin = minf(margin, minf(at.x, 1.-at.x))
		smallest = minf(smallest, chin.y - crown.y)
		if crown.y < .04 or chin.y > .525 or at.x < .075 or at.x > .925:
			issues[mark+"/frame"] = [at, crown, chin]
		if hand.y >= .755 or (hand.y >= .57 and (hand.x <= .18 or hand.x >= .82)):
			issues[mark+"/panel"] = hand
		for dest in [p, p - Vector3.UP * .28, p + across * .103, p - across * .103]:
			for shape in geometry:
				if shape[0].intersects_segment(eye, dest) == null:
					continue
				if shape[2].intersect_segment(shape[1] * eye, shape[1] * dest):
					issues[mark+"/sight"] = shape[3]
		for j in roles.size():
			if i == j:
				continue
			var root_j: Vector3 = setup.slots[j]
			var a := Vector2(eye.x, eye.z)
			var b := Vector2(p.x, p.z)
			var c := Vector2(root_j.x, root_j.z)
			var gap := c.distance_to(Geometry2D.get_closest_point_to_segment(c,a,b))
			if gap < .31:
				issues[mark+"/body"] = gap
		faces += 1
		actors[i].position += Vector3(.12, -.06, .14)
		actors[i].rotation.y += .31
	operator.compose(rig, setup, actors)
	rig.apply()
	if previous != rig.lens.global_transform or fov != rig.lens.fov:
		issues[key+"/motion"] = "演员动作改变了相机"


func _run() -> void:
	var viewport := SubViewport.new()
	viewport.size = Vector2i(2560,1440)
	root.add_child(viewport)
	viewport.add_child(stage)
	stage.begin()
	rig = Camera.new(viewport, stage)
	for block in stage.record.assets:
		stage.install(block)
	await process_frame
	var film: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	var nodes := {}
	var roles := ["detective", "cook", "butler", "merchant"]
	for scene in film.scenes:
		for id in scene.actors:
			if not nodes.has(id):
				var actor := Node3D.new()
				actor.name = id
				root.add_child(actor)
				nodes[id] = actor
		_measure(scene.place, scene.actors, nodes)
		if scene.key == "goodnight":
			# 露西走出画框以后，费恩与罗伊重新组成双人镜头。
			_measure(scene.place, scene.actors.slice(0, 2), nodes)
	for place in Sets.SETS:
		for count in range(2,5):
			_measure(place, roles.slice(0,count), nodes)
	print("组数 ", frames, " 人次 ", faces, " 眼高 ", highest, "～", lowest,
		" 最小头高 ", smallest, " 最小侧距 ", margin, " 异常 ", issues)
	quit(int(not issues.is_empty()))
