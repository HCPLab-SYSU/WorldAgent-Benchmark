extends RefCounted
## 镜头存档只包含值类型。飞行可带一份返回镜头，不能套入第二层飞行。
const LensBook = preload("res://camera/marks.gd")
const Routes = preload("res://world/routes.gd")
const FIELDS = {
	"room": TYPE_STRING, "mode": TYPE_STRING, "anchor": TYPE_VECTOR3,
	"yaw": TYPE_FLOAT, "tilt": TYPE_FLOAT, "span": TYPE_FLOAT, "radius": TYPE_FLOAT,
	"subject": TYPE_STRING, "close": TYPE_BOOL, "eyes": TYPE_BOOL,
	"prop": TYPE_STRING, "context": TYPE_BOOL, "_eye": TYPE_VECTOR3, "_head_turn": TYPE_VECTOR2,
	"_follow": TYPE_DICTIONARY, "_before_flight": TYPE_DICTIONARY
}
const FOLLOW_FIELDS = {
	"normal": TYPE_VECTOR3, "portrait": TYPE_VECTOR3, "eyes": TYPE_BOOL,
	"close": TYPE_BOOL, "inactive": TYPE_STRING
}


static func _matches(d: Dictionary, fields: Dictionary) -> bool:
	if d.size() != fields.size() or d.is_typed():
		return false
	for key in d:
		if typeof(key) != TYPE_STRING or typeof(d[key]) != fields.get(key, -1):
			return false
	return true


static func _framing(view: Vector3, portrait: bool) -> bool:
	if not view.is_finite() or absf(view.x) > TAU * 2. or view.y < 0. or view.y > 1.47:
		return false
	# 单精度向量在滚轮切换的边界可能发生舍入。
	return (view.z >= .289 and view.z <= 1.861) if portrait else (view.z >= 1.859 and view.z <= 27.)


static func _follow_valid(d: Dictionary) -> bool:
	var f: Dictionary = d._follow
	if not Routes.GAIT.has(d.subject) or not _matches(f, FOLLOW_FIELDS):
		return false
	if not _framing(f.normal, false) or f.inactive not in ["", "dead", "out"]:
		return false
	if f.portrait != Vector3.ZERO and not _framing(f.portrait, true):
		return false
	if f.close and f.inactive == "" and f.portrait == Vector3.ZERO:
		return false
	if d.eyes != (f.eyes and f.inactive == "") or d.close != (f.close and not f.eyes and f.inactive == ""):
		return false
	if f.inactive == "out":
		return d.room == "estates" and d.radius >= 4. and d.span == 46.
	if d.room in ["all", "estates", "landing", "salon"] or not d.context:
		return false
	if d.eyes:
		return d.span == 75. and d.radius == .01
	if d.radius != 0. or d.span > 27.:
		return false
	if f.inactive == "dead":
		return d.span >= 2.5
	return d.span <= 1.861 if d.close else d.span >= 1.859


static func valid(d: Dictionary, stage, nested := false) -> bool:
	if not _matches(d, FIELDS) or d.mode not in ["explore", "film", "follow", "fly"]:
		return false
	if not stage.directory.has(d.room) and not LensBook.ROOMS.has(d.room):
		return false
	if d.prop != "":
		if d.mode != "explore" or not LensBook.ITEMS.has(d.prop) or not stage.has_commission(d.prop, d.room):
			return false
		if LensBook.ITEMS[d.prop][1] != d.room or d.radius != 0.:
			return false
	for key in ["yaw", "tilt", "span", "radius"]:
		if not is_finite(d[key]):
			return false
	if absf(d.yaw) > TAU * 2. or absf(d.tilt) > 1.47 or d.radius < 0. or d.radius > 119.:
		return false
	if d.span < .289 or d.span > 87. or not d.anchor.is_finite():
		return false
	if d.anchor != d.anchor.clamp(Vector3(-69., .12, -67.), Vector3(77., 67., 85.)):
		return false
	var head: Vector2 = d._head_turn
	if not head.is_finite() or absf(head.x) > 127. or head.y < -66. or head.y > 64.:
		return false
	if d.mode != "fly" and (not d._before_flight.is_empty() or d._eye != Vector3.ZERO):
		return false
	if d.mode == "follow":
		return _follow_valid(d)
	if not d._follow.is_empty() or d.subject != "" or d.eyes or d.close or head != Vector2.ZERO:
		return false
	if d.mode == "fly":
		return (
			not nested and d.context and d.room != "all" and d.anchor == d._eye
			and d.span >= 24. and d.radius == .01 and valid(d._before_flight, stage, true)
		)
	if d.radius > 0.:
		return d.radius >= 1. and d.span >= 1. and d.span <= 80.
	return d.span <= (80. if d.room == "all" else 27.)
