extends RefCounted
## 观察镜头的两层步行空间。只读离线距离场，不参与演员运动或案件时间。
const EYE_HEIGHT := 1.60
const RADIUS := .22
const BODY_GAP := .46
const STEP := .035
const FOOT := -.76
const FIRST_RISE := -1.04
const STAIR_TOP := 2.889
const LANDING_SPLIT := 3.31
const DATA := "res://explore/clearance.bin"

var eye := Vector3.ZERO
var area := ""
var _stage
var _point := Vector2.ZERO
var _up := false
var _ground: Field
var _gallery: Field
var _snow: Field
var _bodies: Array[Vector2] = []
var _fallen: Array[Vector2] = [] # 每对端点是一条倒地演员的躯干中线。


class Field:
	var origin: Vector2
	var scale: int
	var width: int
	var depth: int
	var cells: PackedByteArray

	func _init(file: FileAccess):
		origin = Vector2(file.get_float(), file.get_float())
		scale = file.get_32()
		width = file.get_32()
		depth = file.get_32()
		cells = file.get_buffer(file.get_32()).decompress(width * depth, FileAccess.COMPRESSION_DEFLATE)
		assert(cells.size() == width * depth)

	func sample(p: Vector2) -> float:
		var q := (p - origin) * scale
		if q.x < 0. or q.y < 0. or q.x >= width - 1 or q.y >= depth - 1:
			return 0.
		var i := int(q.x) + width * int(q.y)
		var x := q.x - int(q.x)
		var a := lerpf(cells[i], cells[i + 1], x)
		var b := lerpf(cells[i + width], cells[i + width + 1], x)
		return lerpf(a, b, q.y - int(q.y)) * .01


func start(stage, desired: Vector3, room: String, poses: Dictionary = {}):
	_stage = stage
	_bodies.clear()
	_fallen.clear()
	if _ground == null:
		var file := FileAccess.open(DATA, FileAccess.READ)
		_ground = Field.new(file)
		_gallery = Field.new(file)
		_snow = Field.new(file)
		file.close()
	_up = room in ["landing", "salon"]
	var field := _gallery if _up else _ground
	var target := Vector2(desired.x, desired.z)
	# 从地图、菜单或放映返回时，门槛和主梯下半段都应精确恢复。
	# 同一 XZ 在桥下与桥上可同时有效，必须保留来时的区域，不能按眼高推断。
	var limits := Rect2(field.origin, Vector2(field.width - 1, field.depth - 1) / field.scale)
	if field.sample(target) < RADIUS or _region(target) != room:
		if room == "landing":
			limits = Rect2(-8.499, -5.885, 14.929, 5.125)
		elif room in stage.directory:
			limits = stage.directory[room].rect.grow(-RADIUS)
		target = target.clamp(limits.position, limits.end)
		target = _nearest(field, target, limits)
	_point = target
	_update_eye()
	# 新选地点时让开过路演员。续看和书签不传姿态，仍还原保存时的精确落点。
	if not poses.is_empty():
		neighbors(poses)
		if not _body_clear(_point):
			_point = _nearest(field, _point, limits, area)
			_update_eye()


func _region(p: Vector2) -> String:
	if _up:
		return "salon" if p.x < -8.499 else "landing"
	return _stage.locate(p.x, p.y)


func _nearest(field: Field, target: Vector2, limits: Rect2, stay_in := "") -> Vector2:
	# 从近到远试探。同一房间里优先落在目标附近的开敞地板上。
	if field.sample(target) >= RADIUS and _body_clear(target):
		return target
	# 近身避让最多平移 1.28 米，不跳出当前房间或附近人物的采样范围。
	for ring in range(1, 17 if stay_in else 130):
		var count := 7 * ring
		for i in count:
			var p := target + Vector2.from_angle(TAU * i / count) * (.08 * ring)
			if not limits.has_point(p) or field.sample(p) < RADIUS + .02:
				continue
			if not stay_in or (_region(p) == stay_in and _body_clear(p) and _clear_retreat(field, target, p)):
				return p
	if stay_in:
		return target
	return Vector2(-7.43, -4.95) if _up else Vector2.ZERO


func _clear_retreat(field: Field, start_at: Vector2, end_at: Vector2) -> bool:
	# 仅用于落地时避让。两端即使同属大厅，也可能隔着一件家具或一段栏杆。
	var steps := ceili(start_at.distance_to(end_at) / STEP)
	for i in range(1, steps):
		var p := start_at.lerp(end_at, float(i) / steps)
		if field.sample(p) < RADIUS or not _body_clear(p, true):
			return false
	return true


func neighbors(poses: Dictionary):
	_bodies.clear()
	_fallen.clear()
	if eye.y > 3.3:
		return
	for p in poses.values():
		var center := Vector2(p.x, p.z)
		if p.status == "out" or center.distance_squared_to(_point) > 7.84:
			continue
		if p.status == "dead":
			var axis := Vector2.DOWN.rotated(-p.yaw) * .51
			_fallen.append(center + axis)
			_fallen.append(center - axis)
		else:
			_bodies.append(center)


