extends Node3D
## 艾琳原来的象牙色手套、天鹅绒袖箍、滚边、金线和珍珠。演奏用琴身局部坐标。
const Keys = preload("keyboard.gd")
const Wardrobe = preload("res://actors/wardrobe.gd")
const SLOTS := [0, Keys.SHARP, 2]
const DIGITS := [0, 2, 4]
# 与 tools/cinema/production/motifs.py 的 wrong_keys 同步。
const ONSETS := [30., 50., 71.]
const HOLD := [[11., 12., 15.], [10., 12., 17.]]
const TRAVEL := .026
const GLOVE_UV := Vector2(.94757, .22415)
const CUFF_CENTER := Vector3(-.0881, 1.1597, .1621)
var skin := MeshInstance3D.new()
var tips: Array[Vector3] = []
var _weights := PackedFloat32Array()
var _digits := PackedInt32Array()
var _edges := PackedInt32Array()
var _factor := PackedFloat32Array()


func setup(model: Skeleton3D):
	var part: MeshInstance3D = model.find_child("Tailoring", true, false)
	var arrays := part.mesh.surface_get_arrays(0)
	var index: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
	var points: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var uv: PackedVector2Array = arrays[Mesh.ARRAY_TEX_UV]
	# 两只手与礼服共用胸部骨骼。按补片的图集位置及左右取出右手，保留织纹的顶点编号。
	var selected := PackedInt32Array()
	arrays[Mesh.ARRAY_BONES] = null
	arrays[Mesh.ARRAY_WEIGHTS] = null
	arrays[Mesh.ARRAY_TANGENT] = null
	_weights.resize(points.size())
	_digits.resize(points.size())
	for i in 5:
		tips.append(Vector3(0., INF, 0.))
	var rest := PackedVector3Array()
	rest.resize(points.size())
	for i in points.size():
		if points[i].x < 0. and uv[i].distance_to(GLOVE_UV) < .00001:
			rest[i] = _open(points[i], i)
			var digit := _digits[i]
			if _weights[i] > .999 and rest[i].y < tips[digit].y:
				tips[digit] = rest[i]
	# 握包时相贴的两指共用少量三角面。张手后剔除跨过指缝的面，保留指根。
	for j in range(0, index.size(), 3):
		var a := index[j]
		if rest[a] == Vector3.ZERO:
			continue
		var b := index[j+1]
		var c := index[j+2]
		if points[a].z > .19 and maxf(points[a].y, maxf(points[b].y, points[c].y)) < 1.086:
			if _digits[a] != _digits[b] or _digits[a] != _digits[c]:
				continue
		selected.append_array(index.slice(j, j + 3))
	arrays[Mesh.ARRAY_INDEX] = selected
	_joints(points, selected)
	_smooth(rest, 6)
	var mesh := ArrayMesh.new()
	mesh.blend_shape_mode = Mesh.BLEND_SHAPE_MODE_RELATIVE
	var shapes: Array[Array] = []
	var normals := _normals(rest, selected)
	for digit in 5:
		mesh.add_blend_shape("glove_%d" % digit)
		var shape := []
		shape.resize(Mesh.ARRAY_MAX)
		var down := PackedVector3Array()
		down.resize(rest.size())
		for i in rest.size():
			if _digits[i] == digit:
				down[i].y -= _weights[i] * TRAVEL
		_smooth(down, 3)
		for i in rest.size():
			down[i] += rest[i]
		var bent := _normals(down, selected)
		for i in rest.size():
			down[i] -= rest[i]
			bent[i] -= normals[i]
		shape[Mesh.ARRAY_VERTEX] = down
		shape[Mesh.ARRAY_NORMAL] = bent
		shapes.append(shape)
	arrays[Mesh.ARRAY_VERTEX] = rest
	arrays[Mesh.ARRAY_NORMAL] = normals
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays, shapes)
	skin.mesh = mesh
	skin.material_override = part.get_active_material(0)
	add_child(skin)
	_sleeve(model)
	_weights.clear()
	_digits.clear()
	_edges.clear()
	_factor.clear()


