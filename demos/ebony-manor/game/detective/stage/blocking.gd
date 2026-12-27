extends RefCounted
## All motion here is room-local. Commit the room change outside the stage,
## then let an actor enter through a measured threshold and take their mark.
const Navigation = preload("navigation.gd")
const Venues = preload("venues.gd")
const Eyes = preload("res://actors/attention.gd")
const Routes = preload("res://world/routes.gd")
const Acting = preload("res://cinema/performance.gd")

signal footstep(role: String, point: Vector3)
var venue := Navigation.new()
var tracks := {}
var room := ""
var last_partner := ""
var speaker := ""
var partner := ""
var seconds := .0
var focus := Vector3.INF
var owner_seated := false
var _on_line := false
var _gesture := ""
var field_target := Vector2.INF
var _memory := {}
var _activity := {}


class Track:
	var point: Vector2
	var yaw := .0
	var yaw_target := .0
	var walk := .0
	var turn := .0
	var distance := .0
	var walked := .0
	var speed := .0
	var status := "active"
	var path := PackedVector2Array()
	var rerouted := false
	var height := .018
	# Relative to the actor's yaw, so a cut during a pivot cannot pull the
	# face back towards the previous world-space bearing.
	var gaze_from := Vector3.ZERO
	var gaze_start := -INF

	func _init(p: Vector2, angle: float, status_name: String) -> void:
		point = p
		yaw = angle
		yaw_target = angle
		status = status_name

	func look_at_position(other: Vector2) -> void:
		if status == "active" and point.distance_squared_to(other) > .0009:
			yaw_target = Venues.azimuth(point, other)

	func pos(y: float = 0.) -> Vector3:
		return Vector3(point.x, height + y, point.y)


func setup(stage) -> void:
	venue.setup(stage)


func clear() -> void:
	tracks.clear()
	_memory.clear()
	_activity.clear()
	room = ""
	field_target = Vector2.INF
	focus = Vector3.INF
	last_partner = ""
	_on_line = false
	_gesture = ""
	partner = ""
	speaker = ""
	seconds = .0


func live(id: String) -> bool:
	return tracks.has(id) and tracks[id].status == "active"


func point(id: String, height := .0) -> Vector3:
	return tracks[id].pos(height)


func eyes(id: String) -> Vector3:
	if id == "host" and owner_seated:
		return point(id, .996) + Vector3(.61, 0., .092)
	if not live(id):
		return point(id, .212)
	var level: Vector3 = Eyes.EYES.get(id, Vector3(1.586, 0., 0.))
	return point(id, level.x)


func _bodies(excluded := "detective") -> void:
	venue.people.clear()
	for id in tracks:
		if id == excluded:
			continue
		var actor: Track = tracks[id]
		venue.people.append(Vector3(actor.point.x, actor.point.y, Navigation.GAP))
		if actor.status == "dead" and (id == "merchant" or (id == "host" and not owner_seated)):
			for signum in [-1., 1.]:
				var end: Vector2 = actor.point + Venues.axis(actor.yaw) * (.59 * signum)
				venue.people.append(Vector3(end.x, end.y, Navigation.GAP))


