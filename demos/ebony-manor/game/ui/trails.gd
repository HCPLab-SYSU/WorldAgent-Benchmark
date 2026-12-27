extends RefCounted
## 人物行踪。档案打开时回放暂停，仅在切换人物或时刻时取样。
const Trails = preload("res://world/trails.gd")
const Clock = preload("res://world/chronicle.gd")
const Lang = preload("res://locale/language.gd")
const Atlas = preload("res://ui/atlas.gd")
const PAGE := 7
const ROW := 70.
const TRACE := Color("84c7bf")
var _role := "butler"
var _page := 0
var _view := {}
var _anchors := {}
var _bounds := Rect2()
var _english := false


func open(a):
	if a.rig.subject in a.recording.order:
		_role = a.rig.subject
	_page = 0
	_refresh(a)


func _refresh(a):
	if _view.is_empty() or _view.role != _role or _view.time != a.reel.position:
		_view = Trails.read(a.recording, _role, a.reel.position)
		_anchors.clear()
		_page = 0


func _last_page() -> int:
	return maxi(0, ceili(_view.segments.size() / float(PAGE)) - 1)


func act(a, tag: String):
	if tag.begins_with("role/"):
		var next := tag.trim_prefix("role/")
		if next in a.recording.order:
			_role = next
			_page = 0
	_refresh(a)
	match tag.get_slice("/", 0):
		"older":
			_page = mini(_page + 1, _last_page())
		"newer":
			_page = maxi(_page - 1, 0)
		"home":
			a.visit_moment(0., _role)
		"now":
			if _view.status != "out":
				a.visit_moment(_view.time, _role)
		"start", "mid":
			var index := tag.get_slice("/", 1)
			if not index.is_valid_int() or index.to_int() < 0 or index.to_int() >= _view.segments.size():
				return
			var seg = _view.segments[index.to_int()]
			var time = (seg.start + seg.end) * .5 if tag.begins_with("mid/") else seg.start
			a.visit_moment(time, _role)


func _place(a, p: Vector2) -> String:
	return Lang.text(a.stage.label(a.stage.locate(p.x, p.y)))


func _status(a) -> String:
	if _view.status == "out":
		return "已离开庄园"
	var place := _place(a, _view.point)
	if _view.status == "dead":
		return Lang.text("%s · 已故") % place
	if _view.segments and not _view.segments[-1].complete:
		return Lang.text("行进中 · %s") % place
	return Lang.text("停留在%s") % place


func draw(g, a, r: Rect2):
	_refresh(a)
	var x := r.position.x
	var y := r.position.y
	var roles: Array = a.cast.LABELS.keys()
	var spacing := r.size.y / roles.size()
	for i in roles.size():
		var id = roles[i]
		var cell := Rect2(x, y + spacing * i, 138., spacing - 2.)
		var hot = g.register(cell, "trail/role/" + id)
		var center := cell.get_center().y
		if hot or id == _role:
			g.cartouche(cell, g.GLOW, g.BRASS if id == _role else Color.TRANSPARENT, 5.)
		if id == _role:
			g.rhombus(Vector2(x + 125., center), 4., g.GOLD)
		g.face(id, Vector2(x + 24., center), 16., g.GOLD if id == _role else g.RULE)
		var title := Lang.text(a.cast.LABELS[id])
		var fs := 16
		while Lang.en and fs > 12 and g.sans.get_string_size(title, 0, -1, fs).x > 71.:
			fs -= 1
		g.word(title, x + 49., center, fs, g.GOLD if hot or id == _role else g.TEXT)
	x += 160.
	var role := Lang.text(a.cast.LABELS[_role])
	var inset := maxf(114., g.song.get_string_size(role, 0, -1, 23).x + 16.) if Lang.en else 114.
	g.word(role, x, y + 23., 23, g.GOLD, g.song)
	g.word(_status(a), x + inset, y + 23., 17, g.TEXT)
	if _view.status != "out":
		g.button(Rect2(x + 385., y + 3., 111., 40.), "查看此刻" if _view.status == "dead" else "此刻跟随", "trail/now")
	var focus := _list(g, a, Vector2(x + 520., y))
	_map(g, a, Rect2(x, y + 58., 496., 490.), focus)
	_legend(g, Vector2(x, y + 583.), focus)


