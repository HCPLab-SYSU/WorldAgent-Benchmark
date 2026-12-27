extends SceneTree
## godot --headless --audio-driver Dummy --path game --script ../checks/cinema/sets/blocking.gd
## 用实际步行净距图检查直线走位、脚底高度和主机位。投影构图另见镜头检查。
const Walk = preload("res://explore/promenade.gd")
const Sets = preload("res://cinema/sets.gd")
const EXPECTED := [
	"hall", "hearth", "stair", "west", "east", "piano", "arch", "dinner",
	"kitchen", "sick", "court", "glass", "gate", "study", "merchant", "salon",
]
var failures := 0
var min_gap := INF
var min_clearance := INF
var min_sight := INF
var min_walk := INF
var max_walk := 0.
var rooms := {}


func _check(ok: bool, detail: String):
	if not ok:
		failures += 1
		printerr(detail)


func _xz(p: Vector3) -> Vector2:
	return Vector2(p.x, p.z)


func _test(key: String, stage: Dictionary, field: Walk.Field, snow: Walk.Field):
	var slots: Array = stage.slots
	var marks: Array = stage.marks
	if slots.size() != 4 or marks.size() != 4 or not rooms.has(stage.room):
		_check(false, key + " 站位数量或房间不符")
		return
	var center := (_xz(slots[0]) + _xz(slots[1])) * .5
	var axis := (_xz(slots[1]) - _xz(slots[0])).normalized()
	var eye := center + Vector2(-axis.y, axis.x) * float(stage.side) * float(stage.distance)
	var bounds: Rect2 = rooms[stage.room]
	# 开门时门洞在净距图上可通过，室内仍额外避开四围墙线与门扇。
	var indoor: bool = stage.room not in ["courtyard", "gate"]
	_check(not indoor or bounds.grow(-.3).has_point(eye), key + " 主机位超出房间")
	for i in slots.size():
		var a: Vector3 = marks[i]
		var b: Vector3 = slots[i]
		var label := "%s[%d] " % [key, i]
		var length := a.distance_to(b)
		min_walk = minf(min_walk, length)
		max_walk = maxf(max_walk, length)
		_check(length >= 1.2 and length <= 2., label + "入场距离异常")
		var clearance := INF
		var error := 0.
		var steps := maxi(1, ceili(length / .02))
		for j in steps + 1:
			var p := a.lerp(b, float(j) / steps)
			var ground := 3.88 if stage.room == "salon" else snow.sample(_xz(p))
			error = maxf(error, absf(ground - p.y))
			clearance = minf(clearance, field.sample(_xz(p)))
		min_clearance = minf(min_clearance, clearance)
		_check(error <= .025, label + "地面高差 %.3f" % error)
		_check(clearance >= .36, label + "走位净距 %.3f" % clearance)
		var area := bounds.grow(-.45)
		_check(area.has_point(_xz(a)) and area.has_point(_xz(b)), label + "靠墙或越界")
		# 两段独立求最近点，覆盖不同起步时刻及任意一人原地站定的组合。
		for k in i:
			var pair := Geometry2D.get_closest_points_between_segments(
				_xz(a), _xz(b), _xz(marks[k]), _xz(slots[k])
			)
			var gap := pair[0].distance_to(pair[1])
			min_gap = minf(min_gap, gap)
			_check(gap >= .9, label + "与 %d 走位太近 %.3f" % [k, gap])
		var sight := INF
		steps = maxi(1, ceili(eye.distance_to(_xz(b)) / .02))
		for j in steps + 1:
			sight = minf(sight, field.sample(eye.lerp(_xz(b), float(j) / steps)))
		min_sight = minf(min_sight, sight)
		_check(sight >= .3, label + "主机位视线净距 %.3f" % sight)


func _initialize():
	var file := FileAccess.open(Walk.DATA, FileAccess.READ)
	var ground := Walk.Field.new(file)
	var gallery := Walk.Field.new(file)
	var snow := Walk.Field.new(file)
	file.close()
	var manor = JSON.parse_string(FileAccess.get_file_as_string("res://art/estate/manor.json"))
	for r in manor.directory:
		rooms[r.id] = Rect2(r.x - r.w / 2., r.z - r.d / 2., r.w, r.d)
	rooms.salon = Rect2(-19.499, -5.9, 11., 9.)
	var story = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	for scene in story.scenes:
		_check(scene.place in Sets.SETS, "场次缺少布景 " + scene.key)
		_check(scene.actors.size() <= Sets.SETS[scene.place].slots.size(), "站位不足 " + scene.key)
	for expected in [[20, "coat", "hall"], [21, "prints", "arch"], [30, "letter", "hall"]]:
		var scene: Dictionary = story.scenes[expected[0]]
		_check(scene.key == expected[1] and scene.place == expected[2], "场次错位 " + scene.key)
	_check(story.scenes[30].actors == ["detective", "pianist", "writer"], "宣读时三人站位次序")
	for key in EXPECTED:
		_check(key in Sets.SETS, "缺少场景 " + key)
	for key in Sets.SETS:
		var stage: Dictionary = Sets.SETS[key]
		_test(key, stage, gallery if stage.room == "salon" else ground, snow)
	print("电影调度 %d 场，走位 %.3f–%.3f m，最小间距 %.3f m，走位净距 %.3f m，视线净距 %.3f m，失败 %d" % [
		Sets.SETS.size(), min_walk, max_walk, min_gap, min_clearance, min_sight, failures
	])
	quit(1 if failures else 0)