func _pose(id: String, frame: Dictionary, camera_yaw: float, adjacent: bool) -> Track:
	var dead: bool = id == "host" or (id == "merchant" and frame.get("merchant_dead", false))
	var status := "dead" if dead else "active"
	var activity: String = frame.get("busy", {}).get(id, "")
	var mark := Venues.mark(room, id, frame)
	var angle := camera_yaw
	var p := Vector2.INF
	var actor = _memory.get(id)
	if actor and actor.status == status and _activity.get(id, "") == activity:
		if id == "host" or venue.clear(actor.point):
			return actor
	if mark.is_finite():
		p = Venues.floor_point(mark)
		angle = deg_to_rad(mark.z)
		if id != "host":
			p = venue.nearest(p, .20 if id != "detective" else .0)
	if not p.is_finite():
		var center := Venues.floor_point(Venues.START[room])
		p = venue.extra_mark(center, camera_yaw)
		angle = Venues.azimuth(p, center)
	if not p.is_finite():
		push_warning("调查站位没有净空：" + room + " / " + id)
		p = Venues.floor_point(Venues.START[room])
	var entry := Track.new(p, angle, status)
	if id == "detective":
		entry.yaw = venue.open_facing(p, angle)
		entry.yaw_target = entry.yaw
	if adjacent and not dead and id != "detective":
		# New faces in the same room step onto a mark, rather than being
		# teleported in front of the lead while they read a line.
		var door := Venues.floor_point(Venues.door(room, ""))
		var start := venue.nearest(p.move_toward(door, .88))
		if start.is_finite() and start.distance_to(p) > .26:
			var way := venue.path(start, p)
			if not way.is_empty() and way[-1].distance_to(p) < .18:
				entry.point = start
				entry.path = way
				entry.yaw = Venues.azimuth(start, p)
	entry.height = venue.floor_y(entry.point)
	return entry


func install(frame: Dictionary, previous: Dictionary, obstacles: Array, camera_yaw: float) -> void:
	var earlier := room
	room = frame.room
	owner_seated = room == "S" and frame.get("campaign", false)
	var sequential: bool = (
		not previous.is_empty() and frame.get("run_id") == previous.get("run_id")
		and int(frame.get("revision", 0)) == int(previous.get("revision", 0)) + 1
	)
	var adjacent := sequential and earlier == room
	if adjacent:
		_capture_gaze()
	_memory = tracks if adjacent else {}
	tracks = {}
	last_partner = ""
	_on_line = false
	_gesture = ""
	partner = ""
	speaker = ""
	field_target = Vector2.INF
	focus = Vector3.INF
	venue.install(room, obstacles)
	var ids: Array = frame.get("actors", []).duplicate()
	if room == "S" and "host" not in ids:
		ids.push_front("host")
	if room == "M" and frame.get("merchant_dead") and "merchant" not in ids:
		ids.push_front("merchant")
	# Fixed bodies occupy their full length before choosing standing marks.
	# Otherwise the doctor or detective can already intersect a prone body
	# before the first movement sample, especially after a death in this room.
	var order := []
	if "host" in ids:
		order.append("host")
	if "merchant" in ids and frame.get("merchant_dead", false):
		order.append("merchant")
	order.append("detective")
	for id in ids:
		if id == "detective" or not id in Routes.GAIT or id in order:
			continue
		if id in Venues.HEADS.get(room, {}):
			order.append(id)
	for id in ids:
		if not id in order and id in Routes.GAIT:
			order.append(id)
	for id in order:
		_bodies(id)
		tracks[id] = _pose(id, frame, camera_yaw, adjacent)
	_memory.clear()
	_activity = frame.get("busy", {}).duplicate()
	_bodies()
	var history = frame.get("history", [])
	if sequential and room != earlier and not history.is_empty() and str(history[-1].get("action", "")).begins_with("move:"):
		_arrive(earlier)
	if adjacent:
		for id in _activity:
			if _activity[id] == "talk" and live(id):
				for other in _activity:
					if other != id and _activity[other] == "talk" and live(other):
						tracks[id].look_at_position(tracks[other].point)


func _arrive(source: String) -> void:
	var hero: Track = tracks.detective
	var threshold := Venues.door(room, source)
	var entry := Venues.floor_point(threshold)
	var front := Venues.axis(deg_to_rad(threshold.z))
	var start := venue.nearest(entry + front * .46)
	if not start.is_finite() or entry.distance_to(start) > 1.5:
		return
	var way := venue.path(start, hero.point)
	# Keep the threshold and first metres. Taking the *tail* of a long
	# crossing made the detective materialise behind furniture or witnesses.
	hero.point = start
	hero.height = venue.floor_y(start)
	hero.yaw = venue.open_facing(start, deg_to_rad(threshold.z))
	hero.yaw_target = hero.yaw
	if way.is_empty():
		var inward := venue.slide(start, front * 1.4, hero.yaw)
		if start.distance_to(inward) > .05 and venue._line(start, inward):
			way.append(inward)
	var left := 2.25
	var cursor := start
	for p in way:
		var next := cursor.move_toward(p, left)
		hero.path.append(next)
		left -= cursor.distance_to(next)
		cursor = next
		if left <= .001:
			break
	if not hero.path.is_empty():
		hero.yaw_target = Venues.azimuth(start, hero.path[-1])


