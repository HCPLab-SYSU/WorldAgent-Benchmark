extends RefCounted
## Continuous room-local movement on the estate's measured clearance field.
## The interaction graph and off-screen travel always belong to the kernel.
const Floor = preload("res://explore/promenade.gd")
const Venues = preload("venues.gd")
const CELL := .16
const RADIUS := .338
const GAP := .885
const EDGE := .345
# Rig-local X/Z after MODEL_SCALE. The three overlapping disks cover the
# carried case without closing a narrow passage on the detective's free side.
const CASE_X := -.285
const CASE_Z := [.005, .169, .333]
const CASE_RADIUS := .146
const STEP := .043
const INVALID := Vector2i(-1, -1)

var area := Rect2()
var room := ""
var stage
var ground: Floor.Field
var snow: Floor.Field
var props: Array[Vector3] = []
var people: Array[Vector3] = []
var _grid := AStarGrid2D.new()
var _points := PackedVector2Array()
var _occupied: Array[Vector2i] = []
var _cached_bodies: Array[Vector3] = []


func setup(estate):
	stage = estate
	var source := FileAccess.open(Floor.DATA, FileAccess.READ)
	ground = Floor.Field.new(source)
	Floor.Field.new(source)
	snow = Floor.Field.new(source)
	source.close()


func install(key: String, obstacles: Array) -> void:
	if room == key and props == obstacles:
		return
	room = key
	props.assign(obstacles)
	people.clear()
	area = stage.directory[Venues.ROOMS[key]].rect.grow(-EDGE)
	_grid.region = Rect2i(Vector2i.ZERO, Vector2i((area.size / CELL).ceil()))
	_grid.cell_size = Vector2.ONE * CELL
	_grid.offset = area.position + .5 * _grid.cell_size
	_grid.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_ONLY_IF_NO_OBSTACLES
	_grid.default_compute_heuristic = AStarGrid2D.HEURISTIC_OCTILE
	_grid.default_estimate_heuristic = AStarGrid2D.HEURISTIC_OCTILE
	_grid.update()
	_points.clear()
	for x in _grid.region.size.x:
		for y in _grid.region.size.y:
			var id := Vector2i(x, y)
			var p := _grid.get_point_position(id)
			var gap := space(p)
			var open := gap >= RADIUS + .012 and area.has_point(p)
			_grid.set_point_solid(id, not open)
			if open:
				_grid.set_point_weight_scale(id, 1. + .7 * (1. - smoothstep(RADIUS, .5, gap)))
				_points.append(p)
	_occupied.clear()
	_cached_bodies.clear()


func floor_y(p: Vector2) -> float:
	return snow.sample(p) if room in ["Y", "G"] else .018


func _estate_gap(p: Vector2) -> float:
	var gap := ground.sample(p)
	# The gallery is only available on the tour. Never put the detective
	# underneath a stair tread while the cutaway shows its upper face.
	if room == "H":
		var edge := (p - Vector2(3.48, -2.68)).abs() - Vector2(1.31, 1.82)
		gap = minf(gap, maxf(edge.x, edge.y))
	return gap


func space(p: Vector2) -> float:
	var gap := _estate_gap(p)
	for prop in props:
		gap = minf(gap, p.distance_to(Vector2(prop.x, prop.y)) - prop.z)
	return gap


func avoids(p: Vector2, extra := 0.) -> bool:
	for other in people:
		if p.distance_squared_to(Vector2(other.x, other.y)) < (other.z + extra) * (other.z + extra):
			return false
	return true


func clear(p: Vector2) -> bool:
	return area.has_point(p) and space(p) >= RADIUS and avoids(p)


func nearest(point: Vector2, extra := .0) -> Vector2:
	if clear(point) and avoids(point, extra):
		return point
	var result := Vector2.INF
	var best := INF
	for p in _points:
		var distance := p.distance_squared_to(point)
		if distance < best and avoids(p, extra):
			best = distance
			result = p
	if not result.is_finite() and extra > 0.:
		return nearest(point)
	return result


