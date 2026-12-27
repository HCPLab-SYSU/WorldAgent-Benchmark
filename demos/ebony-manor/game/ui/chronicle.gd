extends RefCounted
## 左页的时刻可直接定位，点已见的文字只翻右页，不改变放映位置。
const Clock = preload("res://world/chronicle.gd")
const Lang = preload("res://locale/language.gd")
var _index := -1
var _frame := {}


func open(a):
	_read(a, a.book.current(a.reel.position))


func _read(a, index: int):
	if index < 0 or index > a.book.current(a.reel.position):
		return
	_index = index
	_frame = a.recording.at(a.book.pages[index].time)


func _ensure_visible(a):
	if _index < 0 or _index > a.book.current(a.reel.position):
		open(a)


func _room(a, seconds: float, room: String):
	a.previous_view = a.viewpoint()
	a.position_at(seconds)
	a.act("room/" + room)


func act(a, tag: String):
	_ensure_visible(a)
	var page = a.book.pages[_index]
	var arg := tag.get_slice("/", 1)
	var times: Vector2 = a.book.around(_index)
	match tag.get_slice("/", 0):
		"read":
			if arg.is_valid_int():
				_read(a, arg.to_int())
		"at":
			a.act("page/" + str(_index))
		"place":
			if arg.is_valid_int() and arg.to_int() >= 0 and arg.to_int() < page.facts.size():
				_room(a, page.time, page.facts[arg.to_int()].room)
		"role":
			if arg in page.roles:
				var away: bool = _frame.poses[arg].status == "out"
				a.visit_moment(times.x if away else page.time, arg)
		"before", "after":
			var t := times.x if tag == "before" else times.y
			if t == page.time:
				return
			if page.roles and _frame.poses[page.roles[0]].status != "dead":
				a.visit_moment(t, page.roles[0])
			else:
				_room(a, t, page.room)


static func _span(seconds: float) -> String:
	if seconds < 60.:
		return Lang.text("不到 1 分钟")
	var minutes := roundi(seconds / 60.)
	var hours := floori(minutes / 60.)
	var text := Lang.text("%d 小时") % hours if hours else ""
	if minutes % 60:
		text += (" " if hours else "") + Lang.text("%d 分钟") % (minutes % 60)
	return Lang.text("约 %s") % text if fmod(seconds, 60.) > 0. else text


func draw(g, a, r: Rect2):
	_ensure_visible(a)
	_index_page(g, a, r.position)
	var spine := r.position + Vector2(521., 0.)
	g.edge(spine + Vector2(0., 12.), spine + Vector2(0., 593.), g.RULE)
	for offset in [12., 593.]:
		g.rhombus(spine + Vector2(0., offset), 3.5, g.BRASS)
	_detail(g, a, r.position + Vector2(802., 0.))


func _index_page(g, a, p: Vector2):
	var now: float = a.reel.position
	var current: int = a.book.current(now)
	g.word(Lang.text("已过 %s") % Clock.stamp(now), p.x + 4., p.y + 20., 22, g.GOLD, g.song)
	g.word("点时刻跳转，点标题翻阅", p.x + 485., p.y + 20., 16, g.MUTE, g.sans, 2)
	var step: float = 540. / a.book.pages.size()
	for i in a.book.pages.size():
		var entry = a.book.pages[i]
		var seen: bool = i <= current
		var row := Rect2(p + Vector2(0., 55. + step * i), Vector2(493., step))
		var cy := row.get_center().y
		var clock := Rect2(row.position, Vector2(117., step)) if seen else row
		var go: bool = g.register(clock, "page/" + str(i))
		var read := false
		if seen:
			var title := Rect2(row.position + Vector2(117., 0.), Vector2(376., step))
			read = g.register(title, "journal/read/" + str(i))
		if _index == i or read or go:
			g.draw_rect(row.grow_individual(0., -1., 0., -1.), g.GLOW)
		var mark := Vector2(p.x + 99., cy)
		if i < a.book.pages.size() - 1:
			g.edge(mark + Vector2(0., 7.), mark + Vector2(0., step - 7.), g.RULE)
		g.rhombus(mark, 5., g.GOLD if seen else g.BRASS, seen)
		if i == current:
			g.rhombus(mark, 9., g.GOLD, false)
		g.word(Clock.stamp(entry.time), p.x + 13., cy, 18, g.GOLD if seen or go else g.MUTE)
		if go:
			g.edge(Vector2(p.x + 13., cy + 14.), Vector2(p.x + 67., cy + 14.), g.GOLD)
		if seen:
			var ink = g.GOLD if _index == i or read else g.PAPER
			var multiple: bool = entry.facts.size() > 1
			var info := Lang.text("同刻 %d 则") % entry.facts.size() if multiple else Lang.text(a.stage.label(entry.room))
			var title := Lang.text(entry.label)
			var stacked: bool = Lang.en and g.song.get_string_size(title, 0, -1, 18).x + g.sans.get_string_size(info, 0, -1, 15).x > 330.
			g.word(title, p.x + 131., cy - (10. if stacked else 0.), 18, ink, g.song)
			g.word(info, p.x + 476., cy + (11. if stacked else 0.), 15, g.MUTE if multiple else g.BRASS, g.sans, 2)
		else:
			g.word(Lang.text("再过 %s") % _span(entry.time - now), p.x + 131., cy, 16, Color("98aaa9"))
			if go:
				g.word("跳至此刻", p.x + 476., cy, 15, g.GOLD, g.sans, 2)


