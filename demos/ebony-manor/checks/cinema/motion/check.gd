extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/motion/check.gd
const Timeline = preload("res://world/timeline.gd")
const Cast = preload("res://actors/cast.gd")
const Photography = preload("res://cinema/photography.gd")
const Walk = preload("res://explore/promenade.gd")
var film: Dictionary
var cast := Cast.new()
var photo := Photography.new()
var ground: Walk.Field
var gallery: Walk.Field
var snow: Walk.Field
var issues := {}
var edges := 0
var samples := 0
var contacts := 0
var max_bone := 0.
var max_look := 0.
var max_yaw := 0.
var min_height := INF
var max_height := -INF
var min_clear := INF
var min_gap := INF
var max_pace := 0.
var max_gaze := 0.
var max_head := 0.
var max_glide := 0.
var max_stretch := 0.
var answers := 0
var gestures := 0
var jumps := []


func _initialize():
	_run.call_deferred()


func _check(ok: bool, key: String, value):
	if not ok and not issues.has(key):
		issues[key] = value


func _pose(id: String) -> Array:
	var eyes = cast.attention[id]
	var sk: Skeleton3D = eyes._sk
	var out := [sk.global_transform, eyes.gaze, eyes.strength, eyes.closure, eyes.accent]
	for j in sk.get_bone_count():
		out.append(sk.get_bone_global_pose(j))
	return out


func _joint(id: String, bone: String, offset := Vector3.ZERO) -> Vector3:
	var sk: Skeleton3D = cast.attention[id]._sk
	return sk.global_transform * sk.get_bone_global_pose(sk.find_bone(bone)) * offset


func _actors(cut: Dictionary) -> Array:
	var actors := []
	for id in film.scenes[cut.scene].actors:
		if cast.nodes[id].visible:
			actors.append(id)
	return actors


func _sample(index: int, t: float, hold_frames := 0):
	var cut: Dictionary = film.cuts[index]
	var d: float = cut.duration / 30.
	photo._people(cast, film.scenes[cut.scene], cut, index, (cut.start + hold_frames) / 30. + t, t, d, t / d)
	samples += 1


# 只比较真正相邻的两帧实景。琴键、火柴、酒杯等插镜走各自的摄影台。
func _live(index: int, t: float) -> bool:
	var shot: String = film.cuts[index].shot
	if shot.contains(":") or not Photography.detail(index, t).is_empty():
		return false
	if index == 0:
		return Photography.Opening._active(index, t)
	return Photography.Episodes.part(index).is_empty()


func _edge(n: int):
	var cut: Dictionary = film.cuts[n]
	var prev: Dictionary = film.cuts[n - 1]
	if cut.scene != prev.scene or prev.shot not in ["talk", "enter", "hold"]:
		return
	if not _live(n - 1, prev.duration / 30. - .00001) or not _live(n, 0.):
		return
	# 空镜期间呼吸、眨眼仍随绝对时间走。把上句收势保持到空镜末端，
	# 在同一呼吸相位比较两句的骨骼和目光。逐段运动仍按原始片时采样。
	var hold_frames := 0
	for space in film.spaces:
		if space.before == n:
			hold_frames += int(space.duration)
	_check(prev.start + prev.duration + hold_frames == cut.start, "跨句时码 %d" % n, hold_frames)
	_sample(n - 1, prev.duration / 30. - .00001, hold_frames)
	var pose := {}
	for id in _actors(prev):
		pose[id] = _pose(id)
	_sample(n, 0.)
	for id in pose:
		var after := _pose(id)
		var label := "%d/%s" % [n, id]
		var before: Array = pose[id]
		var root_step: float = before[0].origin.distance_to(after[0].origin)
		_check(root_step < .0005, "位置" + label, root_step)
		var gaze: float = before[1].distance_to(after[1])
		max_look = maxf(max_look, gaze)
		_check(gaze < .002, "视线" + label, gaze)
		for j in range(5, before.size()):
			var a: Transform3D = before[0] * before[j]
			var b: Transform3D = after[0] * after[j]
			var error := maxf(a.origin.distance_to(b.origin), a.basis.z.distance_to(b.basis.z))
			max_bone = maxf(max_bone, error)
			_check(error < .001, "骨骼" + label, [cast.attention[id]._sk.get_bone_name(j - 5), error])
		edges += 1


func _feet(id: String, tag: String, height: float, falling: bool):
	var y := INF
	if id == "detective":
		for leg in [cast.gait._left, cast.gait._right]:
			y = minf(y, minf(leg.heel.y, leg.tip.y) * cast.gait.MODEL_SCALE)
	else:
		for bone in ["HeelL", "HeelR", "ToeL", "ToeR"]:
			y = minf(y, _joint(id, bone).y - height)
	min_height = minf(y, min_height)
	_check(y >= -.012, "鞋底穿地" + tag, y)
	if not falling:
		max_height = maxf(y, max_height)
		_check(y < .043, "双脚悬空" + tag, y)