func _body_clear(p: Vector2, moving := false) -> bool:
	for center in _bodies:
		var d := p.distance_squared_to(center)
		if d < BODY_GAP * BODY_GAP - .000005 and (not moving or d < _point.distance_squared_to(center)):
			return false
	for i in range(0, _fallen.size(), 2):
		var a := _fallen[i]
		var b := _fallen[i + 1]
		var gap := p.distance_squared_to(Geometry2D.get_closest_point_to_segment(p, a, b))
		if gap < BODY_GAP * BODY_GAP - .000005:
			if not moving or gap < _point.distance_squared_to(Geometry2D.get_closest_point_to_segment(_point, a, b)):
				return false
	return true


func _slide_body(delta: Vector2, center: Vector2) -> Vector2:
	var away := _point - center
	if (away + delta).length_squared() >= BODY_GAP * BODY_GAP or away.dot(delta) >= 0.:
		return delta
	var normal := away.normalized()
	return delta.slide(normal) - normal * maxf(0., away.length() - BODY_GAP)


func _avoid(delta: Vector2) -> Vector2:
	# 演员不会回避相机。快进或定位到近身处时，始终允许参观者退开。
	for center in _bodies:
		delta = _slide_body(delta, center)
	for i in range(0, _fallen.size(), 2):
		delta = _slide_body(delta, Geometry2D.get_closest_point_to_segment(_point, _fallen[i], _fallen[i + 1]))
	return delta


func advance(dt: float, axes: Vector2, yaw: float, rapid: bool):
	if axes.is_zero_approx() or dt <= 0.:
		return
	var shift := axes.limit_length().rotated(-yaw) * (4.5 if rapid else 2.25) * dt
	var n := ceili(shift.length() / STEP)
	var step := shift / maxi(n, 1)
	for i in n:
		var before := _point
		_move(_avoid(step))
		if _point == before:
			break # 本帧余下子步的输入和障碍物完全相同。
	_update_eye()


func _upper_at(next: Vector2) -> bool:
	# 只有主梯脚的水平过渡带连接两张图。允许侧退到同高地面，不能从高处退穿栏杆。
	if next.x > 2.21 and next.x < 4.77 and next.y > FIRST_RISE:
		if next.y >= FOOT:
			return false
		if _gallery.sample(next) >= RADIUS:
			return true
		if _ground.sample(next) >= RADIUS:
			return false
	return _up


func _move(delta: Vector2):
	var next := _point + delta
	var upper := _upper_at(next)
	var field := _gallery if upper else _ground
	if field.sample(next) >= RADIUS:
		if not _step_to(next, upper):
			_approach(delta)
		return
	# 沿净距的等值线滑动。窄角和双面夹缝仍需验证最终位置。
	var dx := Vector2(.046, 0)
	var dz := Vector2(0, .046)
	var normal := Vector2(
		field.sample(next + dx) - field.sample(next - dx),
		field.sample(next + dz) - field.sample(next - dz)
	).normalized()
	if normal.is_zero_approx():
		_approach(delta)
		return
	var tangent := delta.slide(normal)
	# 先用尽法向余量，再沿切线继续，避免因帧率不同提前停在墙前。
	var remaining := maxf(0., field.sample(_point) - RADIUS)
	next = _point + tangent - normal * minf(remaining, maxf(-delta.dot(normal), 0.))
	var gap := field.sample(next)
	if gap < RADIUS:
		next += normal * minf(delta.length(), RADIUS - gap + .0005)
	if (next - _point).dot(delta) > 0.:
		upper = _upper_at(next)
		field = _gallery if upper else _ground
		if field.sample(next) >= RADIUS and _step_to(next, upper):
			return
	_approach(delta)


func _approach(delta: Vector2):
	# 滑移被第二个障碍挡住，沿原方向保留可走的一段。最大步长 35 mm，六次折半精度 < 0.55 mm。
	var low := 0.
	var high := 1.
	for i in 6:
		var mid := (low + high) * .5
		var p := _point + delta * mid
		var field := _gallery if _upper_at(p) else _ground
		if field.sample(p) >= RADIUS and _body_clear(p, true):
			low = mid
		else:
			high = mid
	if low > 0.:
		var end_at := _point + delta * low
		_step_to(end_at, _upper_at(end_at))


func _step_to(next: Vector2, upper: bool) -> bool:
	# 贴墙或绕第二个人的切向修正可能把相机挤回第一个人身上，按最终落点复核。
	if _body_clear(next, true):
		_up = upper
		_point = next
		return true
	return false


static func stair_height(z: float) -> float:
	# 以踏面中点为基准作连续坡面，飞行落地和步行使用同一高度。
	return STAIR_TOP * clampf((FIRST_RISE - z) / 3., 0., 1.)


static func flight_split(z: float, was_up: bool) -> float:
	# 梯脚靠来时楼层消除抖动。到达上端时与桥面使用同一判层高度。
	var entry := EYE_HEIGHT + (-.10 if was_up else .10)
	return lerpf(entry, LANDING_SPLIT, stair_height(z) / STAIR_TOP)


func _update_eye():
	var h := _snow.sample(_point)
	area = _region(_point)
	if _up:
		# 东侧旁廊与第十五级平台等高。
		# 主梯左下角与西侧高廊的横坐标有交叠，先判断是否仍在梯段内。
		var on_flight := _point.x >= 2.21 and _point.y > -4.04
		if _point.x < 2.397 and not on_flight:
			h = STAIR_TOP + .991 * clampf((2.397 - _point.x) / 1.584, 0., 1.)
		elif _point.x > 4.78:
			h = STAIR_TOP
		else:
			h = stair_height(_point.y)
	eye = Vector3(_point.x, h + EYE_HEIGHT, _point.y)