func _list(g, a, p: Vector2) -> int:
	var count: int = _view.segments.size()
	var latest := count - 1 - _page * PAGE
	var focus := latest
	var x := p.x
	var y := p.y
	g.word(Lang.text("已过 %s") % Clock.stamp(_view.time), x, y + 23., 21, g.GOLD, g.song)
	g.word(Lang.text("共 %d 段") % count, x + 165., y + 23., 16, g.MUTE)
	g.button(Rect2(x + 278., y + 3., 112., 40.), "回到开场", "trail/home")
	g.edge(p + Vector2(0, 58), p + Vector2(390, 58))
	if count == 0:
		var center := p + Vector2(195., 234.)
		g.face(_role, center, 67.)
		g.draw_arc(center, 75., 0., TAU, 72, g.RULE, 1., true)
		g.mid("截至此刻，尚无移动记录", center + Vector2(0, 125), 20, g.PAPER, g.song)
		g.mid(Lang.text("起点    00:00    %s") % _place(a, _view.origin), center + Vector2(0, 167), 16, g.MUTE)
		g.flour(center + Vector2(0, 224), 84.)
		return -1
	var bounds := Rect2(x, y + 58., 390., ROW * mini(PAGE, latest + 1))
	if bounds.has_point(g.cursor):
		focus = latest - floori((g.cursor.y - bounds.position.y) / ROW)
	for line in mini(PAGE, latest + 1):
		var i := latest - line
		var row := Rect2(x, bounds.position.y + ROW * line, 390., ROW)
		var seg = _view.segments[i]
		var active := i == focus
		var cy := row.get_center().y
		g.register(row, "trail/start/" + str(i))
		if active:
			g.draw_rect(row, g.GLOW)
		g.edge(row.end - Vector2(390, 0), row.end, Color("a0845655"))
		g.word("%02d" % (i + 1), x + 22., cy, 18, g.GOLD if active else g.BRASS, g.roman, 1)
		var from := _place(a, seg.path[0])
		var label := Lang.text("%s  →  途中") % from
		var until := Lang.text("此刻")
		if seg.complete:
			var to := _place(a, seg.path[-1])
			label = from + "  →  " + to if from != to else Lang.text("%s内移动") % from
			until = Clock.stamp(seg.end)
		g.word(label, x + 48., cy - (16. if Lang.en else 13.), 17, g.GOLD if active else g.PAPER, g.song)
		g.word(Clock.stamp(seg.start) + "   —   " + until, x + 48., cy + 13., 15, g.MUTE)
		var by := cy - (2. if Lang.en else 18.)
		var bh := 30. if Lang.en else 36.
		g.button(Rect2(x + 263., by, 57., bh), "出发", "trail/start/" + str(i), false, 15, false)
		if seg.start < seg.end:
			g.button(Rect2(x + 325., by, 57., bh), "途中", "trail/mid/" + str(i), false, 15)
	if _last_page() > 0:
		if _page < _last_page():
			g.button(Rect2(x, y + 564., 107., 39.), "更早行程", "trail/older")
		if _page > 0:
			g.button(Rect2(x + 283., y + 564., 107., 39.), "较近行程", "trail/newer")
		g.word("%d   /   %d" % [_page + 1, _last_page() + 1], x + 195., y + 583., 17, g.TEXT, g.sans, 1)
	else:
		g.word("单击行程回到出发时刻，选「途中」从中途跟随", x + 195., y + 583., 15, g.MUTE, g.sans, 1)
	return focus


func _label_at(box: Rect2, size: Vector2, lines: Array, start: Vector2, end: Vector2) -> Vector2:
	# 在房间内为文字选一个不会挡住脚印的位置。窄廊容易和纵向足迹重合。
	var best := box.get_center()
	var cost := INF
	var room := box.grow(-3.)
	var spare := maxf(0., room.size.y - size.y)
	for f in [.5, 0., 1., .25, .75]:
		var pos: Vector2 = box.get_center() + Vector2.DOWN * (f - .5) * spare
		var label := Rect2(pos - size * .5, size)
		var score := 0.
		for pt in [start, end]:
			if label.grow(10.).has_point(pt):
				score += 100.
		for points in lines:
			for i in range(1, points.size()):
				var strip := Rect2(points[i - 1], points[i] - points[i - 1]).abs()
				if label.intersects(strip.grow(2.)):
					score += 1.
					break
		if score < cost:
			cost = score
			best = pos
			if is_zero_approx(cost):
				break
	return best


