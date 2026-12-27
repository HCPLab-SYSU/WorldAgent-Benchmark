extends "res://detective/scenery/workshop.gd"
## Common prop vocabulary. Keep the sheets as ruled paper, never print
## conclusions, numbers or unobserved clues into the set.
func legs(w: float, d: float, h: float) -> void:
	for ix in [-1., 1.]:
		for iz in [-1., 1.]:
			var x: float = (w * .5 - .067) * ix
			var z: float = (d * .5 - .067) * iz
			box(Vector3(x, h * .5 - .022, z), Vector3(.056, h - .044, .056), WALNUT)
			for y in [.042, h - .191, h - .151]:
				disk(Vector3(x, y, z), .044, .02, BRASS)
			orb(Vector3(x, h - .172, z), Vector3(.077, .053, .077), BURL)
	box(Vector3(0., h - .095, 0.), Vector3(w - .083, .145, d - .083), DARK)
	box(Vector3(0., h - .105, 0.), Vector3(w - .075, .006, d - .075), BRASS, METAL)
	box(Vector3(0., h - .027, 0.), Vector3(w, .043, d), OAK)
	box(Vector3(0., h - .031, 0.), Vector3(w + .005, .006, d + .005), BRONZE, METAL)
	box(Vector3(0., h - .004, 0.), Vector3(w - .016, .008, d - .016), BURL)
	for n in [-1., 1.]:
		box(Vector3(n * (w * .5 - .031), h + .00039, .0), Vector3(.0028, .00078, d - .045), BRASS, METAL)
		box(Vector3(.0, h + .00039, n * (d * .5 - .031)), Vector3(w - .045, .00078, .0028), BRASS, METAL)
		for z in [-1., 1.]:
			var point := Vector3(n * (w * .5 - .031), h + .0009, z * (d * .5 - .031))
			disk(point, .012, .0011, BRONZE)
			ring(point + UP * .0005, .012, GOLD)
		orb(Vector3(n * w * .218, h - .111, d * .5 - .028), Vector3(.041, .041, .036), BRASS, METAL)


func sheet(at: Vector3, w := .209, d := .256, tint := PAPER, count := 6) -> void:
	box(at + UP * .0008, Vector3(w, .0016, d), tint, MATTE)
	var top := at + UP * .0019
	for j in count:
		var l := w * (.45 + .34 * absf(sin(7.31 * j + .79)))
		box(top + Vector3(-w * .40 + l * .5, 0., d * (.763 * j / count - .246)),
			Vector3(l, .00039, .002), 0x735446, MATTE)
	if count > 0:
		box(top + Vector3(0., 0., -d * .33), Vector3(.86 * w, .00042, .002), ROUGE, MATTE)
		box(top + Vector3(0., 0., -d * .39), Vector3(.35 * w, .00042, .006), INK, MATTE)


func ledger(at: Vector3, tint := MALACHITE) -> void:
	box(at + UP * .004, Vector3(.434, .008, .279), tint)
	for sign_ in [-1., 1.]:
		var side: Vector3 = at + Vector3(sign_ * .105, .019, 0.)
		box(side, Vector3(.2, .023, .263), FLAX, MATTE)
		sheet(side + UP * .012, .20, .26, LINEN, 12)
		for i in 3:
			box(side + Vector3(-.069 + .076 * i, .01472, .009), Vector3(.0015, .0005, .218), 0x9c6751, MATTE)
	box(at + Vector3(.038, .0345, .099), Vector3(.011, .001, .12), WINE, MATTE)


func tome(at: Vector3, tint: int, h := .052) -> void:
	box(at + UP * (h * .5), Vector3(.236, h - .01, .272), FLAX, MATTE)
	for y in [.003, h - .003]:
		box(at + UP * y, Vector3(.247, .006, .284), tint)
	box(at + Vector3(-.119, h * .5, 0.), Vector3(.016, h, .285), tint)
	for z in [-.113, -.104, .104, .113]:
		box(at + Vector3(-.119, h * .5, z), Vector3(.018, h + .001, .003), BRASS, METAL)
	for side in [-1., 1.]:
		box(at + Vector3(side * .104, h + .00035, 0.), Vector3(.002, .0007, .245), BRASS, METAL)
		box(at + Vector3(0., h + .00035, side * .122), Vector3(.21, .0007, .002), BRASS, METAL)
	box(at + Vector3(0., h + .0004, -.01), Vector3(.047, .001, .047), BRASS, METAL, Vector3(0., PI * .25, 0.))
	box(at + Vector3(0., h + .0011, -.01), Vector3(.033, .0008, .033), tint, WOOD, Vector3(0., PI * .25, 0.))


