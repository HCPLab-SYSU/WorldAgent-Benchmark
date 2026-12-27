extends RefCounted
## 只展开一个互动提示。保留悬停的标签，方便指针从菱形移到文字。
const Lang = preload("res://locale/language.gd")
var _hover := ""
var _label := Rect2()


func walk(g, a):
	var act = a.practice
	if act.current:
		_hover = ""
		_dialogue(g, a)
		return
	var cue = act.waltz.suggestion()
	var nearby = act.nearest()
	var moving = not act.pilot.route.is_empty() or not act.approach.is_empty()
	if not act.pilot.route.is_empty():
		var dest = a.rig.salon_point(act.pilot.route[-1], .045)
		if dest.is_finite():
			g.draw_arc(dest, 8. + 1.5 * sin(act.clock * 5.), 0., TAU, 32, g.GOLD, 1.3, true)
			g.rhombus(dest, 2.5, g.GOLD)
	var points := {}
	var hovered := ""
	for id in act.PLACES:
		if id in ["butler", "pianist"] and not a.cast.nodes[id].visible:
			continue
		var place = act.PLACES[id]
		var p = a.rig.salon_point(place[0], place[1] + .136)
		if not Rect2(19, 19, g.w - 38, g.h - 38).has_point(p):
			continue
		if p.y < 83. and p.x > _tools_left(g) - 10.:
			continue
		points[id] = p
		if g.register(Rect2(p - Vector2(20, 20), Vector2(40, 40)), "visit/" + id):
			hovered = id
	if not hovered and _hover in points and _label.has_point(g.cursor):
		hovered = _hover
	if not hovered and a.pointed in points:
		hovered = a.pointed
	_hover = hovered if hovered or moving else nearby
	for id in points:
		var p: Vector2 = points[id]
		var active = id == _hover or id == act.approach
		var known = id in act.waltz.seen or id in act.waltz.endings
		var size = 6. if active else (4. if id in ["pianist", "butler"] else 3.)
		g.draw_circle(p, size + 2., Color("071419a8"), true, -1., true)
		g.rhombus(p, size, g.PAPER if active else g.GOLD, active or not known)
		if id == cue and not moving:
			g.rhombus(p, size + 4. + .8 * sin(act.clock * 2.), g.GOLD, false)
	if _hover in points:
		var label = _hint(act, _hover) if _hover == cue else _action(act, _hover)
		_prompt(g, points[_hover], label, _hover == nearby and not moving)
	_corner(g, act, a.rig.walking_close())


func _tools_left(g) -> float:
	return g.w - (472. if Lang.en else 323.)


func _corner(g, act, close: bool):
	# 房间名只在入场时短暂出现。
	if act.clock < 4.5:
		var fade = 1. - smoothstep(3.1, 4.5, act.clock)
		var title = "会客室    ·    雪夜圆舞曲"
		g.word(title, 36, 41, 18, Color(g.INK, fade), g.song)
		g.word(title, 36, 40, 18, Color(g.PAPER, fade), g.song)
		g.word("试走期间，案件时间暂停", 36, 68, 14, Color(g.GOLD, fade), g.sans)
	var settings_x = g.w - (152. if Lang.en else 116.)
	var back_x = settings_x - (184. if Lang.en else 100.)
	var view_box = Rect2(_tools_left(g), 17, back_x - _tools_left(g) - 1., 44)
	var view = g.register(view_box, "walk_view")
	var label := "2   看全室" if close else "2   看近景"
	g.word(label, view_box.get_center().x, 39, 15, g.GOLD if view else g.PAPER, g.sans, 1, -1., true)
	var back_box = Rect2(back_x, 17, settings_x - back_x, 44)
	var back = g.register(back_box, "exit_walk")
	g.word("返回观察", back_box.get_center().x, 39, 15, g.GOLD if back else g.PAPER, g.sans, 1, -1., true)
	var options_box = Rect2(settings_x, 17, g.w - 64. - settings_x, 44)
	var options = g.register(options_box, "settings")
	g.word("设置", options_box.get_center().x, 39, 15, g.GOLD if options else g.PAPER, g.sans, 1, -1., true)
	var menu = g.register(Rect2(g.w - 64, 17, 44, 44), "menu")
	var pos = Vector2(g.w - 42., 39.)
	g.symbol("menu", pos + Vector2.DOWN, g.INK, .9)
	g.symbol("menu", pos, g.GOLD if menu else g.PAPER, .9)


func _prompt(g, p: Vector2, label: String, near: bool):
	label = Lang.text(label)
	var width = g.sans.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x + (53. if near else 26.)
	var x = clampf(p.x - width * .5, 12., g.w - width - 12.)
	var above = p.y > 73. and not (p.y < 125. and x + width > _tools_left(g) - 10.)
	var y = p.y - 53. if above else p.y + 17.
	_label = Rect2(x, y, width, 36.)
	var hot = g.register(_label, "visit/" + _hover)
	g.cartouche(_label, Color("09191fe6"), g.GOLD if hot else g.RULE, 5.)
	if near:
		g.word("E", x + 19., y + 18., 17, g.GOLD, g.sans, 1)
		g.edge(Vector2(x + 31., y + 10.), Vector2(x + 31., y + 26.))
	g.word(label, x + (41. if near else 13.), y + 18., 16, g.GOLD if hot else g.PAPER)


