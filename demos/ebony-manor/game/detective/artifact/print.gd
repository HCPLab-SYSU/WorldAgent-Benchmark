extends RefCounted
## 封签滚轮与线装样书。字模、定位线和穿线与本体一同旋转。


static func spool(w, root: Node3D):
	var axis = w.mount(root, "Roller", Vector3.ZERO, Vector3.RIGHT)
	w.disk(axis, "bronze", Vector3.ZERO, .111, 2.417)
	w.disk(axis, "hide_dark", Vector3.ZERO, .512, 1.74)
	for i in 10:
		var a := PI * (.559 + i * .102)
		var p := Vector3(sin(a) * .508, 0, cos(a) * .508)
		w.petal(axis, "tawny", p, Vector3(.031, 1.63, .017), a)
	for side in [-1., 1.]:
		var cap = w.group(axis, "Wheel")
		if side < 0:
			cap.rotation.x = PI
		w.turn(cap, "bronze", [
			Vector2(.11, .852), Vector2(.591, .852), Vector2(.62, .88),
			Vector2(.625, .949), Vector2(.601, .982), Vector2(.559, .985),
			Vector2(.518, .951), Vector2(.291, .947), Vector2(.206, 1.011),
			Vector2(.186, 1.079), Vector2(.103, 1.084)])
		w.ring(cap, "gold", Vector3(0, .97, 0), .589, .016)
		w.ring(cap, "patina", Vector3(0, .961, 0), .525, .011)
		w.ring(cap, "gilt", Vector3(0, 1.062, 0), .183, .016)
		w.disk(cap, "iron", Vector3(0, 1.181, 0), .116, .052)
		w.disk(cap, "pitch", Vector3(0, 1.209, 0), .063, .004)
		for i in 6:
			var a := TAU * i / 6.
			var p := Vector3(sin(a) * .405, .948, cos(a) * .405)
			w.disk(cap, "pitch", p, .072, .009)
			w.ring(cap, "alloy", p, .08, .009)
		for i in 36:
			var a := TAU * i / 36.
			w.petal(cap, "patina", Vector3(sin(a) * .62, .918, cos(a) * .62),
				Vector3(.044, .079, .021), a + .03)
		for i in 17:
			var a: float = i * .06 - side * 1.23
			var p := Vector3(sin(a) * .565, .984, cos(a) * .565)
			w.petal(cap, "soot", p, Vector3(.074, .012, .052 + .025 * sin(i * 3.48)), a)
	# 锁定红线向上时，印模面实际从左至右是三角、圆、方。
	w.block(root, "cinnabar", Vector3(0., .312, .413), Vector3(1.573, .044, .038)).rotation.x = -.69
	w.block(root, "patina", Vector3.ZERO + Vector3.BACK * .492, Vector3(1.571, .457, .052))
	w.block(root, "tawny", Vector3(0, 0, .523), Vector3(1.531, .422, .009))
	var die = w.group(root, "Die", Vector3(0, 0, .522))
	die.rotation.x = PI * .5
	w.cut(die, "gold", [Vector2(0, -.188), Vector2(.181, .139), Vector2(-.181, .139)], 0, .092).position.x = -.494
	w.disk(die, "gold", Vector3(0, .046, 0), .165, .092)
	w.block(die, "gold", Vector3(.497, .046, 0), Vector3(.313, .092, .313))
	for x in [-.667, -.255, .249, .669]:
		w.line(root, "patina", Vector3(x, -.142, -.496), Vector3(x, .143, -.496), .012)


