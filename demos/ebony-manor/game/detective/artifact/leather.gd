extends RefCounted
## 旧靴鞋头沿 +Z，翻到鞋底时鞋头朝上。分层放样避免靴筒与鞋面相穿。
const LAYERS = [
	# 高度、鞋后缘、鞋前缘、半宽。鞋底、足弓、脚背、靴筒、内里。
	[-.53, -1.08, 1.118, .402], [-.48, -1.091, 1.133, .414],
	[-.396, -1.08, 1.097, .411], [-.314, -1.06, .985, .387],
	[-.25, -1.045, .792, .364], [-.198, -1.032, .547, .344],
	[-.138, -1.01, .325, .339], [-.067, -1., .174, .332],
	[.032, -.982, .039, .326], [.148, -.972, -.041, .312],
	[.272, -.965, -.098, .321], [.37, -.971, -.129, .312],
	[.46, -.972, -.167, .30], [.519, -.986, -.152, .323],
	[.625, -1.014, -.126, .336], [.821, -1.035, -.115, .349],
	[.859, -1.029, -.119, .352], [.884, -1.009, -.142, .335],
	[.859, -.957, -.191, .293], [.725, -.939, -.223, .285],
	[.28, -.899, -.246, .252], [.122, -.784, -.452, .112],
	[.095, -.625, -.625, .0],
]


static func _point(section: Array, a: float) -> Vector3:
	var z := lerpf(section[1], section[2], .5 + .5 * cos(a))
	var x := signf(sin(a)) * pow(absf(sin(a)), .546) * float(section[3])
	var curvature := (1. + .084 * smoothstep(.17, .36, z) - .14 * exp(-pow((z + .2) * 3.1, 2.)))
	x *= lerpf(curvature, 1., smoothstep(-.35, .14, section[0]))
	z = maxf(z, x - 1.22)
	return Vector3(x, section[0], z)


static func _loft(w, root, mat: String, start: int, stop: int, inflate := 0.):
	var body := SurfaceTool.new()
	body.begin(Mesh.PRIMITIVE_TRIANGLES)
	const SEGMENTS := 72
	for j in range(start, stop + 1):
		for i in SEGMENTS:
			var a := TAU * i / SEGMENTS
			var p := _point(LAYERS[j], a)
			var up := _point(LAYERS[mini(LAYERS.size() - 1, j + 1)], a) - _point(LAYERS[maxi(0, j - 1)], a)
			var across := _point(LAYERS[j], a + .043) - _point(LAYERS[j], a - .043)
			var normal := across.normalized().cross(up.normalized()).normalized()
			if normal.length_squared() < .01:
				normal = Vector3.UP
			body.set_normal(normal)
			body.add_vertex(p + normal * inflate)
			if j == start:
				continue
			var index := i + (j - start) * SEGMENTS
			var next := (i + 1) % SEGMENTS + (j - start) * SEGMENTS
			for k in [index - SEGMENTS, index, next, next, next - SEGMENTS, index - SEGMENTS]:
				body.add_index(k)
	w.mesh(root, body.commit(), mat)


static func _welt(w, root, profile: Array, tint: String, width: float, stitched := false):
	var rim := PackedVector3Array()
	for i in 81:
		var a := TAU * i / 80.
		var p := _point(profile, a)
		rim.append(p)
		if stitched and i < 80:
			var b := _point(profile, a + .042)
			w.stitch(root, "flax", p + Vector3.UP * width, b + Vector3.UP * width, .005)
	w.tube(root, tint, rim, width, 1)