func extra_mark(center: Vector2, yaw: float) -> Vector2:
	var result := Vector2.INF
	var best := -INF
	var right := Vector2(cos(yaw), -sin(yaw))
	for p in _points:
		var spread := 2.05
		for other in people:
			var d := p - Vector2(other.x, other.y)
			if d.length_squared() < pow(maxf(.87, other.z + .16), 2.):
				spread = -1.
				break
			spread = minf(spread, sqrt(pow(d.dot(right), 2.) + .19 * pow(d.cross(right), 2.)))
		if spread <= .01:
			continue
		var score := spread - .236 * p.distance_to(center) + .20 * minf(1., space(p))
		if score > best:
			best = score
			result = p
	return result if result.is_finite() else nearest(center)


# Both endpoints can be clear when a short chord clips a rounded edge.
# Allow an actor displaced by a scene change to step out of an overlap.
func _clips(a: Vector2, b: Vector2, body: Vector3, margin: float) -> bool:
	var center := Vector2(body.x, body.y)
	var radius := body.z + margin
	var distance := a.distance_squared_to(center)
	if distance < radius * radius:
		return (a - center).dot(b - a) < 0.
	var foot := Geometry2D.get_closest_point_to_segment(center, a, b)
	return foot.distance_squared_to(center) < radius * radius


func _line(a: Vector2, b: Vector2) -> bool:
	if not area.has_point(b):
		return false
	var gap := _estate_gap(b)
	if gap < RADIUS:
		return false
	var length := a.distance_to(b)
	for other in people:
		var dist := b.distance_squared_to(Vector2(other.x, other.y))
		if dist > (other.z + length) * (other.z + length):
			continue
		if dist < other.z * other.z or _clips(a, b, other, 0.):
			return false
	for prop in props:
		var radius := prop.z + RADIUS
		var dist := b.distance_squared_to(Vector2(prop.x, prop.y))
		if dist > (radius + length) * (radius + length):
			continue
		if dist < radius * radius or _clips(a, b, prop, RADIUS):
			return false
	# The baked 4 cm lattice changes by at most 5 cm per axis between
	# adjacent cells (including rounding). Skip interior samples only when
	# even a 2:1 slope could not bring this entire stride into contact.
	if gap >= RADIUS + 2. * length:
		return true
	# Only the measured estate field and the stair exclusion need sampling.
	var n := maxi(2, ceili(length / (STEP * .5)))
	for k in range(1, n):
		var point := a.lerp(b, float(k) / n)
		if _estate_gap(point) < RADIUS:
			return false
	return true


func _update_people() -> void:
	if _cached_bodies == people:
		return
	# Only restore points we changed. Static furnishings remain solid.
	for id in _occupied:
		_grid.set_point_solid(id, false)
	_occupied.clear()
	_cached_bodies.assign(people)
	for body in people:
		var center := Vector2(body.x, body.y)
		var radius := body.z + .015
		var low := Vector2i(((center - _grid.offset - Vector2.ONE * radius) / CELL).ceil()).max(Vector2i.ZERO)
		var high := Vector2i(((center - _grid.offset + Vector2.ONE * radius) / CELL).floor()).min(_grid.region.end - Vector2i.ONE)
		for x in range(low.x, high.x + 1):
			for y in range(low.y, high.y + 1):
				var id := Vector2i(x, y)
				if not _grid.is_point_solid(id) and center.distance_squared_to(_grid.get_point_position(id)) < radius * radius:
					_grid.set_point_solid(id, true)
					_occupied.append(id)


func _point_id(p: Vector2) -> Vector2i:
	var result := INVALID
	var best := INF
	var base := Vector2i(((p - _grid.offset) / CELL).round())
	for x in range(base.x - 2, base.x + 3):
		for y in range(base.y - 2, base.y + 3):
			var id := Vector2i(x, y)
			if not _grid.region.has_point(id) or _grid.is_point_solid(id):
				continue
			var pos := _grid.get_point_position(id)
			var dist := p.distance_squared_to(pos)
			if dist < best and _line(p, pos):
				best = dist
				result = id
	return result