func _map(g, a, r: Rect2, focus: int):
	if _bounds != r or _english != Lang.en:
		_bounds = r
		_english = Lang.en
		_anchors.clear()
	# 与平面图使用同一份建筑名录，X 向东、Z 向南。一层范围为 55 × 54 米。
	var scale := 8.35
	var base := r.get_center() - Vector2(2., 9.) * scale
	var project := Transform2D(0., Vector2.ONE * scale, 0., base)
	g.cartouche(r, Color("132932"), Color("617879aa"))
	for i in 22:
		var p := r.position + Vector2(17., 14.) + Vector2.ONE * (22. * i)
		g.edge(Vector2(p.x, r.position.y + 5.), Vector2(p.x, r.end.y - 5.), Color("a7cfc50c"))
		g.edge(Vector2(r.position.x + 5., p.y), Vector2(r.end.x - 5., p.y), Color("a7cfc50c"))
	var north := r.position + Vector2(433., 58.)
	g.crest(north, 20.)
	g.mid("N", north + Vector2(0., -31.), 16, g.GOLD, g.roman)
	var first: Vector2 = project * _view.origin
	var last: Vector2 = project * _view.point
	var lines := []
	var labels := []
	for seg in _view.segments:
		if seg.path.size() > 1:
			lines.append(project * seg.path)
	for id in a.stage.directory:
		if id == "salon":
			continue
		var d = a.stage.directory[id]
		var box: Rect2 = (project * d.rect).grow(-1.4)
		var narrow := box.size.x < 30.
		g.draw_rect(box, Color("20373b") if narrow else Color("26434a"))
		g.draw_rect(box, Color("b69e70a8"), false, 1.)
		if Lang.en:
			var fit := Atlas.map_label(g.song, Lang.text(d.title), box.size, 13 if narrow else 14)
			if id not in _anchors:
				_anchors[id] = _label_at(box, fit.size, lines, first, last)
			labels.append([fit, _anchors[id]])
			continue
		var size := Vector2(16., 34.) if narrow else Vector2(15. * d.title.length(), 16.)
		if id not in _anchors:
			_anchors[id] = _label_at(box, size, lines, first, last)
		var at: Vector2 = _anchors[id]
		if narrow:
			for j in d.title.length():
				labels.append([d.title[j], at + Vector2(0, (j - .5) * 17.), 13])
		else:
			labels.append([d.title, at, 15 if box.size.x > 70. else 14])
	for points in lines:
		g.draw_polyline(points, TRACE, 2.4, true)
	if focus >= 0:
		var line: PackedVector2Array = project * _view.segments[focus].path
		if line.size() > 1:
			g.draw_polyline(line, g.INK, 6., true)
			g.draw_polyline(line, g.GOLD, 3.4, true)
			var tip := line[-1]
			if tip.distance_to(line[0]) > 18.:
				var d := line[-2].direction_to(tip)
				for side in [-1., 1.]:
					g.edge(tip, tip - d.rotated(.55 * side) * 9., g.GOLD, 2.6)
		g.rhombus(line[0], 5., g.GOLD)
	for label in labels:
		if Lang.en:
			Atlas.draw_label(g, label[0], label[1], g.TEXT, true)
		else:
			g.word(label[0], label[1].x, label[1].y, label[2], g.TEXT, g.song, 1, -1., true)
	g.rhombus(first, 8., g.INK)
	g.rhombus(first, 6., TRACE)
	g.draw_circle(last, 10., g.INK, true, -1., true)
	g.draw_arc(last, 9., 0., TAU, 32, g.GOLD, 2., true)
	g.draw_circle(last, 4., g.PAPER, true, -1., true)


func _legend(g, p: Vector2, focus: int):
	g.rhombus(p + Vector2(7., 0.), 6., TRACE)
	g.word("起点", p.x + 22., p.y, 15, g.TEXT)
	g.draw_arc(p + Vector2(96., 0.), 7., 0., TAU, 24, g.GOLD, 2., true)
	g.word("末次位置" if _view.status == "out" else "此刻", p.x + 112., p.y, 15, g.TEXT)
	if focus >= 0:
		g.edge(p + Vector2(213., 0.), p + Vector2(242., 0.), TRACE, 2.5)
		g.word("已走过", p.x + 252., p.y, 15, g.TEXT)
		g.edge(p + Vector2(350., 0.), p + Vector2(379., 0.), g.GOLD, 3.4)
		g.word(Lang.text("第 %02d 段") % (focus + 1), p.x + 389., p.y, 15, g.GOLD)
