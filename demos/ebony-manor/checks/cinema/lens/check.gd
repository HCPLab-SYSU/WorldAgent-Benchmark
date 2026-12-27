extends SceneTree
## 从仓库根目录运行 Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/lens/check.gd
const Estate = preload("res://manor/estate.gd")
const Lens = preload("res://cinema/lens.gd")
const Setup = preload("res://cinema/sets.gd")
const Camera = preload("res://camera/lens.gd")
const Cast = preload("res://actors/cast.gd")
const Acting = preload("res://cinema/performance.gd")
const SHOTS := ["wide", "pair", "close", "over", "listen", "detail", "hands", "low", "profile", "follow", "high", "side", "eyes", "push", "grip"]
var rig
var lens := Lens.new()
var actors := []
var failures := {}
var total := 0
var tested := 0
var max_fov := 0.
var min_fov := 180.


func _initialize() -> void:
	call_deferred("_run")


func _check(ok: bool, where: String, label: String, value) -> void:
	if ok:
		return
	total += 1
	if not failures.has(label):
		failures[label] = {}
	failures[label][where] = str(value)


func _project(point: Vector3) -> Vector2:
	var loc: Vector3 = rig.lens.to_local(point)
	var size: Vector2 = rig.lens.get_viewport().get_visible_rect().size
	var h := -2. * loc.z * tan(deg_to_rad(rig.lens.fov * .5)) * minf(1., size.x / size.y / Lens.ASPECT)
	return Vector2(.5 + loc.x / (h * Lens.ASPECT), .5 - loc.y / h)


func _measure(where: String, setup: Dictionary, cue: Dictionary) -> void:
	lens.compose(rig, setup, actors, cue)
	rig.apply()
	tested += 1
	var eye: Vector3 = rig.lens.global_position
	var normal: Vector3 = (setup.slots[1] - setup.slots[0]).cross(Vector3.UP) * setup.side
	if cue.focus < 2 and cue.partner < 2 and cue.shot != "follow":
		_check(normal.dot(eye - setup.slots[0]) > 0., where, "axis", eye)
	var active: Array = [cue.focus]
	var field = lens._rail._floors[int(setup.room == "salon")]
	var at := Vector2(eye.x, eye.z)
	if setup.room not in ["gate", "courtyard"]:
		_check(rig.stage.directory[setup.room].rect.grow(-.21).has_point(at), where, "bounds", at)
	_check(field.sample(at) >= .06, where, "camera", field.sample(at))
	max_fov = maxf(max_fov, rig.lens.fov)
	min_fov = minf(min_fov, rig.lens.fov)
	if cue.shot in ["wide", "high"]:
		active = range(actors.size())
	elif cue.shot in ["pair", "side"]:
		active.append(cue.partner)
	for i in active:
		var actor: Node3D = actors[i]
		var p := actor.global_position
		var target := p + actor.global_basis.z * .117 + Vector3.UP * lens._eyes(actor)
		if i == cue.dead:
			target = p - actor.global_basis.z * .72 + Vector3.UP * .238
		elif cue.shot in ["detail", "hands", "grip"]:
			target = lens._insert(actor, cue.shot)
		else:
			var lower := _project(target - Vector3.UP * .146)
			_check(lower.y <= .88, where, "chin", lower)
		var picture := _project(target)
		_check(Rect2(.051, .071, .898, .84).has_point(picture), where, "eyes", picture)
		var clearance := lens._rail._space(field, target, eye - target)
		_check(clearance >= .02, where, "sight", clearance)
		for j in actors.size():
			if j == i or j == cue.dead:
				continue
			var other: Vector3 = actors[j].global_position
			var diff: Vector3 = Geometry3D.get_closest_point_to_segment(
				other, Vector3(eye.x, 0., eye.z), Vector3(target.x, 0., target.z)
			) - other
			var gap := Vector2(diff.x, diff.z).length()
			_check(gap > .293, where, "body", [gap, i, j])


func _block(setup: Dictionary) -> void:
	for i in actors.size():
		actors[i].position = setup.slots[i]
		var face: Vector3 = setup.slots[1 if i == 0 or i == 3 else 0] - setup.slots[i]
		actors[i].rotation.y = atan2(face.x, face.z)


