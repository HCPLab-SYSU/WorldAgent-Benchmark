extends Node3D

const Finishes = preload("res://manor/materials.gd")
const Room = preload("res://manor/room.tscn")
const Upper = preload("res://manor/salon.gd")
const Rig = preload("res://manor/lighting.gd")
const Weather = preload("res://weather/winter.gd")
const ALL = [0, 1, 2, 3]
const OUTSIDE = ["pine", "garden", "estates"]
# The title lens also sees through the portico. Keep the real shell and its lights.
const FRONT = ["pine", "garden", "estates", "hall", "vestibule", "shed"]
const WALK_PLANE = Vector3(-13.999, 3.88, -1.72)
const DECK = ["salon", "landing"]
const EXITS := [
	Vector2(0., -6.), Vector2(0., 10.), Vector2(6.5, 17.5),
	Vector2(6.5, 32.), Vector2(-18.5, -13.)
]
const EXIT_NORMALS := [Vector2.UP, Vector2.DOWN, Vector2.LEFT, Vector2.LEFT, Vector2.RIGHT]
var directory: Dictionary
var sections: Dictionary
var lights = Rig.new()
var weather = Weather.new()
var salon = Upper.new()
var materials
var record
var foundry: Dictionary
var present: Dictionary
var outside: bool
var active: String
var second: bool
var props: Dictionary
var _enclosed := false
var _interiors: Array[AABB] = []
var _motor_stop := 0.
var compact_textures := false


func _init():
	record = JSON.parse_string(FileAccess.get_file_as_string("res://art/estate/manor.json"))
	for r in record.directory:
		r.center = Vector3(r.x, 1.12, r.z)
		r.rect = Rect2(r.x - r.w / 2, r.z - r.d / 2, r.w, r.d)
		directory[r.id] = r
		if r.h > 0.:
			var height: float = 7.03 if r.id == "hall" else r.h
			var start := Vector3(r.rect.position.x, 0., r.rect.position.y)
			_interiors.append(AABB(start, Vector3(r.w, height, r.d)))
	directory["salon"] = {
		"id": "salon",
		"title": "冬日会客室",
		"en": "Winter Salon",
		"x": WALK_PLANE.x,
		"z": WALK_PLANE.z,
		"w": 11.,
		"d": 9.,
		"h": 4.5,
		"center": WALK_PLANE + Vector3(0, 1.14, 0),
		"rect": Rect2(-19.499, -5.9, 11, 9)
	}


func begin(power_cut := 0., exterior_only := false):
	_motor_stop = maxf(0., power_cut) / 450.
	materials = Finishes.new()
	add_child(lights)
	add_child(weather)
	weather.setup(lights.environment)
	add_child(salon)
	salon.prepare_light(lights.environment)
	if not exterior_only:
		salon.furnish()
	lights.install(salon.sky)
	salon.hide()


func install(info, exterior_only := false):
	if sections.has(info.id):
		if not exterior_only and info.id == "hall":
			sections.hall.furnish_hall(compact_textures)
		return
	var chunk = Room.instantiate()
	add_child(chunk)
	chunk.install(info, materials, record.trees, exterior_only, compact_textures)
	sections[chunk.id] = chunk
	if salon._window and salon._window.has_method("bind_room"):
		salon._window.bind_room(chunk, chunk.parts)
	props.merge(chunk.props)
	chunk.hide()


# A saved close-up can be listed on the title before its room is installed.
# Once that room exists, validate against the actual model, never its manifest.
func has_commission(slug: String, room: String) -> bool:
	if sections.has(room):
		return props.has(slug)
	for block in record.assets:
		if block.id == room:
			for part in block.parts:
				if part.kind == "prop" and part.slug == slug:
					return FileAccess.file_exists("res://art/commissions/" + slug + ".glb")
	return false


func locate(x: float, z: float, allow_outside := true) -> String:
	var p = Vector2(x, z)
	for r in directory.values():
		if r.id != "salon" and r.h > 0 and r.rect.has_point(p):
			return r.id
	if not allow_outside:
		return ""
	return "courtyard" if z < -6. else ("gate" if abs(x) < 6.5 and z < 20. else "garden")


