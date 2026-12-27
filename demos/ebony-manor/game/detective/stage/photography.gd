extends RefCounted
## Compose the existing estate from live marks. Keep the dialogue axis on
## one side of the cast, reserving the lower portion for the line and names.
const Venues = preload("venues.gd")
const Blocking = preload("blocking.gd")
const Handwork = preload("handwork.gd")
const Sightlines = preload("sightlines.gd")
const Marks = preload("res://camera/marks.gd")
const Grounds = preload("res://cinema/views/grounds.gd")
const OUTSIDE := ["Y", "G"]
const ALT := {
	"G":[.0, 1.11, 15.42, -14., 25., 5.65, 7.52],
	"Y":[-1.1, 1.07, -12.41, -151., 31., 6.67, 9.52],
	"B":[-14.5, .95, 5.97, 34., 31., 6.13, .0],
	"C":[14.5, 1.07, 12., 19., 29., 5.21, .0],
	"R":[-14.12, .97, 21.38, 28., 34., 6.07, .0],
}
var camera := Camera3D.new()
var yaw := .0
var tilt := .0
var zoom := 1.
var target_yaw := .0
var target_tilt := .0
var _frame: CameraAttributesPractical
var _marks: Array = []
var _home := Vector3.ZERO
var _aim := Vector3.ZERO
var _focus := ""
var _axis := .0
var _offset := .0
var _other := ""
var _block: Blocking
var _shot := ""
var _dialogue := false
var _insert := {}
var _field := 0.
var _trim := {}
var _watch := false
var _book := false
var hands: Handwork
var hand_insert := false
var _allow_hand := true
var sight := Sightlines.new()
# Shared composition scratch. Candidate scoring and actual placement must
# use the same height, aim offset and focal distance.
var _eye := Vector3.ZERO
var _center := Vector3.ZERO
var _size := .0
var _lift := .0
var _reach := 1.
var _cutaway := false
var _featured: Array[String] = []
var _last_trim_eye := Vector3.INF
var _last_hand_eye := Vector3.INF
var _moving := false


func setup(parent: Node3D, block: Blocking) -> void:
	_block = block
	camera.name = "InquiryCamera"
	parent.add_child(camera)
	_frame = CameraAttributesPractical.new()
	_frame.dof_blur_amount = .034
	camera.attributes = _frame
	camera.near = .048
	camera.keep_aspect = Camera3D.KEEP_HEIGHT


func set_room(key: String) -> void:
	_marks = ALT[key] if key in ALT else Marks.ROOMS[Venues.ROOMS[key]]
	_field = .0
	_home = Vector3(_marks[0], _marks[1], _marks[2])
	_aim = _home
	reset()
	yaw = target_yaw
	tilt = target_tilt
	_axis = yaw
	_trim.clear()
	_insert = {}


func reset() -> void:
	if _marks.is_empty():
		return
	target_yaw = deg_to_rad(_marks[3])
	target_tilt = deg_to_rad(_marks[4])
	zoom = 1.


func rotate(azimuth: float, pitch := 0.) -> void:
	target_yaw = wrapf(target_yaw + azimuth, -PI, PI)
	target_tilt = clampf(target_tilt + pitch, deg_to_rad(16.), deg_to_rad(59.))


func magnify(amount: float) -> void:
	zoom = clampf(zoom * pow(1.14, amount), .52, 1.36)


