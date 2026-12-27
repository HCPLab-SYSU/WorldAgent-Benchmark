extends SceneTree
## 独立几何诊断。使用 Cast 的实装裁片和真实姿势，不读取调查记录。
## 每行输出最小间隙或最大位移（毫米）、采样姿势和对应顶点。可在 -- 后列角色。
## 负间隙是优先复查的位置。仅采样指定面，不把造型上的压缝直接判成穿模。
## dense 增加侦探转身、启停、台词与防御姿态。strict 将已知不应相交的面作为断言。
const Cast = preload("res://actors/cast.gd")
const ROLES := ["detective", "butler", "pianist", "maid", "nurse", "hunter", "gardener",
	"old_lady", "host", "doctor", "merchant", "writer", "cook"]
var _failed := false
var _result := {}
var _frame := ""
var _dense := false
var _strict := false


class Part:
	var bind: Skin
	var sk: Skeleton3D
	var points: PackedVector3Array
	var normals: PackedVector3Array
	var uv: PackedVector2Array
	var posed: PackedVector3Array
	var joints: PackedInt32Array
	var weights: PackedFloat32Array
	var indices: PackedInt32Array
	var bones := PackedInt32Array()
	var shared := PackedInt32Array()
	var release := PackedInt32Array()
	var straps := PackedInt32Array()

	func _init(node: MeshInstance3D, surface: int):
		sk = node.get_node(node.skeleton) as Skeleton3D
		bind = node.skin
		var arrays := node.mesh.surface_get_arrays(surface)
		points = arrays[Mesh.ARRAY_VERTEX]
		normals = arrays[Mesh.ARRAY_NORMAL]
		if arrays[Mesh.ARRAY_TEX_UV] != null:
			uv = arrays[Mesh.ARRAY_TEX_UV]
		indices = arrays[Mesh.ARRAY_INDEX]
		joints = arrays[Mesh.ARRAY_BONES]
		weights = arrays[Mesh.ARRAY_WEIGHTS]
		posed.resize(points.size())
		for i in bind.get_bind_count():
			var bone := bind.get_bind_bone(i)
			if bone < 0:
				bone = sk.find_bone(bind.get_bind_name(i))
			bones.append(bone)

	func pose(carrier: Node3D):
		var transforms: Array[Transform3D] = []
		# 保留演员缩放，去掉场景平移与朝向。所有点在同一个米制坐标系比较。
		var basis := Transform3D(Basis.from_scale(carrier.scale), Vector3.ZERO)
		var local := basis * carrier.global_transform.affine_inverse() * sk.global_transform
		for i in bones.size():
			transforms.append(local * sk.get_bone_global_pose(bones[i]) * bind.get_bind_pose(i))
		for i in points.size():
			var p := Vector3.ZERO
			for j in range(i * 4, i * 4 + 4):
				if weights[j] > 0.:
					p += (transforms[joints[j]] * points[i]) * weights[j]
			posed[i] = p

	func triangles() -> TriangleMesh:
		var faces := PackedVector3Array()
		faces.resize(indices.size())
		for i in indices.size():
			faces[i] = posed[indices[i]]
		var surface := TriangleMesh.new()
		surface.create_from_faces(faces)
		return surface

	func _lining_points() -> Dictionary:
		# The two patches produced by tools/hero/seam.py have a dedicated UV
		# mapping and opposite normals. A trace of sleeve weight on a torso
		# vertex is not evidence it belongs on the sleeve side of this seam.
		var edges := {}
		for i in uv.size():
			var p := points[i]
			var expected := Vector2(.6167, .2012) + .1 * (Vector2(p.y, p.z) - Vector2(1.214, -.044))
			if uv[i].distance_squared_to(expected) > .00006 * .00006:
				continue
			var key := Vector3i((p * 100000.).round())
			var side := 1 if normals[i].x * p.x < 0. else 2
			edges[key] = int(edges.get(key, 0)) | side
		return edges

	func seams(detective := false):
		var seen := {}
		var lining := _lining_points() if detective else {}
		for i in points.size():
			var key := Vector3i((points[i] * 100000.).round())
			# tools/hero/seam.py 将原本粘合的腋下剖开，前臂与腰侧各自补面。
			# 两面在绑定姿势接触，抬臂时的分离量单列。各面内部仍独立检查裂缝。
			if lining.get(key, 0) == 3:
				var arm := normals[i].x * points[i].x < 0.
				var opposite := Vector4i(key.x, key.y, key.z, int(not arm))
				if seen.has(opposite):
					release.append(seen[opposite])
					release.append(i)
				var side := Vector4i(key.x, key.y, key.z, int(arm))
				if seen.has(side):
					shared.append(seen[side])
					shared.append(i)
				else:
					seen[side] = i
				continue
			if seen.has(key):
				shared.append(seen[key])
				shared.append(i)
			else:
				seen[key] = i

	func shoulders():
		# Cut.shoulder 每片 33 行 × 9 针，紧接两条 33 × 2 内衬。
		# 先核对四角及中点，避免把其他连续顶点误认作带面。
		for i in range(points.size() - 428):
			if points[i] != points[i + 297] or points[i + 8] != points[i + 396]:
				continue
			if points[i + 288] != points[i + 329] or points[i + 296] != points[i + 428]:
				continue
			if points[i + 144] == points[i + 313] and points[i + 152] == points[i + 412]:
				straps.append(i)


