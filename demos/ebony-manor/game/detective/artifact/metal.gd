extends RefCounted
## 铜铃、钥匙与托盘把手。磨痕和衣线固定在物件局部坐标，随工件一道翻转。


static func bell(w, root: Node3D):
	var shell = w.group(root, "Mantle", Vector3(0, -.198, 0))
	w.turn(shell, "alloy", [
		Vector2(.773, -.54), Vector2(.85, -.554), Vector2(.901, -.539),
		Vector2(.91, -.501), Vector2(.874, -.46), Vector2(.774, -.418),
		Vector2(.691, -.313), Vector2(.592, -.092), Vector2(.509, .215),
		Vector2(.46, .465), Vector2(.442, .58), Vector2(.412, .628),
		Vector2(.341, .709), Vector2(.233, .762), Vector2(.128, .79), Vector2(0, .79)])
	w.turn(shell, "patina", [
		Vector2(0., .683), Vector2(.151, .674), Vector2(.233, .625), Vector2(.301, .56),
		Vector2(.345, .445), Vector2(.407, .199), Vector2(.497, -.104),
		Vector2(.582, -.317), Vector2(.67, -.436), Vector2(.76, -.534), Vector2(.782, -.54)])
	for edge in [[.888, -.516, .013], [.874, -.46, .013], [.684, -.292, .019],
		[.603, -.115, .013], [.52, .208, .018], [.473, .433, .02], [.435, .6, .018]]:
		w.ring(shell, "gold", Vector3(0, edge[1], 0), edge[0], edge[2])
	w.ring(shell, "patina", Vector3(0, -.273, 0), .671, .009)
	_laurel(w, shell)
	for i in 30:
		var a := TAU * i / 30.
		var b := Vector3(sin(a) * .631, -.204, cos(a) * .631)
		var leaf = w.petal(shell, "bronze", b, Vector3(.055, .139, .033), a)
		leaf.rotation.x = -.392
	w.turn(shell, "bronze", [Vector2(.096, .751), Vector2(.176, .78),
		Vector2(.184, .808), Vector2(.127, .852), Vector2(.124, .909), Vector2(0, .909)])
	w.ring(shell, "gold", Vector3(0, .864, 0), .138, .017)
	w.ring(shell, "bronze", Vector3(0, 1.033, 0), .167, .053).rotation.x = PI * .5
	w.disk(shell, "iron", Vector3(0, .084, 0), .046, 1.258)
	w.disk(shell, "bronze", Vector3(0, .498, 0), .119, .318)
	w.ball(shell, "iron", Vector3(0, -.493, 0), Vector3(.33, .353, .33))
	w.ring(shell, "gilt", Vector3(0, -.493, 0), .157, .013)
	w.ball(shell, "bronze", Vector3(0, -.667, 0), Vector3(.115, .111, .115))
	# 锤头可撞击的区域。磨亮的金属斑紧贴两侧内壁，不穿出外壳。
	for side in [-1., 1.]:
		_polish(w, shell, side)
	# 靛蓝绳穿入前侧，折回后在挂环以上打结。
	w.tube(shell, "indigo", [
		Vector3(-.669, 1.289, -.09), Vector3(-.468, 1.322, -.083),
		Vector3(-.163, 1.268, -.115), Vector3(0, 1.046, -.135),
		Vector3(0, 1.039, .137), Vector3(-.157, 1.273, .092),
		Vector3(-.406, 1.211, .057), Vector3(-.675, 1.261, .059)], .066, 9, 16)
	for i in 5:
		var ring = w.ring(shell, "indigo", Vector3(-.179 - i * .037, 1.266, 0), .139, .023)
		ring.rotation.z = PI * .5 + .102 * cos(2.64 * i)
		ring.scale.x = .792
	for j in 2:
		var p := Vector3(-.653, 1.256 + .036 * j, .053 - .142 * j)
		for i in 7:
			var a := TAU * i / 7.
			var tail := Vector3(0, cos(a), sin(a))
			w.tube(shell, "indigo", [p + tail * .053, p + Vector3.LEFT * .111 + tail * .061,
				p + Vector3.LEFT * (.199 + sin(i) * .063) + tail * .09], .013, 4, 6, .37)


## 铃腹的深色镶带与鎏金叶片共用外壁斜率，叶背嵌入镶带。
static func _laurel(w, shell: Node3D):
	var slope := (.592 - .509) / (.215 + .092)
	var radius := .592 - slope * .092
	w.turn(shell, "patina", [
		Vector2(radius + .092 * slope, -.092),
		Vector2(radius + .081 * slope + .005, -.081),
		Vector2(radius - .17 * slope + .005, .17),
		Vector2(radius - .18 * slope, .18)])
	for y in [-.078, .164]:
		w.ring(shell, "gilt", Vector3(0, y, 0), radius - slope * y + .005, .006)
	# 沿锥面切线铺开三叶饰，共用球网格并由工坊合批。
	for i in 18:
		var a := TAU * i / 18.
		var frame := Basis(Vector3.UP, a) * Basis(Vector3.RIGHT, -atan(slope))
		var base := Vector3(sin(a), 0, cos(a)) * (radius + .004)
		for side in [-1., 1.]:
			var leaf = w.ball(shell, "alloy", base + frame * Vector3(side * .043, .015, 0), Vector3.ONE)
			leaf.basis = frame * Basis(Vector3.BACK, -side * .57) * Basis.from_scale(Vector3(.044, .128, .026))
		var bud = w.ball(shell, "gilt", base + frame.y * .061, Vector3.ONE)
		bud.basis = frame * Basis.from_scale(Vector3(.045, .149, .038))
		w.ball(shell, "bronze", base - frame.y * .036, Vector3.ONE * .042)


