extends Control
const Lang = preload("res://locale/language.gd")
## Canvas drawing at the viewport's logical resolution. Hit rectangles and artwork share geometry.
const PAPER = Color("f5edd9")
const GOLD = Color("e9c787")
const BRASS = Color("bd9660")
const RULE = Color("a08456aa")
const INK = Color("0d1a21")
const TEXT = Color("dad7c8")
const MUTE = Color("b3b9b6")
const RUST = Color("9e533f")
const DARK = Color("0b151cf6")
const GLOW = Color("d5af6c24")
const BG = Color("0a151ded")
var roman: SystemFont
var song: SystemFont
var title_face: SystemFont
var sans: SystemFont
var cursor := Vector2(-100, -100)
var hits: Array = []
var portraits: Dictionary
var _fades = {}
var w := 1600.
var h := 900.


func _font(names: PackedStringArray, weight: int = 400) -> SystemFont:
	var face = SystemFont.new()
	face.font_names = names
	face.font_weight = weight
	face.antialiasing = TextServer.FONT_ANTIALIASING_GRAY
	face.hinting = TextServer.HINTING_LIGHT
	return face


func configure():
	mouse_filter = MOUSE_FILTER_IGNORE
	set_anchors_and_offsets_preset(PRESET_FULL_RECT)
	choose_fonts()
	texture_filter = TEXTURE_FILTER_LINEAR_WITH_MIPMAPS


func choose_fonts():
	roman = _font(["Baskerville Old Face", "Garamond", "Georgia", "Times New Roman"])
	if Lang.en:
		song = _font(["Georgia", "Cambria", "Times New Roman"])
		title_face = _font(["Baskerville Old Face", "Garamond", "Georgia"], 700)
		sans = _font(["Segoe UI", "Calibri", "Arial", "Microsoft YaHei UI"])
		return
	song = _font(["STZhongsong", "华文中宋", "SimSun", "宋体", "Microsoft YaHei"])
	title_face = _font(
		["Source Han Serif SC Heavy", "思源宋体 Heavy", "STZhongsong", "华文中宋", "SimSun", "Microsoft YaHei"], 800
	)
	sans = _font(["Microsoft YaHei UI", "Microsoft YaHei", "DengXian", "SimHei"])


func take(id: String):
	var img = Image.load_from_file("res://portraits/" + id + ".png")
	img.generate_mipmaps()
	portraits[id] = ImageTexture.create_from_image(img)


func register(rect: Rect2, id: String) -> bool:
	hits.append([rect, id])
	return rect.has_point(cursor)


func action_at(p: Vector2) -> String:
	for idx in range(hits.size() - 1, -1, -1):
		if hits[idx][0].has_point(p):
			return hits[idx][1]
	return ""


func fade(box: Rect2, tint: Color, from: Vector2, to: Vector2, middle := .51):
	var key = str(tint) + str(from) + str(to) + str(middle)
	if not _fades.has(key):
		var grad = GradientTexture2D.new()
		grad.gradient = Gradient.new()
		grad.gradient.offsets = PackedFloat32Array([0., middle, 1.])
		grad.gradient.colors = PackedColorArray([tint, Color(tint, tint.a * .728), Color(tint, 0.)])
		grad.width = 512
		grad.height = 64
		grad.fill_from = from
		grad.fill_to = to
		_fades[key] = grad
	draw_texture_rect(_fades[key], box, false)


func edge(from: Vector2, to: Vector2, c: Color = RULE, thick := 1.):
	draw_line(from, to, c, thick, true)


func rhombus(p: Vector2, r: float, c: Color = BRASS, full := true):
	var points = PackedVector2Array(
		[
			p + Vector2.UP * r,
			p + Vector2.RIGHT * r,
			p + Vector2.DOWN * r,
			p + Vector2.LEFT * r,
			p + Vector2.UP * r
		]
	)
	if full:
		draw_colored_polygon(points, c)
	else:
		draw_polyline(points, c, 1.2, true)


func cartouche(r: Rect2, background := DARK, border := RULE, c := 8.):
	var a = r.position
	var b = r.end
	var pts = PackedVector2Array(
		[
			a + Vector2(c, 0),
			Vector2(b.x - c, a.y),
			Vector2(b.x, a.y + c),
			b - Vector2(0, c),
			b - Vector2(c, 0),
			Vector2(a.x + c, b.y),
			Vector2(a.x, b.y - c),
			a + Vector2(0, c),
			a + Vector2(c, 0)
		]
	)
	if background.a > 0:
		draw_colored_polygon(pts, background)
	if border.a > 0:
		draw_polyline(pts, border, 1., true)


func flour(p: Vector2, l: float, c: Color = RULE):
	for s in [-1., 1.]:
		edge(p + Vector2(13. * s, 0), p + Vector2(l * s, 0), c)
		rhombus(p + Vector2(l * s, 0), 2.5, c)
		rhombus(p + Vector2(9.5 * s, 0), 2.5, c)
	rhombus(p, 6., c, false)
	rhombus(p, 2.6, c)