func _initialize() -> void:
	_run.call_deferred()


func _record(key: String, mm: float, vertex: int, maximum := false):
	if _result.has(key) and (mm <= _result[key].mm if maximum else mm >= _result[key].mm):
		return
	_result[key] = {"mm": mm, "pose": _frame, "vertex": vertex}


func _part(actor: Node3D, prefix: String, tag: String) -> Part:
	for item in actor.find_children(prefix + "*", "MeshInstance3D", true, false):
		var node := item as MeshInstance3D
		for i in node.mesh.get_surface_count():
			var mat := node.mesh.surface_get_material(i)
			if mat != null and mat.resource_name == tag:
				var part := Part.new(node, i)
				if part.joints.size() == part.points.size() * 4 and not part.bones.has(-1):
					return part
	push_error("%s missing %s/%s" % [actor.name, prefix, tag])
	_failed = true
	return null


func _split(key: String, part: Part, pairs: PackedInt32Array):
	var largest := -1.
	var witness := -1
	for i in range(0, pairs.size(), 2):
		var a := pairs[i]
		var b := pairs[i + 1]
		var gap := part.posed[a].distance_to(part.posed[b])
		if gap > largest:
			largest = gap
			witness = a
	if witness >= 0:
		var metric := key + "_split_max" if key != "underarm" else "underarm_opening_max"
		_record(metric, largest * 1000., witness, true)
		if largest > .001 and _result[metric].pose == _frame:
			for j in range(0, pairs.size(), 2):
				if pairs[j] != witness:
					continue
				var other := pairs[j+1]
				if part.posed[witness].distance_to(part.posed[other]) >= largest - .00001:
					_result[metric].note = _describe(part, witness) + " vs " + _describe(part, other)
					break


func _describe(part: Part, i: int) -> String:
	var tags := PackedStringArray()
	for j in range(4*i, 4*i+4):
		if part.weights[j] > .00001:
			tags.append("%s:%.3f" % [part.sk.get_bone_name(part.bones[part.joints[j]]), part.weights[j]])
	return "%s bind=%s posed=%s %s" % [i, part.points[i], part.posed[i], ",".join(tags)]


func _strap(body: Part, trim: Part):
	var shell := body.triangles()
	for first in trim.straps:
		for edge in [first + 297, first + 396]:
			var turn := 33 if edge == first + 297 else -33
			for i in range(edge, edge + 33):
				var tip := trim.posed[i]
				var axis := (tip - trim.posed[i + turn]).normalized()
				var hit := shell.intersect_segment(tip + .025 * axis, tip - .035 * axis)
				if not hit.is_empty():
					_record("strap_gap", axis.dot(tip - hit.position) * 1000., i)