static func _tarnish_point(side: float, a: float, depth: float) -> Vector3:
	var r := lerpf(.67, .76, (-depth - .436) / .098) if depth < -.436 else lerpf(
		.582, .67, (-depth - .317) / .119)
	return Vector3(side * cos(a) * (r - .007), depth, sin(a) * (r - .007))


## 磨掉铜锈后露出的不规则亮面。表面跨越铃口内的两段斜坡。
static func _polish(w, shell, side: float):
	const N := 48
	var out := SurfaceTool.new()
	out.begin(Mesh.PRIMITIVE_TRIANGLES)
	var points := PackedVector3Array()
	for i in N:
		var angle := TAU * i / N
		var edge := .91 + .036 * cos(angle * 5.) + .065 * sin(angle * 11. * side)
		points.append(_tarnish_point(side, .183 * sin(angle) * edge, -.426 + .104 * cos(angle) * edge))
	# 镜面对称的磨面绕序相反，统一让着色法线朝向铃口内侧。
	if side < 0.:
		points.reverse()
	var center := _tarnish_point(side, 0., -.426)
	center.x -= .011 * side
	for i in N:
		for p in [points[i - 1], points[i], center]:
			out.set_normal(Vector3(-side, -.846, -p.z * 1.6).normalized())
			out.add_vertex(p)
	var mark = w.mesh(shell, out.commit(), "bright")
	mark.material_override = mark.material_override.duplicate()
	mark.material_override.cull_mode = BaseMaterial3D.CULL_DISABLED
	mark.material_override.emission_enabled = true
	mark.material_override.emission = Color("f4cc86")
	mark.material_override.emission_energy_multiplier = .29
	for i in range(-3, 4):
		var a := i * .036
		var line := PackedVector3Array()
		for k in 5:
			var y := -.48 + .028 * k + .012 * sin(i * 2.64 + k)
			var point := _tarnish_point(side, a, y)
			point.x -= side * .015
			line.append(point)
		w.tube(shell, "gilt", line, .0016, 1, 5)


static func key(w, root: Node3D):
	var bow := Vector3(0, .712, 0)
	w.ring(root, "alloy", bow, .386, .091).rotation.x = PI * .5
	for side in [-1., 1.]:
		var p := Vector3(0, .712, .073 * side)
		w.ring(root, "gold", p, .341, .013).rotation.x = PI * .5
		w.ring(root, "gold", p, .433, .012).rotation.x = PI * .5
	# 挂签只剩纸脚和编结，正反两面都不书写提示。
	w.tube(root, "flax", [
		Vector3(.535, 1.103, .004), Vector3(.341, .986, .114),
		Vector3(.223, .903, .056), Vector3(.235, .905, -.088),
		Vector3(.345, 1.018, -.096), Vector3(.402, 1.027, .073)], .017, 7)
	var slip = w.group(root, "Slip", Vector3(.542, 1.09, .016))
	slip.rotation = Vector3(PI * .44, -.32, .495)
	w.cut(slip, "folio", [
		Vector2(-.116, -.043), Vector2(-.106, -.072), Vector2(.121, -.072),
		Vector2(.092, -.046), Vector2(.143, -.039), Vector2(.076, .011),
		Vector2(.128, .036), Vector2(.102, .041), Vector2(.143, .067),
		Vector2(-.109, .067)], 0, .013)
	w.ring(slip, "patina", Vector3(-.073, .013, 0), .025, .007)
	w.disk(slip, "pitch", Vector3(-.073, .008, 0), .02, .018)
	w.turn(root, "bronze", [
		Vector2(0, -1.164), Vector2(.076, -1.167), Vector2(.112, -1.143),
		Vector2(.124, -1.117), Vector2(.109, -1.097), Vector2(.1, -.685),
		Vector2(.151, -.651), Vector2(.157, -.605), Vector2(.107, -.558),
		Vector2(.106, -.057), Vector2(.131, -.02), Vector2(.126, .048),
		Vector2(.102, .104), Vector2(.101, .275), Vector2(0., .298)])
	for band in [[.074, .143], [.0, .163], [-.067, .119], [-.592, .134],
			[-.636, .158], [-.684, .111], [-1.138, .106]]:
		w.ring(root, "alloy", Vector3(0, band[0], 0), band[1], .018)
	for i in 12:
		var a := i * TAU / 12.
		w.petal(root, "alloy", Vector3(sin(a) * .105, -.312, cos(a) * .105),
			Vector3(.024, .366, .017), a)
	# 背面的凸点独立于匙齿。短柄的正面保留一块无字的平面。
	w.block(root, "alloy", Vector3(0, .211, 0), Vector3(.376, .266, .225))
	w.block(root, "bronze", Vector3(0, .221, -.111), Vector3(.306, .201, .026))
	w.ball(root, "bright", Vector3(0, .214, -.129), Vector3(.134, .134, .115))
	for y in [.075, .337]:
		w.block(root, "gold", Vector3(0, y, 0), Vector3(.394, .023, .233))
	var wards = w.group(root, "Wards", Vector3(0, 0, -.071))
	wards.rotation.x = PI * .5
	w.cut(wards, "alloy", [
		Vector2(.04, .723), Vector2(.405, .723), Vector2(.459, .759),
		Vector2(.459, .806), Vector2(.256, .806), Vector2(.256, .867),
		Vector2(.334, .867), Vector2(.334, .953), Vector2(.211, .953),
		Vector2(.211, 1.009), Vector2(.464, 1.009), Vector2(.464, 1.096),
		Vector2(.04, 1.096)], 0, .142)
	w.disk(root, "pitch", Vector3(0, -1.167, 0), .055, .005)


