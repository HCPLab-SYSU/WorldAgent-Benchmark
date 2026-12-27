extends RefCounted
## East wing. Furniture and commissions are the same meshes the first-stage
## camera sees. A few small narrative objects sit on their usable surfaces.
const C = preload("res://detective/scenery/cabinet.gd")
const UP := Vector3.UP
const FACE := Vector3.BACK


static func kitchen(room) -> void:
	var slip: C = room.bench("bill", Vector3(14.417, .989, 1.307), 184.)
	slip.sheet(Vector3.ZERO, .241, .256, C.PAPER)
	slip.nib(Vector3(-.044, .008, .123), .19)
	for k in 57:
		var p := Vector3(-.093 + cos(k * 2.438) * k * .001, .0028, -.063 + sin(k * 2.438) * k * .0011)
		slip.orb(p, Vector3(.006, .002, .008), C.LINEN, C.MATTE)
	var sample: C = room.bench("sample", Vector3(14.828, .989, 1.359), 169.)
	sample.disk(Vector3(.0, .013, .0), .134, .025, C.CHINA, UP, C.GLAZE)
	sample.ring(Vector3(.0, .024, .0), .125, C.TEAL, UP, true)
	sample.cup(Vector3(.0, .026, .0))
	room.mark("sample", sample, Vector3(.0, .061, .0), Vector3(.10, .303, .455), .309)
	room.mark("bill", slip, Vector3(.0, .018, .0), Vector3(-.228, .462, .271), .368)
	room.mark("range", null, Vector3(14.5, .983, -5.097), Vector3(.231, .58, 1.617), 1.43)


static func dining(room) -> void:
	var stand: C = room.bench("score", Vector3(10.016, .0, 5.381), 90., .392)
	stand.disk(UP * .025, .251, .05, C.BLACK)
	stand.turn(UP * .05, [[.219, .0], [.214, .041], [.081, .086], [.032, .232], [.025, 1.124]], C.BRONZE)
	for y in [.174, .791, 1.113]:
		stand.disk(UP * y, .046, .038, C.BRASS)
	var rack = stand.pivot("MusicDesk", Vector3(.0, 1.216, .069), Vector3(-.515, .0, .0))
	rack.box(Vector3.ZERO, Vector3(.708, .466, .036), C.WALNUT)
	rack.frame(Vector3(.0, .0, .023), .689, .441, .007)
	rack.box(Vector3(.0, -.22, .052), Vector3(.742, .022, .122), C.OAK)
	for s in [-1., 1.]:
		rack.box(Vector3(.142 * s, -.026, .028), Vector3(.277, .357, .014), C.PAPER, C.MATTE)
		for n in 5:
			for i in 5:
				rack.box(Vector3(.142 * s, n * .058 + i * .004 - .161, .036), Vector3(.221, .0008, .001), C.WALNUT, C.MATTE)
			for k in 12:
				var y := n * .058 + ((k + n) % 5) * .004 - .16
				rack.orb(Vector3(.142 * s + k * .018 - .099, y, .037), Vector3(.006, .004, .001), C.INK, C.MATTE)
	room.mark("score", stand, Vector3(.0, 1.216, .081), Vector3(.327, .42, .717), .618)
	var board: C = room.bench("abacus", Vector3(12.665, .0, 9.481), 155., .448)
	board.legs(.816, .513, .797)
	board.abacus(Vector3(.136, .797, .04))
	board.sheet(Vector3(-.181, .798, -.02), .176, .291)
	room.mark("abacus", board, Vector3(.015, .834, .02), Vector3(.056, .531, .367), .419)
	room.mark("banquet", null, Vector3(13.608, .854, 5.463), Vector3(-.192, .672, .534), .569)
	room.mark("chair", null, Vector3(13.613, .711, 5.995), Vector3(-.818, .681, .845), .968)


