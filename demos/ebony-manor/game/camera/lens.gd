extends RefCounted
## A camera operator moves independently from the recorded time.
const LensBook = preload("res://camera/marks.gd")
const Level = preload("res://manor/estate.gd")
const Promenade = preload("res://explore/promenade.gd")
const Snapshot = preload("res://camera/snapshot.gd")
const OUT = ["estates", "gate", "garden", "courtyard"]
const UPPER = ["salon", "landing"]
# 与双层地图的回廊框一致。俯视镜头可把焦点放在挑空处，无需站在踏面上。
const LANDING := Rect2(-8.499, -5.885, 14.929, 5.125)
var lens := Camera3D.new()
var stage
var room := "hall"
var mode := "explore"
var anchor := Vector3.ZERO
var yaw := 0.
var tilt := 0.
var span := 5.9
var radius := 0.
var subject := ""
var close := false
var eyes := false
var prop := ""
var context := false
var _eye := Vector3.ZERO
var _glass := CameraAttributesPractical.new()
var _walk_focal := Vector3.ZERO
var _walk_views := {}
var _head_turn := Vector2.ZERO
var _follow := {}
var _before_flight := {}


func _init(parent, level):
	stage = level
	parent.add_child(lens)
	lens.current = true
	lens.far = 540.
	lens.near = .056
	_glass.dof_blur_amount = .044
	lens.attributes = _glass
	preset("hall")


func place(id: String, point: Vector3, angle: float, elev: float, zoom: float, range_m := 0.):
	room = id
	anchor = point
	yaw = deg_to_rad(angle)
	tilt = deg_to_rad(elev)
	span = zoom
	radius = range_m
	context = false


func preset(id: String):
	_clear_tracking()
	mode = "explore"
	prop = ""
	_room_view(id)


func _clear_tracking():
	_before_flight = {}
	_follow = {}
	_head_turn = Vector2.ZERO
	_eye = Vector3.ZERO
	subject = ""
	close = false
	eyes = false


func _room_view(id: String):
	var entry = LensBook.ROOMS.get(id)
	if entry:
		place(id, Vector3(entry[0], entry[1], entry[2]), entry[3], entry[4], entry[5], entry[6])
	elif stage.directory.has(id):
		place(id, stage.directory[id].center, 39., 31., 5.85)
	else:
		place("hall", Vector3(0, 1.04, -.53), 39., 31., 6.42)
	if id in ["east", "west", "rear", "vestibule", "corridor"]:
		context = true


func orbit_prop(slug: String):
	if not stage.props.has(slug):
		return
	var item = stage.props[slug]
	var e = LensBook.ITEMS[slug]
	preset(e[1])
	prop = slug
	place(e[1], item.global_position + Vector3.UP * e[2], rad_to_deg(item.rotation.y) + e[3], e[4], e[5])


func track(id: String, frame: Dictionary, angle: float, elev: float, zoom: float):
	var pose: Dictionary = frame.poses[id]
	var at := Vector3(pose.x, .88, pose.z)
	if pose.status == "dead":
		at.y = .348
	elif close:
		# 从脸部特写退到半身时，给手势和随身道具留出画面。
		at.y = LensBook.CHINS.get(id, 1.51) - clampf((zoom - .84) * .32, 0., .235)
	var site: String = stage.locate(at.x, at.z)
	if eyes and pose.status not in ["dead", "out"]:
		at.y = LensBook.CHINS.get(id, 1.51) + .092
		place(site, at, rad_to_deg(pose.yaw) + 180. + _head_turn.x, 4. + _head_turn.y, 75., .01)
		context = true
		return
	place(site, at, angle, elev, zoom)
	context = true


func follow(id: String, frame: Dictionary, framed: bool = false):
	if not frame.poses.has(id):
		return
	_clear_tracking()
	mode = "follow"
	subject = id
	prop = ""
	var angle: float = {"gardener": 136., "doctor": 57.}.get(id, 38.)
	# 保存独立的方位、俯角和画幅。随身视角只覆盖显示，不改动原来的构图。
	_follow = {
		"normal": Vector3(deg_to_rad(angle), deg_to_rad(29.), 4.27),
		"portrait": Vector3.ZERO,
		"close": framed,
		"eyes": false,
		"inactive": ""
	}
	update_follow(frame)