# 在实际外壳上沿给定轴取近、远两个交点。只对行李箱、手包和托盘使用。
func _probe(key: String, shell: Part, target: Part, axis: Vector3):
	var shape := shell.triangles()
	var bounds := AABB(shell.posed[0], Vector3.ZERO)
	for p in shell.posed:
		bounds = bounds.expand(p)
	bounds = bounds.grow(.04)
	var worst := 0.
	var at := -1
	for i in target.posed.size():
		var p := target.posed[i]
		if not bounds.has_point(p):
			continue
		var far := p + axis
		var near := p - axis
		var a := shape.intersect_segment(near, far)
		if a.is_empty():
			continue
		var b := shape.intersect_segment(far, near)
		if b.is_empty():
			continue
		var lo := axis.dot(a.position - p)
		var hi := axis.dot(p - b.position)
		if lo + hi > -.0001:
			continue
		var gap := maxf(lo, hi)
		if gap < worst:
			worst = gap
			at = i
		_record(key, gap * 1000., i)
		if gap < -.001 and _result[key].vertex == i and _result[key].pose == _frame:
			_result[key].note = _describe(target, i) + " hits=%s/%s" % [a.position, b.position]
	if at >= 0 and _dense:
		print("penetration %s %s %.3f mm %s" % [_frame, key, worst * 1000., _describe(target, at)])


# 裙摆是开口曲面，横射线可能两次打中同一片褶边。直接统计穿过另一方
# 三角面的边数，双向检查鞋尖穿裙以及裙边切入鞋面两种情形。
func _crossings(key: String, shell: Part, target: Part):
	var shape := shell.triangles()
	var bounds := AABB(shell.posed[0], Vector3.ZERO)
	for p in shell.posed:
		bounds = bounds.expand(p)
	var found := 0
	var first := -1
	var witness := ""
	for i in range(0, target.indices.size(), 3):
		for j in 3:
			var a := target.indices[i + j]
			var b := target.indices[i + (j+1)%3]
			var u := target.posed[a]
			var v := target.posed[b]
			if not bounds.intersects_segment(u, v):
				continue
			var hit := shape.intersect_segment(u, v)
			if hit.is_empty():
				continue
			var point: Vector3 = hit.position
			var segment := v - u
			var length := segment.length()
			if length < .00001:
				continue
			var ratio := (point - u).dot(segment) / segment.length_squared()
			if ratio <= .0001 or ratio >= .9999 or point.distance_to(u + segment * ratio) > .00005:
				continue
			var face := int(hit.face_index) * 3
			var p := shell.posed[shell.indices[face]]
			var q := shell.posed[shell.indices[face + 1]]
			var r := shell.posed[shell.indices[face + 2]]
			# 小鞋跟的边长只有几毫米，换成毫米避免行列式小于几何库的绝对容差。
			var exact: Variant = Geometry3D.segment_intersects_triangle(
				u * 1000., v * 1000., p * 1000., q * 1000., r * 1000.)
			if exact != null:
				found += 1
				if first < 0:
					first = a
					witness = " end=%s hit=%s face=%s" % [v, exact * .001, int(face / 3.)]
	if not _result.has(key) or found > _result[key].count:
		_result[key] = {"count": found, "pose": _frame, "vertex": first}
		if first >= 0:
			_result[key].note = _describe(target, first) + witness


