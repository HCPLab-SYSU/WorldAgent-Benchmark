extends RefCounted
## Service entrance, courtyard, woodshed and engine-house workbench.
const C = preload("res://detective/scenery/cabinet.gd")
const UP := Vector3.UP
const FACE := Vector3.BACK
const EAST := Vector3.RIGHT


static func gate(room) -> void:
	# Stone piers on either side of the iron gate. Keep the carriageway clear.
	room.exchange(Vector3(-2.776, 1.52, 15.035), 0.)
	room.obstacles.append(Vector3(-2.776, 15.106, .421))
	var labels: C = room.bench("labels", Vector3(-2.792, .068, 15.423), 13.)
	labels.box(Vector3(.0, -.023, .0), Vector3(.583, .046, .261), C.WALNUT)
	for i in 4:
		var p := Vector3((i - 1.5) * .13, i * .001, .021 * sin(i * 1.364))
		labels.sheet(p, .117, .171, [C.PAPER, C.LINEN, C.FLAX, C.PAPER][i])
		for n in 13:
			labels.disk(p + Vector3(.029 * sin(n * 1.4), .003, .041 * cos(n * 3.63)), .008 + n * .00051, .001, 0x675044, UP, C.MATTE)
	room.mark("labels", labels, UP * .004, Vector3(.095, .467, .459), .476)
	var latch: C = room.bench("gate", Vector3(2.776, 1.416, 14.99))
	latch.box(Vector3.ZERO, Vector3(.561, .583, .097), C.IRON)
	latch.frame(FACE * .067, .552, .564, .022, C.BRONZE)
	latch.studs(FACE * .081, .457, .49)
	latch.hang_hook(Vector3(.0, .131, .061))
	latch.box(Vector3(.0, -.092, .081), Vector3(.533, .144, .041), C.BLACK)
	latch.rod(Vector3(-.437, -.095, .121), Vector3(.275, -.095, .121), .027, C.IRON)
	for x in [-.218, .146]:
		latch.box(Vector3(x, -.094, .132), Vector3(.057, .134, .066), C.BRONZE, C.METAL)
	var lamp: C = room.bench("lamp", latch.transform * Vector3(.0, -.225, .183))
	lamp.lantern(Vector3.ZERO)
	var lock: C = room.bench("lock", latch.transform * Vector3(-.123, -.18, .146))
	lock.ring(Vector3.ZERO, .053, C.BRASS, FACE)
	lock.box(Vector3(.0, -.069, .0), Vector3(.128, .113, .057), C.BRONZE, C.METAL)
	lock.disk(Vector3(.0, -.059, .032), .014, .012, C.BLACK, FACE)
	room.mark("hook", latch, Vector3(.0, .106, .158), Vector3(.25, .149, .635), .466)
	room.mark("gate", latch, Vector3(-.093, -.099, .104), Vector3(-.59, .129, 1.079), .826)
	var rope: C = room.bench("rope", Vector3(-3.495, .637, 14.746))
	for k in 7:
		rope.ring(Vector3(.0, .0, k * .019), .202 + sin(k * 1.2) * .014, C.FLAX, FACE, false, C.MATTE)
	rope.rod(Vector3(.0, .141, -.258), Vector3(.0, .141, .173), .021, C.IRON)
	rope.rod(Vector3(.0, .141, .17), Vector3(.0, .217, .17), .021, C.IRON)
	room.mark("rope", rope, FACE * .047, Vector3(-.386, .202, 1.218), .782)


