extends RefCounted
## 两张北向测绘图共用建筑的 X、Z 坐标。档案暂停期间只显示当前采样的人物。
const Lang = preload("res://locale/language.gd")

const FLOOR := Color("23393e")
const PASSAGE := Color("172e35")
const WALL := Color("c6ad7d")
const PALE := Color("96dad1")
const GROUND := Color("11252d")
const SCALE := 10.
const UPPER := 13.
const VERTICAL := ["west", "east", "rear"]
const EXTERIOR := ["gate", "courtyard", "garden"]
var _doors: Array[Vector3] = []
var _focus := ""


func open(a):
	_focus = a.rig.room
	if not _doors.is_empty():
		return
	# 相邻两间会各自记录同一道门。合并锚点后再在共墙上开口。
	for section in a.stage.record.assets:
		for part in section.parts:
			if part.kind == "door":
				var p: Array = part.anchor
				var door := Vector3(snappedf(p[0], .001), int(part.side) % 2, snappedf(p[2], .001))
				if door not in _doors:
					_doors.append(door)


func draw(g, a, r: Rect2):
	if _doors.is_empty():
		open(a)
	var chart := Rect2(r.position, Vector2(r.size.x - 402., r.size.y))
	var side := Rect2(r.end.x - 366., r.position.y, 366., r.size.y)
	var base := chart.position + Vector2(314, 212)
	var loft := side.position + Vector2(268, 85)
	var eye := Vector2.INF
	var upper: bool = a.rig.room in ["salon", "landing"]
	if a.roaming or a.rig.mode == "fly" or a.rig.eyes:
		var at := Vector2(a.rig.anchor.x, a.rig.anchor.z)
		if upper:
			eye = loft + at * UPPER
		else:
			eye = base + _ground_offset(at)
	var rooms := {}
	for id in a.stage.directory:
		var bounds: Rect2 = a.stage.directory[id].rect
		if id == "salon":
			rooms[id] = Rect2(loft + bounds.position * UPPER, bounds.size * UPPER)
		else:
			rooms[id] = Rect2(base + bounds.position * SCALE, bounds.size * SCALE)
	rooms.garden = Rect2(base + Vector2(-62, 208), Vector2(124, 77))
	rooms.landing = Rect2(loft + Vector2(-8.499, -5.885) * UPPER, Vector2(14.929, 5.125) * UPPER)
	_focus = a.rig.room
	for id in rooms:
		if g.register(rooms[id], "room/" + id):
			_focus = id
	if g.register(Rect2(rooms.landing.position + Vector2(23, 75), Vector2(146, 36)), "room/landing"):
		_focus = "landing"
	var counts := {}
	var rows := {}
	for id in a.cast.LABELS:
		if a.state.poses[id].status == "out":
			continue
		var place: String = a.places[id]
		counts[place] = counts.get(place, 0) + 1
		var i := rows.size()
		var cell := Rect2(side.position + Vector2((i % 2) * 186., 190. + floori(i * .5) * 50.), Vector2(180, 48))
		rows[id] = cell
		if g.register(cell, "person/" + id):
			_focus = place
	_ground(g, a, chart, base, rooms, eye)
	_gallery(g, loft, rooms)
	for id in rooms:
		_label(g, a, id, rooms[id], eye, counts.get(id, 0))
	if eye.is_finite():
		_arrow(g, eye, a.rig.yaw)
	_roster(g, a, side, rows, counts.get(_focus, 0))


func _ground_offset(at: Vector2) -> Vector2:
	# 宅邸内统一比例。仅在建筑边界外压缩雪地，保留步行范围内的相对位置。
	var p := at * SCALE
	if at.x < -26.:
		p.x = remap(at.x, -26., -36., -260., -298.)
	if at.x > 29.:
		p.x = remap(at.x, 29., 38., 290., 338.)
	if at.y < -18.:
		p.y = remap(at.y, -18., -28., -180., -196.)
	if at.y > 36.:
		p.y = remap(at.y, 36., 46., 360., 379.)
	return p.clamp(Vector2(-298, -196), Vector2(338, 379))