func _split_skirt(gown: Part, bottom: Part):
	# 原封口和膝上内衬都是同一纬圈内的三角扇，外裙三角形必然跨两个纬圈。
	# 不预设封口高度。保留裙腰以上的上盖，核对内衬边界与裙身共用整圈顶点。
	var side := PackedInt32Array()
	var lid := PackedInt32Array()
	var perimeter := {}
	for i in range(0, gown.indices.size(), 3):
		var face := gown.indices.slice(i, i + 3)
		var row := floori(face[0] / 120.)
		if row < 36 and row == floori(face[1] / 120.) and row == floori(face[2] / 120.):
			lid.append_array(face)
			for j in 3:
				var a := face[j]
				var b := face[(j+1)%3]
				var edge := Vector2i(mini(a,b), maxi(a,b))
				perimeter[edge] = perimeter.get(edge, 0) + 1
		else:
			side.append_array(face)
	for edge in perimeter.keys():
		if perimeter[edge] == 2:
			perimeter.erase(edge)
	var border := perimeter.size()
	for i in range(0, side.size(), 3):
		for j in 3:
			var a := side[i+j]
			var b := side[i+(j+1)%3]
			perimeter.erase(Vector2i(mini(a,b), maxi(a,b)))
	print("pianist lining border=%d unshared=%d" % [border, perimeter.size()])
	if lid.size() != 118 * 3 or side.size() != 8758 * 3 or border != 120 or not perimeter.is_empty():
		push_error("Unexpected skirt topology: %d lining indices, %d side indices" % [lid.size(), side.size()])
		_failed = true
	gown.indices = side
	bottom.indices = lid


func _detective_samples(cast: Cast, k: int):
	var step := k % 24
	var group := int(k / 24.)
	var t := step / 24.
	var phase := t * TAU
	var clock := 1500. + 460. * t
	var mode: String = ["forward", "turnL", "turnR", "brake", "start", "pivotL", "pivotR", "heavy", "impact"][group]
	_frame = "%s%02d" % [mode, step]
	match mode:
		"heavy":
			if step == 0:
				cast.gestures.detective.reset()
			# 台词使用弹簧过渡，每个采样前按实际 60Hz 重建基础骨姿再叠加手势。
			for tick in 5:
				var seconds := (step * 5 + tick) / 60.
				cast.gait.sample(0., 0., seconds * 460.)
				cast.gestures.detective.apply(true, true, "heavy", seconds, 2., 1./60.)
				# 支持对同一份检查脚本复测尚未加入衣摆避让的基线。
				if cast.gait.has_method("fit_coat"):
					cast.gait.fit_coat()
		"impact":
			cast.gait.sample(0., 0., clock, sin(t * PI), t * 430.)
		_:
			var turn := 1.35 if mode in ["turnL","pivotL"] else (-1.35 if mode in ["turnR","pivotR"] else 0.)
			var walk := 0. if mode.begins_with("pivot") else 1.
			var accel := 0.
			if mode in ["brake", "start"]:
				walk = 1. - t if mode == "brake" else t
				accel = -1. if mode == "brake" else 1.
			cast.gait.sample(phase, walk, clock, 0., -INF, turn, accel, phase / 3.)


