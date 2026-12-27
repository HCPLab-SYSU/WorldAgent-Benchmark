extends RefCounted
## 铜座与瓷杯。桌上留下的压印、底下的接口、杯口的崩釉都在实际的表面上。


static func stand(w, root: Node3D):
	var plate = w.group(root, "CopperFoot", Vector3(0, .063, 0))
	w.turn(plate, "bronze", [
		Vector2(0, -.154), Vector2(1.079, -.154), Vector2(1.127, -.14),
		Vector2(1.152, -.113), Vector2(1.15, -.07), Vector2(1.102, -.039),
		Vector2(1.044, -.031), Vector2(1.015, -.006), Vector2(.923, .145),
		Vector2(.931, .165), Vector2(.96, .184), Vector2(.967, .216),
		Vector2(.96, .232), Vector2(.928, .244), Vector2(.897, .235),
		Vector2(.868, .202), Vector2(.836, .197),
		Vector2(.712, .197), Vector2(.704, .188), Vector2(.678, .188),
		Vector2(.668, .197), Vector2(.446, .197), Vector2(.438, .188),
		Vector2(.41, .188), Vector2(.403, .197), Vector2(0, .197)])
	for r in [.424, .691]:
		w.ring(plate, "hide_dark", Vector3(0, .182, 0), r, .019).scale.y = .8
		# 局部旧水印，不额外画出第三道完整圆弧。
		for i in 15:
			var a := i * .437 + .075 * sin(i * 3.6)
			var spot: Vector3 = Vector3(sin(a), 0, cos(a)) * (r + .018 * sin(i * 7.9))
			var width := .031 + .02 * sin(i * 6.81)
			w.petal(plate, "patina", spot + Vector3.UP * .1968, Vector3(.079, .0028, width), a)
	w.ring(plate, "gold", Vector3(0, .227, 0), .948, .013)
	w.ring(plate, "patina", Vector3(0, .149, 0), .929, .014)
	w.ring(plate, "alloy", Vector3(0, -.082, 0), 1.147, .012)
	w.ring(plate, "alloy", Vector3(0, -.032, 0), 1.086, .012)
	for i in 60:
		var a := TAU * i / 60.
		var p := Vector3(sin(a) * .976, .061, cos(a) * .976)
		var flute = w.petal(plate, "alloy", p, Vector3(.069, .177, .042), a)
		flute.rotation.x = -.545
	for i in 4:
		var a := PI * i / 2. + .65
		var foot = w.group(plate, "Stud", Vector3(cos(a) * .91, -.167, sin(a) * .91))
		w.disk(foot, "patina", Vector3.ZERO, .127, .039)
		w.disk(foot, "bronze", Vector3(0, -.035, 0), .089, .046, .125)
		w.disk(foot, "ebony", Vector3(0, -.066, 0), .085, .026)
		w.ring(foot, "brass", Vector3(0, -.041, 0), .104, .013)
	var pipe = w.group(plate, "Socket")
	w.turn(pipe, "patina", [
		Vector2(.15, -.41), Vector2(.175, -.426), Vector2(.26, -.426),
		Vector2(.263, -.301), Vector2(.293, -.279), Vector2(.349, -.259),
		Vector2(.374, -.25), Vector2(.406, -.203), Vector2(.409, -.139)])
	w.disk(pipe, "pitch", Vector3(0, -.248, 0), .166, .01)
	w.turn(pipe, "verdigris", [Vector2(.15, -.232), Vector2(.145, -.39), Vector2(.164, -.425)])
	for i in 3:
		w.ring(pipe, "alloy", Vector3(0, -.307 - i * .035, 0), .263, .009)
	w.ring(pipe, "verdigris", Vector3(0, -.413, 0), .248, .032)
	for i in 48:
		var a := i * 2.378
		var r := .244 + .028 * sin(a * 8.)
		var l := .05 + .024 * cos(a * 4.)
		var tint := "twine" if i % 5 == 0 else "lime"
		w.petal(pipe, tint, Vector3(sin(a) * r, -.425, cos(a) * r), Vector3(l, l * .62, l), a)
	# 结晶沿着回水口外圈凝结，水锈一路留到边沿。
	for i in 27:
		var t := i / 26.
		var p := Vector3(.401 + .51 * t, -.155, .175 + t * .144 + .007 * sin(i * .7) + .018 * sin(i * .16))
		var size := Vector3(.146 - t * .088, .011, .114 - t * .071)
		w.petal(pipe, "lime" if i % 7 == 1 else "verdigris", p, size, i * .22)
	w.tube(pipe, "verdigris", [
		Vector3(.235, -.425, .107), Vector3(.245, -.31, .113),
		Vector3(.347, -.259, .143), Vector3(.399, -.181, .154),
		Vector3(.468, -.153, .189)], .023)