# 消除原来紧握时指根相接处的棱角，指腹和袖口维持尺寸。
func _joints(original: PackedVector3Array, triangles: PackedInt32Array):
	_factor.resize(original.size())
	for j in range(0, triangles.size(), 3):
		for k in 3:
			var i := triangles[j + k]
			var p := original[i]
			if p.y > 1.063 and p.y < 1.135 and p.z > .190:
				_factor[i] += 1.
				_edges.append(i)
				_edges.append(triangles[j + (k + 1) % 3])


func _smooth(rest: PackedVector3Array, passes: int):
	for pass_index in passes:
		var sums := PackedVector3Array()
		sums.resize(rest.size())
		for j in range(0, _edges.size(), 2):
			sums[_edges[j]] += rest[_edges[j+1]]
		for i in rest.size():
			if _factor[i] > 0.:
				rest[i] = rest[i].lerp(sums[i] / _factor[i], .65)


static func _normals(points: PackedVector3Array, triangles: PackedInt32Array) -> PackedVector3Array:
	var result := PackedVector3Array()
	result.resize(points.size())
	for j in range(0, triangles.size(), 3):
		var a := triangles[j]
		var b := triangles[j+1]
		var c := triangles[j+2]
		var n := (points[c] - points[a]).cross(points[b] - points[a])
		result[a] += n
		result[b] += n
		result[c] += n
	for i in result.size():
		result[i] = result[i].normalized() if result[i].length_squared() else Vector3.UP
	return result


func _open(p: Vector3, i: int) -> Vector3:
	# 由 tools/art/refine/pianist.py 中握包姿态的掌骨和指轴展开。
	var wrist := smoothstep(1.105, 1.174, p.y)
	var depth := p.z - .221 + .061 * wrist
	var v := Vector3(.137 + (-p.x - .047 - .044 * wrist) * (1. - .24 * wrist) + .19 * depth * wrist,
		.056 + depth * (1. - .42 * wrist), p.y - .397 + .030 * wrist)
	if p.z < .190:
		var thumb := (1. - smoothstep(1.127, 1.163, p.y)) * (1. - smoothstep(.167, .190, p.z))
		_weights[i] = (1. - smoothstep(1.112, 1.148, p.y)) * (1. - .22 * smoothstep(.031, .038, -p.x))
		var joint := smoothstep(1.108, 1.150, p.y)
		return v.lerp(Vector3(-p.x + .04047 + .013 * joint, p.z - .130 - .008 * joint,
			p.y - .387 + .010 * joint), thumb)
	var digit := 1
	var distance := INF
	var adjacent := INF
	for n in 4:
		var t := clampf(([1.114, 1.110, 1.108, 1.106][n] - p.y) / [.057, .064, .059, .048][n], 0., 1.)
		var x: float = [.022, .039, .056, .072][n] - (.010 - .0008 * n) * sin(t * PI * .55) + .0015 * (n - 1.5) * t
		var gap := absf(p.x + x)
		if gap < distance:
			adjacent = distance
			distance = gap
			digit = n + 1
		else:
			adjacent = minf(adjacent, gap)
	_digits[i] = digit
	var reach: float = [0., 1.057, 1.046, 1.049, 1.058][digit]
	# 原来并拢的指缝在指根相连。收拢指蹼，避免分指时把接缝拉成薄片。
	var web := (1. - smoothstep(.0005, .0065, adjacent - distance)) * smoothstep(1.063, 1.074, p.y)
	web *= 1. - smoothstep(1.085, 1.102, p.y)
	_weights[i] = (1. - smoothstep(reach + .005, 1.097, p.y)) * (1. - web)
	var curve := (1. - smoothstep(reach, 1.111, p.y)) * (1. - .80 * web)
	var offset: Vector3 = [Vector3.ZERO, Vector3(.008, -.029, .015), Vector3(.01522, -.003, -.008),
		Vector3(.015, -.027, .019), Vector3(.01469, -.038, .019)][digit]
	var arch := smoothstep(1.076, 1.108, p.y) * (1. - smoothstep(1.108, 1.143, p.y))
	v.y -= arch * (.004 + .009 * smoothstep(.011, .038, absf(p.x + .046)))
	v.z += .006 * web + .008 * arch * smoothstep(.018, .037, absf(p.x + .046))
	return v + curve * offset


