extends RefCounted
## Collision and click-to-walk for the salon only. All positions are local XZ.
## The same tangent polygons drive slides, line of sight, and path endpoints.

const Layout = preload("layout.gd")
const EPS := 0.000004
const PAD := 0.000025
const SIDES := 32


class Face:
	var a: Vector2
	var b: Vector2
	var normal: Vector2
	var c: float
	var bounds: Rect2
	var owner: int
	var split: PackedVector2Array

	func _init(start: Vector2, end: Vector2, id: int) -> void:
		a = start
		b = end
		normal = (b - a).orthogonal().normalized()
		c = normal.dot(a)
		bounds = Rect2(a, b - a).abs()
		owner = id
		split = PackedVector2Array([a, b])

	func compare(p: Vector2, q: Vector2) -> bool:
		return p.distance_squared_to(a) < q.distance_squared_to(a)


class Hull:
	var bounds: Rect2
	var normals := PackedVector2Array()
	var offsets := PackedFloat64Array()


var _room: Rect2 = Layout.ROOM.grow(-Layout.RADIUS)
var _walls: Array[Face] = []
var _solids: Array[Hull] = []
var _faces: Array[Face] = []
var _graph := AStar2D.new()
var _limits: Array[PackedVector2Array] = []
var _contacts: Array[PackedVector2Array] = []


# A shortest path bends only at a vertex whose neighbours lie on the
# same side of the line of travel. This keeps edges along either face.
func _can_turn(index: int, d: Vector2) -> bool:
	var sides := _contacts[index - 2]
	if sides.size() != 2:
		return true
	var a := d.cross(sides[0])
	var b := d.cross(sides[1])
	return a * b >= 0. or absf(a) < EPS or absf(b) < EPS


func _init() -> void:
	var corners := [
		_room.position,
		Vector2(_room.position.x, _room.end.y),
		_room.end,
		Vector2(_room.end.x, _room.position.y)
	]
	for k in 4:
		_walls.append(Face.new(corners[k], corners[(k + 1) % 4], -1))
	_faces.append_array(_walls)
	for b in Layout.BOXES:
		_add_hull(Vector2(b[0], b[1]), Vector2(b[2], b[3]) * 0.5, b[4], 0.0)
	for d in Layout.ROUND:
		_add_hull(Vector2(d[0], d[1]), Vector2.ZERO, 0.0, d[2])
	for z in Layout.TIEBACKS:
		_add_hull(Vector2(-5.207, z), Vector2(0.3005, 0.7205), 0.0, 0.0)
		_add_hull(Vector2(-4.804, z), Vector2(0.0985, 0.304), 0.0, 0.0)


func _add_hull(center: Vector2, half: Vector2, yaw: float, radius: float) -> void:
	# The polygon circumscribes the inflated outline, even around rounded corners.
	var reach := (Layout.RADIUS + radius) / cos(PI / SIDES)
	var pts := PackedVector2Array()
	for k in SIDES:
		var d := Vector2.from_angle((k + 0.5) * TAU / SIDES)
		pts.append(center + (d * reach + half * d.sign()).rotated(-yaw))
	var h := Hull.new()
	h.bounds = Rect2(pts[0], Vector2.ZERO)
	for k in SIDES:
		var e := Face.new(pts[k], pts[(k + 1) % SIDES], _solids.size())
		h.normals.append(e.normal)
		h.offsets.append(e.c)
		h.bounds = h.bounds.expand(e.a)
		_faces.append(e)
	_solids.append(h)


func floor_height(p: Vector2) -> float:
	# Smooth an 18 mm carpet lip over a foot length.
	var margin := Layout.RUG.size * 0.5 - (p - Layout.RUG.get_center()).abs()
	return lerpf(Layout.WOOD_Y, Layout.RUG_Y, smoothstep(-0.12, 0.12, minf(margin.x, margin.y)))


func free_at(p: Vector2) -> bool:
	if not p.is_finite() or not _room.grow(EPS).has_point(p):
		return false
	for h in _solids:
		if not h.bounds.has_point(p):
			continue
		var outside := false
		for i in SIDES:
			if h.normals[i].dot(p) >= h.offsets[i] - EPS:
				outside = true
				break
		if not outside:
			return false
	return true


# First crossing, returned as (normal.x, normal.z, fraction travelled).
# Tangencies on an obstacle edge are allowed. The origin must be free.
func _sweep(a: Vector2, b: Vector2, reserve := 0.) -> Vector3:
	var hit := Vector3(0.0, 0.0, 1.0)
	for f in _walls:
		var end := f.normal.dot(b) - f.c
		if end < -EPS:
			var start := maxf(0.0, f.normal.dot(a) - f.c)
			var time := start / (start - end)
			if time < hit.z:
				hit = Vector3(f.normal.x, f.normal.y, time)
	var bounds := Rect2(a, b - a).abs()
	for h in _solids:
		if not h.bounds.intersects(bounds, true):
			continue
		var enter := -1.0
		var leave := 1.0
		var normal := Vector2.ZERO
		for i in SIDES:
			var n := h.normals[i]
			var offset := h.offsets[i] - reserve
			var u := n.dot(a) - offset
			var v := n.dot(b) - offset
			if u >= -EPS:
				if v >= -EPS:
					leave = -2.0
					break
				var time := maxf(0.0, u) / (u - v)
				if time > enter:
					enter = time
					normal = n
			elif v >= -EPS:
				leave = minf(leave, u / (u - v))
			if enter >= leave or enter >= hit.z:
				break
		if enter >= 0.0 and enter < hit.z and leave > enter + EPS:
			hit = Vector3(normal.x, normal.y, enter)
	return hit