static func cup(w, root: Node3D):
	var china = w.group(root, "CobaltService", Vector3(-.194, 0, 0))
	w.turn(china, "china", [
		Vector2(0, -.53), Vector2(.356, -.53), Vector2(.365, -.589),
		Vector2(.394, -.597), Vector2(.431, -.588), Vector2(.444, -.538),
		Vector2(.471, -.475), Vector2(.612, -.392), Vector2(.704, -.264),
		Vector2(.764, -.126), Vector2(.796, .046), Vector2(.807, .219),
		Vector2(.812, .406)])
	_rim(w, china)
	w.turn(china, "china", [
		Vector2(.76, .406), Vector2(.754, .235), Vector2(.737, .054),
		Vector2(.704, -.096), Vector2(.648, -.22), Vector2(.54, -.331),
		Vector2(.403, -.389), Vector2(.297, -.405), Vector2(0, -.405)])
	w.disk(china, "cobalt", Vector3(0, -.531, 0), .089, .006)
	w.ring(china, "biscuit", Vector3(0, -.594, 0), .394, .007)
	w.ring(china, "gold", Vector3(0, -.488, 0), .463, .009)
	w.ring(china, "cobalt", Vector3(0, .288, 0), .81, .019)
	w.ring(china, "cobalt", Vector3(0, .225, 0), .808, .007)
	w.ring(china, "gold", Vector3(0, .35, 0), .811, .009)
	w.ring(china, "gold", Vector3(0, .314, 0), .758, .008)
	for i in 24:
		var a := i * TAU / 24.
		var branch = w.group(china, "Leaves")
		branch.rotation.y = a
		var sign := 1. if i % 2 == 0 else -1.
		var relief = w.ball(branch, "cobalt", Vector3(0, .117, .803), Vector3(.064, .145, .021))
		relief.rotation = Vector3(.072, 0., .406 * sign)
		w.ball(branch, "gilt", Vector3(-.038 * sign, .025, .797), Vector3(.035, .044, .016))
	for i in 10:
		var a := i * TAU / 10.
		w.arc(china, "cobalt", .77, -.098, .009, a + .019, a + TAU / 10. - .019, 15)
		w.petal(china, "gold", Vector3(sin(a) * .77, -.098, cos(a) * .77),
			Vector3(.044, .048, .024), a)
	var grip = w.group(china, "Handle")
	w.tube(grip, "china", [
		Vector3(.818, .319, 0), Vector3(.921, .395, 0), Vector3(1.142, .449, 0),
		Vector3(1.298, .359, 0), Vector3(1.319, .18, 0), Vector3(1.184, .013, 0),
		Vector3(.904, -.183, 0), Vector3(.693, -.252, 0)], .067, 8, 24, .8)
	w.tube(grip, "gold", [
		Vector3(.806, .417, 0), Vector3(.992, .493, 0), Vector3(1.149, .513, 0),
		Vector3(1.346, .409, 0), Vector3(1.38, .16, 0), Vector3(1.222, -.029, 0),
		Vector3(1.014, -.171, 0)], .011, 8)
	for ends in [Vector3(.851, .331, 0), Vector3(.73, -.24, 0)]:
		w.ball(grip, "china", ends, Vector3(.172, .146, .149))


## 缺口在负 X，耳柄在正 X。杯壁、杯口和内壁用相同的非圆截面，金线到裂边为止。
static func _rim(w, root: Node3D):
	const STEPS := 144
	const A := -PI * .5
	var profile := [Vector2(.812, .406), Vector2(.818, .496), Vector2(.845, .598),
		Vector2(.843, .612), Vector2(.813, .622), Vector2(.784, .607),
		Vector2(.764, .51), Vector2(.76, .406)]
	var rim := SurfaceTool.new()
	rim.begin(Mesh.PRIMITIVE_TRIANGLES)
	var fracture := SurfaceTool.new()
	fracture.begin(Mesh.PRIMITIVE_TRIANGLES)
	for j in profile.size() - 1:
		for i in STEPS:
			var pts: Array[Vector3] = []
			var d := i - STEPS / 2
			var unglazed := (d >= -3 and d <= 2 and j in [2, 3, 4]) \
				or (d >= -1 and d <= 1 and j in [1, 5])
			var surface := fracture if unglazed else rim
			for k in [i, i + 1]:
				var a := A + TAU * (float(k) / STEPS - .5)
				var notch := maxf(0., 1. - absf(a - A) * 7.)
				var cut := notch * (.114 + .035 * sin(k * 1.62))
				for row in [j, j + 1]:
					var p: Vector2 = profile[row]
					p.y -= cut * smoothstep(.406, .6, p.y)
					pts.append(Vector3(sin(a) * p.x, p.y, cos(a) * p.x))
			for index in [0, 1, 3, 3, 2, 0]:
				surface.add_vertex(pts[index])
	rim.generate_normals()
	fracture.generate_normals()
	w.mesh(root, rim.commit(), "china")
	w.mesh(root, fracture.commit(), "biscuit")
	w.arc(root, "gold", .834, .612, .012, A + .175, A + TAU - .143, 136)

