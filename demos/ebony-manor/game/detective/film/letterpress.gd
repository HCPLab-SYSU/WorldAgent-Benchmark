extends "res://ui/engraving.gd"
## 第二阶段的字幕层只排印这一句。机位、手势、物件和光照由下方的庄园演出。
const Copy = preload("res://detective/film/script_text.gd")
const NUM = ["零", "一", "二", "三", "四", "五", "六", "七", "八"]
const ROMAN = ["", "I", "II", "III", "IV", "V", "VI", "VII", "VIII"]
var card := false
var auto := false
var held := false
var history := false
var portrait_pair := {}
var stamp := ""
var _room := ""
var heading := ""
var speaker := ""
var position_text := ""
var beat := {}
var chapter := 1
var chapter_title := ""
var teaser := ""
var time_label := ""
var minute := 0
var age := 0.
var progress := 0.
var k := 1.
var band := Rect2()
var rows := PackedStringArray()
var body_scale := 1.
var body_size := 26
var inset := 41.
var leading := 38.
var mode := ""
var portrait_steady := false
var _former_self := false
var _line := ""
var _topic := ""
var _shown_name := ""
var _rows_key := []


func bind(d):
	mouse_filter = MOUSE_FILTER_IGNORE
	texture_filter = TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	sans = d.ui.sans
	song = d.ui.serif
	title_face = song
	roman = d.ui.roman
	chapter = clampi(int(d.frame.get("chapter", 1)), 1, 8)
	chapter_title = d.frame.chronicle.get("title", "")
	teaser = d.frame.chronicle.get("teaser", d.frame.chronicle.get("objective", ""))
	minute = int(d.frame.get("time", 0))
	time_label = d.format_time(minute)
	_room = d.room_name(d.frame.get("room", "H"))
	heading = "第%s章   %s" % [NUM[chapter], chapter_title]
	body_scale = clampf(float(d.game.prefs.text_size) / 100., 1., 1.3)
	resized.connect(layout)
	layout()


func display(slate: bool, title: String, name_text: String, line: Dictionary, faces: Dictionary, n: int, count: int):
	card = slate
	_topic = title
	beat = line
	stamp = ("庄园门外" if beat.has("exterior") else _room) + "     " + time_label
	speaker = name_text
	portrait_steady = not faces.is_empty() and not portrait_pair.is_empty() and faces.guest == portrait_pair.guest and faces.hero_left == portrait_pair.hero_left
	_former_self = portrait_pair.get("left_talking", false)
	portrait_pair = faces
	position_text = "%02d   /   %02d" % [n, count]
	progress = float(n - 1) / maxi(count, 1)
	age = 0.
	_line = str(beat.get("text", ""))
	var role = beat.get("speaker", "")
	if role == "host" or (role == "narrator" and beat.get("shot") == "detail" and _line.begins_with("“") and _line.ends_with("”")):
		mode = "letter"
	elif role == "narrator" or faces.is_empty():
		mode = "scene"
	else:
		mode = "speech"
	layout()


func layout():
	if not sans or size.x < 1. or size.y < 1.:
		return
	w = size.x
	h = size.y
	k = clampf(minf(w / 1600., h / 900.), .68, 1.5)
	var span := 1010. * k
	var left := .5 * (w - span)
	inset = (34. if mode == "scene" else 42.) * k
	var side := 625. if card else (span - inset * 2.) / k
	var text_copy := teaser if card else _line
	var face: Font = song if mode == "letter" and not card else sans
	var key := [text_copy, k, side, body_scale, face]
	if key != _rows_key:
		_rows_key = key
		body_size = roundi((23. if card else 27. * body_scale) * k)
		rows = Copy.wrap(face, body_size, text_copy, side * k)
		leading = maxf(float(body_size) * 1.42, face.get_height(body_size) + 3. * k)
	var vertical := maxf(90. * k, leading * rows.size() + 24. * k)
	var header := (42. if mode == "scene" else 49.) * k
	band = Rect2(left, h - 85. * k - header - vertical, span, header + vertical)
	_shown_name = Copy.fit(song, roundi(26 * k), speaker, (495. if mode == "speech" else 800.) * k)
	queue_redraw()


