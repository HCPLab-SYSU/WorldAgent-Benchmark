extends SceneTree
## 独立工程内用 --headless --audio-driver Dummy 运行。测试不启动主场景。
const Timeline = preload("res://world/timeline.gd")
const Cast = preload("res://actors/cast.gd")
var world := Timeline.new()
var cast := Cast.new()
var errors := 0
var rooms := {}
var samples := 0


func _initialize() -> void:
	_run.call_deferred()


func _check(condition: bool, message: String) -> void:
	if not condition:
		push_error(message)
		errors += 1


func _sample(t: float) -> Dictionary:
	var frame := world.at(t)
	var places := {}
	for id in frame.poses:
		var p: Dictionary = frame.poses[id]
		places[id] = "garden"
		for room in rooms:
			if rooms[room].has_point(Vector2(p.x, p.z)):
				places[id] = room
				break
	cast.frame_at(frame, {}, places, true)
	var result := {}
	for id in frame.poses:
		var node: Node3D = cast.nodes[id]
		var p: Dictionary = frame.poses[id]
		_check(node.visible == (p.status != "out"), "%s 离场错误 %s" % [id, t])
		if not node.visible:
			continue
		_check(Vector2(node.position.x, node.position.z) == Vector2(p.x, p.z), "走位偏离记录")
		var sk: Skeleton3D = cast.attention[id]._sk
		var pose := []
		for i in sk.get_bone_count():
			var bone := sk.get_bone_global_pose(i)
			_check(bone.is_finite(), "%s 骨骼异常 %s" % [id, t])
			pose.append(bone)
		var face = cast.faces[id]
		var values := PackedFloat32Array()
		if is_instance_valid(face._mesh):
			for i in face._slots.size():
				var value: float = face._mesh.get_blend_shape_value(face._slots[i])
				_check(is_finite(value), "%s 表情异常 %s" % [id, t])
				if i == 6:
					_check(is_equal_approx(value, face._closed), "%s 静默时未合唇 %s" % [id, t])
				if i > 6:
					_check(is_zero_approx(value), "%s 在无对白的回放中张口 %s" % [id, t])
				values.append(value)
		pose.append(values)
		_check(cast.silhouettes[id].prone == (p.status == "dead"), "%s 投影状态错误" % id)
		result[id] = pose
		if id == "butler":
			var up := sk.get_bone_global_pose(sk.find_bone("Chest")).basis.y
			_check(up.angle_to(Vector3.UP) < deg_to_rad(1.5), "托盘倾斜 %s" % t)
		if id == "writer" and t >= cast.strike and t < cast.strike + 300.:
			for shoe in ["ShoeR", "ShoeL"]:
				var index := sk.find_bone(shoe)
				_check(sk.get_bone_global_pose(index).is_equal_approx(sk.get_bone_global_rest(index)),
					"作家出手时脚底滑动 %s %s" % [shoe, t])
		samples += 1
	return result


func _dialogue_motion():
	# 使用实际模型依次试演接话、停顿、跳词和撤销。每一帧都从步态重新计算骨骼。
	var hero: Skeleton3D = cast.attention.detective._sk
	var free := hero.find_bone("LCuff")
	var cup: Skeleton3D = cast.attention.butler._sk
	var tray := cup.find_bone("Chest")
	var guest: Skeleton3D = cast.attention.pianist._sk
	var rates := []
	for rate in [30, 60, 144]:
		cast.stand_in_salon()
		var dt: float = 1. / rate
		var max_raise := 0.
		var max_offer := 0.
		var max_sway := 0.
		var max_tilt := 0.
		var max_change := 0.
		var time := 0.
		var prior := hero.get_bone_pose_rotation(free)
		for entry in [
			["pianist", "pianist", "rhythm", 2.6],
			["pianist", "detective", "count", .66],
			["pianist", "pianist", "second", .52],
			["butler", "butler", "butler", 2.],
			["butler", "detective", "tea", 2.6],
			["", "", "", 1.2]
		]:
			for f in roundi(entry[3] * rate):
				var beat: float = f * dt
				time += dt
				cast.walk(Vector2.ZERO, 0., .26, 0., dt, time, entry[1], "curious", entry[0], .92, beat, entry[2], entry[3] + .49)
				var elbow := hero.get_bone_pose_rotation(free)
				max_change = maxf(max_change, prior.angle_to(elbow))
				prior = elbow
				max_tilt = maxf(max_tilt, cup.get_bone_global_pose(tray).basis.y.angle_to(Vector3.UP))
				max_raise = maxf(max_raise, -elbow.get_euler().x)
				max_offer = maxf(max_offer, -cup.get_bone_pose_rotation(cup.find_bone("ElbowL")).get_euler().x)
				max_sway = maxf(max_sway, absf(guest.get_bone_pose_rotation(guest.find_bone("Chest")).get_euler().y))
				if f == roundi(.5 * rate):
					var joint := cup.get_bone_pose_rotation(tray)
					var wisps: Array = cast._tea._steam
					var first: Vector3 = wisps[0].position
					var delta: Vector3 = wisps[1].position - first
					_check(wisps[0].visible and wisps[1].visible, "试走缺少杯口热汽")
					_check(is_equal_approx(delta.length(), .162) and absf(delta.y) < .0001, "茶汽偏离杯口")
					cast.walk(Vector2.ZERO, 0., .26, 0., 0., time, entry[1], "curious", entry[0], .92, beat, entry[2], entry[3] + .49)
					_check(hero.get_bone_pose_rotation(free).is_equal_approx(elbow), "暂停时重复施加前臂动作")
					_check(cup.get_bone_pose_rotation(tray).is_equal_approx(joint), "暂停时托盘变化")
					_check(wisps[0].position.is_equal_approx(first), "暂停时茶汽源漂移")
		_check(max_raise > .79 and max_offer > .74 and max_sway > .08, "对白缺少肢体动作")
		_check(max_tilt < .002, "对白时端盘角度变化")
		_check(max_change < 9.5 * dt, "打断对白时肘部瞬移")
		_check(absf(hero.get_bone_pose_rotation(free).get_euler().x) < .08, "交谈结束后仍在抬手")
		var result := Vector3(max_raise, max_offer, max_sway)
		if rates:
			_check(result.distance_to(rates.front()) < .026, "不同帧率对白姿态差异过大")
		rates.append(result)
		print("Speech ", rate, " Hz arm/chest ", result, " tray ", max_tilt, " step ", max_change)