func _ground(g, a, chart: Rect2, base: Vector2, rooms: Dictionary, eye: Vector2):
	g.cartouche(chart, GROUND, Color("63848066"), 7.)
	var compass := chart.position + Vector2(610, 62)
	var title := chart.position + Vector2(30, 37)
	var key := chart.position + Vector2(38, 516)
	var heading := Rect2(title - Vector2(22, 31), Vector2(145, 60))
	var legend := Rect2(key - Vector2(26, 34), Vector2(289, 96))
	for i in range(-6, 8):
		var x := base.x + 50 * i
		g.edge(Vector2(x, chart.position.y + 5), Vector2(x, chart.end.y - 5), Color("94bdbd0c"))
	for i in range(-4, 8):
		var y := base.y + 50 * i
		g.edge(Vector2(chart.position.x + 5, y), Vector2(chart.end.x - 5, y), Color("94bdbd0c"))
	for tree in a.stage.record.trees:
		var p := base + _ground_offset(Vector2(tree[0], tree[1]))
		if p.distance_to(compass) > 57. and not heading.has_point(p) and not legend.has_point(p) and chart.grow(-23.).has_point(p):
			_pine(g, p, clampf(tree[2] * 14., 8., 21.))
	for pair in [[Vector2(-185, -130), Vector2(0, -130)], [Vector2(0, -130), Vector2(0, -60)],
			[Vector2(0, 100), Vector2(0, 320)], [Vector2(0, 175), Vector2(65, 175)],
			[Vector2(0, 320), Vector2(65, 320)]]:
		g.draw_dashed_line(base + pair[0], base + pair[1], Color("cab68791"), 1.4, 5.)
	for id in rooms:
		if id in ["salon", "landing"]:
			continue
		var b: Rect2 = rooms[id]
		if id in EXTERIOR:
			g.cartouche(b.grow(-3.), Color("734735") if _focus == id else GROUND, g.GOLD if _focus == id else Color("78948d80"), 12.)
		else:
			_walls(g, b, id == _focus, id in VERTICAL or id == "corridor")
	# 梯脚在大厅东北角。平面图上的梯段与实际行走路径同向。
	_stairs(g, base + Vector2(34.9, -25), 22., 32.)
	for door in _doors:
		_opening(g, base + Vector2(door.x, door.z) * SCALE, Vector2.DOWN if door.y else Vector2.RIGHT)
	if eye.distance_to(compass) > 62.:
		_compass(g, compass)
	if not heading.has_point(eye):
		g.word("I", title.x, title.y, 27, g.GOLD, g.roman)
		g.word("首 层", title.x + 28., title.y, 17 if Lang.en else 20, g.PAPER, g.song)
	if not legend.has_point(eye):
		_opening(g, key, Vector2.RIGHT)
		g.word("门洞", key.x + 21, key.y, 15, g.TEXT)
		_stairs(g, key + Vector2(97, 0), 16., 21.)
		g.word("楼梯", key.x + 118, key.y, 15, g.TEXT)
		g.rhombus(key + Vector2(191, 0), 4., g.GOLD)
		g.word("有人", key.x + 206, key.y, 15, g.TEXT)
		var hint := "点选房间前往" if a.roaming else "点选房间切换视角"
		if eye.is_finite():
			_arrow(g, key + Vector2(0, 40), -.52)
			g.word("当前位置", key.x + 21, key.y + 40, 15, PALE)
			g.word(hint, key.x + 113, key.y + 40, 15, g.MUTE)
		else:
			g.word(hint, key.x - 7, key.y + 40, 15, g.MUTE)


func _walls(g, b: Rect2, active: bool, passage := false):
	g.draw_rect(b, Color("744532") if active else (PASSAGE if passage else FLOOR))
	g.draw_rect(b.grow(-3.5), Color("efd7a230"), false, 1.)
	g.draw_rect(b, g.GOLD if active else WALL, false, 1.6)