static func court(room) -> void:
	var trail: C = room.bench("snow", Vector3(-.984, .007, -15.216), 87.)
	# The trail fades into the drift beyond the close-up. These are footprints,
	# not a schematic answer to the route puzzle.
	for i in 5:
		var side: float = -1. if i % 2 else 1.
		var center := Vector3(side * .083, .0, (i - 2.) * .438)
		var angle := Vector3(.0, -.136 * side, .0)
		for j in 2:
			var p := center + Vector3(.0, .0, .096 if j else -.034)
			trail.orb(p, Vector3(.106, .016, .106 if j else .182), 0x788b98, C.MATTE, angle)
			trail.orb(p + UP * .003, Vector3(.086, .015, .09 if j else .161), 0x394550, C.MATTE, angle)
		for k in 6:
			trail.orb(center + Vector3(.041 * sin(k * 1.91), .011, -.109 + .019 * k), Vector3(.021, .005, .008), C.IRON, C.MATTE)
	room.mark("snow", trail, UP * .01, Vector3(-.58, 1.133, .651), 1.064)
	var plaquette: C = room.bench("plate", Vector3(.162, .394, -15.696), -90.)
	plaquette.box(Vector3.ZERO, Vector3(.393, .143, .069), C.BRONZE, C.METAL)
	plaquette.box(FACE * .036, Vector3(.381, .127, .02), C.MALACHITE, C.METAL)
	plaquette.frame(FACE * .051, .358, .114, .004, C.BRASS)
	plaquette.studs(FACE * .052, .314, .075)
	for k in 3:
		plaquette.box(Vector3(.0, (k - 1) * .019, .048), Vector3(.179 + k * .023, .003, .002), C.GOLD, C.METAL)
	room.mark("plate", plaquette, FACE * .051, Vector3(.124, .118, .678), .33)
	var winter: C = room.bench("snowman", Vector3(-1.383, -.028, -16.749), -141., .433)
	winter.orb(UP * .315, Vector3(.886, .868, .83), 0xe6eff5, C.MATTE)
	winter.orb(UP * .857, Vector3(.64, .703, .632), 0xe7f2fa, C.MATTE)
	winter.orb(UP * 1.361, Vector3(.485, .486, .492), 0xe7f2fa, C.MATTE)
	for sign_ in [-1., 1.]:
		winter.orb(Vector3(.09 * sign_, 1.408, .224), Vector3.ONE * .044, C.BLACK)
		winter.rod(Vector3(sign_ * .251, .96, .0), Vector3(sign_ * .543, 1.114, .01), .019, C.DARK, C.WOOD)
	for n in 3:
		winter.orb(Vector3(.0, .778 + n * .13, .312 - .019 * n), Vector3.ONE * .041, C.BLACK)
	winter.turn(Vector3(.0, 1.329, .207), [[.033, .0], [.029, .073], [.013, .161], [.0, .18]], C.EMBER, C.MATTE, FACE, 10)
	winter.ring(UP * 1.118, .201, C.WINE, UP, false, C.MATTE)
	winter.disk(UP * 1.139, .207, .112, C.WINE, UP, C.MATTE)
	winter.box(Vector3(.167, 1.006, .228), Vector3(.103, .316, .041), C.WINE, C.MATTE, Vector3(-.231, .391, .112))
	room.mark("snowman", winter, UP * 1.126, Vector3(.375, .044, 1.957), 1.44)


static func shed(room) -> void:
	var pump: C = room.bench("pump", Vector3(-22.988, .0, -14.166), 47., .287)
	pump.disk(UP * .047, .221, .094, C.IRON)
	pump.turn(UP * .094, [[.197, .0], [.172, .094], [.126, .234], [.104, .437], [.104, .782],
		[.141, .866], [.137, .921], [.117, .96], [.0, 1.013]], C.TEAL)
	for y in [.202, .711, .897]:
		pump.ring(UP * y, .124, C.BRONZE)
	pump.cord([UP * .985, Vector3(.0, 1.216, .0), Vector3(.116, 1.316, .0), Vector3(.263, 1.316, .0), Vector3(.31, 1.259, .0)], .021, C.IRON)
	var center := Vector3(.0, .827, .201)
	pump.rod(UP * .827, center, .041, C.BRONZE)
	pump.ring(center, .224, C.IRON, FACE)
	for k in 6:
		pump.rod(center, center + UP.rotated(FACE, k * TAU / 6.) * .221, .012, C.BRONZE)
	pump.rod(center + UP * .214, center + UP * .214 + FACE * .14, .022, C.OAK, C.WOOD)
	for n in 2:
		pump.disk(center + UP * .214 + FACE * (.061 + .053 * n), .028, .013, C.FLAX, FACE, C.MATTE)
	room.mark("pump", pump, Vector3(.0, .871, .204), Vector3(.347, .244, .841), .742)
	var book: C = room.bench("log", Vector3(-20.352, .956, -11.297), 187.)
	book.ledger(Vector3.ZERO, C.DARK)
	book.nib(Vector3(-.138, .041, .028), .217)
	room.mark("log", book, Vector3(.0, .043, .0), Vector3(.033, .477, .319), .412)
	var boot: C = room.bench("boot", Vector3(-23.776, .0, -13.813), 81., .196)
	boot.orb(Vector3(.0, .029, -.048), Vector3(.167, .066, .361), C.BLACK, C.MATTE)
	boot.orb(Vector3(.0, .081, -.041), Vector3(.166, .135, .346), C.WALNUT)
	boot.turn(Vector3(.0, .041, .047), [[.077, .0], [.087, .089], [.069, .184], [.077, .367],
		[.084, .375], [.071, .375], [.062, .17], [.0, .069]], C.WALNUT, C.MATTE)
	boot.ring(Vector3(.0, .404, .047), .081, C.BRONZE)
	for k in 6:
		boot.rod(Vector3(-.032, .157 + k * .024, -.023), Vector3(.032, .174 + k * .024, -.023), .0024, C.FLAX, C.MATTE)
	room.mark("boot", boot, Vector3(.0, .196, -.017), Vector3(.445, .202, -.449), .556)
	var fuel: C = room.bench("fuel", Vector3(-20.171, .0, -14.218), 34., .16)
	_can(fuel, Vector3.ZERO)
	room.mark("fuel", fuel, UP * .24, Vector3(.199, .207, .586), .56)


