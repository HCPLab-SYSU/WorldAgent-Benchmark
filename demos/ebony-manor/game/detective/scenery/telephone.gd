extends "res://detective/scenery/cabinet.gd"
## The hall exchange, merchant extension and gate box share a handset and
## recorder. The spring and pilot lamp are animated from the current line.
var _pilot
var _switch
var _tongue
var _age := 0.
var _signal := false
var _testing := false


func install(free_standing: bool, outside: bool) -> void:
	if free_standing:
		var stand = pivot("Joinery", Vector3(0., -1.466, 0.))
		stand.legs(.934, .602, .812)
		stand.box(Vector3(.0, 1.215, -.130), Vector3(.664, .806, .251), WALNUT)
		stand.sheet(Vector3(.212, .814, .174), .246, .223)
		stand.nib(Vector3(.146, .823, .199), .2)
	else:
		box(Vector3(.0, -.01, -.091), Vector3(.636, 1.081, .165), DARK)
		if outside:
			for s in [-1., 1.]:
				box(Vector3(s * .214, .613, .054), Vector3(.485, .051, .624), BLACK, METAL, Vector3(0., 0., -.304 * s))
				box(Vector3(s * .214, .646, .054), Vector3(.481, .019, .615), LINEN, MATTE, Vector3(0., 0., -.304 * s))
				box(Vector3(s * .302, .465, .036), Vector3(.05, .191, .288), DARK)
			rod(Vector3(-.429, .565, .36), Vector3(.0, .701, .36), .014, BRASS)
			rod(Vector3(.429, .565, .36), Vector3(.0, .701, .36), .014, BRASS)
	box(Vector3(.0, 0., .022), Vector3(.582, .962, .117), BURL)
	box(Vector3(.0, .0, .081), Vector3(.55, .92, .024), OAK)
	for sign_ in [-1., 1.]:
		box(Vector3(.0, .469 * sign_, .063), Vector3(.614, .064, .17), WALNUT)
		box(Vector3(.0, .45 * sign_, .143), Vector3(.595, .007, .02), BRASS, METAL)
	frame(Vector3(.0, .0, .098), .539, .881, .006)
	studs(Vector3(.0, .0, .098), .499, .831)
	_speaking_tube()
	_line_board()
	_tape()
	_receiver()
	_hang_slips()
	bake()


func _speaking_tube() -> void:
	for sign_ in [-1., 1.]:
		disk(Vector3(sign_ * .132, .319, .13), .078, .051, IRON, FACE)
		orb(Vector3(sign_ * .132, .319, .147), Vector3(.159, .159, .107), BRASS, METAL)
		disk(Vector3(sign_ * .132, .319, .2), .014, .011, BRONZE, FACE)
		disk(Vector3(sign_ * .132, .319, .207), .004, .005, GOLD, FACE)
	rod(Vector3(.0, .191, .115), Vector3(.0, .318, .175), .007, BLACK)
	orb(Vector3(.0, .318, .175), Vector3.ONE * .036, BRONZE, METAL)
	var nose := Vector3(-.077, .102, .096)
	disk(nose, .095, .016, BRONZE, FACE)
	ring(nose + FACE * .012, .076, GOLD, FACE)
	turn(nose, [[.052, .0], [.061, .041], [.036, .071], [.042, .113], [.086, .162],
		[.095, .167], [.098, .17], [.092, .178], [.085, .178], [.03, .124], [.02, .092], [0., .092]], BLACK, GLAZE, FACE)
	ring(nose + FACE * .168, .094, BRASS, FACE, true)
	disk(nose + FACE * .102, .021, .011, BRONZE, FACE)
	for k in 9:
		disk(nose + FACE * .108 + Vector3.UP.rotated(FACE, k * TAU / 9.) * .015, .003, .003, BLACK, FACE)
	box(Vector3(.15, .123, .117), Vector3(.133, .154, .044), DARK)
	frame(Vector3(.15, .123, .147), .125, .151, .008)
	disk(Vector3(.15, .141, .15), .044, .017, BRONZE, FACE)
	orb(Vector3(.15, .141, .159), Vector3(.071, .071, .044), MALACHITE)
	_pilot = pivot("GreenGlass", Vector3(.15, .141, .162))
	_pilot.orb(ROOT, Vector3(.073, .073, .044), 0x82ffd4, LIT)
	_pilot.orb(Vector3(-.012, .009, .02), Vector3.ONE * .008, CHINA, LIT)
	_pilot.hide()
	for k in 3:
		disk(Vector3(.128 + k * .022, .077, .147), .007, .01, GOLD, FACE)