func _opening(g, p: Vector2, d: Vector2):
	var n := d.orthogonal()
	g.edge(p - d * 8., p + d * 8., PASSAGE, 10.)
	for s in [-1., 1.]:
		var q: Vector2 = p + d * 7. * s
		g.edge(q - n * 4., q + n * 4., WALL, 1.6)
	g.edge(p - n * 5., p + n * 5., PALE, 1.8)


func _stairs(g, p: Vector2, width: float, height: float):
	var r := Rect2(p - Vector2(width, height) * .5, Vector2(width, height))
	g.draw_rect(r, PASSAGE)
	g.draw_rect(r, WALL, false, 1.)
	for i in range(1, 6):
		var y := r.position.y + height * i / 6.
		g.edge(Vector2(r.position.x, y), Vector2(r.end.x, y), g.RULE)
	g.edge(p + Vector2(0, height * .36), p - Vector2(0, height * .3), g.PAPER, 1.4)
	for s in [-1, 1]:
		g.edge(p - Vector2(0, height * .34), p + Vector2(3.5 * s, 0), g.PAPER, 1.4)


func _gallery(g, loft: Vector2, rooms: Dictionary):
	_walls(g, rooms.salon, _focus == "salon")
	# 过西墙后须沿折廊向南，才到会客室的门。留出楼梯和侧廊间的栏杆。
	var rail := PackedVector2Array()
	for p in [Vector2(-8.5, -5.86), Vector2(6.43, -5.86), Vector2(6.43, -.84),
			Vector2(4.76, -.84), Vector2(4.76, -4.06), Vector2(2.21, -4.06),
			Vector2(-6.47, -4.06), Vector2(-6.47, -1.42), Vector2(-8.5, -1.42), Vector2(-8.5, -5.86)]:
		rail.append(loft + p * UPPER)
	var active := _focus == "landing"
	g.draw_colored_polygon(rail, Color("744532") if active else FLOOR)
	g.draw_polyline(rail, g.GOLD if active else WALL, 1.6, true)
	_stairs(g, loft + Vector2(3.49, -2.41) * UPPER, 32., 43.)
	for i in 6:
		var x := loft.x + 10. + 3.6 * i
		g.edge(Vector2(x, loft.y - 74.), Vector2(x, loft.y - 54.), WALL)
	var turn := loft + Vector2(-7.48, -4.96) * UPPER
	g.edge(loft + Vector2(45, -64), turn, PALE, 1.6)
	g.edge(turn, turn + Vector2(0, 31), PALE, 1.6)
	g.edge(turn + Vector2(0, 31), turn + Vector2(-12, 31), PALE, 1.6)
	_opening(g, loft + Vector2(-8.5, -2.58) * UPPER, Vector2.DOWN)


# 两幅地图按相同字形测量。窄廊沿长轴读，卧房等长名称在词间换行。
static func map_label(font: Font, title: String, box: Vector2, fs: int) -> Dictionary:
	var vertical := box.x < 32.
	var width := (box.y if vertical else box.x) - 9.
	var rows := PackedStringArray([title])
	if (vertical or box.y > 45.) and font.get_string_size(title, 0, -1, fs).x > width:
		var cut := title.find(" ")
		if cut > 0:
			rows = PackedStringArray([title.left(cut), title.substr(cut + 1)])
			if vertical:
				fs = mini(fs, floori((box.x - 6.) * .5) - 1)
	var length := 0.
	while true:
		length = 0.
		for row in rows:
			length = maxf(length, font.get_string_size(row, 0, -1, fs).x)
		if length <= width or fs <= 11:
			break
		fs -= 1
	var size := Vector2(length, (fs + 1.) * rows.size())
	return {"rows": rows, "vertical": vertical, "fs": fs, "size": Vector2(size.y, size.x) if vertical else size}


static func draw_label(g, label: Dictionary, p: Vector2, ink: Color, shadow := false):
	if label.vertical:
		g.draw_set_transform(p, -PI * .5)
		p = Vector2.ZERO
	for i in label.rows.size():
		var y: float = p.y + (i - (label.rows.size() - 1) * .5) * (label.fs + 1.)
		g.word(label.rows[i], p.x, y, label.fs, ink, g.song, 1, -1., shadow)
	if label.vertical:
		g.draw_set_transform(Vector2.ZERO)