func line(beat: Dictionary, insert: Dictionary) -> void:
	_reach = 1.
	_cutaway = false
	_last_trim_eye = Vector3.INF
	_last_hand_eye = Vector3.INF
	_featured.clear()
	_moving = false
	# A player advancing in the middle of an insert should get the next
	# line in the authored composition, not another rapid cut to the palm.
	_allow_hand = not hand_insert
	hand_insert = false
	_trim.clear()
	_insert = insert
	_shot = beat.get("shot", "two")
	_dialogue = not beat.is_empty()
	_offset = float(str(beat.get("text", "")).hash() % 123) / 123.
	if not _dialogue:
		_shot = ""
		_focus = ""
		_other = ""
		return
	_focus = _block.speaker if _block.speaker != "" else "detective"
	_other = _block.partner
	if _other == _focus or not _block.live(_other):
		_other = ""
	var phrase: String = beat.get("text", "")
	_book = _focus == "detective" and beat.get("gesture", "") in ["read","write"]
	_watch = _focus == "detective" and ("怀表" in phrase or "表上过弦" in phrase or "对表" in phrase)
	if beat.get("exterior", false):
		_shot = {"approach":"approach", "departure":"depart"}.get(str(beat.exterior), "exterior")
	elif not insert.is_empty():
		_shot = "insert"
	elif _block.owner_seated and _block.tracks.has("host") and _block.focus.is_equal_approx(_block.eyes("host")) and _shot == "detail":
		_shot = "owner"
	elif _shot == "detail" and not _block.focus.is_finite():
		_shot = "close" if _block.speaker else "two"
	if _shot == "over" and not _other:
		_shot = "close"
	_featured.append("host" if _shot == "owner" else _focus)
	if _shot in ["two", "wide"] and _other:
		_featured.append(_other)
	for role in _block.tracks:
		if not _block.tracks[role].path.is_empty():
			_moving = true
			break
	_set_axis()


static func _mark(actor: Blocking.Track) -> Vector2:
	return actor.point if actor.path.is_empty() else actor.path[-1]


func _set_axis() -> void:
	if not _dialogue or _shot in ["owner", "insert", "approach", "exterior", "depart"]:
		return
	var lead: Blocking.Track = _block.tracks[_focus]
	var origin := _mark(lead)
	var facing := lead.yaw_target
	var desired := facing
	if _other != "":
		var partner: Blocking.Track = _block.tracks[_other]
		var dest := _mark(partner)
		facing = Venues.azimuth(origin, dest)
		var cross := facing + PI * .5
		if absf(angle_difference(cross, yaw)) > PI * .5:
			cross += PI
		desired = cross
		match _shot:
			"over":
				var separation := maxf(.69, origin.distance_to(dest))
				desired = lerp_angle(facing, cross, clampf(.349 / separation, .145, .415))
			"close":
				desired = lerp_angle(facing, cross, .543)
			"two":
				desired = lerp_angle(cross, facing, .11)
	else:
		desired = facing + (.38 if angle_difference(facing, yaw) >= .0 else -.38)
		if _shot == "wide":
			desired = yaw
	if _shot == "detail":
		desired = Venues.azimuth(Vector2(_block.focus.x, _block.focus.z), origin) + .72
	var pivot := origin
	if _other != "" and _shot in ["two", "wide"]:
		pivot = origin.lerp(_mark(_block.tracks[_other]), .5)
	if _shot == "detail":
		pivot = Vector2(_block.focus.x, _block.focus.z)
	_axis = _clear_axis(pivot, desired, origin)


# Evaluate both ends of a walk-in before committing to a side of the line.
# The shoulder is part of the composition, not an extra we can just hide.
static func _look_room(across: float) -> float:
	# A witness passing through the sightline used to snap the composition
	# by 22 cm in a single frame when the sign of the projection changed.
	return 1.23 * .09 * (2. * smoothstep(-.28, .28, across) - 1.)


func _pair_penalty(a: Vector2, b: Vector2, ray: Vector2) -> float:
	var lateral := Vector2(ray.y, -ray.x)
	var across := (b - a).dot(lateral)
	if _shot != "over":
		return 12. * (1. - smoothstep(.34, .73, absf(across)))
	# Match the horizontal offset and the nearest end of the camera push
	# in conversation(). Allow a shoulder at the edge but clear the face.
	var depth := clampf(a.distance_to(b) + 1.25, 2.36, 3.75) * .944
	var eye := a + ray * depth + lateral * _look_room(across)
	var nearest := Geometry2D.get_closest_point_to_segment(b, eye, a)
	var overlap := 1. - smoothstep(.245, .46, b.distance_to(nearest))
	var near := 1. - smoothstep(.81, 1.12, b.distance_to(eye))
	return 14. * overlap + 11. * near