func _ink(text_copy: String, p: Vector2, fs: int, color: Color, face: Font, alignment := 1, shadow := false):
	var at := p
	if alignment != 0:
		at.x -= Copy.width(face, fs, text_copy) * (.5 if alignment == 1 else 1.)
	at.y += (face.get_ascent(fs) - face.get_descent(fs)) * .5
	at = at.round()
	if shadow:
		draw_string_outline(face, at + Vector2.DOWN, text_copy, HORIZONTAL_ALIGNMENT_LEFT, -1., fs, 4, Color("051019e3"))
	draw_string(face, at, text_copy, HORIZONTAL_ALIGNMENT_LEFT, -1., fs, color)


func _draw():
	if not sans or size.x < 1.:
		return
	if card:
		_slate()
	else:
		_dialogue()
		_pagination()
	_header()


func _header():
	fade(Rect2(0., 0., w, 130. * k), Color("030c14eb"), Vector2.ZERO, Vector2(0., 1.), .33)
	var p := Vector2(45., 48.) * k
	rhombus(p, 7. * k, GOLD, false)
	rhombus(p, 2.6 * k, GOLD)
	var fs := roundi(21. * k)
	var left := p + Vector2(22. * k, 0)
	_ink(heading, left, fs, GOLD, song, 0, true)
	left.x += Copy.width(song, fs, heading) + 23. * k
	edge(left - Vector2(0, 9. * k), left + Vector2(0, 9. * k))
	_ink(stamp, left + Vector2(23. * k, 0), roundi(19. * k), PAPER, sans, 0, true)


func _slate():
	var phase := smoothstep(0., .5, age)
	draw_rect(Rect2(Vector2.ZERO, size), Color(.016, .055, .069, .77))
	var center := size * .5
	var dial := center - Vector2(0., 212. * k)
	_clock(dial, 66. * k)
	var y := center.y - (96. - 6. * (1. - phase)) * k
	var legend := "CHAPTER   %s     /     %s" % [ROMAN[chapter], time_label]
	_ink(legend, Vector2(center.x, y), roundi(21. * k), GOLD, roman)
	var title := chapter_title
	if chapter_title.length() > 1:
		title = " ".join(chapter_title.split(""))
	_ink(title, center + Vector2(0, (8. + (1. - phase) * 10.) * k), roundi(72. * k), PAPER, title_face, 1, true)
	flour(center + Vector2(0., 89. * k), (150. + phase * 80.) * k, GOLD)
	for i in rows.size():
		var pos := center + Vector2(0., 169. * k + (i - .5 * (rows.size() - 1)) * leading)
		_ink(rows[i], pos, body_size, PAPER, sans, 1, true)


func _clock(p: Vector2, radius: float):
	draw_circle(p, radius, Color("0a2026e6"), true, -1., true)
	for r in [radius - 5. * k, radius, radius + 6. * k]:
		draw_arc(p, r, 0., TAU, 104, GOLD if r == radius else RULE, 1.15 * k, true)
	for i in 60:
		var axis := Vector2.from_angle(i * TAU / 60.)
		edge(p + axis * radius * (.756 if i % 5 == 0 else .86), p + axis * radius * .904, GOLD if i % 5 == 0 else RULE, 1.35 * k)
	var total := minute + 18 * 60
	var long := Vector2.UP.rotated(float(total % 60) * TAU / 60.)
	var short := Vector2.UP.rotated(float(total % 720) * TAU / 720.)
	for needle in [short * radius * .51, long * radius * .73]:
		edge(p - needle * .23, p + needle, GOLD, 2.6 * k)
		rhombus(p + needle, 3. * k, GOLD)
	draw_circle(p, 6. * k, INK)
	rhombus(p, 4. * k, GOLD)
	for dir: Vector2 in [Vector2.RIGHT, Vector2.LEFT]:
		var start := p + dir * (radius + 24. * k)
		var reach := (65. + smoothstep(0., .82, age) * 93.) * k
		edge(start, start + dir * reach)
		rhombus(start, 3. * k)
		rhombus(start + dir * reach, 3. * k)


