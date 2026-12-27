extends RefCounted
## 统一按影片的 2112 × 1188 逻辑画布排版，命中区域使用同一个变换。
const Lang = preload("res://locale/language.gd")
const SIZE := Vector2(2112, 1188)
const TINT := {
	"证词": Color("b4c4d9"), "发现": Color("a2d8c6"), "推断": Color("e7c38d"),
	"反证": Color("f1a78a"), "揭晓": Color("ffe7ad"),
}
const HAIR := Color("a594724d")
var _transform := Transform2D.IDENTITY


func _clock(seconds: float) -> String:
	return "%02d:%02d" % [floori(seconds / 60.), floori(seconds) % 60]


func _hit(g, box: Rect2, code: String) -> bool:
	return g.register(_transform * box, "story/page/" + code)


func _size(face: Font, value: String, size: int, width: float) -> int:
	var label := Lang.text(value)
	while size > 1 and face.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x > width:
		size -= 1
	return size


func draw(g, f: Dictionary):
	var viewport := Vector2(g.w, g.h)
	var k := minf(viewport.x / SIZE.x, viewport.y / SIZE.y)
	_transform = Transform2D(0., (viewport - SIZE * k) * .5).scaled_local(Vector2.ONE * k)
	var screen := Rect2(Vector2.ZERO, viewport)
	g.register(screen, "story/page/mask")
	g.draw_rect(screen, Color("03080ddd"))
	g.draw_set_transform_matrix(_transform)
	g.cartouche(Rect2(88, 60, 1936, 1068), Color("0c1920"), g.RULE, 16.)
	g.cartouche(Rect2(96, 68, 1920, 1052), Color.TRANSPARENT, HAIR, 12.)
	g.crest(Vector2(172, 143), 35.)
	g.word("侦 探 手 记", 231, 143, _size(g.title_face, "侦 探 手 记", 39, 418), g.PAPER, g.title_face)
	g.word(Lang.text("截至影片   %s") % _clock(f.seconds), 678 if Lang.en else 552, 143, 22, g.MUTE)
	if f.index == "people" and f.links.has(f.filter):
		var link: String = f.links[f.filter]
		g.word(link, 884, 143, _size(g.song, link, 23, 890), g.GOLD, g.song)
	g.edge(Vector2(139, 206), Vector2(1973, 206), g.RULE)
	for x in [538., 1058.]:
		g.edge(Vector2(x, 232), Vector2(x, 1072), HAIR)
		g.rhombus(Vector2(x, 206), 5., g.BRASS)
	var close := Rect2(1790, 109, 184, 68)
	var hot: bool = g.register(_transform * close, "story/notes")
	if hot:
		g.cartouche(close, g.GLOW, Color.TRANSPARENT)
	var tint: Color = g.GOLD if hot else g.PAPER
	g.word("收起    J", 1821, 143, 22, tint)
	g.symbol("close", Vector2(1941, 143), tint, 1.15)
	_directory(g, f)
	_list(g, f)
	if f.rows.is_empty():
		g.flour(Vector2(1536, 554), 126.)
		g.word("等第一段证词说完，再落笔。", 1536, 623, 29, g.PAPER, g.song, 1)
	else:
		_article(g, f, f.rows[f.selected])
	g.draw_set_transform_matrix(Transform2D.IDENTITY)