func walk_to(target: Vector2) -> bool:
	if not tracks.has("detective") or not venue.area.grow(.39).has_point(target):
		return false
	var hero: Track = tracks.detective
	_bodies()
	var end := venue.nearest(target)
	if not end.is_finite() or end.distance_to(target) > 1.3:
		return false
	var path := venue.path(hero.point, end)
	if path.is_empty() or path[-1].distance_to(end) > .26:
		return false
	hero.path = path
	hero.rerouted = false
	hero.yaw_target = Venues.azimuth(hero.point, path[-1])
	field_target = path[-1]
	return true


func approach(pos: Vector3, person: String, yaw: float) -> void:
	if not pos.is_finite() or not live("detective"):
		return
	var hero: Track = tracks.detective
	_bodies()
	var p := Vector2(pos.x, pos.z)
	var offset := 1.51 if live(person) else .88
	var end := venue.approach(hero.point, p, offset, yaw)
	hero.path = venue.path(hero.point, end)
	hero.rerouted = false
	hero.look_at_position(p)
	if live(person):
		tracks[person].look_at_position(hero.path[-1] if hero.path else hero.point)
	field_target = Vector2.INF


func _capture_gaze() -> void:
	# Capture the current blend too: advancing two lines rapidly should
	# continue from the pose on screen, not the abandoned sentence's goal.
	for id in tracks:
		if live(id):
			var actor: Track = tracks[id]
			actor.gaze_from = _sight(id, _gesture).rotated(Vector3.UP, -actor.yaw)
			actor.gaze_start = seconds


func line(beat: Dictionary, object: Vector3, camera_yaw: float) -> void:
	_capture_gaze()
	_gesture = beat.get("gesture", "")
	var new_dialogue := not _on_line
	var had_partner := not partner.is_empty()
	_on_line = not beat.is_empty()
	var hero: Track = tracks.detective
	speaker = ""
	partner = ""
	focus = Vector3.INF
	if beat.is_empty():
		last_partner = ""
		hero.path.clear()
		return
	var voice: String = beat.get("speaker", "")
	var target: String = beat.get("target", "")
	speaker = voice if live(voice) else ""
	var participants: Array = beat.get("participants", [])
	var witness := ""
	for role in [target, last_partner] + participants:
		if role != "detective" and live(role) and (participants.is_empty() or role in participants or role == target):
			witness = role
			break
	if speaker != "" and speaker != "detective":
		last_partner = speaker
		witness = speaker
		partner = "detective"
	else:
		partner = witness
		last_partner = witness
	focus = object
	# A room action may begin before a lead reaches a prop. Display the
	# approach in the opening wide shot and keep later close-ups stable.
	if (new_dialogue or not had_partner and live(witness)) and not beat.get("exterior", false):
		if live(witness):
			approach(eyes(witness), witness, camera_yaw)
		elif focus.is_finite():
			approach(focus, "", camera_yaw)
	if live(witness):
		hero.look_at_position(tracks[witness].point)
		tracks[witness].look_at_position(hero.point)
	elif focus.is_finite():
		hero.look_at_position(Vector2(focus.x, focus.z))


func _subject(id: String, gesture: String) -> Vector3:
	# Extras remain occupied with their own public activity. A change of
	# speaker must not turn every head in the room at once.
	if id == speaker or id == partner or id == "detective":
		if id == speaker and focus.is_finite() and gesture in ["inspect", "point", "read"]:
			return focus
		if speaker != "" and id != speaker:
			return eyes(speaker)
		if partner != "" and id != partner:
			return eyes(partner)
		if id == partner and id != "detective":
			return eyes("detective")
		if focus.is_finite() and id == "detective":
			return focus
	if _activity.get(id, "") == "talk":
		for other in tracks:
			if other != id and live(other) and _activity.get(other, "") == "talk":
				return eyes(other)
	return Vector3.INF