func path(a: Vector2, target: Vector2) -> PackedVector2Array:
	var result := PackedVector2Array()
	if not a.is_finite() or not target.is_finite() or not clear(target):
		return result
	if _line(a, target):
		if a.distance_to(target) >= .025:
			result.append(target)
		return result
	_update_people()
	var start := _point_id(a)
	var finish := _point_id(target)
	if start == INVALID or finish == INVALID:
		return result
	var trail := _grid.get_point_path(start, finish)
	if trail.is_empty():
		return result
	# Keep the final grid point. Replacing it can cut the penultimate
	# corner even when the short connector itself is clear.
	trail.append(target)
	# Pull the path taut. Never cut a corner or interpolate across a desk.
	var cursor := a
	var first := 0
	while first < trail.size():
		var end := trail.size() - 1
		while end >= first and not _line(cursor, trail[end]):
			end -= 1
		if end < first:
			return PackedVector2Array()
		if not cursor.is_equal_approx(trail[end]):
			result.append(trail[end])
			cursor = trail[end]
		first = end + 1
	return result


func approach(a: Vector2, b: Vector2, radius: float, camera_yaw: float) -> Vector2:
	if not b.is_finite():
		return a
	if absf(a.distance_to(b) - radius) < .39 and clear(a):
		return a
	var result := Vector2.INF
	var best := INF
	# Prefer a profile conversation with some separation in screen space.
	var normal := Venues.axis(camera_yaw)
	for p in _points:
		var d := p.distance_to(b)
		if d < radius * .80 or d > radius + .65:
			continue
		if not avoids(p, .075):
			continue
		var angle := absf(normal.dot(p.direction_to(b)))
		var score := p.distance_to(a) * .29 + absf(d - radius) + .58 * angle
		if score < best:
			best = score
			result = p
	return result if result.is_finite() else nearest(b)


func _normal(point: Vector2) -> Vector2:
	if not area.has_point(point):
		return (point.clamp(area.position, area.end) - point).normalized()
	var u := Vector2(STEP, .0)
	var v := Vector2(.0, STEP)
	return Vector2(space(point + u) - space(point - u), space(point + v) - space(point - v)).normalized()


# Return a contact point, not a world-space offset. The case may overhang
# an open threshold, so only physical walls, stairs and props count here.
func case_hit(point: Vector2, yaw: float) -> Vector2:
	var front := Venues.axis(yaw)
	var base := point + Vector2(front.y, -front.x) * CASE_X
	for z: float in CASE_Z:
		var probe := base + front * z
		if space(probe) < CASE_RADIUS:
			return probe
	return Vector2.INF


func case_gap(point: Vector2, yaw: float) -> float:
	var front := Venues.axis(yaw)
	var base := point + Vector2(front.y, -front.x) * CASE_X
	var gap := INF
	for z: float in CASE_Z:
		gap = minf(gap, space(base + front * z))
	return gap


func turn_contact(point: Vector2, yaw: float, turn: float) -> Vector2:
	# Limit the outer probe's arc to less than one 4 cm field cell.
	var count := maxi(1, ceili(absf(turn) * .45 / .032))
	for i in range(1, count + 1):
		var contact := case_hit(point, yaw + turn * float(i) / count)
		if contact.is_finite():
			return contact
	return Vector2.INF


func open_facing(point: Vector2, yaw: float) -> float:
	if not case_hit(point, yaw).is_finite():
		return yaw
	for i in range(1, 13):
		for signum in [-1., 1.]:
			var facing: float = yaw + signum * i * PI / 12.
			if not case_hit(point, facing).is_finite():
				return facing
	return yaw


func slide(from: Vector2, delta: Vector2, yaw := INF) -> Vector2:
	if delta.is_zero_approx():
		return from
	var n := maxi(1, ceili(delta.length() / STEP))
	var p := from
	var step := delta / n
	for i in n:
		var q := step
		for other in people:
			var away := p - Vector2(other.x, other.y)
			if away.length_squared() > (other.z + STEP) * (other.z + STEP):
				continue
			if away.dot(q) < 0. and _clips(p, p + q, other, 0.):
				q = q.slide(away.normalized())
		var target := p + q
		var contact := case_hit(target, yaw) if is_finite(yaw) else Vector2.INF
		if not contact.is_finite() and _line(p, target):
			p = target
			continue
		# Signed clearance gradient makes the movement glide along furniture.
		var normal := _normal(contact if contact.is_finite() else target)
		if normal.is_zero_approx():
			break
		var along := q.slide(normal)
		if along.is_zero_approx() or not _line(p, p + along):
			break
		if is_finite(yaw) and case_hit(p + along, yaw).is_finite():
			break
		p += along
	return p
