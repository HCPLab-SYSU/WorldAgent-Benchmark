extends RefCounted
## 档案里的时刻与本机书签。输入只改变候选时刻，确认才移动放映机。
const Lang = preload("res://locale/language.gd")
const PER_PAGE := 6
const UNITS := [3600, 60, 1]
const LIMITS := [23, 59, 59]
const NAMES := ["时", "分", "秒"]
var _value := 0
var _limit := 0
var _field := 0
var _page := 0
var _pending := -1
var _digit := -1
var _hint := ""


func open(a):
	_limit = floori(a.recording.duration)
	_value = floori(a.reel.position)
	_field = 0
	_page = 0
	_pending = -1
	_digit = -1
	_hint = ""


func _part(i: int) -> int:
	return floori((_value % 86400) / float(UNITS[i])) % (LIMITS[i] + 1)


func _put(v: int):
	_value = clampi(v, 0, _limit)
	_digit = -1


func _number(d: int):
	var n := d if _digit < 0 else _digit * 10 + d
	if n > LIMITS[_field]:
		n = d
		_digit = -1
	var complete: bool = _digit >= 0 or d * 10 > LIMITS[_field]
	_put(_value + (n - _part(_field)) * UNITS[_field])
	if complete:
		_field = (_field + 1) % 3
	else:
		_digit = d


func key(a, e: InputEventKey) -> bool:
	var k := e.keycode
	_pending = -1
	_hint = ""
	if k >= KEY_0 and k <= KEY_9:
		_number(k - KEY_0)
	elif k >= KEY_KP_0 and k <= KEY_KP_9:
		_number(k - KEY_KP_0)
	elif k in [KEY_LEFT, KEY_RIGHT]:
		_field = posmod(_field + (1 if k == KEY_RIGHT else -1), 3)
		_digit = -1
	elif k in [KEY_UP, KEY_DOWN]:
		_put(_value + (1 if k == KEY_UP else -1) * UNITS[_field])
	elif k in [KEY_PAGEUP, KEY_PAGEDOWN]:
		_put(_value + (1 if k == KEY_PAGEDOWN else -1) * 86400)
	elif k in [KEY_HOME, KEY_END]:
		_put(0 if k == KEY_HOME else _limit)
	elif k in [KEY_ENTER, KEY_KP_ENTER]:
		act(a, "go")
	elif k == KEY_B:
		act(a, "add")
	else:
		return false
	return true


func act(a, op: String):
	var selected := _pending
	_pending = -1
	_digit = -1
	_hint = ""
	var index := op.get_slice("/", 1).to_int()
	var marks: Array = a.reading.marks
	match op.get_slice("/", 0):
		"go":
			a.previous_view = a.viewpoint()
			a.position_at(_value)
			a.act("close")
		"day":
			_put(_value % 86400 + index * 86400)
		"now":
			_put(floori(a.reel.position))
		"field":
			_field = index
		"plus", "minus":
			_field = index
			_put(_value + (1 if op.begins_with("plus") else -1) * UNITS[_field])
		"page":
			_page = index
		"add":
			_hint = a.mark_view()
			_page = 0
		"read":
			if index >= 0 and index < marks.size():
				a.previous_view = a.viewpoint()
				a.return_to(marks[index])
		"remove":
			if selected != index:
				_pending = index
			elif not a.reading.remove(index):
				_hint = "未能移除，书签已保留"
			else:
				_page = mini(_page, floori(maxi(0, a.reading.marks.size() - 1) / float(PER_PAGE)))


static func _stamp(a, seconds: float) -> String:
	return a.book.stamp(seconds) + ":%02d" % (floori(seconds) % 60)


static func _title(a, point: Dictionary) -> String:
	var rig: Dictionary = point.rig
	var room := Lang.text(a.stage.label(rig.room))
	if rig.subject:
		return Lang.text(a.cast.LABELS[rig.subject]) + "  ·  " + room
	if rig.prop:
		return Lang.text(a.rig.LensBook.ITEMS[rig.prop][0]) + "  ·  " + room
	if point.roaming:
		return Lang.text("步行") + "  ·  " + room
	return Lang.text({"film": "放映", "fly": "飞行", "explore": "观察"}[rig.mode]) + "  ·  " + room