static func _sole(w, root):
	var welt := [-.541, -1.118, 1.176, .459]
	var sole := PackedVector2Array()
	for i in 80:
		var p := _point(welt, TAU * i / 80.)
		sole.append(Vector2(p.x, p.z))
	w.cut(root, "pitch", sole, -.667, .133)
	w.cut(root, "hide_dark", sole, -.704, .044)
	_welt(w, root, welt, "tawny", .014)
	_welt(w, root, [-.532, -1.094, 1.157, .44], "hide_dark", .017, true)
	_welt(w, root, [-.697, -1.106, 1.162, .452], "pitch", .009)
	var heel := PackedVector2Array([
		Vector2(-.324, -.541), Vector2(.325, -.541), Vector2(.368, -.79),
		Vector2(.33, -.866), Vector2(.107, -1.077), Vector2(-.213, -1.077),
		Vector2(-.312, -.983), Vector2(-.351, -.881), Vector2(-.348, -.716)])
	w.cut(root, "tawny", heel, -.818, .12)
	w.cut(root, "pitch", heel, -.845, .046)
	for i in 3:
		w.cut(root, "hide_dark", heel, -.728 - i * .027, .009)
	w.stitch(root, "biscuit", Vector3(.338, -.832, -.858), Vector3(.11, -.838, -1.081), .009)
	# 前掌旧补的四颗圆钉与后跟新补的方钉必须能从鞋底看清。
	for j in 13:
		var span := .35 - .075 * cos(.451 * j)
		var z := .036 + .077 * j
		w.stitch(root, "pitch", Vector3(-span, -.704, z), Vector3(span, -.704, z), .007)
	for x in [-.234, .234]:
		for z in [.281, .763]:
			var pin := Vector3(x, -.72, z)
			w.disk(root, "patina", pin, .092, .036)
			w.disk(root, "alloy", pin + Vector3.DOWN * .013, .075, .033, .089)
			w.ring(root, "gilt", pin + Vector3.DOWN * .03, .057, .006)
	for p in [Vector3(-.19, -.857, -.976), Vector3(.201, -.857, -.681), Vector3(-.196, -.857, -.678)]:
		w.block(root, "alloy", p, Vector3(.111, .028, .112))
		w.block(root, "gilt", p + Vector3.DOWN * .015, Vector3(.076, .004, .076))


static func _lace(w, root):
	for side in [-1., 1.]:
		var lip := PackedVector3Array()
		var seam := PackedVector3Array()
		for j in range(5, 18):
			lip.append(_point(LAYERS[j], side * .158) + Vector3.BACK * .011)
			seam.append(_point(LAYERS[j], side * .51) + Vector3.BACK * .014)
		w.tube(root, "hide_dark", lip, .016)
		w.tube(root, "hide_dark", seam, .009)
		for i in range(1, seam.size() - 1):
			var a := seam[i] + Vector3.BACK * .008
			var b := seam[i + 1] + Vector3.BACK * .008
			w.stitch(root, "flax", a.lerp(b, .13), a.lerp(b, .7), .004)
		var previous := Vector3.ZERO
		for row in [6, 7, 8, 9, 10, 11, 12, 14]:
			var p := _point(LAYERS[row], side * .303) + Vector3.BACK * .011
			var axis := Vector3(.15 * side, .5 if row < 10 else .08, .89).normalized()
			var eye = w.mount(root, "Eyelet", p, axis)
			w.disk(eye, "pitch", Vector3.ZERO, .047, .021)
			w.ring(eye, "alloy", Vector3.UP * .012, .036, .009)
			if previous != Vector3.ZERO:
				var opposite := Vector3(-p.x, p.y, p.z)
				var middle := previous.lerp(opposite, .51)
				middle += Vector3(0, .016, .037 + .013 * side)
				w.tube(root, "pitch", [previous, middle, opposite], .016)
			previous = p
	var seam := PackedVector3Array()
	for i in 37:
		seam.append(_point(LAYERS[4], (i - 18) * .039) + Vector3.UP * .007)
	w.tube(root, "hide_dark", seam, .012, 1)
	for j in range(0, seam.size() - 1, 2):
		w.stitch(root, "flax", seam[j] + Vector3.UP * .009, seam[j + 1] + Vector3.UP * .009, .005)


static func boot(w, root: Node3D):
	_sole(w, root)
	_loft(w, root, "tawny", 0, 16)
	_loft(w, root, "hide_dark", 16, 18)
	_loft(w, root, "pitch", 18, LAYERS.size() - 1)
	_welt(w, root, [.837, -1.037, -.114, .354], "hide_dark", .027)
	_welt(w, root, [.776, -1.034, -.116, .353], "seam", .006)
	_lace(w, root)
	w.tube(root, "hide_dark", [
		Vector3(0, .66, -1.015), Vector3(0, .823, -1.087),
		Vector3(0, .961, -1.057), Vector3(0, .97, -.972),
		Vector3(0, .863, -.955)], .034, 7)