func _clear_axis(pivot: Vector2, desired: float, lead: Vector2) -> float:
	var best := INF
	var result := desired
	# Score sightlines only at the cut. Picking the best side every tick
	# would flip the image as the speaker turned or took half a step.
	var offsets := [.0, .24, -.24, .46, -.46, .71, -.71]
	if _shot == "over":
		offsets = [.0, .043, -.043, .089, -.089, .16, -.16, .22, -.22]
	var group := _shot in ["two", "wide"] and _other != ""
	var second := _mark(_block.tracks[_other]) if _other != "" else Vector2.INF
	var marks := [lead, second] if group else [lead]
	var current_a := _block.eyes(_focus)
	var current_b := _block.eyes(_other) if _other else Vector3.INF
	var a := Vector3(lead.x, current_a.y, lead.y)
	var b := Vector3(second.x, current_b.y, second.y)
	var crossing := not current_a.is_equal_approx(a) or (_other != "" and not current_b.is_equal_approx(b))
	for delta in offsets:
		var angle: float = desired + delta
		var ray := Venues.axis(angle)
		var score := absf(delta) * 2.14
		_compose(a, b, angle, 0., 0.)
		var reach := sight.reach(_center, _eye)
		var minimum := maxf(.89, _size * .68) / _center.distance_to(_eye)
		var open_wall := _needs_cutaway(_eye)
		if crossing:
			_compose(current_a, current_b, angle, 0., 0.)
			reach = minf(reach, sight.reach(_center, _eye))
			open_wall = open_wall or _needs_cutaway(_eye)
			minimum = maxf(minimum, maxf(.89, _size * .68) / _center.distance_to(_eye))
		# Prefer a clear composition at full distance. Only shorten along
		# the ray when the focal plane remains safely ahead of the lens.
		if reach < minimum:
			score += 26.
			reach = 1.
		score += 7. * (1. - reach)
		if open_wall:
			score += 3.6 if _block.room in OUTSIDE else 1.22
		if crossing:
			score += _obstruction(current_a, current_b, reach, group)
		_compose(a, b, angle, 2., 1.)
		score += _obstruction(a, b, reach, group)
		var position := _center.lerp(_eye, reach)
		var eye := Vector2(position.x, position.z)
		var length := eye.distance_to(pivot)
		if group or _shot == "over":
			score += _pair_penalty(lead, second, ray)
			var first: Blocking.Track = _block.tracks[_focus]
			var peer: Blocking.Track = _block.tracks[_other]
			if not first.path.is_empty() or not peer.path.is_empty():
				score += _pair_penalty(first.point, peer.point, ray)
				if (peer.point - first.point).cross(ray) * (second - lead).cross(ray) < 0.:
					score += 9.
		for role in _block.tracks:
			if role == _focus or (role == _other and (group or _shot == "over")):
				continue
			var actor: Blocking.Track = _block.tracks[role]
			if actor.status != "active":
				continue
			var end := _mark(actor)
			var gap := end - pivot
			if gap.dot(ray) < length + .29:
				for face in marks:
					var closest := Geometry2D.get_closest_point_to_segment(end, eye, face)
					var margin := end.distance_to(closest)
					score += 7.6 * (1. - smoothstep(.25, .70, margin))
				score += 9.6 * (1. - smoothstep(.71, 1.48, end.distance_to(eye)))
		# The measured estate floor is only a tie-breaker for aggregate
		# meshes too broad to be useful as camera collision volumes.
		if _block.venue.area.has_point(eye) and _block.venue.space(eye) < .064:
			score += .55
		if score < best:
			best = score
			result = angle
			_reach = reach
			_cutaway = open_wall
	return result


func _needs_cutaway(eye: Vector3) -> bool:
	return eye.y > 3.39 or not _block.venue.area.grow(-.092).has_point(Vector2(eye.x, eye.z))