func _contact(victim: String):
	var hand := _joint("writer", "ElbowR", Vector3(0., -.36, 0.))
	var target := _joint(victim, "Spine" if victim == "detective" else "Chest")
	var gap := Vector2(hand.x, hand.z).distance_to(Vector2(target.x, target.z))
	print("触碰 ", victim, " 手高 ", hand.y, " 躯干轴距 ", gap)
	_check(hand.y > 1.1 and hand.y < 1.7 and gap < .32 and gap > .085, "触碰 " + victim, gap)
	contacts += 1


func _track(n: int):
	var cut: Dictionary = film.cuts[n]
	var scene: Dictionary = film.scenes[cut.scene]
	var last := {}
	var previous := {}
	var face := {}
	var head := {}
	var hands := {}
	var shoes := {}
	var response := {}
	var raised := {}
	var moving: bool = cut.shot in ["side", "enter", "wide"]
	var end := int(cut.duration) * 2
	var step := 1 if moving else 3
	var when := -1.
	var pan_start := Vector3.ZERO
	for frame in range(0, end, step):
		var t := frame / 60.
		if not _live(n, t):
			last.clear()
			face.clear()
			shoes.clear()
			continue
		if when < 0. or absf(t - .96) < absf(when - .96):
			when = t
		_sample(n, t)
		if cut.shot in ["talk","enter","hold"] and not photo.Beats.FRAMES.has(n):
			var frame_view := [photo.rig.anchor, photo.rig.yaw, photo.rig.tilt, photo.rig.span, photo.rig.radius]
			if not previous.has("camera"):
				previous.camera = frame_view
			if n == 236:
				# 马丁从箱底抬头时，镜头沿同一侧仰起并推进。
				if frame == 0:
					pan_start = photo.rig.anchor
				var delta: float = previous.camera[0].distance_to(frame_view[0])
				_check(delta < .08 and frame_view[3] <= previous.camera[3] + .0001, "验箱跟拍跳变", [t, delta])
				previous.camera = frame_view
			else:
				_check(previous.camera == frame_view, "固定机位 %d" % n, t)
		var people := _actors(cut)
		var places := []
		for id in people:
			var tag := "%d/%s" % [n, id]
			var actor: Node3D = cast.nodes[id]
			var p := actor.position
			var q := Vector2(p.x, p.z)
			var upstairs: bool = scene.place == "salon"
			var clearance := gallery.sample(q) if upstairs else ground.sample(q)
			min_clear = minf(min_clear, clearance)
			_check(clearance > .32, "道具" + tag, clearance)
			for other in places:
				var gap: float = p.distance_to(other)
				min_gap = minf(min_gap, gap)
				_check(gap > .85, "相撞" + tag, gap)
			places.append(p)
			if scene.place == "gate":
				_check(p.z < 17.6 and p.z > 11.4, "门槛" + tag, p)
			if last.has(id):
				var pace: float = p.distance_to(last[id]) * 60. / step
				max_pace = maxf(max_pace, pace)
				_check(pace < 2.6, "移速" + tag, pace)
				var speed := absf(angle_difference(previous[id], actor.rotation.y)) * 60. / step
				max_yaw = maxf(max_yaw, speed)
				_check(speed < 5.2, "转身" + tag, [speed, t])
			var eyes = cast.attention[id]
			var sk: Skeleton3D = eyes._sk
			var look: Vector3 = sk.global_basis * sk.get_bone_global_pose(eyes._neck).basis.z
			if face.has(id) and not cast.silhouettes[id].prone:
				var speed: float = eyes.gaze.distance_to(face[id]) * 60. / step
				var turn: float = look.angle_to(head[id]) * 60. / step
				max_gaze = maxf(max_gaze, speed)
				max_head = maxf(max_head, turn)
				_check(speed < 8., "眼动" + tag, [speed, t])
				_check(turn < 9., "头动" + tag, [turn, t])
			if cut.shot == "talk":
				if id != cut.speaker and eyes.listening > .7 and (eyes.accent > .1 or id == "host" and eyes.strength > .2):
					response[id] = true
				if id == "butler" and cut.id == "01_047":
					# 报丧时双手托住银盘，不应做普通的抱臂手势。
					var elbow := sk.get_bone_pose_rotation(sk.find_bone("ElbowL"))
					_check(elbow.is_equal_approx(Quaternion.from_euler(Vector3(-.535, -.835, -.658))), "托盘不稳", t)
				elif id == cut.speaker and cut.action in ["offer", "point", "fold"]:
					var hand: int = photo.acting._gestures[id]._elbow
					if hand >= 0:
						var pose := sk.get_bone_pose_rotation(hand)
						if not hands.has(id):
							hands[id] = pose
						elif pose.angle_to(hands[id]) > .21:
							raised[id] = true
			if moving and id != "detective" and (cut.shot == "enter" or cut.action == "flee" or id == "writer"):
				for side in ["L","R"]:
					var at := sk.find_bone("Shoe" + side)
					var stretch := sk.get_bone_pose_position(at).length() - sk.get_bone_rest(at).origin.length()
					max_stretch = maxf(max_stretch, stretch)
					_check(stretch < .001, "腿部拉伸" + tag, [stretch, t])
				var foot := [_joint(id, "ShoeL"), _joint(id, "ShoeR")]
				if shoes.has(id):
					var slip := minf(foot[0].distance_to(shoes[id][0]), foot[1].distance_to(shoes[id][1])) * 60.
					max_glide = maxf(max_glide, slip)
					_check(slip < .7, "脚滑" + tag, [slip, t])
				shoes[id] = foot
			head[id] = look
			face[id] = eyes.gaze
			last[id] = p
			previous[id] = actor.rotation.y
			var falling: bool = cut.action == "shove" and id != "writer" and t > .58
			_feet(id, tag, 3.88 if upstairs else snow.sample(q), falling)
			if falling:
				var neck := _joint(id, "Neck")
				_check(neck.y > .04 and (t < 2.06 or neck.y < .27), "倒地" + tag, neck)
				_check(ground.sample(Vector2(neck.x, neck.z)) >= .25, "倒地净距" + tag, neck)
		if frame == 35 and cut.action in ["strike", "shove"]:
			_contact(people[1])
	if when < 0.:
		return
	if n == 236:
		_check(pan_start.distance_to(photo.rig.anchor) > .4, "验箱未抬镜", photo.rig.anchor)
	if cut.shot == "talk":
		_check(not response.is_empty(), "听者 %d" % n, cut.speaker)
		if not hands.is_empty():
			_check(not raised.is_empty(), "手势 %d" % n, cut.speaker)
	answers += response.size()
	gestures += raised.size()
	# 跳到其他场次再返回，骨骼、表情、根节点都必须相同。
	_sample(n, when)
	var expected := {}
	for id in _actors(cut):
		expected[id] = _pose(id)
	var other: int = jumps[0] if cut.scene != film.cuts[jumps[0]].scene else jumps[-1]
	_sample(other, minf(1.13, film.cuts[other].duration / 60.))
	_sample(n, when)
	for id in expected:
		_check(expected[id] == _pose(id), "跳时 %d/%s" % [n, id], when)