func _directory(g, f: Dictionary):
	for i in 2:
		var tab := "thread" if i == 0 else "people"
		var box := Rect2(141 + i * 180, 233, 180, 60)
		var hot := _hit(g, box, tab)
		var active: bool = f.index == tab
		var tint: Color = g.GOLD if active or hot else g.MUTE
		g.mid("线  索" if i == 0 else "人  物", box.get_center(), 25, tint, g.song)
		g.edge(Vector2(box.position.x, 295), Vector2(box.end.x, 295), tint if active else HAIR, 2. if active else 1.)
	var recent := Rect2(141, 312, 360, 60)
	var over := _hit(g, recent, "latest")
	if over or f.filter == "":
		g.draw_rect(recent, g.GLOW)
	g.rhombus(Vector2(174, 342), 6., g.GOLD, f.filter == "")
	g.word("最近记录", 208, 342, 23, g.PAPER)
	g.word(str(f.count), 475, 342, 21, g.GOLD, g.sans, 2)
	var people: bool = f.index == "people"
	var step := 53. if people else 76.
	var i := 0
	for key in f.groups:
		var y: float = 384. + step * (i + .5)
		var rect := Rect2(141, y - step * .5, 360, step - 1.)
		var hot := _hit(g, rect, f.index + "/" + key)
		var active: bool = f.filter == key
		var col: Color = g.GOLD if active or hot else g.TEXT
		if hot or active:
			g.draw_rect(rect, g.GLOW)
		if people:
			if f.seconds >= f.cast[key].portrait_at:
				g.face(key, Vector2(174, y), 19., g.BRASS if active else HAIR)
			else:
				g.rhombus(Vector2(174, y), 6., g.BRASS, false)
			g.word(f.cast[key].name, 208, y, 22, col)
			g.word(f.cast[key].role, 311, y, 19, g.MUTE)
		else:
			g.word("%02d" % (i + 1), 174, y, 23, g.BRASS, g.roman, 1)
			g.word(key, 208, y, _size(g.song, key, 23, 226), col, g.song)
			g.edge(Vector2(158, rect.end.y), Vector2(484, rect.end.y), HAIR)
		g.word(str(f.groups[key].size()), 475, y, 19, col if active else g.MUTE, g.sans, 2)
		i += 1


func _list(g, f: Dictionary):
	var title: String = f.filter
	if title == "":
		title = "最近记录"
	elif f.index == "people":
		title = Lang.text(f.cast[title].name) + "   ·   " + Lang.text(f.cast[title].role)
	g.word(title, 588, 263, _size(g.song, title, 26, 279), g.PAPER, g.song)
	g.word("由新到旧", 1007, 263, 19, g.MUTE, g.sans, 2)
	for i in f.rows.size():
		var note: Dictionary = f.rows[i]
		var y: float = 350. + 101. * i
		var box := Rect2(565, y - 47, 463, 94)
		var active: bool = i == f.selected
		var hot := _hit(g, box, "select/%d" % i)
		if hot or active:
			g.cartouche(box, g.GLOW, g.RULE if active else Color.TRANSPARENT, 6.)
		if active:
			g.rhombus(Vector2(565, y), 6., g.GOLD)
		g.word(note.kind, 588, y - 19, _size(g.sans, note.kind, 19, 104), TINT[note.kind])
		var thread_x := 708 if Lang.en else 655
		g.word(note.thread, thread_x, y - 19, _size(g.sans, note.thread, 19, 930 - thread_x), g.MUTE)
		g.word(_clock(note.at), 1006, y - 19, 19, g.MUTE, g.sans, 2)
		g.word(note.title, 588, y + 17, _size(g.song, note.title, 24, 418), g.GOLD if active else g.PAPER, g.song)
	var center := Vector2(798, 1044)
	g.mid("%d   /   %d" % [f.page + 1, f.pages], center, 20, g.MUTE)
	for i in 2:
		var enabled: bool = f.page > 0 if i == 0 else f.page + 1 < f.pages
		var rect := Rect2(566 + i * 313, 1017, 150, 54)
		var col: Color = g.TEXT if enabled else Color("627076")
		if enabled and _hit(g, rect, "newer" if i == 0 else "older"):
			g.cartouche(rect, g.GLOW, Color.TRANSPARENT)
			col = g.GOLD
		g.mid("较新一页" if i == 0 else "较早一页", rect.get_center(), 20, col)


