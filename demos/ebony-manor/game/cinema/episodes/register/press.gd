extends RefCounted
## 墨迹贴在书页上。每个活字依照脚下的局部切面摆放，弯曲处不把整行悬在空中。
const Leaf = preload("leaves.gd")
const BODY := ["In her pocket she gripped the key", "that would never open the door."]
const NOTE := "returned to owner"
const INK := "251e1a"
const RED := "903d2e"
const PEN := "213249"
var _w
var _root: Node3D
var _lines := {}


func _init(w, parent: Node3D):
	_w = w
	_root = parent


func _width(face: Font, words: String) -> float:
	return face.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, 160).x / 160.


# Shape each word as a unit so kerning and connected pen strokes survive the page curve.
func _line(words: String, center: float, z: float, height: float, color: String, family: String):
	var face: Font = _w._fonts[family]
	var x := center - _width(face, words) * height * .5
	for word in words.split(" "):
		var advance := _width(face, word) * height
		var mid := x + advance * .5
		var pen := family == "script"
		var letter := _glyph(word, mid, z - (.034 * (mid - center) if pen else 0.), height, color, family)
		if pen:
			letter.rotate_object_local(Vector3.BACK, .034)
		x += advance + _width(face, " ") * height


func novel():
	_glyph("27", 1.105, -1.092, .104, INK, "roman")
	var face: Font = _w._fonts["roman"]
	var height := minf(.127, 1.56 / maxf(_width(face, BODY[0]), _width(face, BODY[1])))
	for i in 2:
		_line(BODY[i], 1.105, -.849 + i * .184, height, INK, "roman")
	for side in [-1., 1.]:
		_stroke(Vector2(1.105 + side * .173, -1.09), Vector2(1.105 + side * .698, -1.09), .002, INK)
		_diamond(1.105 + side * .713, -1.09, .019, INK)
		# 页尾的对称枝叶呼应封面压花。
		for i in 4:
			var x: float = 1.105 + side * (.067 + i * .044)
			_stroke(Vector2(x, -.332), Vector2(x + side * .038, -.357), .005, INK)
			_stroke(Vector2(x, -.332), Vector2(x + side * .038, -.307), .005, INK)
	_stroke(Vector2(.814, -.332), Vector2(1.396, -.332), .003, INK)
	_diamond(1.105, -.332, .035, INK)
	_finish()


func ledger():
	var title := "REGISTER"
	var font: Font = _w._fonts["roman"]
	var em := minf(.11, .56 / _width(font, title))
	var head_x := .184
	for c in title:
		var advance := _width(font, c) * em
		_glyph(c, head_x + advance * .5, -.976, em, RED, "roman")
		head_x += advance + .017
	_line("No. 13", .446, -.574, .129, INK, "roman")
	# The circle precedes the entry. Keep the ink out of the first close-up.
	_line(NOTE, 1.6, -.569, minf(.134, .782 / _width(_w._fonts["script"], NOTE)), PEN, "script")
	for x in [.156, .737, .759, 2.046]:
		_stroke(Vector2(x, -.793), Vector2(x, 1.255), .002, RED)
	for z in [-.813, -.793, -.357, .047, .451, .855, 1.255]:
		_stroke(Vector2(.156, z), Vector2(2.046, z), .0021, RED)
	_stroke(Vector2(.954, -.964), Vector2(2.046, -.964), .0022, RED)
	_diamond(.954, -.964, .022, RED)
	# 同一笔绕过起点，终笔略收。避免把原话中的圆圈画成盖章或勾选。
	var last := Vector2.ZERO
	var prev := Vector2.ZERO
	for i in 77:
		var t := i / 76.
		var phase := -.94 + t * TAU * 1.068
		var p := Vector2(.914 + .108 * cos(phase) + .004 * sin(phase * 3. + .6),
			-.57 + .117 * sin(phase) + .007 * cos(phase * 2.4) + .012 * t)
		if i:
			var width := (.006 + .0018 * cos(phase * 3.)) * (1. - .76 * smoothstep(.90, 1., t))
			var edge := last.direction_to(p).orthogonal() * width
			_stroke(last, p, width, PEN, prev)
			prev = edge
		last = p
	_finish()


func _glyph(text: String, x: float, z: float, size: float, color: String, face: String) -> Label3D:
	var p := Vector3(x, Leaf.height(x, z) + .0036, z)
	var glyph: Label3D = _w.lettering(_root, text, p, size, color, face)
	var right := Vector3(.02, Leaf.height(x + .01, z) - Leaf.height(x - .01, z), 0.).normalized()
	glyph.basis = Basis(right, Vector3.FORWARD, right.cross(Vector3.FORWARD))
	glyph.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC
	return glyph


func _diamond(x: float, z: float, half: float, color: String):
	_stroke(Vector2(x - half * .5, z - half * .5), Vector2(x + half * .5, z + half * .5), half * .707, color)


func _stroke(a: Vector2, b: Vector2, r: float, color: String, prev := Vector2.ZERO):
	if not _lines.has(color):
		var strip := SurfaceTool.new()
		strip.begin(Mesh.PRIMITIVE_TRIANGLES)
		strip.set_normal(Vector3.UP)
		_lines[color] = strip
	var strip: SurfaceTool = _lines[color]
	var count := maxi(1, ceili(a.distance_to(b) / .032))
	var edge := a.direction_to(b).orthogonal() * r
	for i in count:
		var p := a.lerp(b, float(i) / count)
		var q := a.lerp(b, float(i + 1) / count)
		var start := prev if i == 0 and not prev.is_zero_approx() else edge
		for v in [p + start, q + edge, q - edge, q - edge, p - start, p + start]:
			strip.add_vertex(Vector3(v.x, Leaf.height(v.x, v.y) + .0015, v.y))


func _finish():
	for color in _lines:
		var ink := StandardMaterial3D.new()
		ink.albedo_color = Color(color)
		ink.cull_mode = BaseMaterial3D.CULL_DISABLED
		ink.roughness = .95
		_w._mats[color] = ink
		var marks: MeshInstance3D = _w.mesh(_root, _lines[color].commit(), color)
		marks.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
