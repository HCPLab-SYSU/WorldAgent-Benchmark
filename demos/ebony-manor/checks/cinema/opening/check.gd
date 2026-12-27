extends SceneTree
## --headless --audio-driver Dummy --path game --script ../checks/cinema/opening/check.gd
const Opening = preload("res://cinema/blocking/opening.gd")
const Acting = preload("res://cinema/performance.gd")
const Walk = preload("res://explore/promenade.gd")
const NAMES := {"D":"detective", "P":"pianist", "W":"writer", "O":"host", "R":"merchant", "B":"butler"}
var cast := preload("res://actors/cast.gd").new()
var photo := preload("res://cinema/photography.gd").new()
var acting := Acting.new(cast)
var rig
var viewport := SubViewport.new()
var stage := preload("res://camera/lens.gd").Level.new()
var table: MeshInstance3D
var original: ArrayMesh
var key_gap := 0.
var blink := 0.
var ground
var minimum := INF
var gap := INF
var errors := 0
var samples := 0
var projections := 0
var framing := {}
var glove
var raised := 0.
var lowered := 10.
var hand_lift := {}
var head_before := {}


func _initialize():
	_run.call_deferred()


func _check(ok: bool, msg: String):
	if not ok:
		if errors < 12:
			printerr(msg)
		errors += 1