func word(
	t: String,
	x: float,
	y: float,
	s: int = 18,
	c: Color = PAPER,
	face: Font = null,
	align := 0,
	width: float = -1.,
	shadow := false
):
	t = Lang.text(t)
	if not face:
		face = sans
	var point = Vector2(roundf(x), roundf(y + (face.get_ascent(s) - face.get_descent(s)) * .5))
	if align != 0:
		var length = face.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, s).x
		point.x -= roundf((length if width < 0. else minf(width, length)) * (.5 if align == 1 else 1.))
	if shadow:
		draw_string_outline(
			face, point + Vector2(0, 1), t, HORIZONTAL_ALIGNMENT_LEFT, width, s, 3, Color("101115ad")
		)
	draw_string(face, point, t, HORIZONTAL_ALIGNMENT_LEFT, width, s, c)


func mid(t: String, p: Vector2, s: int = 17, c: Color = PAPER, face: Font = null):
	word(t, p.x, p.y, s, c, face, 1)


func face(id: String, p: Vector2, r: float, col := BRASS):
	if not portraits.has(id):
		return
	draw_circle(p, r + 3., INK, true, -1., true)
	draw_circle(p, r, Color("354446"), true, -1., true)
	var vertices := PackedVector2Array()
	var uv := PackedVector2Array()
	for i in 48:
		var delta = Vector2.from_angle(i * TAU / 48.)
		vertices.append(p + delta * r)
		uv.append(Vector2(.5, .39) + delta * Vector2(.412, .3296))
	draw_polygon(vertices, PackedColorArray([Color.WHITE]), uv, portraits[id])
	draw_arc(p, r + .85, 0., TAU, 54, col, 1.45, true)


func button(r: Rect2, label: String, code: String, on := false, fs := 16, outline := true) -> bool:
	var hot = register(r, code)
	if outline:
		cartouche(
			r,
			Color("b68a5038") if hot or on else Color("0b1921ac"),
			GOLD if hot else (BRASS if on else RULE),
			4.
		)
	elif hot:
		draw_rect(r, GLOW)
	mid(label, r.get_center(), fs, GOLD if hot or on else PAPER)
	return hot


func crest(p: Vector2, r: float):
	var c = Color("e6c188")
	var edge_color = Color("b99b68")
	draw_arc(p, r * .82, 0., TAU, 76, edge_color, 1., true)
	draw_arc(p, r * .933, -PI * .88, -PI * .12, 40, edge_color, 1., true)
	draw_arc(p, r * .933, PI * .12, PI * .88, 40, edge_color, 1., true)
	for i in 8:
		var a = Vector2.from_angle(i * TAU / 8.)
		var b = a.orthogonal()
		var n = r if i % 2 == 0 else .72 * r
		edge(p + a * r * .27, p + a * n, edge_color, 1.12)
		for side in [-1., 1.]:
			edge(p + a * n * .51, p + a * n * .71 + b * (n * .16) * side, c, 1.23)
			edge(p + a * n * .276, p + a * n * .49 + b * (n * .104) * side, edge_color, 1.)
		rhombus(p + a * n, 2.35 if i % 2 else 3.35, c)
	rhombus(p, .29 * r, c, false)
	rhombus(p, .124 * r, c)
	for i in 4:
		var a = Vector2.from_angle(PI * .125 + i * TAU / 4.)
		for q in [a, a.rotated(PI * .25)]:
			draw_circle(p + q * r * .659, 1.25, edge_color, true, -1., true)


func symbol(id: String, p: Vector2, c: Color, s := 1.):
	var r = 9. * s
	match id:
		"play", "pause", "prev", "next", "reverse":
			var signum = -1. if id in ["prev", "reverse"] else 1.
			if id == "pause":
				for d in [-1., 1.]:
					draw_rect(Rect2(p + Vector2(d * r * .46 - r * .203, -r), Vector2(r * .406, r * 2.)), c)
				return
			var a = Vector2(r * signum, 0.)
			var b = Vector2(0., r)
			draw_colored_polygon(PackedVector2Array([p + a, p - a * .63 + b, p - a * .63 - b]), c)
			if id in ["prev", "next"]:
				edge(p + a * 1.15 + b, p + a * 1.15 - b, c, 2.1)
		"menu":
			for z in [-1, 0, 1]:
				edge(p + Vector2(-r, z * r * .687), p + Vector2(r, z * r * .687), c, 1.61)
		"close":
			for z in [-1, 1]:
				edge(p + Vector2(-r * .78, z * r * .78), p + Vector2(r * .78, -z * r * .78), c, 1.61)
		"sound", "mute":
			var a = PackedVector2Array(
				[
					p + Vector2(-r, -3.),
					p + Vector2(-5., -3.),
					p + Vector2(.6, -r),
					p + Vector2(.6, r),
					p + Vector2(-5., 3.),
					p + Vector2(-r, 3.)
				]
			)
			draw_colored_polygon(a, c)
			if id == "mute":
				edge(p + Vector2(-r, r), p + Vector2(r, -r), c, 1.65)
			else:
				for d in [5., 9.]:
					draw_arc(p, d, -PI * .32, PI * .32, 15, c, 1.36, true)


func medallion(key: String, signet: String, p: Vector2, r := 21., filled := false):
	var hot = register(Rect2(p - Vector2.ONE * r, Vector2.ONE * r * 2.), key)
	var c = GOLD if hot or filled else PAPER
	if filled or hot:
		draw_circle(p, r, Color("dfbe80") if filled else GLOW, true, -1, true)
		draw_arc(p, r + 3., 0., TAU, 48, GOLD if hot else RULE, 1., true)
	symbol(signet, p, INK if filled else c, 1.22 if filled else .98)
