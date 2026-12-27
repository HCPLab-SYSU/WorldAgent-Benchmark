extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/carry/check.gd
const Cast = preload("res://actors/cast.gd")
const Carry = preload("res://cinema/blocking/carry.gd")
const Light = preload("res://cinema/stage_light.gd")
const Acting = preload("res://cinema/performance.gd")
var cast := Cast.new()
var carry := Carry.new()
var acting := Acting.new(cast)
var light := Light.new()
var camera := Camera3D.new()
var errors := {}
var original := {}
var body := {}
var fabric := {}
var film: Dictionary
var tray: MeshInstance3D
var samples := 0


func _initialize():
	_run.call_deferred()


func _check(ok: bool, message: String):
	if not ok:
		errors[message] = true


func _sample(cut: Dictionary, u: float) -> Array:
	var scene: Dictionary = film.scenes[cut.scene].duplicate()
	scene.actors = scene.actors.filter(func(id): return id in body)
	# 重提借火时先留在琴旁三人身上，问到茶杯才带出端盘的马丁。
	if scene.key == "match" and cut.start < film.cuts[43].start:
		scene.actors.erase("butler")
	var seconds: float = (cut.start + u * cut.duration) / 30.
	for id in body:
		cast.nodes[id].visible = id in scene.actors
		if not cast.nodes[id].visible:
			continue
		var speaker: bool = cut.speaker == id
		acting.apply(id, {
			"seconds": seconds, "local": seconds - (cut.start + cut.lead) / 30.,
			"duration": (cut.duration - cut.lead) / 30., "status": "active",
			"action": cut.action if speaker else "listen", "mood": cut.mood,
			"speech": cut.length / 30. if speaker else 0., "mouth": 0.,
			"target": Vector3(1., 1.6, 1.), "turn": .12,
			"walk": .8 if cut.shot == "enter" else 0., "distance": 1.6 * u
		})
	carry.update(cast, scene, cut, seconds)
	light.update(camera, scene, cast, {"powered":true})
	var result := []
	for id in scene.actors:
		var serving: bool = scene.key in ["call", "news", "match", "tray"] or cut.id in ["07_022", "07_023", "07_024", "07_025"]
		if id == "maid":
			serving = scene.key == "iron"
		else:
			for part in cast.nodes.butler.find_children("Tray_*", "MeshInstance3D", true, false):
				_check(part.visible == serving, "茶具和手套同步 " + cut.id)
			_check(not tray.get_layer_mask_value(8), "银盘灯光层")
		_check((body[id].mesh == original[id]) == serving, "手臂替换 " + cut.id)
		_check(body[id].get_active_material(0) == fabric[id], "衣料保留 " + id)
		var rig: Skeleton3D = cast.attention[id]._sk
		for name in ["ElbowR", "ElbowL"]:
			var bone := rig.find_bone(name)
			var q := rig.get_bone_pose_rotation(bone)
			if name == "ElbowR" or id == "maid":
				_check(q.is_equal_approx(Quaternion.IDENTITY) == serving, "肘部姿势 " + cut.id)
			result.append(q)
		result.append(body[id].mesh)
	samples += 1
	return result


func _geometry() -> void:
	var maid: Mesh = carry._costumes.maid.alternate
	var butler: Mesh = carry._costumes.butler.alternate
	var cloth := maid.surface_get_arrays(0)
	var bounds := AABB()
	for index in cloth[Mesh.ARRAY_INDEX]:
		bounds = bounds.expand(cloth[Mesh.ARRAY_VERTEX][index])
	_check(bounds.end.z < .23, "毛巾残片")
	var arms := maid.surface_get_arrays(4)
	var gloves := butler.surface_get_arrays(3)
	var cuff := butler.surface_get_arrays(4)
	_check(gloves[Mesh.ARRAY_VERTEX].size() == butler.surface_get_arrays(1)[Mesh.ARRAY_VERTEX].size(), "镜像手套完整")
	for data in [arms, gloves, cuff]:
		var weights: PackedFloat32Array = data[Mesh.ARRAY_WEIGHTS]
		for i in range(0, weights.size(), 4):
			_check(absf(weights[i] + weights[i + 1] - 1.) < .0001, "蒙皮权重")
		for normal in data[Mesh.ARRAY_NORMAL]:
			_check(normal.is_finite(), "法线")
	var sleeve := butler.surface_get_arrays(0)
	var lower := 2.
	for p in sleeve[Mesh.ARRAY_VERTEX]:
		if p.x < -.16 and p.y > .93:
			lower = minf(lower, p.y)
	_check(lower < 1.02 and lower > .97, "袖口和手套衔接")


func _run() -> void:
	root.add_child(cast)
	root.add_child(camera)
	root.add_child(light)
	camera.position = Vector3(0., 1.5, 2.)
	film = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	for id in ["butler", "maid"]:
		cast.add_actor(id)
		body[id] = cast.nodes[id].find_child("Tailoring", true, false)
		original[id] = body[id].mesh
		fabric[id] = body[id].get_active_material(0)
	tray = cast.nodes.butler.find_child("Tray_Nickel", true, false)
	var metal := tray.get_active_material(0)
	carry.prepare(cast)
	var prepared := {}
	for id in body:
		prepared[id] = carry._alternates[id].mesh
		_check(body[id].mesh == original[id], "预制时改动了演员 " + id)
	var frames := {}
	for i in film.cuts.size():
		var cut: Dictionary = film.cuts[i]
		var actors: Array = film.scenes[cut.scene].actors
		if cut.shot.contains(":") or ("maid" not in actors and "butler" not in actors):
			continue
		frames[i] = _sample(cut, .31)
		_sample(cut, .84)
	_geometry()
	# 空镜、跳时和重进放映必须复用原班演员的裁片，手势和茶盘显隐需重新采集。
	carry.reset()
	_check(carry._costumes.is_empty() and tray.visible, "空镜未归还茶盘")
	for id in body:
		_check(body[id].mesh == original[id], "空镜未归还衣装 " + id)
	for i in [329, 225, 329]:
		_sample(film.cuts[i], .31)
		for id in carry._costumes:
			_check(carry._costumes[id].alternate == prepared[id], "归还后重复生成 " + id)
		carry.reset()
	var keys := frames.keys()
	keys.reverse()
	for i in keys:
		_check(_sample(film.cuts[i], .31) == frames[i], "逆序跳时 " + str(i))
	for cut in film.cuts:
		if cut.id == "05_020":
			_sample(cut, .27)
			break
	carry.reset()
	light.conceal()
	acting.reset()
	for id in body:
		_check(body[id].mesh == original[id] and body[id].get_active_material(0) == fabric[id], "退出还原 " + id)
	_check(tray.visible and tray.get_layer_mask_value(8) and tray.get_active_material(0) == metal, "茶盘还原")
	_check(not cast.nodes.butler.find_child("TeaSteam0", true, false).visible, "茶汽还原")
	print("carry: ", frames.size(), " cuts, ", samples, " samples, errors=", errors.keys())
	quit(0 if errors.is_empty() else 1)