static func handle(w, root: Node3D):
	var frame = w.group(root, "Mounts", Vector3(0, 0, -.24))
	for side in [-1., 1.]:
		var shoe = w.group(frame, "Flange", Vector3(.92 * side, 0, 0))
		w.block(shoe, "walnut", Vector3(0, 0, -.113), Vector3(.323, .664, .176))
		var plate = w.group(shoe, "Plate", Vector3(0, 0, .077))
		plate.rotation.x = -PI * .5
		w.cut(plate, "iron", [
			Vector2(-.211, -.212), Vector2(-.176, -.301), Vector2(-.106, -.336),
			Vector2(-.074, -.415), Vector2(0, -.482), Vector2(.074, -.415),
			Vector2(.106, -.336), Vector2(.176, -.301), Vector2(.211, -.212),
			Vector2(.211, .212), Vector2(.176, .301), Vector2(.106, .336),
			Vector2(.074, .415), Vector2(0, .482), Vector2(-.074, .415),
			Vector2(-.106, .336), Vector2(-.176, .301), Vector2(-.211, .212)], 0, .107)
		for y in [-.262, .262]:
			var p := Vector3(0, y, .092)
			w.ring(shoe, "alloy", p, .087, .015).rotation.x = PI * .5
			w.ball(shoe, "nickel", p, Vector3(.141, .141, .069))
			w.ball(shoe, "iron", Vector3(0, y, -.206), Vector3(.132, .132, .049))
		for m in [[.09, .187, .03, "alloy"], [.122, .159, .04, "nickel"],
				[.17, .147, .096, "iron"], [.207, .154, .017, "alloy"]]:
			w.disk(shoe, m[3], Vector3(0, 0, m[0]), m[1], m[2]).rotation.x = PI * .5
		w.tube(frame, "nickel", [
			Vector3(.92 * side, 0, .181), Vector3(.901 * side, 0, .346),
			Vector3(.808 * side, 0, .465), Vector3(.671 * side, 0, .493),
			Vector3(.543 * side, 0, .489)], .131, 8, 28)
	# 掌心处的握杆。铸纹与两端卡箍沿轴对称，纤维卡在右侧接缝。
	var grip = w.mount(frame, "Grip", Vector3(0, 0, .489), Vector3.RIGHT)
	w.disk(grip, "iron", Vector3.ZERO, .153, 1.192)
	for i in 30:
		var a := TAU * i / 30.
		w.petal(grip, "nickel", Vector3(sin(a) * .148, 0, cos(a) * .148),
			Vector3(.025, 1.157, .019), a)
	for side in [-1., 1.]:
		for j in [[.47, .162, .025, "nickel"], [.512, .168, .061, "alloy"],
				[.568, .157, .042, "patina"], [.613, .164, .048, "nickel"],
				[.647, .15, .028, "alloy"]]:
			w.disk(grip, j[3], Vector3(0, side * j[0], 0), j[1], j[2])
	var yarn = w.group(frame, "Threads")
	for j in 2:
		var strand := PackedVector3Array()
		var finish := "twine" if j == 0 else "indigo"
		for i in 47:
			var t := float(i) / 46.
			var a := i * .37 + PI * j
			var y := -.139 - .023 * smoothstep(0., .2, t) + .008 * sin(t * TAU)
			var z := .478 + .035 * sin(7. * t)
			strand.append(Vector3(.572 - 1.028 * t, y + .018 * cos(a), z + .033 * sin(a)))
		w.tube(yarn, finish, strand, .023, 1, 10, .92)
		for i in 4:
			var start := strand[-1]
			var delta := Vector3(-.082 - .016 * i, sin(i * 3.4) * .066, cos(i * 2.094) * .042)
			w.tube(yarn, finish, [start, start + delta * .56 + Vector3.DOWN * .01, start + delta],
				.009, 3, 5, .22)