static func gallery(room) -> void:
	var chime: C = room.bench("bell", Vector3(13.326, 1.527, 10.232))
	chime.box(Vector3.ZERO, Vector3(.874, 1.134, .094), C.WALNUT)
	chime.box(FACE * .049, Vector3(.806, 1.063, .026), C.TEAL)
	chime.frame(FACE * .066, .814, 1.072, .012)
	chime.frame(FACE * .067, .77, 1.029, .005)
	chime.studs(FACE * .075, .728, .991)
	for s in [-1., 1.]:
		chime.disk(Vector3(.251 * s, .271, .113), .054, .063, C.CHINA, FACE, C.GLAZE)
		chime.disk(Vector3(.251 * s, .271, .157), .019, .026, C.BRASS, FACE)
		chime.rod(Vector3(.203 * s, .198, .104), Vector3(.251 * s, .327, .104), .007, C.BRONZE)
		chime.rod(Vector3(.306 * s, .270, .105), Vector3(.306 * s, -.25, .105), .007, C.BRASS)
		chime.ring(Vector3(.306 * s, -.299, .105), .057, C.GOLD, FACE)
		chime.disk(Vector3(.306 * s, -.387, .108), .016, .076, C.BLUE, UP, C.MATTE)
	chime.box(Vector3(.0, .197, .112), Vector3(.482, .042, .048), C.OAK)
	chime.rod(Vector3(.0, .198, .139), Vector3(.0, .134, .197), .012, C.BRASS)
	chime.turn(Vector3(.0, -.128, .207), [[.141, .0], [.15, .013], [.139, .026], [.11, .053],
		[.081, .117], [.072, .202], [.058, .228], [.022, .244], [.017, .274]], C.BRASS)
	chime.ring(Vector3(.0, -.111, .207), .146, C.GOLD, UP, true)
	chime.rod(Vector3(.0, .016, .207), Vector3(.0, -.176, .207), .007, C.IRON)
	chime.orb(Vector3(.0, -.174, .207), Vector3.ONE * .043, C.BRONZE, C.METAL)
	room.mark("bell", chime, Vector3(.0, .057, .145), Vector3(.241, .101, 1.103), .945)
	var hatch: C = room.bench("hatch", Vector3(17.924, .0, 10.448), .0, .502)
	hatch.box(Vector3(.0, .631, .0), Vector3(.943, 1.248, .517), C.WALNUT)
	hatch.box(Vector3(.0, 1.276, .0), Vector3(.985, .059, .558), C.BURL)
	hatch.frame(Vector3(.0, .642, .277), .886, 1.158, .025, C.BRASS)
	hatch.box(Vector3(.0, .642, .265), Vector3(.785, 1.054, .019), C.DARK)
	for i in 10:
		var pitch := -.398 if i == 2 else -.175
		hatch.box(Vector3(.0, .161 + i * .106, .314), Vector3(.797, .098, .046), C.OAK, C.WOOD, Vector3(pitch, .0, .0))
	hatch.rod(Vector3(-.132, .796, .374), Vector3(.132, .796, .374), .011, C.BRASS)
	for s in [-1., 1.]:
		hatch.rod(Vector3(s * .113, .796, .374), Vector3(s * .113, .796, .321), .011, C.BRASS)
	hatch.ledger(Vector3(.019, 1.306, .009))
	room.mark("hatch", hatch, Vector3(.0, .392, .323), Vector3(.346, .131, .962), .671)
	room.mark("book", hatch, Vector3(.0, 1.338, .02), Vector3(-.077, .496, .41), .421)
	var beads: C = room.bench("beads", Vector3(16.072, .819, 10.816))
	for i in 7:
		var p := Vector3(.039 * i, 0., sin(.74 * i) * .019)
		beads.disk(p, .015, .004, [C.TEAL, C.BRASS, C.WINE][i % 3], UP, C.GLAZE)
		for s in [-1., 1.]:
			beads.disk(p + Vector3(s * .0045, .002, .0), .0018, .001, C.DARK)
	room.mark("beads", beads, Vector3(.113, .009, .0), Vector3(.062, .265, .224), .249)


