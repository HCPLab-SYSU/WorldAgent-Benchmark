extends SceneTree
## 无窗口实测演员骨骼、时刻和构图。使用随游戏发布的观察数据与人物模型。
const Timeline = preload("res://world/timeline.gd")
const Cast = preload("res://actors/cast.gd")
const Director = preload("res://camera/director.gd")
const Operator = preload("res://camera/lens.gd")
const Reconstruction = preload("res://cinema/reconstruction.gd")
var world := Timeline.new()
var cast := Cast.new()
var director := Director.new()
var stage := Operator.Level.new()
var rig
var scene := Reconstruction.new()
var failures := {}
var samples := 0
var hall := world.event_time("writer_attack")
var death := world.event_time("merchant_death_unseen")


func _initialize():
	_run.call_deferred()


func _check(ok: bool, message: String):
	if not ok and not failures.has(message):
		failures[message] = true
		push_error(message)


func _pose(id: String) -> Array:
	var sk: Skeleton3D = cast.attention[id]._sk
	var snapshot := [cast.nodes[id].transform, sk.global_transform, cast.silhouettes[id].prone]
	for i in sk.get_bone_count():
		snapshot.append(sk.get_bone_global_pose(i))
	for i in cast.faces[id]._slots:
		snapshot.append(cast.faces[id]._mesh.get_blend_shape_value(i))
	return snapshot


func _joint(id: String, name: String, offset := Vector3.ZERO) -> Vector3:
	var sk: Skeleton3D = cast.attention[id]._sk
	return sk.global_transform * sk.get_bone_global_pose(sk.find_bone(name)) * offset


func _sample(time: float, expected := true) -> Dictionary:
	var frame := world.at(time)
	var before := frame.duplicate(true)
	cast.frame_at(frame, {}, stage.occupants(frame), true)
	var extra := _pose("butler")
	scene.apply(cast, frame, time)
	_check(scene.active == expected, "还原标记错误 " + str(time))
	_check(before == frame, "演出改写了观察记录")
	_check(extra == _pose("butler"), "演出改变了旁人的姿态")
	samples += 1
	return frame


func _framing(time: float, victim: String) -> void:
	var frame := _sample(time)
	director.select(time)
	director.compose(rig, frame)
	rig.apply()
	for id in ["writer", victim]:
		var head := _joint(id, "Head" if id == "detective" else "Neck")
		var local: Vector3 = rig.lens.to_local(head)
		var half: float = rig.lens.size / 2.
		if rig.lens.projection == Camera3D.PROJECTION_PERSPECTIVE:
			half = -local.z * tan(deg_to_rad(rig.lens.fov) * .5)
		_check(-local.z > rig.lens.near and absf(local.y) < half and absf(local.x) < half * 16. / 9.,
			"还原时头部超出构图 " + id)


func _contact(time: float, victim: String) -> void:
	_sample(time)
	var hand := _joint("writer", "ElbowR", Vector3(0., -.36, 0.))
	var target := _joint(victim, "Spine" if victim == "detective" else "Chest")
	var separation := Vector2(hand.x, hand.z).distance_to(Vector2(target.x, target.z))
	print("CONTACT ", victim, " hand=", hand, " target=", target, " gap=", separation)
	_check(hand.y > 1.1 and hand.y < 1.7 and separation < .32, "作家手臂未触及对方 " + victim)
	_check(cast.attention.writer.focus > .9 and cast.attention[victim].focus > .9, "近身时失焦")


func _restore(time: float, victim: String) -> void:
	var frame := world.at(time)
	var rooms := stage.occupants(frame)
	cast.frame_at(frame, {}, rooms, true)
	var original := [_pose("writer"), _pose(victim)]
	scene.apply(cast, frame, time)
	var staged := [_pose("writer"), _pose(victim)]
	_check(staged != original, "未应用动作 " + victim)
	cast.frame_at(frame, {}, rooms, true)
	scene.apply(cast, frame, time)
	_check(staged == [_pose("writer"), _pose(victim)], "暂停发生漂移 " + victim)
	scene.reset(cast)
	_check(not scene.active and original == [_pose("writer"), _pose(victim)], "退出未还原 " + victim)
	cast.frame_at(frame, {}, rooms, true)
	_check(original == [_pose("writer"), _pose(victim)], "恢复观察帧失败 " + victim)
	cast.frame_at(frame, {}, rooms, false)
	scene.apply(cast, frame, time)
	_check(not scene.active, "离开房间后还原标记残留")
	cast.frame_at(frame, {}, rooms, true)
	scene.apply(cast, frame, time)
	_check(staged == [_pose("writer"), _pose(victim)], "同刻切换视角导致姿态不同")
	_sample(world.duration, false)
	_sample(time + 7.)
	_sample(time)
	_check(staged == [_pose("writer"), _pose(victim)], "倒放跳时姿态不同 " + victim)


func _run():
	root.add_child(stage)
	stage.add_child(stage.lights)
	stage.add_child(stage.weather)
	stage.add_child(stage.salon)
	stage.lights.install(Sky.new())
	root.add_child(cast)
	rig = Operator.new(root, stage)
	rig.mode = "film"
	cast.cues(world.events)
	for id in ["writer", "detective", "merchant", "butler"]:
		cast.add_actor(id)
	_sample(hall - 121., false)
	_contact(hall, "detective")
	var standing := _joint("detective", "Pelvis")
	var hit := _sample(hall + 7.)
	_check(cast.attention.detective.closure > .95, "受击瞬间没有闭眼")
	_check(standing.distance_to(_joint("detective", "Pelvis")) > .05, "受击时没有退让重心")
	_check(world.at(hall - 1.).poses.detective.hp == 6 and hit.poses.detective.hp == 4, "袭击扣血时序")
	_restore(hall + 9., "detective")
	_sample(hall + 570., false)
	_sample(death - 721., false)
	_contact(death - 32. * Reconstruction.Fall.CONTACT, "merchant")
	_restore(death - 12., "merchant")
	for i in range(-60, 140):
		_framing(hall + i * 67. / 60., "detective")
	var last := Vector3.ZERO
	for i in range(-240, 271):
		_framing(death + i * 32. / 60., "merchant")
		var neck := _joint("merchant", "Neck")
		if last != Vector3.ZERO:
			_check(last.distance_to(neck) < .095, "商人倒地不连续")
		last = neck
		_check(neck.y > 0., "商人穿过地板")
		if i == -60:
			_check(neck.y > 1.28, "接触之前提前倒地")
		if i == 0:
			_check(neck.y < .32 and cast.silhouettes.merchant.prone, "死亡与倒地时刻不符")
	_sample(death + 396., false)
	_check(world.at(death - 1.).poses.merchant.status == "retired" and
		world.at(death).poses.merchant.status == "dead", "死亡时刻被改变")
	_check(cast.drivers.writer._attack == hall, "改写了作家原生出手时间")
	_check(scene._play._mouths.is_empty(), "观察模式创建了不需要的口型")
	print("EBONY_RECONSTRUCTION samples=", samples, " failures=", failures.size())
	scene.reset(cast)
	cast.free()
	quit(int(not failures.is_empty()))