func _label(g, a, id: String, box: Rect2, eye: Vector2, count: int):
	var p := box.get_center()
	var ink: Color = g.PAPER if _focus != id else Color("fff0c9")
	var title := Lang.text(a.stage.label(id))
	if id == "landing":
		p = box.position + Vector2(96, 93)
		g.mid("Ⅱ  ·  二层折廊", p, 18, g.GOLD if _focus == id else ink, g.song)
		return
	if Lang.en:
		var fit := map_label(g.song, title, box.size, 15 if id in VERTICAL else 16)
		if id == "hall":
			p.y += 12.
		if Rect2(p - fit.size * .5, fit.size).grow(15.).has_point(eye):
			var side := 1. if eye.y >= box.get_center().y else -1.
			if id in VERTICAL:
				var room := box.size.y * .5 + absf(eye.y - box.get_center().y) - 12.
				fit = map_label(g.song, title, Vector2(box.size.x, room), 15)
			elif fit.size.y + 19. > box.size.y * .5 + absf(eye.y - box.get_center().y):
				fit = map_label(g.song, title, Vector2(box.size.x, 40.), 15)
			if id == "shed":
				p.y = box.end.y + 18.
				g.edge(Vector2(p.x, box.end.y), p - Vector2(0, 10), g.BRASS)
				g.register(Rect2(p - fit.size * .5, fit.size).grow(3.), "room/" + id)
			elif id in ["corridor", "vestibule"]:
				# 低矮房间留给眼位，文字移到图外的空白处。
				var anchor := Vector2(box.end.x + 31., p.y) if id == "corridor" else Vector2(box.position.x, p.y)
				if id == "vestibule":
					anchor = Vector2(box.position.x, box.end.y + 9.)
				var direction := 1. if id == "corridor" else -1.
				p = anchor + Vector2(direction * (fit.size.x * .5 + 14.), 0.)
				g.edge(anchor, anchor + Vector2(direction * 10., 0.), g.BRASS)
				g.register(Rect2(p - fit.size * .5, fit.size).grow(3.), "room/" + id)
			else:
				p.y = box.get_center().y - side * (box.size.y * .5 - fit.size.y * .5 - 6.)
		draw_label(g, fit, p, ink)
	elif id in VERTICAL:
		p.y += {"west": -49., "east": 56., "rear": 82.}[id]
		if absf(eye.y - p.y) < 36. and absf(eye.x - p.x) < 24.:
			p.y += 86. if id == "west" else -68.
		for i in title.length():
			g.mid(title[i], p + Vector2(0, i * 19. - 9.5), 15, ink, g.song)
	else:
		var size := 16 if box.size.y < 56. else 17
		if id == "hall":
			p.y += 12.
		if absf(p.y - eye.y) < 25. and absf(p.x - eye.x) < title.length() * size * .5 + 15.:
			if id == "hall":
				p = box.get_center() + (Vector2(-18, -20) if eye.y > box.get_center().y else Vector2(0, 31))
			elif id == "corridor" or id == "shed":
				# 廊心与柴棚无法并排放下眼位和全名，移至外墙旁并引线。
				if id == "corridor":
					p.x = box.end.x + 84.
					g.edge(Vector2(box.end.x + 31., p.y), p - Vector2(37, 0), g.BRASS)
				else:
					p.x = box.position.x - 31.
					g.edge(p + Vector2(19, 0), Vector2(box.position.x - 1., p.y), g.BRASS)
				g.register(Rect2(p - Vector2(title.length() * 8, 11), Vector2(title.length() * 16, 22)), "room/" + id)
			elif id == "vestibule":
				p.x += (box.size.x * .5 - title.length() * size * .5 - 7.) * (1. if eye.x <= p.x else -1.)
			else:
				var inset := minf(16., box.size.y * .5 - 22.)
				p.y = box.position.y + inset if eye.y >= box.get_center().y else box.end.y - inset
		g.mid(title, p, size, ink, g.song)
	if count and box.size.y > 45.:
		var dot := box.position + Vector2(11, 11)
		var inset := Vector2(17, 15) if id in EXTERIOR else Vector2(11, 11)
		for corner in [box.position + inset, box.end - inset, Vector2(box.position.x + inset.x, box.end.y - inset.y)]:
			dot = corner
			if dot.distance_to(eye) > 18. and absf(dot.y - p.y) > 16.:
				break
		g.rhombus(dot, 3.7, g.GOLD)
	elif count:
		var dot := Vector2(box.end.x - 9., box.position.y + 8.)
		if dot.distance_to(eye) < 17. or absf(p.x - dot.x) < 18.:
			dot.x = box.position.x + 9.
		if dot.distance_to(eye) < 17.:
			dot.y = box.end.y - 8.
		g.rhombus(dot, 3.4, g.GOLD)