func _run() -> void:
	var layout = JSON.parse_string(FileAccess.get_file_as_string("res://art/estate/manor.json"))
	for r in layout.directory:
		if r.h > 0. and r.id != "salon":
			rooms[r.id] = Rect2(r.x - r.w / 2, r.z - r.d / 2, r.w, r.d)
	root.add_child(cast)
	cast.cues(world.events)
	for id in world.order:
		cast.add_actor(id)
	var times := [0., world.duration]
	for event in world.events:
		for offset in [-1., 0., 61., 310., 654.]:
			times.append(clampf(event.time + offset, 0., world.duration))
	for offset in [-600., -105., 54., 57., 82., 102., 139., 210., 405., 468., 734., 964.]:
		times.append(cast.strike + offset)
	# 在起步、转弯、到达前后均采样，确认从会客室返回时没有残留的脚步和表情。
	for id in world.order:
		for leg in world.tracks[id]:
			for t in [leg[0]+60., (leg[0]+leg[1])*.5, leg[1]-60.]:
				if t <= world.duration and not times.has(t):
					times.append(t)
	times.sort()
	var forward := {}
	var death := world.event_time("merchant_death_unseen")
	for t in times:
		forward[t] = _sample(t)
		_check(forward[t].host == forward[0.].host, "主人出现额外动作")
		if t >= death:
			_check(forward[t].merchant == forward[death].merchant, "商人倒地后仍在活动")
	var dark := world.event_time("lights_off")
	var attack: float = cast.strike
	var hero: Skeleton3D = cast.attention.detective._sk
	var spine := hero.find_bone("Spine")
	var forearm := hero.find_bone("LCuff")
	var hit: Transform3D = forward[attack + 102.].detective[spine]
	var brace: Transform3D = forward[attack + 405.].detective[spine]
	var raised: Transform3D = forward[attack + 405.].detective[forearm]
	var down: Transform3D = forward[attack + 964.].detective[forearm]
	_check(hit.basis.z.y > .2 and brace.basis.z.y < -.05, "侦探后仰和回落顺序错误")
	_check(raised.basis.z.angle_to(down.basis.z) > .12, "侦探手臂未回落")
	# 同刻只移除断电提示，比对事件前后，确保不会预演，也不会影响户外人物。
	var filtered := world.events.filter(func(event): return event.id != "lights_off")
	cast.cues(filtered)
	_check(_sample(dark - 1.) == forward[dark - 1.], "断电前出现反应")
	var alternate := _sample(dark + 310.)
	_check(alternate.detective != forward[dark + 310.].detective, "大厅断电无反应")
	_check(alternate.hunter == forward[dark + 310.].hunter, "室外人物响应了室内断电")
	cast.cues(world.events)
	cast.stand_in_salon()
	var spoke := {}
	for partner in ["butler", "pianist"]:
		for f in 120:
			var speaker: String = partner if f < 60 else "detective"
			cast.walk(Vector2.ZERO, 0., .26, .012, 1./60., f/60., speaker, "curious", partner)
			for id in cast.LEADS:
				var face = cast.faces[id]
				for i in range(7, face._slots.size()):
					var value: float = face._mesh.get_blend_shape_value(face._slots[i])
					if id != speaker:
						_check(is_zero_approx(value), "%s 听者跟读" % id)
					elif value > .2:
						spoke[id] = true
	_check(spoke.size() == 3, "对白中缺少主动口型")
	_dialogue_motion()
	times.reverse()
	for t in times:
		_check(forward[t] == _sample(t), "试走或倒放污染姿态 %s" % t)
	for wisp in cast._tea._steam:
		_check(not wisp.visible, "试演的茶汽不应出现在案件回放")
	print("Acting: ", samples, " poses, ", errors, " errors")
	cast.free()
	quit(1 if errors else 0)
