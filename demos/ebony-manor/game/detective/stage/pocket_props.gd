extends RefCounted
## Handheld miniatures only. All decoration is static and batchable.
## Distances are in metres, +Z is the top of the page and twelve o'clock.
const D = preload("res://detective/scenery/cabinet.gd")
const UP := Vector3.UP
const Z := Vector3.BACK
const BLUED := 0x183246
const GILT := 0xdbac55
const OXIDE := 0x654227


static func watch(piece: D) -> void:
	# Preserve the original 41 mm footprint and -6.5 mm contact plane.
	piece.disk(Vector3.ZERO, .041, .013, D.BRASS)
	piece.disk(UP * .007, .037, .003, D.CHINA, UP, D.GLAZE)
	piece.turn(Vector3.ZERO, [
		[.041, .004], [.041, .0067], [.0401, .0078], [.0397, .0078],
		[.0392, .0073], [.0387, .0082], [.0381, .00865], [.0374, .00865],
		[.0371, .0081], [.0366, .0098], [.0356, .0098], [.0352, .0084],
	], GILT, D.METAL, UP, 72)
	piece.ring(UP * .0077, .0393, OXIDE, UP, true)
	piece.ring(UP * .0092, .0364, D.GOLD, UP, true)
	for i in 72:
		var spoke := Z.rotated(UP, TAU * i / 72.)
		piece.rod(spoke * .0378 + UP * .0087, spoke * .0387 + UP * .0083, .00029, D.GOLD)
	# A real stem bridges the case, the knurled crown and the bow.
	piece.disk(Z * .044, .0016, .010, D.BRASS, Z)
	piece.disk(Z * .0416, .0038, .0024, OXIDE, Z)
	piece.disk(Z * .0447, .0031, .0039, GILT, Z)
	for i in 14:
		var flute := UP.rotated(Z, TAU * i / 14.) * .003
		piece.rod(flute + Z * .043, flute + Z * .0463, .00038, D.GOLD)
	piece.disk(Z * .0473, .0027, .0014, D.BRASS, Z)
	piece.ring(Z * .054, .0065, D.BRASS)
	# The two rails bracket a sixty-division chapter ring. The split
	# baton at twelve distinguishes it from the other eleven hour marks.
	piece.ring(UP * .0085, .0339, OXIDE, UP, true)
	piece.ring(UP * .0085, .0297, D.BRASS, UP, true)
	piece.disk(UP * .00858, .017, .00012, 0xefe2be, UP, D.MATTE)
	piece.ring(UP * .0087, .017, GILT, UP, true)
	for i in 60:
		var axis := Z.rotated(UP, -TAU * i / 60.)
		var top := UP * .00885
		var hour := i % 5 == 0
		piece.rod(top + axis * .0301, top + axis * .0333, .00044 if hour else .00022, D.BLACK, D.MATTE)
		if not hour:
			continue
		if i == 0:
			for dx in [-.0011, .0011]:
				var at: Vector3 = top + Vector3.RIGHT * float(dx)
				piece.rod(at + axis * .021, at + axis * .028, .00071, BLUED, D.MATTE)
		else:
			var quarter := i % 15 == 0
			piece.rod(top + axis * (.021 if quarter else .023), top + axis * .0279, .00097 if quarter else .00076, BLUED, D.MATTE)
		piece.disk(axis * .0194 + UP * .0089, .00082, .00048, D.BRASS)
	piece.disk(UP * .0094, .0037, .0015, OXIDE)
	piece.disk(UP * .0146, .00265, .0012, D.GOLD)
	piece.disk(UP * .0154, .00152, .0006, BLUED)
	piece.rod(Vector3(-.0009, .0157, 0.), Vector3(.0009, .0157, 0.), .00019, D.BRASS)


static func needle(piece: D, hour: bool) -> void:
	var span := .021 if hour else .031
	var radius := .00117 if hour else .00082
	piece.rod(-Z * .005, Z * span, radius, BLUED, D.MATTE)
	piece.rod(UP * radius + Z * .003, UP * radius + Z * (span - .006), .00029, D.GOLD)
	piece.disk(-Z * .005, radius * 1.48, radius, BLUED, UP, D.MATTE)


