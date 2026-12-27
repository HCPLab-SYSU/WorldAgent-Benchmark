extends RefCounted
## Coarse lens collision in world metres. Cache fitted furniture, not
## sides/roofs (the estate removes those itself for cutaway views).
const Venues = preload("venues.gd")
const PAD := .087
var solids: Array[AABB] = []
var _fixed := {}
var _movable := {}


func install(estate, dressing, room: String) -> void:
	var key: String = Venues.ROOMS[room]
	if not _fixed.has(key):
		var fixed: Array[AABB] = []
		var section = estate.sections.get(key)
		if section:
			for part in section.parts:
				if part.kind in ["objects", "prop", "fan"]:
					_collect(part.view, fixed)
			if section._hall:
				_collect(section._hall, fixed)
		elif key in ["gate", "courtyard"]:
			# Outdoor dialogue keeps the estate shell intact. These logical
			# areas have no mesh section of their own. Keep the camera out
			# of adjacent buildings; do not apply this to indoor cutaways.
			var floor_area: Rect2 = estate.directory[key].rect
			for adjacent in estate.directory.values():
				var footprint: Rect2 = adjacent.rect
				if adjacent.id == "salon" or adjacent.h <= 0. or not floor_area.grow(6.).intersects(footprint):
					continue
				var start := Vector3(footprint.position.x, 0., footprint.position.y)
				var span := Vector3(footprint.size.x, adjacent.h, footprint.size.y)
				fixed.append(AABB(start, span).grow(PAD))
		_fixed[key] = fixed
		# Group only by individual prop. A desk and a nearby screen must
		# not fill the gap between them with a fictitious solid.
		var props := {}
		for item in dressing.props.values():
			var boxes: Array[AABB] = []
			_collect(item, boxes)
			if not boxes.is_empty():
				props[item] = boxes
		_movable[key] = props
	solids.assign(_fixed[key])
	for item in _movable[key]:
		if item.visible:
			solids.append_array(_movable[key][item])


func _collect(root: Node3D, boxes: Array[AABB]) -> void:
	if root is MeshInstance3D or root is MultiMeshInstance3D:
		_include(root.global_transform * (root as VisualInstance3D).get_aabb(), boxes)
	for child in root.get_children():
		if child is Node3D:
			_collect(child, boxes)


static func _include(box: AABB, boxes: Array[AABB]) -> void:
	# Large merged room meshes include empty air between separate pieces.
	# Omit them, floor coverings, and small details already inside a prop.
	var size := box.size
	if box.end.y < .59 or box.position.y > 3.65 or maxf(size.x, size.z) > 3.9:
		return
	if size.x * size.z > 6.5 or size.length_squared() < .0225:
		return
	if size.y < .042 and minf(size.x, size.z) < .15:
		return
	var padded := box.grow(PAD)
	for i in range(boxes.size() - 1, -1, -1):
		if boxes[i].encloses(padded):
			return
		if padded.encloses(boxes[i]):
			boxes.remove_at(i)
	boxes.append(padded)


# First collision travelling outwards from the focus. The frame remains
# at its original scale if nothing intervenes. Ignore the focus object's
# own envelope (for example a desk during an inspection).
func reach(aim: Vector3, eye: Vector3) -> float:
	var nearest := 1.
	var length := maxf(.001, aim.distance_to(eye))
	for box in solids:
		if box.has_point(aim):
			if box.has_point(eye):
				return 0.
			continue
		var hit = box.intersects_segment(aim, eye)
		if hit != null:
			nearest = minf(nearest, maxf(.0, aim.distance_to(hit) - .034) / length)
	return nearest


# A straight line above a low desk is valid; a face behind a high cabinet
# is not. Test each featured actor, not just the midpoint between them.
func blocked(target: Vector3, eye: Vector3) -> bool:
	for box in solids:
		if box.has_point(eye):
			return true
		if not box.has_point(target) and box.intersects_segment(target, eye) != null:
			return true
	return false
