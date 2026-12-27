extends SceneTree
## 原生会客室里的真实提箱和左右鞋底。复用试走入口与角色绑定，不读案件与用户存档。
const Cast = preload("res://actors/cast.gd")
const Rehearsal = preload("res://walk/rehearsal.gd")
const Layout = preload("res://walk/layout.gd")
const Lens = preload("res://camera/lens.gd")
var cast := Cast.new()
var act := Rehearsal.new()
var rig
var sk: Skeleton3D
var actor: Node3D
var joints := PackedInt32Array()
var vertices: Array[PackedVector3Array] = [PackedVector3Array(), PackedVector3Array(), PackedVector3Array()]
var inverse: Array[Transform3D] = []
var errors := {}
var max_radius := Vector3.ZERO
var least_room := INF
var lowest_sole := INF
var max_coat_step := 0.
var frames := 0


func _initialize():
	_run.call_deferred()


func _check(ok: bool, note: String):
	if not ok and note not in errors:
		errors[note] = frames


func _markers():
	for name in ["Case", "RShoe", "LShoe"]:
		joints.append(sk.find_bone(name))
		inverse.append(sk.get_bone_global_rest(joints[-1]).affine_inverse())
	for part: MeshInstance3D in actor.find_children("*", "MeshInstance3D", true, false):
		if not part.skin or not part.mesh:
			continue
		var slots := PackedInt32Array()
		for k in part.skin.get_bind_count():
			var id := part.skin.get_bind_bone(k)
			if id < 0:
				id = sk.find_bone(part.skin.get_bind_name(k))
			slots.append(joints.find(id))
		for surface in part.mesh.get_surface_count():
			var arrays := part.mesh.surface_get_arrays(surface)
			var points: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
			var weights: PackedFloat32Array = arrays[Mesh.ARRAY_WEIGHTS]
			var bones: PackedInt32Array = arrays[Mesh.ARRAY_BONES]
			for i in points.size():
				var slot := slots[bones[4*i]]
				if slot < 0 or weights[4*i] < .999:
					continue
				if slot == 0 or points[i].y < .02:
					vertices[slot].append(points[i])
	for k in 3:
		_check(vertices[k].size() > 50, "missing rigid samples %d" % k)


func _frame():
	frames += 1
	sk.force_update_all_bone_transforms()
	for i in 3:
		var pose := sk.global_transform * sk.get_bone_global_pose(joints[i]) * inverse[i]
		var points: PackedVector3Array = pose * vertices[i]
		for point in points:
			var at := Vector2(point.x, point.z)
			max_radius[i] = maxf(max_radius[i], at.distance_squared_to(act.pilot.point))
			if i == 0:
				continue
			# 取渲染几何的高度，不使用游戏抬脚用的提前量和接触余量。
			var y := .018 if Layout.RUG.has_point(at) else (.015 if Layout.FRINGE.has_point(at) else -.001)
			lowest_sole = minf(lowest_sole, point.y - y)


func _box_distance(p: Vector2, center: Vector2, half: Vector2, yaw: float) -> float:
	var gap := (p - center).rotated(yaw).abs() - half
	return Vector2(maxf(gap.x, 0.), maxf(gap.y, 0.)).length()


func _room(p: Vector2) -> float:
	# 直接量到矩形、圆形和房间边界的距离，不读寻路多边形和碰撞检测结果。
	var walls := Layout.ROOM.size * .5 - (p - Layout.ROOM.get_center()).abs()
	var d := minf(walls.x, walls.y)
	for box in Layout.BOXES:
		d = minf(d, _box_distance(p, Vector2(box[0], box[1]), Vector2(box[2], box[3]) * .5, box[4]))
	for disc in Layout.ROUND:
		d = minf(d, p.distance_to(Vector2(disc[0], disc[1])) - disc[2])
	for z in Layout.TIEBACKS:
		d = minf(d, _box_distance(p, Vector2(-5.207, z), Vector2(.3005, .7205), 0.))
		d = minf(d, _box_distance(p, Vector2(-4.804, z), Vector2(.0985, .304), 0.))
	return d


func _advance(dt: float, axes := Vector2.ZERO, quick := false):
	var before: Vector2 = act.pilot.point
	act.advance(dt, axes, quick, rig, cast)
	var after: Vector2 = act.pilot.point
	# 每 8 毫米取样，向下扣半个间隔作为连续扫掠的保守下界。
	var length := before.distance_to(after)
	var count := maxi(1, ceili(length / .008))
	for i in count + 1:
		var p := before.lerp(after, float(i) / count)
		least_room = minf(least_room, _room(p) - .5 * length / count)
	_frame()


