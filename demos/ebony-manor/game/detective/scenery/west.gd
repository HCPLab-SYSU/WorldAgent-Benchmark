extends RefCounted
## Hall, study and steward's room. All table heights are taken from their
## first-stage meshes, including the inset leather on the study bureau.
const C = preload("res://detective/scenery/cabinet.gd")
const UP := Vector3.UP


static func hall(room) -> void:
	room.exchange(Vector3(1.43, 1.466, -3.68), -22., true)
	var table: C = room.bench("entry", Vector3(2.10, .0, 5.275), -152., .541)
	table.legs(1.05, .512, .815)
	table.ledger(Vector3(-.055, .815, -.013))
	table.nib(Vector3(-.17, .852, .047), .332)
	room.mark("book", table, Vector3(-.07, .85, -.01), Vector3(.11, .63, .29), .44)
	var lamp: C = room.bench("lamp", table.transform * Vector3(-.354, .815, .0), -152.)
	lamp.lantern(Vector3.ZERO)
	room.mark("lamp", lamp, UP * .17, Vector3(.191, .203, .668), .557)
	var metronome: C = room.bench("metronome", table.transform * Vector3(.331, .815, -.064), -152.)
	metronome.turn(Vector3.ZERO, [[.12, 0.], [.12, .023], [.107, .029], [.045, .237], [.045, .264], [.0, .283]], C.WALNUT, C.WOOD, UP, 4)
	metronome.box(Vector3(0., .146, .086), Vector3(.052, .211, .008), C.PAPER, C.MATTE, Vector3(-.27, 0., 0.))
	for i in 12:
		metronome.box(Vector3(0., .053 + i * .016, .117 - i * .00438), Vector3(.043 if i % 2 == 0 else .024, .002, .003), C.BLACK)
	metronome.rod(Vector3(.0, .043, .126), Vector3(.0, .144, .098), .004, C.GOLD)
	for i in 8:
		var color: int = [C.BRASS, C.MALACHITE, C.WINE, C.LINEN][i % 4]
		metronome.disk(Vector3((i - 3.5) * .031, .003, .169), .012, .006, color, UP, C.GLAZE)
	room.mark("metronome", metronome, Vector3(.0, .164, .069), Vector3(.089, .197, .489), .429)
	var piano: C = room.bench("piano", Vector3(-3.76, .012, 3.59), 28.)
	piano.tome(Vector3(-.046, .5195, 1.207), C.WINE, .067)
	piano.box(Vector3(.096, .561, 1.206), Vector3(.083, .001, .043), C.PAPER, C.MATTE)
	room.mark("keys", piano, Vector3(.117, .751, .672), Vector3(.216, .408, .41), .42)
	room.mark("score", piano, Vector3(.0, 1.08, .484), Vector3(-.281, .22, .745), .564)
	room.mark("dictionary", piano, Vector3(-.014, .552, 1.212), Vector3(-.242, .565, .279), .453)
	var slipper: C = room.bench("slipper", Vector3(-2.716, .012, 3.21), -23.)
	slipper.orb(Vector3(.0, .016, .0), Vector3(.131, .032, .28), C.WALNUT, C.MATTE)
	slipper.orb(Vector3(.0, .024, .0), Vector3(.123, .028, .268), C.BLUE, C.MATTE)
	slipper.orb(Vector3(.0, .053, -.058), Vector3(.131, .071, .178), C.TEAL, C.MATTE)
	slipper.orb(Vector3(.0, .053, .031), Vector3(.107, .042, .039), C.BLACK, C.MATTE)
	slipper.rod(Vector3(.117, .008, -.024), Vector3(.102, .008, .045), .007, C.CHINA, C.MATTE)
	room.mark("slipper", slipper, Vector3(.021, .041, .0), Vector3(.319, .44, .396), .38)