func update_follow(frame: Dictionary):
	if mode != "follow":
		return
	var pose: Dictionary = frame.poses[subject]
	var inactive: String = pose.status if pose.status in ["dead", "out"] else ""
	eyes = _follow.eyes and inactive == ""
	close = _follow.close and not eyes and inactive == ""
	# 离场后没有可拍的人物。保留跟随目标，倒放恢复时使用新时刻的位置。
	if inactive == "out" and _follow.inactive != "out":
		_room_view("estates")
	_follow.inactive = inactive
	if inactive == "out":
		return
	if close and _follow.portrait == Vector3.ZERO:
		_follow.portrait = Vector3(pose.yaw + deg_to_rad(13.), deg_to_rad(11.), 1.19)
	var view: Vector3 = _follow.portrait if close else _follow.normal
	if inactive == "dead":
		view.z = maxf(2.5, view.z)
	track(subject, frame, rad_to_deg(view.x), rad_to_deg(view.y), view.z)


func switch_eyes(frame: Dictionary):
	if mode != "follow" or frame.poses[subject].status in ["dead", "out"]:
		return
	_follow.eyes = not _follow.eyes
	update_follow(frame)


func switch_framing(frame: Dictionary):
	if mode != "follow" or frame.poses[subject].status in ["dead", "out"]:
		return
	_follow.close = _follow.eyes or not _follow.close
	_follow.eyes = false
	update_follow(frame)


func detach():
	if mode not in ["film", "follow"]:
		return
	if eyes:
		var view: Vector3 = _follow.portrait if _follow.close else _follow.normal
		anchor.y = LensBook.CHINS.get(subject, 1.51) if _follow.close else .88
		yaw = view.x
		tilt = view.y
		span = view.z
		radius = 0.
	if radius > 0. and room not in OUT:
		span = maxf(1.14, 2. * radius * tan(deg_to_rad(span) * .5))
		radius = 0.
	_clear_tracking()
	mode = "explore"


func begin_flight():
	if mode == "fly":
		if not restore(_before_flight):
			preset(room)
		return
	var previous := remember()
	if room == "all":
		_room_view("hall")
	var offset: float = 3.88 if room in UPPER else 0.
	var distance: float = clampf(span * .42, 1.15, 3.15)
	_eye = anchor + Vector3(sin(yaw), 0, cos(yaw)) * distance
	_eye.y = offset + 1.62
	if room in OUT and radius > 0. and not eyes:
		_eye = anchor + Vector3.BACK.rotated(Vector3.RIGHT, -tilt).rotated(Vector3.UP, yaw) * radius
		if room == "gate":
			_eye = Vector3(-.93, 1.69, 17.622)
			yaw = -.095
		elif room == "courtyard":
			_eye = Vector3(-3.63, 1.73, -14.25)
			yaw = deg_to_rad(-155.)
		elif room == "garden":
			_eye = Vector3(2.78, 1.702, 21.52)
			yaw = deg_to_rad(12.)
	elif room == "landing":
		_eye = Vector3(1.835, 5.372, -4.94)
		yaw = deg_to_rad(88.)
	if eyes:
		# 转为飞行后演员重新可见，起点要越过自己的头部。
		_eye = anchor - Vector3(sin(yaw), 0., cos(yaw)) * .34
	if room in stage.directory and room not in OUT and not eyes:
		var rect: Rect2 = stage.directory[room].rect.grow(-.386)
		_eye.x = clampf(_eye.x, rect.position.x, rect.end.x)
		_eye.z = clampf(_eye.z, rect.position.y, rect.end.y)
	if not eyes:
		tilt = deg_to_rad(-3. if room in ["gate", "courtyard", "garden"] else (3. if room == "landing" else 9.))
	_before_flight = previous
	_follow = {}
	_head_turn = Vector2.ZERO
	prop = ""
	subject = ""
	eyes = false
	close = false
	mode = "fly"
	radius = .01
	span = 69.
	context = true
	_fly()


func walk_eye(point: Vector3, area: String):
	if mode != "fly":
		begin_flight()
	# 漫游器已经处理了楼层与门槛。逐帧只同步位置，保留转头和变焦。
	_eye = point
	anchor = point
	room = area


func _above_landing(at: Vector2, was_up: bool) -> bool:
	if at.x >= 2.21 and at.x < 4.77 and at.y > -4.04 and at.y < Promenade.FOOT:
		return _eye.y > Promenade.flight_split(at.y, was_up)
	if _eye.y <= Promenade.LANDING_SPLIT:
		return false
	return (
		(at.x > -8.7 and at.x < 4.92 and absf(at.y + 4.91) < 1.6)
		or (at.x > -8.7 and at.x < -6.26 and at.y > -5.93 and at.y < -1.53)
		or (at.x >= 4.76 and at.x < 6.43 and at.y > -5.885 and at.y < (-.835 if at.x < 6.114 else -1.361))
	)