static func _can(set_: C, at: Vector3) -> void:
	set_.disk(at + UP * .188, .133, .376, C.MALACHITE)
	for y in [.017, .162, .337, .378]:
		set_.ring(at + UP * y, .132, C.IRON)
	set_.disk(at + UP * .207, .135, .077, C.FLAX, UP, C.MATTE)
	set_.disk(at + UP * .379, .126, .012, C.IRON)
	set_.disk(at + Vector3(.071, .401, 0.), .033, .044, C.BRONZE)
	set_.cord([at + Vector3(-.089, .376, .0), at + Vector3(-.089, .446, .0), at + Vector3(.011, .446, .0),
		at + Vector3(.011, .374, .0)], .011, C.IRON, C.METAL)


static func engine(room) -> void:
	var drum: C = room.bench("cans", Vector3(-17.328, .0, 23.745), 129., .159)
	_can(drum, Vector3.ZERO)
	room.mark("cans", drum, Vector3(.031, .351, -.013), Vector3(.164, .522, .845), .922)
	var bin: C = room.bench("bin", Vector3(-14.347, .0, 24.338), 178., .637)
	for sign_ in [-1., 1.]:
		for s in [-1., 1.]:
			var foot := Vector3(.492 * sign_, .099, .225 * s)
			bin.disk(foot, .099, .041, C.IRON, EAST)
			bin.rod(foot, foot + UP * .174, .028, C.BRONZE)
	bin.box(UP * .53, Vector3(1.138, .632, .561), C.TEAL, C.METAL)
	bin.box(UP * .837, Vector3(1.17, .063, .581), C.WALNUT)
	bin.frame(Vector3(.0, .506, .289), 1.068, .491, .017)
	bin.studs(Vector3(.0, .511, .302), .981, .428)
	bin.box(Vector3(.0, .539, .288), Vector3(.867, .175, .014), C.BLACK)
	for i in 15:
		bin.rod(Vector3((i - 7) * .057, .448, .3), Vector3((i - 7) * .057, .631, .3), .006, C.BRONZE)
	bin.box(Vector3(.0, .335, .412), Vector3(.738, .022, .283), C.IRON, C.METAL, Vector3(-.182, .0, .0))
	bin.sheet(Vector3(-.282, .869, -.018), .275, .341)
	bin.nib(Vector3(-.274, .876, .113), .46)
	for s in [-1., 1.]:
		bin.rod(Vector3(.264 + s * .157, .869, .0), Vector3(.264 + s * .157, 1.07, .0), .023, C.BLACK)
		bin.disk(Vector3(.264 + s * .114, 1.076, .0), .117, .022, C.BRONZE, EAST)
		bin.disk(Vector3(.264 + s * .127, 1.076, .0), .097, .009, C.IRON, EAST)
	bin.rod(Vector3(.031, 1.076, .0), Vector3(.491, 1.076, .0), .018, C.BRASS)
	bin.disk(Vector3(.264, 1.076, .0), .078, .214, C.FLAX, EAST, C.MATTE)
	bin.box(Vector3(.264, .974, .083), Vector3(.206, .198, .008), C.PAPER, C.MATTE)
	bin.ring(Vector3(.264, 1.076, .0), .079, C.EMBER, EAST, true)
	room.mark("bin", bin, Vector3(.0, .585, .215), Vector3(-.371, .234, 1.094), .918)
	room.mark("scale", bin, Vector3(.159, 1.059, .016), Vector3(-.295, .334, .692), .435)