func segment(a: Vector2, b: Vector2) -> bool:
	return free_at(a) and free_at(b) and _sweep(a, b).z >= 1.0


# 仅供同一帧跨过多个已通过 segment 的导航路段时检查。两帧之间整圈
# 都可容纳提箱，因此转身方向与摆臂相位不会改变这条连线的安全性。
func carry_segment(a: Vector2, b: Vector2) -> bool:
	return _sweep(a, b, Layout.RADIUS - Layout.SWEPT_RADIUS).z >= 1.


func slide(p: Vector2, delta: Vector2) -> Vector2:
	if not free_at(p) or not delta.is_finite():
		return p
	var origin := p
	for i in 5:
		var length := delta.length()
		if length < EPS:
			break
		var destination := p + delta
		var hit := _sweep(p, destination)
		if hit.z >= 1.0:
			if free_at(destination) and (i == 0 or segment(origin, destination)):
				p = destination
			break
		var q := p + delta * maxf(0., hit.z - PAD / length)
		if not free_at(q) or (i > 0 and not segment(origin, q)):
			break
		p = q
		delta = delta.slide(Vector2(hit.x, hit.y)) * (1.0 - hit.z)
	return p


func _node(p: Vector2, known: Dictionary) -> int:
	var key := Vector2i((p * 100000).round())
	if key not in known:
		# 0 and 1 are reserved for the two temporary endpoints.
		var i := known.size() + 2
		_graph.add_point(i, p)
		_contacts.append(PackedVector2Array())
		known[key] = i
	return known[key]


func _build_graph() -> void:
	# Split intersections so an object hidden partly by another can still
	# receive clicks along the remaining exposed portions of its perimeter.
	_faces.sort_custom(func(a: Face, b: Face): return a.bounds.position.x < b.bounds.position.x)
	var known := {}
	for i in _faces.size():
		var f := _faces[i]
		for j in range(i + 1, _faces.size()):
			var g := _faces[j]
			if g.bounds.position.x > f.bounds.end.x:
				break
			if f.owner == g.owner or not f.bounds.intersects(g.bounds, true):
				continue
			var q = Geometry2D.segment_intersects_segment(f.a, f.b, g.a, g.b)
			if q is Vector2:
				f.split.append(q)
				g.split.append(q)
		if f.split.size() > 2:
			var ordered := Array(f.split)
			ordered.sort_custom(f.compare)
			f.split = PackedVector2Array(ordered)
		for k in range(1, f.split.size()):
			var a := f.split[k - 1]
			var b := f.split[k]
			if a.distance_to(b) > PAD and segment(a, b):
				_limits.append(PackedVector2Array([a, b]))
				_contacts[_node(a, known) - 2].append(b - a)
				_contacts[_node(b, known) - 2].append(a - b)
	for i in range(2, known.size() + 2):
		var a := _graph.get_point_position(i)
		for j in range(2, i):
			var b := _graph.get_point_position(j)
			if _can_turn(i, b - a) and _can_turn(j, a - b) and _sweep(a, b).z >= 1.0:
				_graph.connect_points(i, j)
	_faces.clear()


func _connect(id: int, p: Vector2, count: int) -> void:
	_graph.add_point(id, p)
	for i in range(2, count + 2):
		var q := _graph.get_point_position(i)
		if _can_turn(i, p - q) and _sweep(p, q).z >= 1.0:
			_graph.connect_points(id, i)


## Excludes the origin. The endpoint may differ from a click inside a fixture.
func path(origin: Vector2, to: Vector2) -> PackedVector2Array:
	if not free_at(origin) or not to.is_finite() or origin.distance_to(to) < EPS:
		return PackedVector2Array()
	if segment(origin, to):
		return PackedVector2Array([to])
	if _limits.is_empty():
		_build_graph()
	var target := to
	if not free_at(to):
		var best := INF
		for e in _limits:
			var q := Geometry2D.get_closest_point_to_segment(to, e[0], e[1])
			var dist := to.distance_squared_to(q)
			if (
				dist < best - EPS
				or (
					absf(best - dist) < EPS
					and origin.distance_squared_to(q) < origin.distance_squared_to(target)
				)
			):
				if free_at(q):
					best = dist
					target = q
	if origin.distance_to(target) < EPS:
		return PackedVector2Array()
	if segment(origin, target):
		return PackedVector2Array([target])
	var count := _graph.get_point_count()
	_connect(0, origin, count)
	_connect(1, target, count)
	var chain := _graph.get_point_path(0, 1)
	_graph.remove_point(0)
	_graph.remove_point(1)
	var way := PackedVector2Array()
	var i := 0
	while i < chain.size() - 1:
		var j := chain.size() - 1
		while j > i + 1 and not segment(chain[i], chain[j]):
			j -= 1
		if chain[i].distance_to(chain[j]) > EPS:
			way.append(chain[j])
		i = j
	return way