func _obstruction(a: Vector3, b: Vector3, reach: float, group: bool) -> float:
	var eye := _center.lerp(_eye, reach)
	if _shot == "detail":
		return 25. if sight.blocked(_center, eye) else 0.
	var score := 0.
	if sight.blocked(a, eye):
		score += 25.
	if sight.blocked(a - Vector3.UP * .31, eye):
		score += 6.
	if group and sight.blocked(b, eye):
		score += 22.
	if _shot == "over":
		# The shoulder must stay clear of both the near plane and the
		# line to the speaker even after shortening a furniture-bound shot.
		var nearest := Geometry3D.get_closest_point_to_segment(b, eye, a)
		score += 16. * (1. - smoothstep(.225, .36, b.distance_to(nearest)))
		score += 22. * (1. - smoothstep(.69, .98, b.distance_to(eye)))
	return score


func _place(
	room: String, eye: Vector3, aim: Vector3, height: float,
	perspective: bool, focus: bool, lift: float, up := Vector3.UP
) -> Dictionary:
	var dist := maxf(.02, eye.distance_to(aim))
	var direction := aim.direction_to(eye)
	var angle := atan2(direction.x, direction.z)
	var outside: bool = room in ["gate", "courtyard", "estates", "garden"]
	var contained: bool = _block.venue.area.has_point(Vector2(eye.x, eye.z))
	var internal: bool = perspective and contained and not outside and eye.y < 3.48
	camera.position = eye
	camera.near = .043
	camera.far = 540. if outside else maxf(38., dist + height * 1.76)
	camera.look_at(aim, up)
	if perspective:
		camera.projection = Camera3D.PROJECTION_PERSPECTIVE
		camera.fov = rad_to_deg(2. * atan(height * .5 / dist))
		camera.rotate_object_local(Vector3.RIGHT, -atan(lift * height / dist))
	else:
		camera.projection = Camera3D.PROJECTION_ORTHOGONAL
		camera.size = height
		camera.position -= camera.basis.y * lift * height
	_frame.dof_blur_far_enabled = focus
	_frame.dof_blur_near_enabled = focus
	if focus:
		_frame.dof_blur_far_distance = dist + .35
		_frame.dof_blur_far_transition = 2.63
		_frame.dof_blur_near_distance = maxf(.01, dist - .51)
		_frame.dof_blur_near_transition = .91
	camera.set_meta("ear", aim)
	return {
		"room":room, "mode":"film" if _dialogue else "follow",
		"aim":aim, "yaw":angle, "inside":internal, "portrait":focus or not perspective,
		"context":false,
	}


func field(dt: float) -> Dictionary:
	var fraction := 1. - exp(-9.5 * dt)
	yaw = lerp_angle(yaw, target_yaw, fraction)
	tilt = lerpf(tilt, target_tilt, fraction)
	var room := _block.room
	var outdoors := room in OUTSIDE
	var hero := _block.point("detective", .92)
	var offset := hero - _home
	offset.y = .0
	var follow := lerpf(.88, .27, smoothstep(.58, 1.11, zoom))
	# Keep the moving lead in the safe frame even with a lateral orbit.
	var world := Venues.ROOMS[room] as String
	var new_size: float = float(_marks[5]) * zoom
	var direction := Vector3.BACK.rotated(Vector3.RIGHT, -tilt).rotated(Vector3.UP, yaw)
	var right := Vector3.UP.cross(direction).normalized()
	var up := direction.cross(right).normalized()
	var displacement := right * clampf(offset.dot(right), -new_size * .565, new_size * .565)
	displacement += up * clampf(offset.dot(up), -new_size * .164, new_size * .164)
	var target := hero - (1. - follow) * displacement
	target.y = _home.y
	_aim = _aim.lerp(target, fraction)
	_field = lerpf(_field, new_size, fraction) if _field > .01 else new_size
	var distance := float(_marks[6]) if outdoors else maxf(10., _field * 1.68)
	if outdoors:
		# Avoid crossing the front gate and neighbouring wings when orbiting.
		var edge := 18.68 if room == "G" else -7.1
		var dz := edge - _aim.z
		if dz * direction.z > 0.:
			var cap := maxf(3.83, absf(dz / direction.z))
			distance = minf(cap, distance)
	return _place(world, _aim + direction * distance, _aim, _field, outdoors, false, .0)