func _roster(g, a, side: Rect2, rows: Dictionary, count: int):
	var o := side.position
	g.edge(o + Vector2(0, 140), o + Vector2(side.size.x, 140), g.RULE)
	g.word(a.stage.label(_focus), o.x, o.y + 166, 21, g.GOLD, g.song)
	var hint := "点击人物跟随"
	if count > 0:
		hint = Lang.text("%d 人在场  ·  点击人物跟随") % count
	g.word(hint, side.end.x, o.y + 166, 14, g.MUTE, g.sans, 2)
	for id in rows:
		var cell: Rect2 = rows[id]
		var p := cell.position + Vector2(22, 24)
		var hot := cell.has_point(g.cursor)
		var here: bool = a.places[id] == _focus
		if hot:
			g.cartouche(cell, g.GLOW, g.RULE, 5.)
		g.face(id, p, 17.5, g.GOLD if here or hot else g.RULE)
		g.word(a.cast.LABELS[id], p.x + 31, p.y - 9, 16, g.GOLD if hot or here else g.PAPER, g.song)
		g.word(a.stage.label(a.places[id]), p.x + 31, p.y + 11, 13, g.GOLD if here else g.MUTE)
		if here:
			g.rhombus(p + Vector2(145, -9) if Lang.en else p + Vector2(136, 0), 3.7, g.GOLD)
	for i in 2:
		var id: String = ["all", "estates"][i]
		var button := Rect2(o.x + 190. * i, side.end.y - 45., 176., 43.)
		g.button(button, ["全馆剖面", "庄园外景"][i], "room/" + id, a.rig.room == id, 17)


func _arrow(g, p: Vector2, yaw: float):
	var d := Vector2.UP.rotated(-yaw)
	var n := d.orthogonal()
	g.draw_circle(p, 12., g.INK, true, -1., true)
	g.draw_arc(p, 11., 0., TAU, 36, PALE, 1.1, true)
	g.draw_colored_polygon(PackedVector2Array([p + d * 10., p - d * 6. + n * 5.5, p - d * 3., p - d * 6. - n * 5.5]), PALE)


func _compass(g, p: Vector2):
	g.mid("N", p - Vector2(0, 39), 17, g.GOLD, g.roman)
	g.draw_arc(p, 20., 0., TAU, 64, g.RULE, 1., true)
	for i in 16:
		var d := Vector2.from_angle(i * TAU / 16.)
		g.edge(p + d * 17., p + d * 22., g.RULE)
	for i in 4:
		var d := Vector2.UP.rotated(i * PI * .5)
		var tip := p + d * (29. if i == 0 else 23.)
		g.draw_colored_polygon(PackedVector2Array([p, tip, p + d.orthogonal() * 5.]), g.GOLD if i == 0 else g.BRASS)
		g.edge(tip, p - d.orthogonal() * 5., g.RULE)


func _pine(g, p: Vector2, radius: float):
	var c := Color("6f9e8e49")
	for i in 8:
		var d := Vector2.from_angle(i * TAU / 8.)
		var n := d.orthogonal()
		var length := radius * (1. if i % 2 == 0 else .74)
		g.edge(p, p + d * length, c)
		for s in [-1., 1.]:
			g.edge(p + d * length * .39, p + (d * .72 + n * s * .18) * length, c)