static func doctor(room) -> void:
	room.mark("exam", null, Vector3(16.366, .873, 20.023), Vector3(.167, .537, -.536), .626)
	room.mark("vials", null, Vector3(13.176, 1.19, 15.092), Vector3(.212, .071, .686), .48)
	room.exchange(Vector3(18.743, 1.223, 20.714), 180.)
	room.obstacles.append(Vector3(18.743, 20.539, .332))


static func maid(room) -> void:
	var cloth: C = room.bench("cuff", Vector3(15.525, .812, 26.796), 172.)
	cloth.box(UP * .02, Vector3(.279, .041, .235), 0x412641, C.MATTE)
	cloth.orb(Vector3(.0, .038, .06), Vector3(.28, .038, .128), 0x5e365e, C.MATTE)
	cloth.box(Vector3(.0, .055, .06), Vector3(.274, .006, .093), 0x623864, C.MATTE)
	for s in [-1., 1.]:
		cloth.rod(Vector3(-.132, .058, .06 + s * .042), Vector3(.132, .058, .06 + s * .042), .0014, C.SILVER)
	for i in 23:
		var t := i / 22.
		var root_ := Vector3(-.061 + t * .13, .0586, .086 - t * .051)
		var end_ := root_ + Vector3(.012, .0, -.005)
		cloth.rod(root_, end_, .0012, C.SILVER)
		for s in [-1., 1.]:
			cloth.rod(root_, end_ + Vector3(.006, .0, s * sin(t * PI) * .013), .00058, C.LINEN, C.MATTE)
	for i in 2:
		cloth.disk(Vector3(-.104, .06, .043 + i * .033), .009, .004, C.CHINA)
	room.mark("cuff", cloth, Vector3(.0, .058, .048), Vector3(.065, .266, .157), .254)
	room.mark("work", null, Vector3(15.062, .95, 27.03), Vector3(-.32, .371, -.727), .638)


static func writer(room) -> void:
	var proof: C = room.bench("proof", Vector3(15.233, .849, 29.866), -7.)
	proof.tome(Vector3.ZERO, 0x334C69)
	proof.packet(Vector3(.027, .053, .024))
	room.mark("proof", proof, UP * .062, Vector3(.102, .359, .178), .359)
	room.mark("type", null, Vector3(14.137, .992, 29.658), Vector3(.129, .341, .633), .489)


static func merchant(room) -> void:
	room.exchange(Vector3(19.781, 1.484, 29.139), 90.)
	room.obstacles.append(Vector3(19.95, 29.139, .35))
	var hook: C = room.bench("hook", Vector3(19.645, 1.378, 30.747), 90.)
	hook.hang_hook(Vector3.ZERO)
	hook.box(Vector3(.019, -.061, .075), Vector3(.114, .164, .003), C.FLAX, C.MATTE, Vector3(.0, .0, .164))
	hook.ring(Vector3(.0, .0, .078), .016, C.BRASS, FACE)
	room.mark("hook", hook, Vector3(.0, -.039, .1), Vector3(-.185, .109, .603), .46)
	var lamp: C = room.bench("lamp", hook.transform * Vector3(.0, -.355, .126), 90.)
	lamp.lantern(Vector3.ZERO)
	var desk: C = room.bench("account", Vector3(27.821, .0, 30.733), -62., .511)
	desk.legs(1.012, .582, .828)
	desk.abacus(Vector3(.222, .828, .046))
	for n in 4:
		var at := Vector3(-.269 + n * .054, .828 + n * .0045, -.169 + n * .095)
		desk.packet(at, [C.PAPER, C.FLAX, C.LINEN, C.BLUE][n])
		desk.box(at + Vector3(-.077, .004, -.047), Vector3(.012, .008, .032), C.BRASS, C.METAL)
	room.mark("slips", desk, Vector3(-.166, .857, .0), Vector3(-.087, .547, .252), .524)
	room.mark("abacus", desk, Vector3(.222, .86, .046), Vector3(-.073, .406, .217), .334)