func _article(g, f: Dictionary, note: Dictionary):
	var accent: Color = TINT[note.kind]
	g.rhombus(Vector2(1129, 265), 7., accent, false)
	g.word(note.kind, 1151, 265, 23, accent)
	g.word(Lang.text("第 %02d 章     /     %s") % [note.chapter + 1, _clock(note.at)], 1955, 265, 20, g.MUTE, g.sans, 2)
	g.word(note.title, 1120, 329, _size(g.title_face, note.title, 36, 834), g.PAPER, g.title_face)
	_paragraph(g, Lang.text(note.body), 1121, 397, 23, g.TEXT, 3)
	g.word("片 中 原 话", 1120, 506, 21, g.GOLD, g.song)
	g.edge(Vector2(1300 if Lang.en else 1253, 506), Vector2(1954, 506), g.RULE)
	for i in note.sources.size():
		var quote: Dictionary = note.sources[i]
		var y: float = 566. + 135. * i
		# 首章隔门传来的声音沿用放映署名，不在手记里提前标出声源。
		if quote.behind_door:
			g.rhombus(Vector2(1142, y), 6., g.BRASS, false)
			g.word("门后的声音", 1184, y, 21, g.GOLD)
		else:
			if f.seconds >= f.cast[quote.speaker].portrait_at:
				g.face(quote.speaker, Vector2(1142, y), 19.)
			g.word(quote.name, 1184, y, 21, g.GOLD)
		g.word(_clock(quote.start), 1955, y, 19, g.MUTE, g.sans, 2)
		var line := Lang.line(quote.id, quote.text)
		_paragraph(g, Lang.text("「%s」") % line, 1121, y + 44., 22, g.PAPER, 2)
	g.edge(Vector2(1120, 966), Vector2(1954, 966), HAIR)
	g.word("追溯", 1120, 1025, 21, g.MUTE)
	var x := 1220. if Lang.en else 1198.
	var keys: Array = [note.thread] + note.people
	var widths := PackedFloat32Array()
	var total := 0.
	for key in keys:
		var text := Lang.text(key if key == note.thread else f.cast[key].name)
		var length: float = g.sans.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x
		widths.append(length)
		total += length
	var padding := minf(42., (1954. - x - total - 14. * (keys.size() - 1)) / keys.size())
	for i in keys.size():
		var key: String = keys[i]
		var thread: bool = key == note.thread
		var label: String = key if thread else f.cast[key].name
		var width := padding + widths[i]
		var rect := Rect2(x, 998, width, 54)
		var hot := _hit(g, rect, ("thread/" if thread else "people/") + key)
		g.cartouche(rect, g.GLOW if hot else Color.TRANSPARENT, g.GOLD if hot else g.RULE, 5.)
		g.mid(label, rect.get_center(), 21, g.GOLD if hot or thread else g.PAPER)
		x += width + 14.


func _paragraph(g, value: String, x: float, y: float, size: int, color: Color, rows: int):
	# 英文按实测字宽在词间断行，保留引号与全部原话。
	if Lang.en:
		var para := TextParagraph.new()
		para.width = 830.
		para.break_flags = TextServer.BREAK_WORD_BOUND | TextServer.BREAK_ADAPTIVE
		para.add_string(value, g.sans, size)
		while para.get_line_count() > rows and size > 1:
			size -= 1
			para.clear()
			para.add_string(value, g.sans, size)
		for i in para.get_line_count():
			var span := para.get_line_range(i)
			g.word(value.substr(span.x, span.y - span.x).strip_edges(), x, y + 34. * i, size, color)
		return
	# 中文段落保留句读，每行最多 35 字。
	while value.length() > 35:
		var cut := 35
		while cut > 1 and ("，。？！、」》".contains(value[cut]) or "《「".contains(value[cut - 1])):
			cut -= 1
		g.word(value.left(cut), x, y, size, color)
		value = value.substr(cut)
		y += 36.
	g.word(value, x, y, size, color)