func _sample(index: int, frame: int, scene: Dictionary, cut: Dictionary) -> Array:
	var seconds: float = (cut.start + frame) / 30.
	var local: float = seconds - cut.start / 30.
	var duration: float = cut.duration / 30.
	var actors := []
	for name in scene.actors:
		actors.append(cast.nodes[name])
	if index not in [8, 9, 28, 29, 30, 31, 32, 34, 35]:
		Opening.reset(cast)
	if not Opening._active(index, local):
		_check(index in [5, 7, 10, 11, 12, 13, 14, 15, 16, 22, 24, 25, 27, 33, 36, 40, 41]
			or (index == 0 and (frame < 90 or frame >= 136)), "缺少机位 %d" % index)
		return []
	photo._people(cast, scene, cut, index, seconds, local, duration, local / duration)
	rig.apply()
	_check((table.mesh != original) == (index >= 28 and index <= 35), "长桌交接 %d" % index)
	if index == 18:
		_check(cast.nodes.writer.is_visible_in_tree(), "科尔应在壁炉旁听见报时")
	var camera: Camera3D = rig.lens
	var view := [camera.global_transform, camera.fov]
	var key := 6 if index in [6, 8, 9, 37, 38, 39, 42] else index
	if not framing.has(key):
		framing[key] = view
	_check(framing[key] == view, "构图漂移 %d" % index)
	var uv := []
	var snap := []
	for i in actors.size():
		var actor: Node3D = actors[i]
		if not actor.visible:
			continue
		var id := String(actor.name)
		var clearance: float = ground.sample(Vector2(actor.position.x, actor.position.z))
		minimum = minf(minimum, clearance)
		_check(clearance >= .35, "布景 %d %s %.3f" % [index, id, clearance])
		for j in i:
			gap = minf(gap, actors[j].position.distance_to(actor.position))
		var sk: Skeleton3D = cast.attention[id]._sk
		var neck := sk.global_transform * sk.get_bone_global_pose(cast.attention[id]._neck)
		var head := neck * Vector3(.0, .13, .05)
		var forward := neck.basis.z.normalized()
		if head_before.has(id) and absi(frame - head_before[id][0]) == 1 and head_before[id][1] == index:
			_check(forward.angle_to(head_before[id][2]) < .185, "转头过快 %d %s %d" % [index, id, frame])
		head_before[id] = [frame, index, forward]
		if id == "pianist":
			var arm := sk.get_node_or_null("PlayingSleeve") as MeshInstance3D
			_check(arm and arm.visible == (index in [0, 8, 9]), "袖筒交接 %d" % index)
			if arm and arm.visible:
				_check(arm.get_node(arm.skeleton) == sk and arm.skin != null, "袖筒绑定")
		if index == 21 and id == "pianist":
			blink = maxf(blink, cast.faces.pianist._mix[0])
		if id == "pianist" and index == 0:
			var bag: Dictionary = actor.get_meta("opening_purse")
			_check(bag.size() == 6, "手包部件数")
			for part in bag:
				_check(not part.visible, "琴前不拿包")
			var elbow := sk.find_bone("ElbowR")
			var tip := sk.global_transform * sk.get_bone_global_pose(elbow) * sk.get_bone_global_rest(elbow).affine_inverse() * Vector3(-.048, 1.07, .216)
			var piano := Transform3D(Basis(Vector3.UP, deg_to_rad(28.)), Vector3(-3.76, .012, 3.59))
			var p := piano.affine_inverse() * tip
			var ivory := p.clamp(Vector3(-.68, .7475, .527), Vector3(.68, .7475, .764))
			key_gap = maxf(key_gap, p.distance_to(ivory))
			_check(p.y > .7475 and p.distance_to(ivory) < .147, "指尖悬离键面 %s" % p)
		if id in ["pianist", "writer"] and index in [8, 9]:
			var elbow := sk.find_bone("ElbowR")
			var p := Vector3(-.048, 1.07, .216) if id == "pianist" else Vector3(-.241, .79, .09)
			var hand := sk.global_transform * sk.get_bone_global_pose(elbow) * sk.get_bone_global_rest(elbow).affine_inverse() * p
			var point := camera.unproject_position(hand) / viewport.get_visible_rect().size
			_check(Rect2(.22, .25, .63, .46).has_point(point), "手势出画")
			hand_lift["%d-%d-%s" % [index, frame, id]] = hand
		var pos := camera.unproject_position(head) / viewport.get_visible_rect().size
		snap.append_array([actor.transform, neck])
		if id == "host":
			var cup: Node3D = actor.get_meta("opening_glass")
			_check(cup.visible and cup.global_position.distance_to(head) < 1.14, "酒杯")
			snap.append(cup.global_transform)
			if index == 28:
				raised = maxf(raised, cup.global_position.y)
				lowered = minf(lowered, cup.global_position.y)
		if id == "pianist" and index in [8, 9]:
			_check(actor.find_child("Tailoring", true, false).mesh != glove, "挡琴")
			snap.append(sk.get_bone_global_pose(sk.find_bone("ElbowR")))
		if index == 21 and i != 1:
			continue
		if index in [30, 31] and i < 2:
			continue
		if index in [28, 29, 32, 34, 35] and i >= 2:
			_check(pos.x < -.035 or pos.x > 1.035, "父女镜头有旁人 %s" % pos)
			continue
		if index == 0 and i == 0 and frame < 111:
			if frame == 90:
				_check(pos.x < -.05, "罗伊从左侧入画 %s" % pos)
			continue
		if index == 6 and i == 2 and frame < 44:
			continue
		_check(Rect2(.045, .067, .91, .53).has_point(pos), "出画 %d %s %s" % [index, id, pos])
		for pt in uv:
			_check(absf(pos.x - pt.x) > .081, "遮挡 %d %s %s" % [index, pos, pt])
		uv.append(pos)
		projections += 1
	if uv.size() >= 3 and (index <= 9 or index >= 37):
		_check(uv[0].x < uv[1].x and uv[1].x < uv[2].x, "借火方向")
	samples += 1
	return snap