func _inspect(id: String):
	var cast := Cast.new()
	root.add_child(cast)
	cast.add_actor(id)
	var actor: Node3D = cast.nodes[id]
	actor.visible = true
	var parts := {"body": _part(actor, "Tailoring", "Material_0")}
	match id:
		"detective":
			parts.case_shell = _part(actor, "Cube", "Grain")
		"butler":
			parts.tray = _part(actor, "Tray", "Nickel")
			parts.hand = _part(actor, "Tray", "glacé gloves")
			parts.tea = _part(actor, "Tray", "Ceylon")
		"pianist":
			parts.gown = _part(actor, "skirt", "Ruby satin")
			parts.cap = _part(actor, "skirt", "Ruby satin")
			parts.bag = _part(actor, "Bag", "cordovan")
			parts.left = _part(actor, "shoe_l", "patent")
			parts.right = _part(actor, "shoe_r", "patent")
			parts.left_leg = _part(actor, "shoe_l", "hose")
			parts.right_leg = _part(actor, "shoe_r", "hose")
		_:
			parts.trim = _part(actor, "Adornments", "Passementerie")
	if null in parts.values():
		cast.free()
		return
	_result.clear()
	if id == "pianist":
		_split_skirt(parts.gown, parts.cap)
	parts.body.seams(id == "detective")
	if id == "detective" and parts.body.release.is_empty():
		push_error("Missing underarm lining pairs")
		_failed = true
	if parts.has("trim"):
		parts.trim.seams()
		parts.trim.shoulders()
		if id in ["maid", "nurse", "hunter", "gardener", "old_lady"] and parts.trim.straps.size() != 2:
			push_error(id + " missing shoulder panels")
			_failed = true
	var samples := 12 if id not in ["old_lady", "host"] else 0
	if id == "detective" and _dense:
		samples = 9 * 24
	for k in range(-1, samples):
		_frame = "idle" if k < 0 else "walk%02d" % k
		var q := TAU * maxf(0., k / 12.)
		var move := 0. if k < 0 else 1.
		if id == "detective" and _dense and k >= 0:
			_detective_samples(cast, k)
		elif id == "detective":
			cast.gait.sample(q, move, 540. + k * 50.)
		else:
			cast.drivers[id].apply({"walk":move, "phase":q}, 540. + k * 50.)
		for part in parts.values():
			part.pose(actor)
		_split("body", parts.body, parts.body.shared)
		if id == "detective":
			_split("underarm", parts.body, parts.body.release)
		if parts.has("trim"):
			_split("trim", parts.trim, parts.trim.shared)
			if not parts.trim.straps.is_empty():
				_strap(parts.body, parts.trim)
		elif id == "detective":
			_probe("case_body_gap", parts.case_shell, parts.body, Vector3.RIGHT)
			_crossings("body_hits_case", parts.case_shell, parts.body)
			_crossings("case_hits_body", parts.body, parts.case_shell)
		elif id == "butler":
			_probe("tray_hand_gap", parts.tray, parts.hand, Vector3.UP)
			var level: PackedVector3Array = parts.tea.posed
			var lo := INF
			var hi := -INF
			for p in level:
				lo = minf(lo, p.y)
				hi = maxf(hi, p.y)
			_record("tea_height_range", (hi - lo) * 1000., -1, true)
		elif id == "pianist":
			_probe("bag_gown_gap", parts.bag, parts.gown, Vector3.BACK)
			var lower := INF
			for index in parts.cap.indices:
				lower = minf(lower, parts.cap.posed[index].y)
			for shoe in ["left", "right"]:
				_crossings(shoe + "_shoe_hits_gown", parts.gown, parts[shoe])
				_crossings("gown_hits_" + shoe, parts[shoe], parts.gown)
				if not parts.cap.indices.is_empty():
					_crossings(shoe + "_shoe_hits_cap", parts.cap, parts[shoe])
					_crossings("cap_hits_" + shoe, parts[shoe], parts.cap)
					var leg: Part = parts[shoe + "_leg"]
					for i in leg.posed.size():
						_record(shoe + "_lining_above_hose", (lower - leg.posed[i].y) * 1000., i)
			for i in parts.gown.posed.size():
				_record("gown_floor_gap", parts.gown.posed[i].y * 1000., i)
	for key in _result:
		var entry: Dictionary = _result[key]
		var value := "%.3f mm" % entry.mm if entry.has("mm") else "%s triangle edges" % entry.count
		print("%s %s %s %s vertex=%s %s" % [id, key, value, entry.pose, entry.vertex, entry.get("note", "")])
		var split: bool = key in ["body_split_max", "trim_split_max"] and entry.mm > .5
		if _strict and (split or entry.get("count", 0) > 0 or (key in ["case_body_gap", "gown_floor_gap", "left_lining_above_hose", "right_lining_above_hose"] and entry.mm < 0.)):
			push_error("穿越复现 %s %s %s" % [id, key, entry.pose])
			_failed = true
	cast.free()


func _run():
	var args := OS.get_cmdline_user_args()
	_dense = args.has("dense")
	if _dense:
		args.remove_at(args.find("dense"))
	_strict = args.has("strict")
	if _strict:
		args.remove_at(args.find("strict"))
	if not args.is_empty() and not ROLES.any(func(role): return role in args):
		push_error("Specify one or more valid actor IDs")
		quit(1)
		return
	for id in ROLES:
		if args.is_empty() or id in args:
			_inspect(id)
	quit(1 if _failed else 0)