func _dialogue(key: String, setup: Dictionary) -> void:
	_block(setup)
	for shot in SHOTS:
		for sample in actors.size() * (actors.size() - 1):
			var i := sample % actors.size()
			var j := (i + 1 + floori(float(sample) / actors.size())) % actors.size()
			var direction: Vector3 = setup.slots[j] - setup.slots[i]
			actors[i].rotation.y = atan2(direction.x, direction.z)
			var cue := {
				"shot": shot, "focus": i, "partner": j, "dead": -1,
				"index": tested, "seconds": 0., "move": 0.
			}
			for step in 7:
				cue.u = float(step) / 6.
				if shot == "follow":
					cue.move = cue.u
					actors[i].position = setup.marks[i].lerp(setup.slots[i], cue.move)
				_measure("%s/%s/%d→%d" % [key, shot, i, j], setup, cue)


func _crime(key: String, setup: Dictionary) -> void:
	_block(setup)
	for dist in [1., 1.18, 1.27]:
		actors[0].position = setup.slots[1] + (setup.slots[0] - setup.slots[1]).normalized() * dist
		for shot in ["high", "side", "wide", "pair", "close", "eyes", "detail"]:
			for i in 2:
				for sample in 5:
					var cue := {
						"shot": shot, "focus": i, "partner": 1 - i, "dead": 1,
						"index": sample, "seconds": 0., "move": 0.
					}
					for step in 7:
						cue.u = float(step) / 6.
						_measure("%s/%s/%d/%s" % [key, shot, i, str(dist)], setup, cue)


func _expressions() -> void:
	# 绑定姿态的眼、颏标记随头骨运动，覆盖前倾、转头和受惊后仰。
	var cast := Cast.new()
	root.add_child(cast)
	var play := Acting.new(cast)
	var setup: Dictionary = Setup.SETS.hall
	var partner: Node3D = actors[1]
	partner.position = setup.slots[1]
	var count := 0
	for id in Cast.LABELS:
		if id == "host":
			continue
		cast.add_actor(id)
		var actor: Node3D = cast.nodes[id]
		actor.visible = true
		actor.position = setup.slots[0]
		var face := partner.position - actor.position
		actor.rotation.y = atan2(face.x, face.z) - .28
		var rest := actor.global_position + actor.global_basis.z.normalized() * .117 + Vector3.UP * lens._eyes(actor)
		var sk: Skeleton3D = cast.attention[id]._sk
		var neck: int = cast.attention[id]._neck
		var from := sk.get_bone_global_rest(neck).affine_inverse() * sk.global_transform.affine_inverse()
		var eyes := from * rest
		var chin := from * (rest - Vector3.UP * .133)
		for mood in ["sad", "shock", "sharp", "low", "calm"]:
			for action in ["lean", "flinch", "nod", "deny", "offer", "look", "still"]:
				for step in 11:
					var t := .235 * step
					var cue := {
						"seconds": 17. + t, "local": t, "speech": 2.1, "duration": 3.4, "mouth": .93,
						"mood": mood, "action": action, "target": partner.position + Vector3.UP * 1.62,
						"distance": 1., "walk": 0., "turn": 0., "status": "active",
						"focus": 0, "partner": 1, "dead": -1, "index": count, "move": 0., "u": step * .1
					}
					play.apply(id, cue)
					var world := sk.global_transform * sk.get_bone_global_pose(neck)
					for shot in ["eyes", "close", "push", "profile", "low"]:
						cue.shot = shot
						lens.compose(rig, setup, [actor, partner], cue)
						rig.apply()
						count += 1
						var a := _project(world * eyes)
						var b := _project(world * chin)
						var label: String = "%s/%s/%s/%s" % [id, mood, action, shot]
						_check(Rect2(.065, .05, .87, .81).has_point(a), label, "眼高", a)
						_check(Rect2(.065, .05, .87, .85).has_point(b), label, "下巴", b)
	print("演员骨骼构图 ", count, " 帧")


func _run() -> void:
	var viewport := SubViewport.new()
	viewport.size = Vector2i(2560, 1440)
	root.add_child(viewport)
	var stage := Estate.new()
	stage.lights.install(Sky.new())
	rig = Camera.new(viewport, stage)
	for id in ["detective", "cook", "butler", "pianist"]:
		var actor := Node3D.new()
		actor.name = id
		actors.append(actor)
		root.add_child(actor)
		if actors.size() > 1:
			for key in Setup.SETS:
				_dialogue(key, Setup.SETS[key])
	for key in ["study", "merchant"]:
		_crime(key, Setup.SETS[key])
	_expressions()
	for key in failures:
		print(key, " ", failures[key].size(), " ", str(failures[key]).left(1250))
	print("镜头 ", tested, " 帧，失败 ", total, " 项，垂直视角 ", min_fov, " 至 ", max_fov)
	# 未开始加载场景，释放尚未挂到舞台的节点。
	stage.lights.free()
	stage.weather.free()
	stage.salon.free()
	stage.free()
	quit(int(total > 0))