func nib(at: Vector3, yaw: float, length := .182) -> void:
	var axis := Vector3.RIGHT.rotated(UP, yaw)
	rod(at, at + axis * (length - .015), .0053, BLACK, GLAZE)
	rod(at + axis * (length - .023), at + axis * (length - .013), .0057, BRASS)
	rod(at + axis * (length - .014), at + axis * length, .002, GOLD)
	rod(at, at + axis * .017, .0056, BRASS)


func packet(at: Vector3, tint := LINEN) -> void:
	box(at + UP * .002, Vector3(.195, .004, .115), tint, MATTE)
	for n in [-1., 1.]:
		rod(at + Vector3(.096 * n, .004, -.054), at + Vector3(0., .004, .018), .0009, FLAX)
	disk(at + Vector3(0., .005, .017), .015, .004, ROUGE, UP, GLAZE)
	ring(at + Vector3(0., .007, .017), .011, 0xa24739, UP, false, GLAZE)


func cup(at: Vector3, drink := false) -> void:
	turn(at, [[.0, .0], [.031, .0], [.032, .007], [.048, .023], [.056, .065], [.057, .074],
		[.053, .074], [.050, .061], [.044, .025], [.027, .012], [.0, .01]], CHINA, GLAZE)
	ring(at + UP * .073, .055, BRASS, UP, true)
	ring(at + UP * .019, .044, BRASS, UP, true)
	var path := []
	for k in 16:
		var a := PI * k / 15.
		path.append(at + Vector3(-.051 - sin(a) * .034 + .005 * sin(a * 2.), .043 + .022 * cos(a), .0))
	cord(path, .0057, CHINA, GLAZE)
	if drink:
		disk(at + UP * .0195, .041, .001, 0x612f16, UP, GLAZE)
		for j in 7:
			var a := .248 + .069 * j
			disk(at + Vector3(.054 * sin(a), .0742, .054 * cos(a)), .0019, .00056, 0x74492e, UP, MATTE)


func tray(at: Vector3) -> void:
	box(at + UP * .006, Vector3(.525, .012, .316), SILVER, METAL)
	for q in [-1., 1.]:
		box(at + Vector3(0., .017, q * .159), Vector3(.54, .022, .008), SILVER, METAL)
		box(at + Vector3(q * .264, .017, 0.), Vector3(.009, .023, .322), SILVER, METAL)
		for j in [-1., 1.]:
			rod(at + Vector3(.264 * q, .014, j * .069), at + Vector3(.31 * q, .050, j * .069), .007, BRASS)
		rod(at + Vector3(.31 * q, .050, -.07), at + Vector3(.31 * q, .050, .07), .011, SILVER)
		for i in range(-1, 2):
			disk(at + Vector3(.31 * q, .050, .048 * q + i * .007), .012, .003, GOLD, FACE)


func lantern(at: Vector3) -> void:
	disk(at + UP * .023, .100, .046, IRON)
	disk(at + UP * .051, .085, .016, BRASS)
	turn(at, [[.067, .05], [.078, .086], [.06, .188], [.047, .237]], 0xf7bd62, LIT, UP, 14)
	for k in 6:
		var v := FACE.rotated(UP, k * TAU / 6.)
		rod(at + v * .086 + UP * .054, at + v * .072 + UP * .226, .004, BRONZE)
	turn(at, [[.087, .222], [.089, .235], [.042, .270], [.039, .292], [.0, .292]], BLACK)
	ring(at + UP * .235, .086, BRASS, UP, true)
	ring(at + UP * .321, .036, BRASS, FACE)


func hang_hook(at: Vector3) -> void:
	box(at, Vector3(.082, .137, .018), BRONZE, METAL)
	for s in [-1., 1.]:
		disk(at + Vector3(.0, .046 * s, .011), .007, .004, GOLD, FACE)
	cord([at, at + FACE * .134, at + Vector3(.0, .011, .152), at + Vector3(.0, .038, .157)], .009, BRASS, METAL)


func abacus(at: Vector3) -> void:
	var base := at + UP * .022
	for side in [-1., 1.]:
		box(base + Vector3(.171 * side, 0., .0), Vector3(.018, .043, .207), WALNUT)
		box(base + Vector3(.0, .0, .097 * side), Vector3(.343, .043, .014), WALNUT)
		for s in [-1., 1.]:
			disk(base + Vector3(.172 * s, .022, side * .097), .005, .001, BRASS)
	box(base + FACE * -.028, Vector3(.342, .032, .008), OAK)
	for i in 11:
		var x := .029 * (i - 5)
		rod(base + Vector3(x, 0., -.09), base + Vector3(x, 0., .09), .0018, BRONZE)
		for j in 6:
			var z := -.069 + j * .017 if j < 2 else .017 * j - .014
			orb(base + Vector3(x, 0., z), Vector3(.025, .023, .015), BRONZE if i % 3 == 0 else BURL, GLAZE)