func _route(dt: float):
	act.reset()
	cast.stand_in_salon()
	rig.walk()
	for point in [Vector2(4.835, .145), Vector2(-4.02, 2.82), Vector2(3.82, -1.73),
			Vector2(3.32, .844), Vector2(.21, -2.58), Vector2(4.78, 4.08)]:
		act.go(point)
		_check(not act.pilot.route.is_empty(), "no route")
		for i in 700:
			_advance(dt)
			if act.pilot.route.is_empty():
				break
		_check(act.pilot.route.is_empty(), "stuck at corner")
	# 长帧掉头、斜推桌边、打断急停。
	for axis in [Vector2(-1, -1), Vector2(1, 1), Vector2(-1, -1), Vector2.ZERO, Vector2.LEFT]:
		for i in 13:
			_advance(.05, axis, true)


func _conversation():
	act.reset()
	cast.stand_in_salon()
	rig.walk()
	act.visit("pianist")
	act.pilot.route.clear()
	for i in 22:
		_advance(1. / 30.)
	_check(not act.current and not act.approach, "cancelled approach opened dialogue")
	for id in Rehearsal.PLACES:
		act.visit(id)
		for i in 250:
			_advance(.093)
			if act.current:
				break
		_check(act.target == id and act.pilot.aligned(), "arrival " + id)
		if id == "pianist" and act.current == "pianist":
			act.pick(1, rig)
			for i in 50:
				_advance(1. / 30.)
		act.close(rig)


func _edge():
	# 木地板起步、左脚和右脚先后跨过两条毯边，正反各一次。
	for axis in [Vector2.UP, Vector2.DOWN, Vector2.LEFT, Vector2.RIGHT]:
		act.reset()
		cast.stand_in_salon()
		var center := Vector2(.114, 1.24) if axis.y else Vector2(1.403, 1.126)
		act.pilot.point = center - .69 * axis
		var yaw := atan2(axis.x, axis.y)
		act.pilot.yaw = yaw
		for n in 61:
			var delta := 0. if n == 0 else .023
			act.pilot.point += delta * axis
			var p: Vector2 = act.pilot.point
			cast.walk(p, act.pilot.floor.floor_height(p), yaw, delta, 1. / 60., n / 60., "", "normal")
			_frame()


func _coat():
	var coat := sk.find_bone("RCoat")
	var neutral: Transform3D
	var mark := Vector3(-.244, .458, .190)
	var rest := sk.get_bone_global_rest(coat).affine_inverse()
	var previous := Vector3.ZERO
	# 通过连续绝对相位扫过收步、迈步和原地转向。重复投影不能累加衣摆偏转。
	for i in 361:
		var t := i / 60.
		var walk := smoothstep(0., .4, t) * (1. - smoothstep(3., 3.42, t))
		var turn := 1.35 * smoothstep(3.3, 3.8, t) * (1. - smoothstep(5.35, 6., t))
		cast.gait.sample(t * TAU * 1.2, walk, t * 460., 0., -INF, turn, 0., t * 2.5)
		neutral = sk.get_bone_global_pose(coat)
		var current := neutral * rest * mark
		if i > 0:
			max_coat_step = maxf(max_coat_step, current.distance_to(previous))
		previous = current
	var start := Time.get_ticks_usec()
	for i in 1000:
		cast.gait.fit_coat()
	var us := (Time.get_ticks_usec() - start) / 1000.
	_check(neutral.is_equal_approx(sk.get_bone_global_pose(coat)), "repeated coat correction drift")
	print("RCoat repeated fit us=", us, " max hem travel at 60 Hz m=", max_coat_step)


func _run():
	rig = Lens.new(root, null)
	root.add_child(cast)
	for id in Cast.LEADS:
		cast.add_actor(id)
	actor = cast.nodes.detective
	sk = cast.gait._sk
	_markers()
	_route(.27)
	_route(1. / 30.)
	_conversation()
	_edge()
	_coat()
	var radius := Vector3(sqrt(max_radius.x), sqrt(max_radius.y), sqrt(max_radius.z))
	_check(lowest_sole >= -.003, "shoe through carpet")
	_check(least_room > maxf(radius.x, maxf(radius.y, radius.z)), "furniture sweep")
	print("EBONY_CARRY frames=", frames, " min_space_m=", least_room,
		" case_and_foot_radii_m=", radius, " min_sole_m=", lowest_sole, " errors=", errors)
	cast.free()
	quit(int(not errors.is_empty()))