func _dialogue():
	var darkness := maxf(351. * k, h - band.position.y + 105. * k)
	if mode == "scene":
		darkness += 54. * k
	fade(Rect2(0., h - darkness, w, darkness), Color("020b11fa"), Vector2(0., .90), Vector2.ZERO, .57 if mode == "scene" else .29)
	var x := band.position.x
	var y := band.position.y
	var center := w * .5
	var start := y
	var paper := mode == "letter"
	var cap := 49. * k
	match mode:
		"speech":
			_actor(portrait_pair.left, false, portrait_pair.left_talking)
			_actor(portrait_pair.right, true, not portrait_pair.left_talking)
			draw_rect(Rect2(band.position + Vector2(2, 6) * k, band.size), Color("02081177"))
			draw_rect(band, Color("0b1a22f5"))
			draw_rect(Rect2(x, y, band.size.x, cap), Color("efe4cc"))
			draw_rect(Rect2(x, y, 8. * k, cap), Color("317075") if beat.get("speaker") == "detective" else Color("a26638"))
			edge(Vector2(x, band.end.y), band.end, RULE, 1.6 * k)
			var label := Vector2(x + inset, y + cap * .5)
			_ink(_shown_name, label, roundi(26. * k), INK, song, 0)
			var title := Copy.fit(sans, roundi(18 * k), _topic, 421. * k)
			_ink(title, Vector2(band.end.x - 32. * k, label.y), roundi(18. * k), Color("725433"), sans, 2)
		"letter":
			draw_rect(band.grow(3. * k), Color("211f1c85"))
			draw_rect(band, Color("f4e9ce"))
			draw_rect(band.grow(-7. * k), Color("99714d78"), false, 1.)
			draw_rect(Rect2(x + 21. * k, y + 7. * k, 2. * k, band.size.y - 14. * k), Color("aa563e6d"))
			_ink("遗留的文字" if beat.get("speaker") == "host" else "摘　录", Vector2(center, y + cap * .62), roundi(20. * k), RUST, song)
			for dir in [-1., 1.]:
				var offset := Vector2(center + dir * 81. * k, y + cap * .62)
				edge(offset, offset + Vector2(dir * 142. * k, 0.), RULE)
				rhombus(offset, 2.5 * k)
		_:
			cap = 42. * k
			var tag := Vector2(center, y + cap * .5)
			var fs := roundi(22. * k)
			_ink(_shown_name, tag, fs, GOLD, song, 1, true)
			var extent := Copy.width(song, fs, _shown_name) * .5 + 21. * k
			for dir in [-1., 1.]:
				var pin := tag + Vector2(extent * dir, 0.)
				rhombus(pin, 3. * k, GOLD)
				edge(pin, pin + Vector2(58. * dir * k, 0.), GOLD)
	start += (cap + band.size.y) * .5 - leading * (rows.size() - 1) * .5
	for i in rows.size():
		var p := Vector2(x + inset if mode == "speech" else center, start + leading * i)
		_ink(rows[i], p, body_size, INK if paper else Color("fff9ea"), song if paper else sans, 0 if mode == "speech" else 1, mode == "scene")


func _actor(texture: Texture2D, right: bool, talking: bool):
	if not texture:
		return
	var motion := 1. - smoothstep(.0, .28, age)
	var spoken := 1. if talking else 0.
	var former := 1. if _former_self != right else 0.
	var focus := lerpf(spoken, former, motion) if portrait_steady else spoken
	var height := (396. + 16. * focus) * k
	var width := height * texture.get_width() / texture.get_height()
	var start := (band.position.x - width) * .5 + maxf(0., band.position.x - 335. * k) * .42
	var pos := Vector2(w - start if right else start, h - height)
	if not portrait_steady:
		pos.y += 12. * k * motion
	draw_set_transform(pos, 0., Vector2(-1. if right else 1., 1.))
	var rect := Rect2(0., 0., width, height)
	draw_texture_rect(texture, Rect2(Vector2(5., 3.) * k, rect.size), false, Color("0209109d"))
	var modulation := Color(.51, .58, .62, .94).lerp(Color.WHITE, focus)
	modulation.a *= 1. - motion * (.07 if portrait_steady else .4)
	draw_texture_rect(texture, rect, false, modulation)
	draw_set_transform(Vector2.ZERO)


func _pagination():
	var point := Vector2(w * .5, h - 42. * k)
	var msg := "已暂停" if held else ("回　读" if history else ("自　动" if auto else "逐　句"))
	_ink(msg, point - Vector2(88. * k, 0.), roundi(18. * k), GOLD, sans, 1, true)
	_ink(position_text, point + Vector2(43. * k, 0.), roundi(21. * k), PAPER, roman, 1, true)
	rhombus(point - Vector2(28. * k, 0.), 3. * k, RULE)
	var start := Vector2(point.x - 142. * k, h - 17. * k)
	var rail := Vector2(284. * k, 0.)
	edge(start, start + rail, Color("79694cc9"), 1.5 * k)
	edge(start, start + rail * progress, Color("e2c07e"), 2.2 * k)
	rhombus(start + rail * progress, 3.2 * k, GOLD)