func _sight(id: String, gesture: String) -> Vector3:
	var actor: Track = tracks[id]
	var phase := float(id.hash() % 137) / 137. * TAU
	var rest := 1. - actor.walk
	var glance := .087 * sin(phase + .81 * seconds) * rest
	var direction := Venues.axis(actor.yaw + .21 * actor.turn + glance)
	var sight := Vector3(direction.x, -.16 + .029 * rest * sin(phase + 1.13 * seconds), direction.y) * 2.
	var target := _subject(id, gesture)
	if target.is_finite():
		var delta := target - eyes(id)
		var flat := Vector2(delta.x, delta.z)
		# Turn the body first when a witness is behind the actor. Blending
		# directly across the +/- PI seam would spin the neck the long way.
		var angle := absf(angle_difference(actor.yaw, atan2(flat.x, flat.y)))
		var weight := (1. - smoothstep(.04, .87, actor.walk)) * (1. - smoothstep(.93, 1.69, angle))
		weight *= smoothstep(.04, .29, flat.length())
		sight = sight.lerp(delta, weight)
	var age := seconds - actor.gaze_start
	if age < .26:
		var previous := actor.gaze_from.rotated(Vector3.UP, actor.yaw)
		# Interpolate direction independently of distance: a distant speaker
		# must not pull the gaze there immediately on the first frame.
		var fraction := smoothstep(0., .26, age)
		sight = previous.slerp(sight, fraction)
	return sight


func aim(id: String, beat: Dictionary) -> Vector3:
	return eyes(id) + _sight(id, beat.get("gesture", ""))