func _fly():
	_eye = _eye.clamp(Vector3(-69., .22, -67.), Vector3(77., 67., 85.))
	anchor = _eye
	var at := Vector2(_eye.x, _eye.z)
	var was_up := room in UPPER
	room = stage.locate(_eye.x, _eye.z)
	# 会客室比大厅高。越过各自的天花后启用完整外景，下降时再按踏面选层。
	var salon_top: float = Level.WALK_PLANE.y + stage.directory.salon.h + .123
	if _eye.y > 3.91 and _eye.y <= salon_top and stage.directory.salon.rect.has_point(at):
		room = "salon"
	elif _eye.y > 6.52:
		room = "estates"
	elif _above_landing(at, was_up):
		room = "landing"
	elif room in stage.directory and _eye.y > stage.directory[room].h + .123:
		room = "estates" if _eye.y > 5.52 or room not in OUT else room


func walk():
	preset("salon")
	mode = "walk"
	_walk_views.clear()
	_walk_focal = anchor


func walking_close() -> bool:
	return mode == "walk" and close and radius == 0.


func in_front_of_cut(actor: Node3D, carrying: bool) -> bool:
	# 近机位沿头顶、肩和托盘逐层检查。挡在镜头前时整个人退到剖切面外。
	var axis := lens.global_basis.z
	var horizontal := Vector2(axis.x, axis.z).length()
	var depth := axis.dot(lens.global_position - actor.global_position)
	var crown := 1.89 * axis.y + .15 * horizontal
	var shoulders := 1.52 * axis.y + .305 * horizontal
	var hem := .44 * axis.y + .427 * horizontal
	var limit := maxf(crown, maxf(shoulders, hem))
	if carrying:
		limit = maxf(limit, axis.dot(actor.global_basis * Vector3(-.2, 1.28, .392)) + .36 * horizontal)
	return depth > lens.near + limit


func switch_walk_view(p: Vector2):
	if mode != "walk" or radius > 0.:
		return
	_walk_views[close] = Vector3(yaw, tilt, span)
	close = not close
	var framing: Vector3 = _walk_views.get(close, Vector3(yaw, deg_to_rad(11.5), 2.44))
	yaw = framing.x
	tilt = framing.y
	span = framing.z
	_walk_focal = _walk_target(p)
	anchor = _walk_focal


func look(target: Vector3, angle: float, p: float, fov: float, distance: float):
	place("salon", target, angle, p, fov, distance)


func _walk_target(p: Vector2) -> Vector3:
	if close:
		# 放大时抬高注视点，退到全身时给脚尖和提箱下缘留出空间。
		var h := lerpf(1.53, .976, smoothstep(.93, 2.27, span))
		return Level.WALK_PLANE + Vector3(p.x, h, p.y)
	var point = Level.WALK_PLANE + Vector3(p.x, 1.04, p.y)
	var center = Level.WALK_PLANE + Vector3(-.27, 1., -.461)
	var amt = clampf((span - 1.5) * .108, 0., .6) * smoothstep(3.38, .12, point.distance_to(center))
	if p.distance_to(Vector2(-.136, .697)) < .01 and span >= 5.:
		return center
	return point.lerp(center, amt)


func stroll(p: Vector2, dt: float):
	var damping := 14. if close else 6.35
	_walk_focal = _walk_focal.lerp(_walk_target(p), 1. - exp(-damping * dt))
	anchor = _walk_focal


func rotate(delta: Vector2):
	if eyes:
		_head_turn.x = clampf(_head_turn.x - delta.x * .19, -127., 127.)
		_head_turn.y = clampf(_head_turn.y + delta.y * .18, -66., 64.)
		return
	var fly = mode == "fly"
	yaw = wrapf(yaw - delta.x * .0053, -PI, PI)
	tilt = clampf(
		tilt + delta.y * (.0045 if fly else -.0045), deg_to_rad(-84. if fly else 3.4), deg_to_rad(84.)
	)
	_store_framing()


func _store_framing():
	if mode == "follow" and not eyes and _follow.inactive != "out":
		_follow["portrait" if close else "normal"] = Vector3(yaw, tilt, span)


func zoom(step: float):
	if eyes:
		return
	if mode == "fly":
		span = clampf(span * exp(step * .071), 24., 87.)
	elif walking_close():
		span = clampf(span * exp(step * .105), .83, 3.6)
	elif radius > 0.:
		radius = clampf(radius * exp(step * .111), 4., 119.)
	else:
		var min_zoom = .29 if mode != "walk" else 1.51
		if mode == "follow" and _follow.inactive == "dead":
			min_zoom = 2.5
		span = clampf(
			span * exp(step * .105), min_zoom, 80. if room == "all" else (8.9 if mode == "walk" else 27.)
		)
		if mode == "follow":
			close = span < 1.86
			_follow.close = close
			_store_framing()


