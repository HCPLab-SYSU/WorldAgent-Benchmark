extends RefCounted
## 题签的雪花沿用庄园家徽的八枝造型，外圈作钟盘。
const Lang = preload("res://locale/language.gd")
const Playback = preload("res://cinema/titles/playback.gd")
const CHAPTERS = ["一", "二", "三", "四", "五", "六", "七", "八", "九", "十", "十一", "十二", "十三", "十四", "十五", "十六"]


func draw(g, film: Rect2, f: Dictionary, k: float):
	var u := clampf(f.card_u, 0., 1.)
	var a := smoothstep(0., .19, u)
	if f.card != "ending":
		a *= 1. - smoothstep(.76, 1., u)
	if a < .001:
		return
	var p := film.get_center()
	if f.panel and not f.clean:
		# 选章时让整组题签居于目录左侧，收起后复原正片构图。
		var directory: Rect2 = Playback.directory_layout(g, f.chapters.size(), k).box
		p.x = (film.position.x + directory.position.x) * .5
	var gold := Color(g.GOLD, a)
	var paper := Color(g.PAPER, a)
	var shade := .83 if f.card == "ending" else .6
	g.draw_rect(film, Color(.012, .035, .05, shade * a))
	match f.card:
		"opening":
			var parts: PackedStringArray = f.title.split("·", false, 1)
			var main := parts[0].strip_edges() if parts.size() else "乌木庄园"
			var sub := parts[1].strip_edges() if parts.size() == 2 else "雪夜回响"
			_dial(g, p - Vector2.DOWN * 191. * k, 54. * k, u, gold)
			_spaced(g, main, p - Vector2.DOWN * 43. * k, 112., 31. + 7. * u, k, paper)
			var q := p + Vector2.DOWN * 79. * k
			_title_rules(g, q, sub, g.title_face, 48., 155., 65. + 94. * a, k, gold)
			_spaced(g, sub, q, 48., 15., k, gold)
			if not Lang.en:
				g.mid("E C H O E S   I N   T H E   S N O W", p + Vector2.DOWN * 175. * k, roundi(23. * k), gold, g.roman)
		"chapter":
			var item: Dictionary = f.chapters[f.chapter]
			var n: String = CHAPTERS[f.chapter] if not Lang.en and f.chapter < CHAPTERS.size() else str(f.chapter + 1)
			var chapter := Lang.text("第  %s  章") % n
			var q := p - Vector2.DOWN * 94. * k
			_title_rules(g, q, chapter, g.song, 28., 84., 46. + a * 79., k, gold)
			g.mid(chapter, q, roundi(28. * k), gold, g.song)
			_spaced(g, Lang.text(item.title), p, 68., 13., k, paper)
			g.mid(item.stamp, p + Vector2.DOWN * 98. * k, roundi(25. * k), gold, g.song)
		"ending":
			_dial(g, p - Vector2.DOWN * 139. * k, 44. * k, u, gold)
			g.mid("终", p - Vector2.DOWN * 7. * k, roundi(85. * k), paper, g.title_face)
			var q := p + Vector2.DOWN * 106. * k
			_title_rules(g, q, f.title, g.song, 28., 179., 103., k, gold)
			g.mid(f.title, q, roundi(28. * k), gold, g.song)


func _spaced(g, text: String, p: Vector2, fs: float, gap: float, k: float, color: Color):
	if Lang.en:
		g.mid(text, p, roundi(fs * k), color, g.title_face)
		return
	var step := (fs + gap) * k
	var x := p.x - (text.length() - 1) * step * .5
	for i in text.length():
		g.word(text[i], x + step * i, p.y, roundi(fs * k), color, g.title_face, 1)


func _title_rules(g, p: Vector2, text: String, face: Font, size: float, inset: float, length: float, k: float, c: Color):
	var start := inset * k
	if Lang.en:
		start = .5 * face.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1., roundi(size * k)).x + 30. * k
	var finish := start + length * k
	for side in [-1., 1.]:
		var axis := Vector2(side, 0.)
		g.edge(p + axis * start, p + axis * finish, Color(c, c.a * .78), 1.2)
		g.rhombus(p + axis * start, 3.5, c)


func _dial(g, p: Vector2, r: float, u: float, c: Color):
	var brass := Color(g.BRASS, c.a * .84)
	for s in [0., PI]:
		g.draw_arc(p, r, s + .12, s + PI - .12, 56, brass, 1.15, true)
	for i in 60:
		var d := Vector2.from_angle(i * TAU / 60.)
		g.edge(p + d * r * (.84 if i % 5 == 0 else .91), p + d * r * .96, brass)
	for i in 8:
		var d := Vector2.from_angle(i * TAU / 8. + (u - .5) * .12)
		var ray := d * r * (.8 if i % 2 == 0 else .59)
		g.edge(p + d * r * .21, p + ray, c, 1.5)
		for signum in [-1., 1.]:
			var spur: Vector2 = ray.orthogonal() * .17 * signum
			g.edge(p + ray * .44, p + ray * .65 + spur, c, 1.3)
		g.rhombus(p + ray, 2.4, c)
	g.rhombus(p, r * .21, c, false)
	g.rhombus(p, r * .083, c)