func _sleeve(model: Skeleton3D):
	var axis := Vector3(-.0341, .0238, -.0284).normalized()
	var rotation := Basis.looking_at(axis, Vector3.UP, true).inverse()
	var cuff := Node3D.new()
	cuff.transform = Transform3D(Basis(Vector3.RIGHT, -.10) * Basis(Vector3.BACK, .24),
		Vector3(.138, .057, .790))
	add_child(cuff)
	for piece: MeshInstance3D in model.find_children("cuffs_r*", "MeshInstance3D", true, false):
		var arrays := piece.mesh.surface_get_arrays(0)
		arrays[Mesh.ARRAY_BONES] = null
		arrays[Mesh.ARRAY_WEIGHTS] = null
		var trim := MeshInstance3D.new()
		trim.mesh = ArrayMesh.new()
		trim.mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
		trim.material_override = piece.get_active_material(0)
		trim.transform = Transform3D(rotation, rotation * -CUFF_CENTER)
		cuff.add_child(trim)
	# 原来的双臂缝在礼服上，沿袖箍向画外接一段同料的袖筒。
	var tube := SurfaceTool.new()
	tube.begin(Mesh.PRIMITIVE_TRIANGLES)
	const SIDES := 44
	for j in 14:
		var t := j / 13.
		for k in SIDES:
			var a := TAU * k / SIDES
			var r := .032 + .015 * t + (.001 + .002 * t) * sin(8. * a + 3. * t)
			tube.set_color(Color.WHITE)
			tube.set_normal(Vector3(cos(a), sin(a), -.05).normalized())
			tube.add_vertex(Vector3(r * cos(a), 1.14 * r * sin(a), .022 + .264 * t))
			if j > 0:
				var u := j * SIDES + k
				var w := j * SIDES + (k + 1) % SIDES
				for idx in [u - SIDES, u, w, u - SIDES, w, w - SIDES]:
					tube.add_index(idx)
	var draw := MeshInstance3D.new()
	draw.mesh = tube.commit()
	var velvet := StandardMaterial3D.new()
	velvet.resource_name = "velvet"
	velvet.albedo_color = Color("641b30")
	Wardrobe.bind(draw, 0, velvet, "pianist")
	cuff.add_child(draw)


func play(keys: Keys, frame: float, second: bool):
	# 第一遍提腕听回声，第二遍指尖停在没弹下去的末音上，松腕收手。
	var approach := 1. - smoothstep(-4., 20., frame)
	var wait := smoothstep(91. if second else 89., 105., frame)
	var leave := smoothstep(106., 127., frame) if second else 0.
	var hesitate := smoothstep(91., 104., frame) * (1. - leave) if second else 0.
	var up := .024 * approach + (.003 if second else .016) * wait + .048 * leave
	var drift := .014 * approach + .0125 * hesitate + .020 * leave
	var roll := -.085 * approach + .041 * wait - .16 * leave
	var pressure := 0.
	for n in 3:
		var t: float = frame - ONSETS[n]
		var hold: float = HOLD[int(second)][n]
		var touch := smoothstep(-9., -2.5, t) * (1. - smoothstep(hold + 3., hold + 9., t))
		var push := smoothstep(-2.5, 0., t) * (1. - smoothstep(hold, hold + 3., t))
		var digit: int = DIGITS[n]
		var slot: int = SLOTS[n]
		var tip := tips[digit]
		var travel: float = (tip.z - Keys.PIVOTS[slot]) * tan(Keys.ANGLES[slot] * push)
		var depth: float = (tip.y + Keys.TOP - Keys.HEIGHTS[slot]) * touch + travel
		skin.set_blend_shape_value(digit, depth / TRAVEL)
		keys.press(slot, push)
		pressure += smoothstep(-4., 2., t) * (1. - smoothstep(hold - 3., hold + 3., t))
	skin.set_blend_shape_value(1, .58 * hesitate)
	skin.set_blend_shape_value(3, .13 * pressure)
	var pivot := tips[0].lerp(tips[2], smoothstep(44., 47., frame))
	pivot = pivot.lerp(tips[4], smoothstep(65., 68., frame))
	var axis := Vector3(pivot.x, 0., pivot.z)
	basis = Basis(Vector3.RIGHT, roll + (.070 if second else .063) * pressure)
	basis = Basis(Vector3.BACK, -.026 * pressure * signf(.134 - pivot.x)) * basis
	position = Vector3(drift, Keys.TOP + up, .055 * approach + .083 * leave) + axis - basis * axis