func pan(delta: Vector2):
	if mode not in ["explore", "fly"]:
		return
	var unit = (span if radius == 0. else radius) / maxf(32., lens.get_viewport().get_visible_rect().size.y)
	var local = Vector2(-delta.x, -delta.y / maxf(sin(tilt), .43)).rotated(-yaw) * unit
	if mode == "fly":
		_eye += lens.global_basis.x * (-delta.x * .006) + Vector3.UP * delta.y * .006
		_fly()
	else:
		anchor += Vector3(local.x, 0, local.y)
		_cross()


func _cross():
	anchor = anchor.clamp(Vector3(-56., .12, -48.), Vector3(61., 17., 69.))
	if room in ["estates", "all"]:
		return
	if room in UPPER and anchor.y > 3.4:
		var at := Vector2(anchor.x, anchor.z)
		if stage.directory.salon.rect.has_point(at):
			room = "salon"
		elif LANDING.has_point(at):
			room = "landing"
		else:
			anchor.y = 1.02
		if anchor.y > 3.4:
			return
	room = stage.locate(anchor.x, anchor.z)
	context = true
	prop = ""


func steer(dt: float, axes: Vector2, rise: float, rapid: bool):
	if axes.is_zero_approx() and rise == 0.:
		return
	var travel = axes.limit_length().rotated(-yaw)
	var delta = Vector3(travel.x, rise, travel.y) * dt * (2.45 if rapid else 1.)
	if mode == "fly":
		_eye += delta * 3.25
		_fly()
	elif mode == "explore":
		anchor += delta * clampf((span if radius == 0 else radius) * .58, 1.6, 19.)
		_cross()


func apply() -> Dictionary:
	var portrait := mode == "follow" and close and not eyes
	var actor := walking_close()
	var distance := 2.36 if portrait else (radius if radius > 0. else maxf(10., span * 1.65))
	if actor:
		distance = 3.58
	var interior = portrait or mode == "fly" or eyes or (mode == "film" and context and radius > 0.)
	var focus: bool = (
		portrait or actor or (mode == "walk" and radius > 0.) or (radius > 0. and span < 31. and not interior)
	)
	if radius > 0. or portrait or actor:
		if portrait or actor:
			# 房间剖切使用 size 计算邻室范围，不能继承上次全馆视图的宽度。
			lens.size = span
		lens.projection = Camera3D.PROJECTION_PERSPECTIVE
		lens.fov = rad_to_deg(2. * atan(span * .5 / distance)) if portrait or actor else span
	else:
		lens.projection = Camera3D.PROJECTION_ORTHOGONAL
		lens.size = span
	lens.position = anchor + Vector3.BACK.rotated(Vector3.RIGHT, -tilt).rotated(Vector3.UP, yaw) * distance
	lens.rotation = Vector3(-tilt, yaw, 0)
	# In an orthographic room a long exterior frustum wastes cascade resolution.
	# Keep a generous far plane for the trees and distant perspective shots only.
	var far_clip := maxf(32., distance + span * 1.7) if radius == 0. else maxf(52., distance + 24.)
	lens.far = 540. if room in OUT else far_clip
	lens.near = 1.682 if portrait else (.038 if interior else .097)
	if actor:
		lens.near = distance - maxf(.754, sin(tilt) * .961 + .36)
	_glass.dof_blur_far_enabled = focus
	_glass.dof_blur_near_enabled = focus
	if focus:
		_glass.dof_blur_far_distance = distance + .47
		_glass.dof_blur_far_transition = 2.765
		_glass.dof_blur_near_distance = maxf(.01, distance - .56)
		_glass.dof_blur_near_transition = .9
	lens.set_meta("ear", anchor - Level.WALK_PLANE if mode == "walk" else anchor)
	return {
		"room": room, "mode": mode, "aim": anchor, "yaw": yaw,
		"inside": interior, "context": context, "portrait": portrait
	}


func pick_ground(cursor: Vector2) -> Vector2:
	var ray = lens.project_ray_normal(cursor)
	var hit = Plane(Vector3.UP, Level.WALK_PLANE.y + .02).intersects_ray(lens.project_ray_origin(cursor), ray)
	if not hit:
		return Vector2.INF
	return Vector2(hit.x - Level.WALK_PLANE.x, hit.z - Level.WALK_PLANE.z)


func salon_point(v: Vector2, h: float) -> Vector2:
	var point := Level.WALK_PLANE + Vector3(v.x, h, v.y)
	if walking_close() and lens.is_position_behind(point):
		return Vector2.INF
	return lens.unproject_position(point)


func remember() -> Dictionary:
	var d = {}
	for field in Snapshot.FIELDS:
		d[field] = get(field)
	return d.duplicate(true)


func valid_snapshot(d: Dictionary) -> bool:
	return Snapshot.valid(d, stage)


func restore(d: Dictionary) -> bool:
	if not valid_snapshot(d):
		return false
	var copy := d.duplicate(true)
	for field in Snapshot.FIELDS:
		set(field, copy[field])
	return true