func _run():
	if DisplayServer.get_name() != "headless" or AudioServer.get_driver_name() != "Dummy":
		quit(2)
		return
	viewport.size = Vector2i(2560, 1440)
	root.add_child(viewport)
	viewport.add_child(cast)
	viewport.add_child(stage)
	stage.begin()
	for block in stage.record.assets:
		stage.install(block)
	await process_frame
	table = Opening.Supper.Banquet.furniture(stage)
	original = table.mesh
	for name in NAMES.values():
		cast.add_actor(name)
	glove = cast.nodes.pianist.find_child("Tailoring", true, false).mesh
	rig = preload("res://camera/lens.gd").new(viewport, stage)
	photo.rig = rig
	photo.acting = acting
	var file := FileAccess.open(Walk.DATA, FileAccess.READ)
	ground = Walk.Field.new(file)
	file.close()
	var data = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	if data.cuts[1].id != "01_040":
		printerr("需先装配《门里的声音》")
		quit(2)
		return
	_check(data.fps == 30 and data.frames == 59181 and data.cuts.size() == 420 and data.spaces.size() == 40, "正片场记")
	var cursor := 0
	var k := 0
	for i in data.cuts.size():
		while k < data.spaces.size() and data.spaces[k].before == i:
			var shot: Dictionary = data.spaces[k]
			_check(shot.start == cursor and shot.duration > 0, "空镜接入 %s" % shot.space)
			cursor += int(shot.duration)
			k += 1
		_check(data.cuts[i].start == cursor, "演出接入 %d" % i)
		cursor += int(data.cuts[i].duration)
	_check(k == data.spaces.size() and cursor == data.frames, "正片尾帧")
	var start := int(data.cuts[0].start)
	_check(start == 960 and data.cuts[0].duration == 240, "开场空镜与琴声")
	var clock := 0.
	for f in start:
		clock += 1. / 30.
	var elapsed := 0.
	for f in 240:
		var expected := f >= 90 and f < 136
		_check(Opening._active(0, clock - start / 30.) == expected, "全片时钟交接 %d" % f)
		_check(Opening._active(0, elapsed) == expected, "30Hz 累积交接 %d" % f)
		_check(Opening._active(0, (f - .000001) / 30.) == expected, "浮点边界 %d" % f)
		clock += 1. / 30.
		elapsed += 1. / 30.
	var poses := []
	var previous := {}
	for i in 46:
		var cut: Dictionary = data.cuts[i]
		var scene: Dictionary = data.scenes[int(cut.scene)]
		if previous.get("scene") == cut.scene:
			photo._previous[i] = previous
		if cut.speaker != "" and not cut.vo:
			previous = cut
		var frames := []
		for f in int(cut.duration):
			frames.append(_sample(i, f, scene, cut))
		poses.append(frames)
	head_before.clear()
	for i in range(45, -1, -1):
		var cut: Dictionary = data.cuts[i]
		var scene: Dictionary = data.scenes[int(cut.scene)]
		for f in range(int(cut.duration) - 1, -1, -1):
			var reversed := _sample(i, f, scene, cut)
			for j in reversed.size():
				_check(reversed[j].is_equal_approx(poses[i][f][j]), "倒放 %d %d" % [i, f])
	# 跳过中间的收势帧，检查从挡琴直接切敬酒、再切回来和中途退出。
	for index in [0, 8, 28, 9]:
		var cut: Dictionary = data.cuts[index]
		var frame := 109 if index == 0 else 31
		var direct := _sample(index, frame, data.scenes[int(cut.scene)], cut)
		for j in direct.size():
			_check(direct[j].is_equal_approx(poses[index][frame][j]), "跳转 %d" % index)
		if index == 8:
			for part in cast.nodes.pianist.get_meta("opening_purse"):
				_check(part.visible, "跳转后恢复手包")
		if index == 28:
			_check(cast.nodes.pianist.find_child("Tailoring", true, false).mesh == glove, "晚宴礼服")
		else:
			_check(not cast.nodes.host.get_meta("opening_glass").is_visible_in_tree(), "酒杯留在琴旁")
	Opening.reset(cast)
	_check(cast.nodes.pianist.find_child("Tailoring", true, false).mesh == glove, "礼服归还")
	_check(not cast.nodes.host.get_meta("opening_glass").visible, "收杯")
	_check(not cast.drivers.pianist._sk.get_node("PlayingSleeve").visible, "卸下活动袖筒")
	_check(raised - lowered > .104, "敬酒幅度")
	_check(blink > .95, "改口前短暂闭眼")
	_check(table.mesh == original, "归还八席")
	for part in cast.nodes.pianist.get_meta("opening_purse"):
		_check(part.visible, "归还手包")
	print("琴上指尖至键面最大间距 %.3f 米" % key_gap)
	_check(gap > .9, "人物间距")
	_check(hand_lift["8-0-pianist"].distance_to(hand_lift["8-31-pianist"]) > .16, "挡琴幅度")
	_check(hand_lift["9-0-writer"].y - hand_lift["9-45-writer"].y > .38, "垂手")
	print("EBONY_OPENING samples=%d projections=%d clearance=%.3f gap=%.3f toast=%.3f errors=%d" %
		[samples, projections, minimum, gap, raised - lowered, errors])
	quit(int(errors != 0))