static func _cover(w, parent: Node3D, front: bool):
	var skin = w.group(parent, "Cloth")
	if not front:
		skin.rotation.y = PI
	skin.position.z = .203 if front else -.203
	skin.rotation.x = PI * .5
	w.block(skin, "teal", Vector3(0, 0, 0), Vector3(1.376, .067, 2.085))
	# 硬壳压线与叶饰。书名仅在封面可见。
	for x in [-.586, .586]:
		for y in [-.944, .944]:
			var p := Vector3(x, .036, y)
			var angle := 1. if x * y < 0 else -1.
			for i in 5:
				w.petal(skin, "gilt", p, Vector3(.012, .008, .093), angle * .54 * i)
			w.ring(skin, "gold", p, .046, .005)
	for r in [.551, .524]:
		for side in [-1., 1.]:
			w.block(skin, "gilt", Vector3(r * side, .035, 0), Vector3(.006, .005, 1.789))
			w.block(skin, "gilt", Vector3(0, .035, (r + .362) * side), Vector3(1.068, .005, .006))
	if not front:
		return
	for offset in [-.106, .105]:
		w.petal(skin, "gold", Vector3(offset, .035, -.597), Vector3(.012, .005, .663), PI * .5)
	var title = w.lettering(skin, "雪线之北", Vector3(0, .042, -.421), .182, "f3d18f")
	title.font_size = 112
	title.pixel_size = .182 / 112.
	w.ring(skin, "gilt", Vector3(0, .036, .178), .316, .006)
	w.ring(skin, "gilt", Vector3(0, .036, .178), .292, .004)
	w.disk(skin, "gold", Vector3(-.103, .036, .065), .048, .005)
	# 雪峰版画，脊线延伸至圆框两端。
	for row in range(7):
		var y := row * .023
		var r := 1. - .061 * row
		var line := PackedVector3Array()
		for p in [Vector2(-.297, .223), Vector2(-.148, .121), Vector2(-.073, .2),
			Vector2(.063, .014), Vector2(.176, .148), Vector2(.209, .119), Vector2(.313, .203)]:
			line.append(Vector3(p.x * r, .044, p.y + y))
		w.tube(skin, "gilt", line, .0045, 1, 5)
	for i in 3:
		var p := Vector3((i - 1) * .083, .035, .693)
		w.block(skin, "gilt", p, Vector3(.031, .006, .031)).rotation.y = PI * .25


static func book(w, root: Node3D):
	var pages = w.group(root, "Leaves")
	w.block(pages, "folio", Vector3(.036, 0, 0), Vector3(1.168, 1.985, .353))
	for i in 26:
		var z := -.168 + i * .0133
		var x := .036 + .005 * cos(i * 2.611)
		w.block(pages, "paper", Vector3(x, 0, z), Vector3(1.185, 1.991 + .009 * sin(5.6 * i), .011))
	_cover(w, root, true)
	_cover(w, root, false)
	var spine = w.group(root, "Binding")
	var lining = w.disk(spine, "teal", Vector3(-.637, 0, 0), .239, 2.084)
	lining.scale.x = .702
	for y in [-.931, .931, -.905, .905]:
		w.ring(spine, "gilt", Vector3(-.637, y, 0), .238, .007).scale.x = .703
	# 五孔中只有头尾两对穿线。独立中孔保留敞开状态。
	for i in range(-2, 3):
		var y := .34 * i
		var hole = w.mount(spine, "Stitch", Vector3(-.801, y, 0), Vector3.LEFT)
		w.disk(hole, "ebony", Vector3.ZERO, .076, .025)
		w.ring(hole, "alloy", Vector3.UP * .014, .074, .009)
		if i:
			w.tube(spine, "thread", [
				Vector3(-.807, y, 0), Vector3(-.836, y, .067),
				Vector3(-.786, y, .166), Vector3(-.673, y, .253),
				Vector3(-.608, y, .244), Vector3(-.589, y, .216)], .019, 5)
	for side in [-1., 1.]:
		w.tube(spine, "thread", [
			Vector3(-.815, .34 * side, 0), Vector3(-.834, .411 * side, -.029),
			Vector3(-.832, .529 * side, -.036), Vector3(-.839, .63 * side, -.027),
			Vector3(-.815, .68 * side, 0)], .023)
	w.tube(spine, "thread", [
		Vector3(-.794, -.681, .159), Vector3(-.847, -.746, .184),
		Vector3(-.865, -.837, .215), Vector3(-.921, -.95, .187)], .011, 3, 6, .23)

