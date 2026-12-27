extends RefCounted
## Kinematics for a private rehearsal, never a World Agent action.
const Layout = preload("layout.gd")
const Floor = preload("floor.gd")
const WALK := 1.45
const QUICK := 1.95
const TURN_RATE := 8.75

var floor = Floor.new()
var point: Vector2 = Layout.START
var yaw: float = PI / 2.0
var route := PackedVector2Array()
var _heading: float = PI / 2.0


func reset() -> void:
	point = Layout.START
	yaw = PI / 2.0
	_heading = yaw
	route.clear()


func navigate(goal: Vector2) -> void:
	route = floor.path(point, goal)


func face(at: Vector2) -> void:
	route.clear()
	if at.is_finite() and not point.is_equal_approx(at):
		_heading = atan2(at.x - point.x, at.y - point.y)


func aligned() -> bool:
	return absf(angle_difference(yaw, _heading)) < .001


## Pivot through the rear half of a turn before the first step. Spend just the
## required time, so crossing 90 degrees mid-frame does not lose a whole tick.
func _turn_first(direction: Vector2, available: float) -> float:
	_heading = atan2(direction.x, direction.y)
	var rear_arc := maxf(0.0, absf(angle_difference(yaw, _heading)) - PI / 2.0)
	var delay := minf(available, rear_arc / TURN_RATE)
	yaw = rotate_toward(yaw, _heading, TURN_RATE * delay)
	return available - delay


## Axes are screen-space (up = -Y), camera_yaw in radians. Return actual metres
## traversed along the route so a blocked input never advances the walk cycle.
func update(dt: float, axes: Vector2, camera_yaw: float, fast: bool = false) -> float:
	if dt <= 0.0 or not is_finite(dt) or not axes.is_finite() or not is_finite(camera_yaw):
		return 0.0
	var speed := QUICK if fast else WALK
	var remaining := dt
	var distance := 0.0
	if axes.length_squared() > 0.000001:
		route.clear()
		var direction := axes.limit_length(1.0).rotated(-camera_yaw)
		var target: Vector2 = floor.slide(point, direction * speed * dt)
		var actual := target - point
		# A desk or wall may redirect the intended motion onto a tangent.
		remaining = _turn_first(actual if actual.length() > .00001 else direction, dt)
		if remaining < dt:
			target = floor.slide(point, direction * speed * remaining)
			# 转身消耗一部分帧时间后，原本会擦到桌角的长步可能变成直行短步。
			# 按真正要迈出的方向复核，避免身体尚未转过来就倒滑。
			actual = target - point
			if actual.length_squared() > .0000000001:
				_heading = atan2(actual.x, actual.y)
				if absf(angle_difference(yaw, _heading)) > PI * .5 + .00001:
					target = point
		distance = point.distance_to(target)
		point = target
	else:
		var origin := point
		while not route.is_empty() and remaining > 0.0:
			var target := route[0]
			var span := point.distance_to(target)
			if span < 0.000001:
				route.remove_at(0)
				continue
			remaining = _turn_first(target - point, remaining)
			var duration := minf(span / speed, remaining)
			var next := point.move_toward(target, speed * duration)
			if distance > 0. and not floor.carry_segment(origin, next):
				# 低帧率下，同帧跨越好几个顶点会把弧线走成穿过家具的弦。
				# 在已经到达的安全拐点换向，下一帧再走剩余路段。
				break
			yaw = rotate_toward(yaw, _heading, TURN_RATE * duration)
			distance += point.distance_to(next)
			point = next
			remaining -= duration
			if point.distance_to(target) < 0.000001:
				route.remove_at(0)
	yaw = rotate_toward(yaw, _heading, TURN_RATE * remaining)
	return distance