func _hand_view(room: String, beat: Dictionary, local: float) -> Dictionary:
	if not hands or not _allow_hand or _focus != "detective" or _block.speaker != "detective":
		return {}
	if _shot not in ["two", "wide", "over", "close"] or "表放回" in str(beat.get("text", "")):
		return {}
	# No cut until the wrist is fully raised. Short/accelerated lines and
	# the return to the base shot always leave the gesture uninterrupted.
	var duration := float(beat.get("duration", 3.8))
	if duration < 2.95 or local < .76 or local >= minf(2.35, duration - .76):
		return {}
	var held := hands.inspection()
	if held.is_empty():
		return {}
	var normal: Vector3 = held.normal
	var body: Basis = held.body
	var aim: Vector3 = held.aim
	# Stay outboard of the left temple. Aim down from the glove side,
	# correcting towards the actual palm plane as the wrist rolls.
	var offset := body * Vector3(.55, .84, -.19)
	var ray := offset.normalized().slerp(normal, .35)
	var eye := aim + ray * .73
	if ray.dot(normal) < .64 or ray.dot(body.x) < .18 or not _hand_clear(aim, eye):
		# Once the gesture loses clearance, stay on the base shot. A wrist
		# hovering at the limit must not switch cameras on successive frames.
		_allow_hand = false
		return {}
	# Screen up points towards twelve on the watch, not world vertical.
	# The object centre sits above the dialogue panel throughout the cut.
	return _place(room, eye, aim, held.height, true, false, .102, body.z)


func _hand_clear(aim: Vector3, eye: Vector3) -> bool:
	if not _moving and _last_hand_eye.distance_squared_to(eye) < .0049:
		return true
	_last_hand_eye = eye
	if sight.blocked(aim, eye):
		return false
	for id in _block.tracks:
		if not _block.live(id):
			continue
		var head := _block.eyes(id)
		var nearest := Geometry3D.get_closest_point_to_segment(head, eye, aim)
		if head.distance_squared_to(nearest) < .0484:
			return false
		if id != "detective":
			var chest := head - Vector3.UP * .34
			if chest.distance_squared_to(Geometry3D.get_closest_point_to_segment(chest, eye, aim)) < .09:
				return false
	return true


func conversation(beat: Dictionary, local: float) -> Dictionary:
	var fraction := smoothstep(.0, maxf(.5, float(beat.get("duration", 3.8))), local)
	var room: String = Venues.ROOMS[_block.room]
	var hand_view := _hand_view(room, beat, local)
	hand_insert = not hand_view.is_empty()
	if hand_insert:
		return hand_view
	if _shot in ["approach", "exterior", "depart"]:
		var setup: Array = Grounds.SHOTS[{"approach":"threshold", "exterior":"avenue", "depart":"release"}[_shot]]
		var eye: Vector3 = setup[1].lerp(setup[2], fraction)
		var aim: Vector3 = setup[3].lerp(setup[4], fraction)
		var height := 2. * eye.distance_to(aim) * tan(deg_to_rad(setup[5] * .5))
		return _place(setup[0], eye, aim, height, true, false, .043)
	if _shot == "owner":
		var aim := _block.eyes("host") + Vector3(.052, -.012, .054)
		var eye := aim + Vector3(1.05, .883, .55) * (1. - .044 * fraction)
		return _place(room, eye, aim, 1.09, true, true, .102)
	if _shot == "insert":
		var eye: Vector3 = _insert.eye
		var aim: Vector3 = _insert.aim
		return _place(room, eye.lerp(aim, fraction * .04), aim, _insert.height * 1.26, true, true, .116)
	var a := _block.eyes(_focus)
	var b := _block.eyes(_other) if _other else Vector3.INF
	_compose(a, b, _axis, local, fraction)
	var eye := _center.lerp(_eye, _reach)
	var view := _place(room, eye, _center, _size, true, _shot not in ["two", "wide"], _lift)
	if _cutaway:
		view.inside = false
	return view