func _detail(g, a, p: Vector2):
	var page = a.book.pages[_index]
	var heading := Lang.text("纪事　·　%02d") % _index
	if _index == 0:
		heading = "序　幕"
	elif _index == a.book.pages.size() - 1:
		heading = "终　幕"
	g.mid(heading, p + Vector2(0., 25.), 19, g.GOLD, g.song)
	g.mid(Clock.stamp(page.time), p + Vector2(0., 79.), 48, g.PAPER, g.roman)
	var gaps := PackedStringArray()
	if _index > 0:
		gaps.append(Lang.text("上一刻在 %s前") % _span(page.time - a.book.serial[_index - 1]))
	if _index + 1 < a.book.pages.size():
		gaps.append(Lang.text("下一刻在 %s后") % _span(a.book.serial[_index + 1] - page.time))
	g.mid("     ·     ".join(gaps), p + Vector2(0., 129.), 16, g.MUTE)
	g.flour(p + Vector2(0., 166.), 173.)
	for i in page.facts.size():
		var fact = page.facts[i]
		var at := p + Vector2(0., 251. + 47. * (i - (page.facts.size() - 1) * .5))
		var rect := Rect2(at - Vector2(226., 21.), Vector2(452., 42.))
		var hot: bool = g.register(rect, "journal/place/" + str(i))
		if hot:
			g.draw_rect(rect, g.GLOW)
		g.rhombus(at - Vector2(210., 0.), 4., g.BRASS)
		var note := Lang.text(fact.note)
		var place := Lang.text(a.stage.label(fact.room))
		var stacked: bool = Lang.en and g.song.get_string_size(note, 0, -1, 21).x + g.sans.get_string_size(place, 0, -1, 16).x > 387.
		g.word(note, at.x - 192., at.y - (10. if stacked else 0.), 21, g.GOLD if hot else g.PAPER, g.song)
		g.word(place, at.x + 211., at.y + (11. if stacked else 0.), 16, g.GOLD if hot else g.BRASS, g.sans, 2)
	g.edge(p + Vector2(-210., 336.), p + Vector2(210., 336.), g.RULE)
	_subjects(g, a, page, p + Vector2(0., 398.))
	_watch(g, a, page, p + Vector2(0., 509.))


func _subjects(g, a, page, p: Vector2):
	if page.roles.is_empty():
		g.crest(p, 26.)
		var power := "供电中" if _frame.powered else "已停电"
		g.mid(Lang.text("燃料余量  %d 份     ·     %s") % [_frame.fuel, Lang.text(power)], p + Vector2(0., 53.), 17, g.TEXT)
		return
	for i in page.roles.size():
		var role = page.roles[i]
		var at := p + Vector2((i - (page.roles.size() - 1) * .5) * 170., 0.)
		var bounds := Rect2(at - Vector2(79., 45.), Vector2(158., 114.))
		var hot: bool = g.register(bounds, "journal/role/" + role)
		g.face(role, at, 34., g.GOLD if hot else g.BRASS)
		if hot:
			g.draw_arc(at, 39., 0., TAU, 48, g.GOLD, 1., true)
		var label := Lang.text(a.cast.LABELS[role])
		match _frame.poses[role].status:
			"out":
				label = Lang.text("%s · 离场前") % label
			"dead":
				label = Lang.text("%s · 已故") % label
		g.mid(label, at + Vector2(0., 55.), 17, g.GOLD if hot else g.TEXT, g.song)


func _watch(g, a, page, p: Vector2):
	var times: Vector2 = a.book.around(_index)
	var hint := "点纪事查看地点，点肖像查看人物" if page.roles else "点纪事查看地点"
	g.mid(hint, p, 15, g.MUTE)
	var buttons := [["回到这一刻", "at"]]
	if times.x < page.time:
		buttons.push_front([Lang.text("%s前") % _span(page.time - times.x), "before"])
	if times.y > page.time:
		buttons.append([Lang.text("%s后") % _span(times.y - page.time), "after"])
	for i in buttons.size():
		var item = buttons[i]
		var at := p + Vector2((i - (buttons.size() - 1) * .5) * 151., 58.)
		g.button(Rect2(at - Vector2(69., 23.), Vector2(138., 46.)), item[0], "journal/" + item[1], item[1] == "at", 17)