# Fixed fibres and deckled edges sit in page space. No fonts, dates,
# signatures, generated testimony or player state enter the artwork.
static func _leaf(piece: D, center: Vector3, w: float, d: float, seed: int) -> void:
	var ink := RandomNumberGenerator.new()
	ink.seed = seed
	piece.box(center - UP * .0008, Vector3(w, .0016, d), 0xefe3c7, D.MATTE)
	for side in [-1., 1.]:
		for i in 18:
			var z := d * ((i + .5) / 18. - .5)
			var x: float = side * (w * .5 - ink.randf_range(.0002, .00095))
			piece.box(center + Vector3(x, .00009, z), Vector3(.00145, .00021, d / 18.), 0xd6bd93 if i % 3 else 0xe2cda9, D.MATTE)
	for i in 84:
		var pos := Vector3(w * ink.randf_range(-.47, .47), .00012, d * ink.randf_range(-.48, .48))
		var angles := Vector3(0., ink.randf_range(-.87, .87), 0.)
		piece.box(center + pos, Vector3(ink.randf_range(.001, .0046), .00012, .00056), 0xdbcaac if i % 2 else 0xfff1d3, D.MATTE, angles)


static func _marks(piece: D, start: Vector3, span: float, line: int) -> void:
	# Interrupted pen pressure, kept below the scale of individual letters.
	var count := 8 + line % 5
	for i in count:
		var phase := i * 2.17 + line * 1.47
		var width := span / count * (.77 + .19 * sin(phase))
		var at := start + Vector3(-(i + .5) * span / count, .00049, .00086 * cos(phase))
		var size := Vector3(width, .00037, .00137 + .00056 * sin(1.7 * phase))
		piece.box(at, size, 0x645244 if i % 4 else 0x826956, D.MATTE, Vector3(0., .18 * cos(phase), 0.))


static func letter(piece: D) -> void:
	var page := UP * .0016
	_leaf(piece, page, .179, .224, 31)
	for side in [-1., 1.]:
		piece.box(page + Vector3(.0, .00025, .102 * side), Vector3(.16, .00015, .001), D.BRONZE, D.MATTE)
		piece.box(page + Vector3(.080 * side, .00025, .0), Vector3(.001, .00015, .205), D.BRONZE, D.MATTE)
	for i in 7:
		var width := .087 + .044 * absf(sin(i * 1.92))
		_marks(piece, page + Vector3(.065, 0., .071 - i * .017), width, i)
	var seal := Vector3(-.05, .0033, -.074)
	piece.disk(seal, .0147, .003, D.ROUGE, UP, D.GLAZE)
	for i in 13:
		var edge := Z.rotated(UP, i * TAU / 13.)
		piece.disk(seal + edge * .0127, .0035 + .00084 * sin(i), .00245, D.ROUGE, UP, D.GLAZE)
	piece.ring(seal + UP * .0017, .0108, D.WINE)
	piece.ring(seal + UP * .0017, .0077, D.ROUGE, UP, true)


static func notebook(piece: D) -> void:
	piece.box(UP * .004, Vector3(.434, .008, .279), D.DARK)
	piece.rod(-Z * .137 + UP * .012, Z * .137 + UP * .012, .011, D.WINE, D.MATTE)
	for side in [-1., 1.]:
		var center := Vector3(.105 * side, .0, .0)
		for layer in 4:
			var at := center + UP * (.011 + .006 * layer)
			var size := Vector3(.202 - layer * .0012, .006, .266 - .0016 * layer)
			piece.box(at, size, 0xd5b988 if layer % 2 else 0xc7a87d, D.MATTE)
		var page := center + UP * .0336
		_leaf(piece, page, .20, .26, 41 if side < 0. else 19)
		piece.box(page + Vector3(.073, .00023, .0), Vector3(.00115, .00016, .234), 0x9c6751, D.MATTE)
		for line in 13:
			var start := page + Vector3(.081, .0, .106 - line * .017)
			piece.box(start + Vector3(-.081, .00023, 0.), Vector3(.17, .00016, .00076), 0xbea98a, D.MATTE)
			if line < 9 and line != 4:
				_marks(piece, start + Vector3(-.018, 0., .005), .078 + .057 * absf(cos(line * 1.81 + float(side))), line)
		for i in 16:
			var stitch := Vector3(side * .211, .0085, -.124 + .016 * i)
			piece.rod(stitch, stitch + Z * .009, .00083, D.FLAX, D.MATTE)
	for i in 10:
		var seam := Vector3(.0, .024, -.116 + i * .024)
		piece.rod(seam, seam + Z * .015, .0014, D.FLAX, D.MATTE)
	piece.box(Vector3(-.085, .035, .087), Vector3(.012, .0013, .116), D.WINE, D.MATTE)