func _compose(a: Vector3, b: Vector3, axis: float, local: float, fraction: float) -> void:
	var facing := Vector3.BACK.rotated(Vector3.UP, axis)
	var height := 1.23
	var distance := 2.21
	var aim := a - Vector3.UP * .134
	var y := .187
	var lift := .089
	var is_group := _shot in ["two","wide"]
	var gap := .0
	if b.is_finite():
		gap = a.distance_to(b)
		if is_group:
			aim = a.lerp(b, .5)
			aim.y -= .244
		elif gap > .01:
			var across := Vector3.UP.cross(facing).normalized()
			aim += across * _look_room((b - a).dot(across))
	match _shot:
		"wide":
			height = maxf(3.11, gap * .93)
			y = 1.478
			distance = maxf(3.675, 1.16 * height)
			aim.y = 1.005
			lift = .088
		"two":
			height = maxf(1.92, gap * .974)
			distance = maxf(2.95, height * 1.26)
			y = .51
			lift = .092
		"over":
			height = 1.486
			distance = clampf(gap + 1.25, 2.36, 3.75)
			y = .276
		"detail":
			aim = _block.focus
			height = 1.173
			distance = 1.428
			y = 1.12 if aim.y < 1.17 else .391
			lift = .123
		_:
			height *= 1.07 - .113 * _offset
	if (_book or _watch) and _shot == "close":
		# Keep the detective's supporting hand above the lower subtitle matte.
		aim.y -= .061
		height = 1.38
		lift = .154
		# See the surface above the supporting palm, not just the paper edge.
		y += .84 if _book else .66
	if _watch and _shot == "close":
		# The witness statement refers to a pocket watch. Look down at the dial
		# for a short beat, then follow the eye as the detective looks up.
		var glance := smoothstep(.52, 1.74, local) * (1. - smoothstep(2.56, 3.85, local))
		aim.y -= .111 * glance
		height += .175 * glance
		y += .187 * glance
		lift -= .035 * glance
	var push := lerpf(1., .944, fraction)
	_center = aim
	_eye = aim + facing * distance * push + Vector3.UP * y
	_size = height * push
	_lift = lift


func tick(beat: Dictionary, local: float, dt: float) -> Dictionary:
	if _dialogue:
		return conversation(beat, local)
	return field(dt)


func protect_foreground(cast) -> void:
	# Last resort for crossing extras in portrait shots. A shoulder less
	# than an arm's length from the lens can fill the entire foreground.
	# Keep cast state and pose sampling intact. Restore at the next cut.
	if not _dialogue or hand_insert or _shot in ["insert", "exterior", "approach", "depart"]:
		return
	# Pose sampling restores visibility every frame. Reapply the trim list
	# cheaply while the lens and actors are still; no per-frame arrays.
	if not _moving and _last_trim_eye.distance_squared_to(camera.position) < .0009:
		for id in _trim:
			cast.nodes[id].hide()
		return
	_last_trim_eye = camera.position
	_moving = false
	for id in _block.tracks:
		if not _block.tracks[id].path.is_empty():
			_moving = true
		if id in _featured or not _block.live(id):
			continue
		var p := _block.eyes(id)
		var depth := -camera.to_local(p).z
		if depth > -.21:
			if depth < .78 and p.distance_to(camera.position) < 1.04:
				_trim[id] = true
			for role in _featured:
				var focus := _block.eyes(role)
				var front := -camera.to_local(focus).z - depth
				if front < .1:
					continue
				var chest := p - Vector3.UP * 1.12
				var near := Geometry3D.get_closest_points_between_segments(p + Vector3.UP * .07, chest, camera.position, focus)
				if near[0].distance_to(near[1]) < .226:
					_trim[id] = true
		if id in _trim:
			cast.nodes[id].hide()


func release() -> void:
	camera.clear_current(false)
	_dialogue = false
	hand_insert = false
	_insert = {}
	_field = .0
