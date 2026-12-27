extends RefCounted
## 沿首层和二层的实测净距场找一条固定的取景方向。只在换镜时选择，
## 镜内不因演员摇头、台词节拍或跳播顺序而改换一侧。
const Promenade = preload("res://explore/promenade.gd")
var _floors := []
var bounds := Rect2()
var _key := []
var _offset := Vector3.ZERO


func _init() -> void:
	var file := FileAccess.open(Promenade.DATA, FileAccess.READ)
	_floors = [Promenade.Field.new(file), Promenade.Field.new(file)]
	file.close()


func _space(field, p: Vector3, ray: Vector3) -> float:
	var steps := ceili(ray.length() / .095)
	var clearance := 1.
	for i in range(1, steps + 1):
		var at := p + ray * (float(i) / steps)
		clearance = minf(clearance, field.sample(Vector2(at.x, at.z)))
		if clearance < .02:
			break
	return clearance


func _separation(p: Vector3, ray: Vector3, other: Vector3) -> float:
	var delta := (other - p) * Vector3(1., 0., 1.)
	return delta.distance_to(ray.limit_length(clampf(delta.dot(ray.normalized()), 0., ray.length())))


func select(setup: Dictionary, cue: Dictionary, count: int, normal: Vector3, angle: float, distance: float) -> Vector3:
	var slots: Array = setup.slots
	var idx: int = cue.focus
	var moving: bool = cue.shot == "follow"
	var gap_min := .58 if cue.shot in ["hands", "grip"] else .44
	if cue.shot == "over":
		gap_min = .375
	var key := [slots, idx, cue.dead, count, normal, angle, distance, moving, gap_min, bounds]
	if key == _key:
		return _offset
	_key = key
	_offset = normal * .75
	var best := INF
	var field = _floors[int(setup.room == "salon")]
	var stops := [slots[idx]]
	if moving:
		for i in 8:
			stops.append(setup.marks[idx].lerp(slots[idx], i * .125))
	# 优先保留焦段。局促房间先收轨，不越过人物轴。
	for delta in [0., -10., 10., -22., 22., -35., 35., -52., 52., -72., 72., -94., 94.]:
		var degrees := clampf(angle + delta, -78., 78.)
		var axis := normal.rotated(Vector3.UP, deg_to_rad(degrees))
		for scale in [1., .82, .64, .48]:
			var ray: Vector3 = axis * distance * scale
			var cost: float = absf(degrees - angle) + 44. * (1. - scale)
			if cost >= best:
				continue
			var penalty := 0.
			for stop in stops:
				# 距离场允许穿过门洞。电影机位另留门扇、窗套和近裁剪面的余量。
				var eye: Vector3 = stop + ray
				if bounds.has_area() and not bounds.has_point(Vector2(eye.x, eye.z)):
					penalty = INF
					break
				for i in count:
					if i != idx and i != cue.dead:
						var gap := _separation(stop, ray, slots[i])
						penalty = maxf(penalty, 1200. * (gap_min - gap))
				if cost + penalty >= best:
					break
				var margin := _space(field, stop, ray)
				penalty = maxf(penalty, 2000. * (.115 - margin))
			cost += penalty
			if cost < best:
				best = cost
				_offset = ray
				if cost == 0.:
					return _offset
	return _offset