func _run():
	var file := FileAccess.open(Walk.DATA, FileAccess.READ)
	ground = Walk.Field.new(file)
	gallery = Walk.Field.new(file)
	snow = Walk.Field.new(file)
	file.close()
	film = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	root.add_child(cast)
	var timeline := Timeline.new()
	cast.cues(timeline.events)
	for id in timeline.order:
		cast.add_actor(id)
	photo.rig = Photography.Operator.new(root, null)
	photo.acting = Photography.Acting.new(cast)
	for n in film.cuts.size():
		if film.cuts[n].shot == "enter":
			jumps.append(n)
	var last := {}
	for n in film.cuts.size():
		var cut: Dictionary = film.cuts[n]
		if last.get("scene") == cut.scene:
			photo._previous[n] = last
		if not cut.vo and cut.speaker != "":
			last = cut
		if cut.shot.begins_with("view:") or cut.shot.begins_with("prop:"):
			continue
		if n > 0:
			_edge(n)
		_track(n)
	print("检查 %d 帧，跨句 %d 人次，触碰 %d，最大骨骼差 %.6f，视线差 %.6f，最大转速 %.3f，位移速度 %.3f" % [
		samples, edges, contacts, max_bone, max_look, max_yaw, max_pace])
	print("鞋底 ", min_height, " 至 ", max_height, " 最小净距 ", min_clear, " 人物间距 ", min_gap, " 异常 ", issues.size())
	print("最大眼速 ", max_gaze, " 头速 ", max_head, " 脚速 ", max_glide, " 小腿拉伸 ", max_stretch, " 反应 ", answers, " 手势 ", gestures)
	for key in issues.keys().slice(0, 35):
		print(key, " ", issues[key])
	photo.acting.reset()
	cast.free()
	quit(int(not issues.is_empty() or contacts != 3))