func _action(act, id: String) -> String:
	var verb = "交谈"
	if id in act.waltz.paused:
		verb = "接着聊"
	elif id in act.waltz.endings:
		verb = "再聊"
	elif id in act.DETAILS:
		verb = "再看" if id in act.waltz.seen else "查看"
	return Lang.text(verb) + "  ·  " + Lang.text(act.PLACES[id][2])


func _hint(act, id: String) -> String:
	if id in act.waltz.paused:
		return Lang.text("跟%s接着聊") % Lang.text(act.PLACES[id][2]).to_lower()
	if act.waltz.ready():
		return "和钢琴师定下最后一拍"
	return {
		"pianist": "听钢琴师数拍子", "butler": "和管家聊聊",
		"chess": "瞧瞧白马的走法", "desk": "去绿罩台灯下看看",
		"case": "听听另一只箱子", "clock": "跟着落地钟数两拍", "fire": "等一声炉火响"
	}[id]


func _subtitle_rows(font: Font, words: String, width: float) -> PackedStringArray:
	var line := Lang.text(words)
	if not Lang.en:
		return PackedStringArray([line])
	var length := font.get_string_size(line, HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x
	if length <= width:
		return PackedStringArray([line])
	# 优先在句读处换行，避免末行只剩一两个词。
	for i in range(roundi(line.length() * .35), roundi(line.length() * .65)):
		if line[i] == " " and line[i - 1] in ".?!,":
			var first := line.left(i)
			var last := line.substr(i + 1)
			var first_width := font.get_string_size(first, HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x
			var last_width := font.get_string_size(last, HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x
			if maxf(first_width, last_width) <= width:
				return PackedStringArray([first, last])
	var paragraph := TextParagraph.new()
	paragraph.width = minf(width, length * .57)
	paragraph.break_flags = TextServer.BREAK_WORD_BOUND
	paragraph.add_string(line, font, 21)
	var rows := PackedStringArray()
	for i in paragraph.get_line_count():
		var span := paragraph.get_line_range(i)
		rows.append(line.substr(span.x, span.y - span.x).strip_edges())
	return rows


func _dialogue(g, a):
	var act = a.practice
	var width = clampf(g.w * .49, 760., 840.) if Lang.en else clampf(g.w * .4, 650., 710.)
	var rows := _subtitle_rows(g.song, act.words, width)
	var x = roundf((g.w - width) * .5)
	var y = g.h - 133. - (rows.size() - 1) * 28.
	# 只在下沿压暗，人物的面部和陈设仍由场景本身打光。
	g.fade(Rect2(0, g.h - 241., g.w, 241.), Color("041219fa"), Vector2.DOWN, Vector2.ZERO, .58)
	var who = Lang.text(a.cast.LABELS[act.person])
	if act.target in act.DETAILS:
		who += "  ·  " + Lang.text(act.PLACES[act.target][2])
	var mark = Vector2(x + 6., y)
	g.rhombus(mark, 6., g.GOLD, false)
	g.rhombus(mark, 2.4, g.GOLD)
	g.word(who, x + 21., y, 18, g.GOLD, g.song, 0, -1., true)
	var start = x + 36. + g.song.get_string_size(who, HORIZONTAL_ALIGNMENT_LEFT, -1, 18).x
	g.edge(Vector2(start, y), Vector2(start + 48., y), g.RULE)
	for i in rows.size():
		g.word(rows[i], x, y + 35. + 28. * i, 21, g.PAPER, g.song, 0, -1., true)

	var resume = not act.next.is_empty() or not act.choices.is_empty()
	var leave = "稍后再聊" if resume else "返回房间"
	var right = x + width
	var esc_x = right - (128. if Lang.en else 82.)
	var hot = g.register(Rect2(esc_x - 38., y - 20, right - esc_x + 46., 40.), "leave")
	g.word("Esc", esc_x, y, 14, g.GOLD if hot else g.MUTE, g.sans, 1, -1., true)
	g.word(leave, right, y, 15, g.GOLD if hot else g.TEXT, g.sans, 2, -1., true)
	if act.choices.is_empty():
		var box = Rect2(x - 10., g.h - 72., 240. if Lang.en else 154., 48.)
		var advance = g.register(box, "take")
		var key = Rect2(x, box.position.y + 12., 48., 24.)
		g.cartouche(key, g.GOLD if advance else g.INK, g.GOLD if advance else g.RULE, 3.)
		g.mid("空格", key.get_center(), 14, g.INK if advance else g.GOLD)
		var label = "继续" if act.next else "结束交谈"
		if act.target in act.DETAILS:
			label = "移开视线"
		g.word(label, x + 60., box.get_center().y, 16, g.GOLD if advance else g.PAPER, g.sans)
	else:
		for i in act.choices.size():
			var left = x + i * (width * .5 + 8.)
			var box = Rect2(left - 10., g.h - 72., width * .5 - 12., 48.)
			_reply(g, box, i, act.choices[i][0])


func _reply(g, box: Rect2, index: int, label: String):
	var hot = g.register(box, "reply/" + str(index))
	var p = Vector2(box.position.x + 22., box.get_center().y)
	if hot:
		g.fade(box, Color("dda96523"), Vector2.ZERO, Vector2.RIGHT)
		g.edge(box.position + Vector2.DOWN * box.size.y, box.end, g.RULE)
	g.rhombus(p, 15., g.GOLD if hot else g.INK)
	g.rhombus(p, 15., g.GOLD if hot else g.BRASS, false)
	g.mid(str(index + 1), p, 15, g.INK if hot else g.GOLD)
	g.word(label, p.x + 28., p.y, 17, g.GOLD if hot else g.PAPER, g.sans, 0, -1., true)