func label(id: String) -> String:
	if id == "garden" or id == "outside":
		return "雪中庭园"
	if id == "landing":
		return "二层回廊"
	if id == "all":
		return "全馆剖面"
	if id == "estates":
		return "乌木庄园"
	if id in directory:
		return directory[id].title
	return "庄园外景"


func occupants(frame: Dictionary) -> Dictionary:
	var places := {}
	for id in frame.poses:
		var p = frame.poses[id]
		places[id] = locate(p.x, p.z)
	return places


func can_pick(eye: Vector3, target: Vector3) -> bool:
	# 剖面镜头已移除前墙。步行、随身以及完整外景中，相邻房间虽已装载，仍需逐墙校验。
	if not _enclosed:
		return true
	for box in _interiors:
		if not box.has_point(eye) and _blocked(box.intersects_segment(eye, target)):
			return false
		if not box.has_point(target) and _blocked(box.intersects_segment(target, eye)):
			return false
	return true


func _blocked(hit) -> bool:
	if hit == null:
		return false
	# 二层会客室通向大厅的常开过道。
	if absf(hit.x + 6.5) < .002 and absf(hit.z + 2.6) < .825 and hit.y > 3.88 and hit.y < 6.7:
		return false
	return not materials.through_door(hit)


func reveal(camera: Camera3D, frame: Dictionary, view: Dictionary):
	active = view.room
	var angle: float = view.yaw
	var eye: Vector3 = view.aim
	var trial: bool = view.mode == "walk"
	var fly: bool = view.mode == "fly"
	var overview: bool = active == "all"
	second = active in DECK
	var balcony: bool = active == "landing"
	outside = active in ["estates", "gate", "garden", "courtyard", "map"]
	var outdoors: bool = outside
	var time: float = frame.time
	var seconds: float = view.get("ambience", time / 450.)
	var powered: bool = frame.powered
	var day: float = .126 + .846 * smoothstep(-.48, .611, cos((fmod(time / 3600., 24.) - 4.4) * TAU / 24.))
	if trial:
		powered = true
		day = .78
	if view.has("daylight"):
		day = view.daylight
	var hidden = Vector2(sin(angle), cos(angle))
	var context: bool = view.get("context", false)
	var all_sides: bool = fly or view.get("inside", false)
	var crossing: bool = context and not all_sides and not overview and not second
	var intact: bool = outside and not crossing
	_enclosed = not trial and (all_sides or intact)
	# Keep real rooms behind the porticoes. The outer mesh has open archways.
	var threshold := intact and camera.global_position.y < 6.1 and absf(camera.global_position.x) < 25.
	var contact = Vector2(camera.global_position.x, camera.global_position.z)
	var at = Vector2(eye.x, eye.z)
	var sides: Array = []
	for k in 4:
		var dir = Vector2(sin(k * PI * .5), -cos(k * PI * .5))
		if dir.dot(hidden) < .005:
			sides.append(k)
	present = {}
	if overview:
		for k in directory:
			if k != "salon":
				present[k] = true
		present.garden = true
	elif outside:
		present = {"garden": true, "gate": true, "courtyard": true}
		if threshold:
			present.hall = true
			present.vestibule = true
			if contact.x > 2. and contact.y > 11.:
				present.east = true
	elif second:
		present.salon = true
		if balcony:
			present.hall = true
	else:
		present[active] = true
	if context and not (overview or second or intact):
		var margin: float = clampf(camera.size * .823, 2.67, 9.45) if crossing else 3.54
		for k in directory:
			var r: Dictionary = directory[k]
			if k != "salon" and r.h > 0 and r.rect.grow(margin).has_point(at):
				present[k] = true
		if (
			abs(at.x) < 7.2 and (at.y > 10. - margin or at.y < -6. + margin)
			or active == "shed"
			or absf(at.x - 6.5) < margin and at.y > 10.
		):
			present.garden = true
			present.gate = true
			present.courtyard = true
	# 眼高看向门外时先装入门的两面。院中靠近柴棚与东翼也需要完整的室内。
	var portal := false
	if all_sides and not trial and not overview:
		if not second and not outside:
			for entry in EXITS:
				if at.distance_squared_to(entry) < 3.35 * 3.35:
					portal = true
					break
			if not portal:
				present.erase("garden")
				present.erase("gate")
				present.erase("courtyard")
		if outside or portal:
			present.garden = true
			present.gate = true
			present.courtyard = true
			for id in directory:
				if id != "salon" and directory[id].h > 0. and directory[id].rect.grow(4.1).has_point(at):
					present[id] = true
		# 楼梯下可以仰望二层，站在折廊和会客室门口也能回望大厅。
		if second or present.has("hall"):
			present.hall = true
			present.salon = true
		if balcony:
			present.vestibule = true
			present.west = true
			present.east = true
	outdoors = outdoors or portal
	var complete := intact or portal
	var gallery := balcony or (all_sides and not trial and present.has("hall"))
	# 环境动效和机械钟各自取时，试走单独计时，不推进案件。
	var elapsed: float = seconds if trial else time
	var lamps := []
	for k in sections:
		var part = sections[k]
		var show_room: bool = present.has(k)
		if k == "shed" and complete:
			show_room = true
		if k == "pine":
			show_room = outdoors
		if k == "estates":
			show_room = complete
		if part.visible != show_room:
			part.visible = show_room
		if not show_room:
			continue
		var enclosed = all_sides or (threshold and k in ["hall", "vestibule", "east", "shed"])
		var walls = ALL if enclosed else sides
		if crossing and k in directory and k != active:
			walls = _far_sides(directory[k].rect, at, sides)
		part.expose(
			walls,
			complete,
			enclosed and not overview,
			gallery or (active == "salon" and (all_sides or 1 in sides)),
			powered,
			_motor_stop if k == "generator" and not powered else seconds,
			not (overview or outside),
			elapsed
		)
		lamps.append_array(part.lamps)
	salon.visible = second or (gallery and eye.y > 2.55)
	if salon.visible:
		salon.furnish()
		salon.display(
			camera,
			seconds,
			powered,
			day,
			frame.storm,
			ALL if all_sides or camera.projection == Camera3D.PROJECTION_PERSPECTIVE else sides
		)
		salon.tick(elapsed)
	elif salon._window and salon._window.has_method("display_ground"):
		salon._window.display_ground(active, seconds, day, frame.storm)
	weather.update(camera, seconds, frame.storm, outdoors, day, complete)
	lights.outdoor_mix = _outdoor_weight(contact) if all_sides and outdoors else -1.
	lights.outdoor_storm = frame.storm
	lights.update(not outside, active == "salon", day, powered, eye, lamps, seconds, overview)
	lights.portrait(camera, view, powered, day)
	materials.clear_frame(
		view.get("portrait", false) or (
			crossing and view.mode in ["film", "follow"]
			and camera.projection == Camera3D.PROJECTION_ORTHOGONAL
		),
		eye,
		camera.global_basis.z
	)
	materials.update(frame, day, second, contact if fly and camera.position.y < 3.4 else Vector2.INF)


func _outdoor_weight(point: Vector2) -> float:
	# 门洞需提前载入整片院落，曝光只在真正越过门槛时过渡。
	for index in EXITS.size():
		var delta: Vector2 = point - EXITS[index]
		if delta.length_squared() > 3.35 * 3.35:
			continue
		var normal: Vector2 = EXIT_NORMALS[index]
		var edge := maxf(0., absf(delta.cross(normal)) - 1.05)
		var distance := Vector2(edge, delta.dot(normal)).length()
		return smoothstep(-1.18, 1.18, distance if outside else -distance)
	return 1. if outside else 0.


# A wall on a neighboring room faces away from its own center. During a
# crossing it must not cover a subject still outside that room, even when
# the room is on the camera side of the aisle.
func _far_sides(rect: Rect2, at: Vector2, sides: Array) -> Array:
	var visible_sides = []
	for side in sides:
		if side == 0 and at.y < rect.position.y + .021:
			continue
		if side == 1 and at.x > rect.end.x - .021:
			continue
		if side == 2 and at.y > rect.end.y - .021:
			continue
		if side == 3 and at.x < rect.position.x + .021:
			continue
		visible_sides.append(side)
	return visible_sides