static func study(room) -> void:
	var desk := Transform3D(Basis(UP, -1.4757963268), Vector3(-16.971, .0, -1.954))
	var cup: C = room.bench("cup", desk * Vector3(.431, .8851, .077), rad_to_deg(-1.4757963268))
	cup.turn(Vector3.ZERO, [[0., 0.], [.079, .0], [.082, .006], [.081, .014], [.071, .018],
		[.071, .025], [.065, .028], [.058, .022], [.0, .022]], 0xb77347)
	cup.ring(UP * .011, .082, C.BRASS, UP, true)
	cup.ring(UP * .026, .069, C.GOLD, UP, true)
	cup.cup(UP * .022, true)
	cup.sheet(Vector3(-.104, 0., -.182), .154, .109, C.BLUE, 4)
	# One end rests on the rim of the stand; the handle overlaps the paper.
	cup.orb(Vector3(.031, .024, -.071), Vector3(.031, .009, .044), C.SILVER, C.METAL, Vector3(-.12, .586, 0.))
	cup.rod(Vector3(.019, .024, -.087), Vector3(-.064, .005, -.19), .0034, C.SILVER)
	cup.orb(Vector3(-.065, .006, -.192), Vector3(.013, .005, .029), C.SILVER, C.METAL, Vector3(-.1, .615, 0.))
	room.mark("cup", cup, Vector3(-.035, .049, -.042), Vector3(.197, .307, .372), .302)
	room.mark("blue", cup, Vector3(-.062, .009, -.145), Vector3(.129, .371, .065), .268)
	var pipe: C = room.bench("pipe", Vector3(-11.584, .004, -5.596))
	for x in [-.686, .686]:
		pipe.rod(Vector3(x, .136, -.192), Vector3(x, .136, .0), .033, C.IRON)
		pipe.box(Vector3(x, .136, -.188), Vector3(.171, .148, .024), C.BRONZE, C.METAL)
		for s in [-1., 1.]:
			pipe.disk(Vector3(x + s * .056, .136, -.166), .014, .036, C.GOLD)
	pipe.rod(Vector3(-1.073, .14, .0), Vector3(1.073, .14, .0), .03, 0xb97648)
	for x in [-1.051, 1.051, -.297]:
		pipe.disk(Vector3(x, .14, .0), .043, .061, C.BRONZE, Vector3.RIGHT)
	for x in [-1.06, 1.06]:
		pipe.rod(Vector3(x, .14, .0), Vector3(x, -.003, .0), .03, C.BRONZE)
	room.mark("pipe", pipe, Vector3(-.389, .165, .017), Vector3(.236, .216, .697), .36)
	room.mark("latch", pipe, Vector3(.0, 2.03, -.237), Vector3(.287, .029, 1.08), .903)
	var folded: C = room.bench("fold", Vector3(-10.149, .004, .04))
	folded.box(Vector3.ZERO, Vector3(.865, .012, 1.578), C.TEAL, C.MATTE)
	for x in [-.414, .414]:
		folded.box(Vector3(x, .006, .0), Vector3(.014, .002, 1.577), C.FLAX, C.MATTE)
	folded.box(Vector3(-.426, .003, -.495), Vector3(.203, .0024, .101), C.PAPER, C.MATTE, Vector3(.0, -.284, .0))
	folded.box(Vector3(-.405, .013, -.496), Vector3(.075, .006, .158), C.TEAL, C.MATTE, Vector3(.0, .0, -.21))
	room.mark("fold", folded, Vector3(-.429, .01, -.492), Vector3(-.246, .257, .29), .273)
	var tray: C = room.bench("tray", Vector3(-16.681, .63, 1.214), 180.)
	tray.tray(Vector3.ZERO)
	room.mark("tray", tray, Vector3(.231, .036, .0), Vector3(.203, .189, .278), .256)


static func butler(room) -> void:
	var tray: C = room.bench("tray", Vector3(-17.854, .410, 5.168), 1.)
	tray.tray(Vector3.ZERO)
	tray.sheet(Vector3(.074, .012, .0), .172, .192, C.BLUE)
	tray.disk(Vector3(-.112, .016, .0), .092, .01, C.CHINA, UP, C.GLAZE)
	tray.ring(Vector3(-.112, .022, .0), .084, C.BRASS, UP, true)
	room.mark("tray", tray, Vector3(.0, .057, .0), Vector3(.382, .504, .35), .466)
	room.mark("rack", null, Vector3(-15.074, 1.748, 2.404), Vector3(.371, .079, 1.37), .944)
	room.mark("book", null, Vector3(-14.77, 1.026, 2.703), Vector3(.186, .414, .719), .603)