func tick(dt: float, axes: Vector2, camera_yaw: float, fast: bool) -> void:
	seconds += dt
	if dt <= 0.:
		# Cancelling a staged approach restores multiple actor transforms.
		_bodies()
	var refresh := false
	for id in tracks:
		var actor: Track = tracks[id]
		if actor.status == "dead":
			continue
		var hero: bool = id == "detective"
		var p := actor.point
		var manual := hero and not axes.is_zero_approx()
		var target := actor.yaw_target
		var delta := Vector2.ZERO
		var limit := (2.72 if fast else 1.79) if hero else 1.23
		if manual:
			actor.path.clear()
			field_target = Vector2.INF
			delta = axes.rotated(-camera_yaw)
			target = atan2(delta.x, delta.y)
			actor.yaw_target = target
		elif not actor.path.is_empty():
			delta = actor.path[0] - actor.point
			if delta.length_squared() > .0001:
				target = atan2(delta.x, delta.y)
			if actor.path.size() == 1:
				limit = minf(limit, maxf(.35, sqrt(8.6 * delta.length())))
			else:
				# Brake before a sharp waypoint without rounding a path across
				# furniture. A shallow change of heading keeps full speed.
				var outgoing := actor.path[1] - actor.path[0]
				var corner := absf(delta.angle_to(outgoing))
				var through := limit * (1. - smoothstep(.36, 1.61, corner))
				limit = minf(limit, maxf(.35, sqrt(through * through + 8.6 * delta.length())))
		elif last_partner and live(last_partner):
			if hero:
				target = Venues.azimuth(p, tracks[last_partner].point)
			elif id == last_partner:
				target = Venues.azimuth(p, tracks.detective.point)
		var angle := angle_difference(actor.yaw, target)
		if hero and absf(angle) >= PI - .0001:
			# Both rotations are equally short. Compare their midpoints, not
			# the shared endpoint (which may itself require stepping back).
			if venue.case_gap(p, actor.yaw - .5 * angle) > venue.case_gap(p, actor.yaw + .5 * angle):
				angle = -angle
		var steer := clampf(angle, -5.61 * dt, 5.61 * dt)
		var sidestep := Vector2.ZERO
		var recovering := false
		if hero and not is_zero_approx(steer):
			var contact := venue.turn_contact(p, actor.yaw, steer)
			if contact.is_finite() and venue.case_hit(p, actor.yaw).is_finite():
				# A pose restored with a different yaw can start *inside* the
				# prop. Find the closest free orientation and unwind in place;
				# rejecting every overlapping substep traps the actor forever.
				var safe := venue.open_facing(p, actor.yaw)
				steer = clampf(angle_difference(actor.yaw, safe), -5.61 * dt, 5.61 * dt)
				recovering = true
			elif contact.is_finite():
				# Do not swing the case through a table while pivoting. If
				# walking, make space with one small grounded step first.
				steer = .0
				if manual or not actor.path.is_empty():
					sidestep = venue._normal(contact) * minf(.056, dt * .84)
		actor.turn = lerpf(actor.turn, clampf(steer / maxf(.001, dt * 4.1), -1., 1.), 1. - exp(-14. * dt))
		actor.yaw = wrapf(actor.yaw + steer, -PI, PI)
		if manual or not actor.path.is_empty():
			var speed := limit * (1. - smoothstep(.31, 1.48, absf(angle)))
			actor.speed = move_toward(actor.speed, speed, dt * 6.41)
			# Also protect click-to-walk retargets and automatic approaches:
			# sprint momentum cannot translate backwards during a pivot.
			var remaining := absf(angle - steer)
			var alignment := 1. - smoothstep(.40, PI * .5, remaining)
			actor.speed = minf(actor.speed, limit * alignment)
			if recovering:
				actor.speed = .0
			var step := delta.normalized() * minf(delta.length(), actor.speed * dt)
			if not sidestep.is_zero_approx():
				step = sidestep
			if not hero:
				_bodies(id)
				refresh = true
			actor.point = venue.slide(p, step, actor.yaw if hero else INF)
			if not sidestep.is_zero_approx() and p.distance_squared_to(actor.point) < .25 * sidestep.length_squared():
				# A witness can pin the detective against a cupboard. If moving
				# straight away from it is blocked, shuffle along the face in
				# the requested direction, still sweeping both body and case.
				var along := delta.normalized().slide(sidestep.normalized()) * sidestep.length()
				var exit := venue.slide(p, along, actor.yaw)
				if exit.distance_squared_to(p) > actor.point.distance_squared_to(p):
					actor.point = exit
			if not manual:
				if actor.point.is_equal_approx(actor.path[0]):
					actor.path.remove_at(0)
				elif step.length() > .003 and p.distance_to(actor.point) < step.length() * .12:
					# A moving guest may have crossed the planned route. Retry
					# once, then stop instead of pathfinding every blocked frame.
					if hero and not actor.rerouted:
						actor.rerouted = true
						actor.path = venue.path(actor.point, actor.path[-1])
					else:
						actor.path.clear()
		else:
			actor.speed = .0
		var distance := actor.point.distance_to(p)
		actor.walk = move_toward(actor.walk, smoothstep(.0, 1.16, distance / maxf(.0001, dt)), 7.9 * dt)
		if distance > .0:
			actor.height = venue.floor_y(actor.point)
			_advance_stride(id, actor, distance)
		if hero and actor.path.is_empty():
			field_target = Vector2.INF
	if refresh:
		_bodies()


func _advance_stride(id: String, actor: Track, distance: float) -> void:
	# Use the same unwrapped phase as the rig. The detective has his own
	# model scale, and every supporting actor starts on a different foot.
	var before := Acting.walk_phase(id, actor.distance) / PI
	actor.distance += distance
	var after := Acting.walk_phase(id, actor.distance) / PI
	actor.walked += distance
	if floori(after) != floori(before):
		actor.walked = distance * (after - floorf(after)) / maxf(.000001, after - before)
		footstep.emit(id, actor.pos())