func _line_board() -> void:
	box(Vector3(-.013, -.119, .114), Vector3(.404, .203, .034), BRONZE, METAL)
	frame(Vector3(-.013, -.119, .132), .391, .193, .008, GOLD)
	studs(Vector3(-.013, -.119, .136), .361, .158, .0046)
	for row in 4:
		var y := -.056 - .042 * row
		box(Vector3(-.03, y, .136), Vector3(.24, .036, .011), BLACK)
		box(Vector3(-.043, y, .142), Vector3(.149, .029, .007), FLAX, MATTE)
		box(Vector3(-.043, y, .146), Vector3(.126, .0022, .001), BRONZE)
		for sign_ in [-1., 1.]:
			disk(Vector3(-.033 + sign_ * .094, y, .149), .009, .007, BRASS, FACE)
		disk(Vector3(.128, y, .134), .015, .012, BRASS, FACE)
		disk(Vector3(.128, y, .143), .009, .006, BLACK, FACE)
		orb(Vector3(.128, y, .148), Vector3.ONE * .016, 0x356d68)
		if row != 2:
			box(Vector3(-.171, y, .137), Vector3(.025, .021, .014), BRASS, METAL)
	_tongue = pivot("SpringPlate", Vector3(-.171, -.140, .134))
	_tongue.box(Vector3(.0, .0, .007), Vector3(.025, .021, .014), GOLD, METAL)
	disk(Vector3(.167, -.315, .134), .052, .027, IRON, FACE)
	ring(Vector3(.167, -.315, .147), .043, GOLD, FACE)
	_switch = pivot("TestButton", Vector3(.167, -.315, .163))
	_switch.disk(ROOT, .032, .051, BRASS, FACE)
	_switch.orb(FACE * .021, Vector3(.064, .064, .041), GOLD, METAL)


func _receiver() -> void:
	var anchor := Vector3(-.328, .071, .165)
	rod(Vector3(-.235, .109, .116), anchor, .012, BRASS)
	for side in [-1., 1.]:
		var q: Vector3 = anchor + FACE * .033 * side
		rod(anchor, q, .009, BRASS)
		rod(q, q + UP * .024 + FACE * .012 * side, .008, BRASS)
	turn(anchor, [[.0, -.224], [.071, -.224], [.078, -.205], [.073, -.193], [.039, -.152],
		[.028, -.119], [.03, .055], [.041, .061], [.043, .079], [.026, .093], [.0, .093]], BLACK, GLAZE)
	ring(anchor - UP * .204, .076, BRASS, UP, true)
	for j in 5:
		ring(anchor + UP * (j * .016 - .094), .031, IRON)
	ring(anchor + UP * .056, .035, BRASS)
	var points := []
	for i in 25:
		var a := i * .125 * PI / 3.
		points.append(anchor + Vector3(-.088 + .088 * cos(a), .087 + .104 * sin(a), .0))
	cord(points, .0075, BLACK)
	points.clear()
	for i in 38:
		var u := i / 37.
		var v := 1. - u
		var start := anchor + Vector3(-.176, .087, .0)
		var finish := Vector3(-.287, -.359, .063)
		points.append(start * v * v * v + Vector3(-.59, -.807, .187) * (3. * u * v * v)
			+ Vector3(-.324, -.724, .115) * (3. * v * u * u) + finish * u * u * u)
	cord(points, .0076, BLACK)


func _tape() -> void:
	box(Vector3(-.073, -.328, .139), Vector3(.256, .152, .093), DARK)
	rod(Vector3(-.175, -.289, .188), Vector3(.035, -.289, .188), .024, IRON)
	rod(Vector3(-.142, -.289, .188), Vector3(-.008, -.289, .188), .031, PAPER, MATTE)
	box(Vector3(-.075, -.382, .221), Vector3(.132, .187, .003), PAPER, MATTE)
	for j in 8:
		var y := -.317 - j * .018
		box(Vector3(-.079, y, .223), Vector3(.078, .0018, .001), WALNUT, MATTE)
		disk(Vector3(-.128, y, .224), .003, .002, DARK, FACE)
		disk(Vector3(-.023, y, .224), .003, .002, DARK, FACE)


func _hang_slips() -> void:
	# Overlapping shift slips below the hook. No sequence number is guessed.
	hang_hook(Vector3(.312, .233, .079))
	for n in 3:
		var tag = pivot("Tag%d" % n, Vector3(.311, .232, .198 + n * .014), Vector3(0., 0., (n - 1) * .294))
		tag.box(Vector3(0., -.064, .0), Vector3(.071, .154, .003), [PAPER, FLAX, LINEN][n], MATTE)
		tag.ring(Vector3(.0, .0, .002), .009, BRONZE, FACE)
		for i in 5:
			tag.box(Vector3(.0, -.027 - .013 * i, .002), Vector3(.039, .002, .0007), INK, MATTE)


func set_cue(beat: Dictionary, powered: bool) -> void:
	_age = 0.
	_signal = powered and beat.get("piano", "") == "signal"
	var text: String = beat.get("text", "")
	_testing = "按下拱起的铜钮" in text or "按了试键" in text or "按下试键" in text
	animate(.0)


func animate(dt: float) -> void:
	_age += dt
	_pilot.visible = (_signal and _age > .214 and _age < 2.763) or (_testing and _age > .52 and _age < 1.174)
	var down := smoothstep(.307, .545, _age) * (1. - smoothstep(.832, 1.014, _age)) if _testing else 0.
	_switch.position.z = .163 - .025 * down
	_tongue.rotation.x = -down * 1.12
	_tongue.position.z = .134 + down * .011