func draw(g, a, r: Rect2):
	var x := r.position.x
	var y := r.position.y
	g.word("选择时刻", x, y + 18., 22, g.GOLD, g.song)
	g.word(Lang.text("第 %d 日") % (floori(_value / 86400.) + 1), x + 436., y + 18., 17, g.MUTE, g.song, 2)
	var day := floori(_value / 86400.)
	for i in floori(_limit / 86400.) + 1:
		var b := Rect2(x + 64. * i, y + 58., 52., 43.)
		g.button(b, str(i + 1), "moment/day/" + str(i), day == i, 18, false)
		if day == i:
			g.edge(b.position + Vector2(4, 42), b.end - Vector2(4, 1), g.GOLD, 1.6)
			g.rhombus(b.get_center() + Vector2(0, 21), 4., g.GOLD)
	for i in 3:
		var cx := x + 71. + i * 148.
		var hot = _field == i
		var area := Rect2(cx - 51., y + 189., 102., 80.)
		var hover = g.register(area, "moment/field/" + str(i))
		if hot or hover:
			g.draw_rect(area, g.GLOW)
		if hot:
			g.edge(area.position + Vector2(0, 80), area.end, g.GOLD)
		g.word("%02d" % _part(i), cx, y + 228., 53, g.GOLD if hot else g.PAPER, g.roman, 1)
		g.word(NAMES[i], cx, y + 346., 16, g.MUTE, g.song, 1)
		if i < 2:
			for offset in [-8., 8.]:
				g.rhombus(Vector2(cx + 74., y + 228. + offset), 2.6, g.BRASS)
		for signum in [-1, 1]:
			var pos := Vector2(cx, y + 229. - signum * 62.)
			var op := "plus/" if signum == 1 else "minus/"
			if g.register(Rect2(pos - Vector2(51., 21.), Vector2(102, 42)), "moment/" + op + str(i)):
				g.draw_circle(pos, 17., g.GLOW, true, -1., true)
			for side in [-1, 1]:
				g.edge(pos + Vector2(side * 7., signum * 3.), pos + Vector2(0., -signum * 4.), g.GOLD, 1.6)
	g.word(Lang.text("累计  %s    /    %s") % [_stamp(a, _value), _stamp(a, _limit)], x + 219., y + 399., 17, g.TEXT, g.sans, 1)
	g.button(Rect2(x, y + 450., 153., 47.), "回到当前", "moment/now")
	g.button(Rect2(x + 168., y + 450., 268., 47.), "定位并暂停      Enter", "moment/go", true)
	g.word("输入两位数字，或用 ↑ ↓ 调整", x + 219., y + 539., 15, g.MUTE, g.sans, 1)
	g.word("← → 切换时分秒     PgUp / PgDn 切换日期", x + 219., y + 571., 15, g.MUTE, g.sans, 1)
	g.edge(Vector2(x + 480., y + 7.), Vector2(x + 480., r.end.y - 14.), g.RULE)
	_marks(g, a, Rect2(x + 525., y, r.size.x - 525., r.size.y))


func _marks(g, a, r: Rect2):
	var marks: Array = a.reading.marks
	var x := r.position.x
	var y := r.position.y
	var end := r.end.x
	var cx := r.get_center().x
	g.word("我的书签", x, y + 18., 22, g.GOLD, g.song)
	g.word("%d / %d" % [marks.size(), a.reading.LIMIT], x + (145. if Lang.en else 116.), y + 18., 16, g.MUTE)
	g.button(Rect2(end - 215., y - 3., 215., 43.), "收藏当前镜头     B", "moment/add")
	g.word(_hint if _hint else Lang.text("当前镜头    %s") % _stamp(a, a.reel.position), x, y + 73., 16, g.TEXT)
	g.edge(Vector2(x, y + 101.), Vector2(end, y + 101.), g.RULE)
	if marks.is_empty():
		g.crest(Vector2(cx, y + 259.), 39.)
		g.word("还没有书签", cx, y + 347., 22, g.PAPER, g.song, 1)
		g.word("在喜欢的画面按 B，记下时刻和取景。", cx, y + 389., 16, g.MUTE, g.sans, 1)
		return
	for i in PER_PAGE:
		var idx := _page * PER_PAGE + i
		if idx >= marks.size():
			break
		var point: Dictionary = marks[idx]
		var line := y + 139. + i * 67.
		var row := Rect2(x, line - 29., r.size.x - 82., 58.)
		var hot = g.register(row, "moment/read/" + str(idx))
		if hot:
			g.draw_rect(row, g.GLOW)
		g.rhombus(Vector2(x + 13., line), 4., g.GOLD, hot)
		g.word(_stamp(a, point.time), x + 34., line, 18, g.GOLD if hot else g.TEXT)
		var title := _title(a, point)
		if Lang.en and g.song.get_string_size(title, 0, -1, 17).x > row.size.x - 177.:
			g.word(title.get_slice("  ·  ", 0), x + 169., line - 10., 17, g.PAPER, g.song)
			g.word(title.get_slice("  ·  ", 1), x + 169., line + 11., 15, g.MUTE)
		else:
			g.word(title, x + 169., line, 17, g.PAPER, g.song)
		var confirm := _pending == idx
		g.button(Rect2(end - 76., line - 19., 76., 38.), "确认移除" if confirm else "移除",
			"moment/remove/" + str(idx), confirm, 15, confirm)
		g.edge(Vector2(x, line + 33.), Vector2(end, line + 33.), Color(g.RULE, .36))
	if marks.size() > PER_PAGE:
		for i in 2:
			g.button(Rect2(cx - 62. + 64. * i, r.end.y - 62., 60., 42.), str(i + 1),
				"moment/page/" + str(i), _page == i, 17, false)
	else:
		g.word("选择书签回到镜头    ·    Alt + ← 返回", cx, r.end.y - 35., 15, g.MUTE, g.sans, 1)
