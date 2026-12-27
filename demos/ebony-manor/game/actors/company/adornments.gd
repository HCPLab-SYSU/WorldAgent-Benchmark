extends RefCounted

const Collar = preload("adorn_collar.gd")
const Cut = preload("adorn_cut.gd")
const ROLES := [
	"host", "writer", "merchant", "doctor", "hunter", "maid", "nurse", "cook", "gardener", "old_lady"
]
const FRONT := 500.
const BACK := -600.
const GOLD := Color("d7a153c0")
const BRASS := Color("ba8246c0")
const SILVER := Color("a9b6c0c0")
const LINEN := Color("f6eedb50")
const FLAX := Color("d7c9ab50")
const INK := Color("24273b18")
const WINE := Color("53203119")
const CHERRY := Color("97374418")
const OAK := Color("6b392488")
const TWINE := Color("c9985b50")
const JADE := Color("20544718")
static var _cache := {}


static func dress(model: Node3D, id: String) -> void:
	if id not in ROLES or model.find_child("Adornments", true, false):
		return
	for mesh in model.find_children("Tailoring*", "MeshInstance3D", true, false):
		var body := mesh as MeshInstance3D
		if not body.mesh or not body.skin:
			continue
		for i in body.mesh.get_surface_count():
			var mat := body.mesh.surface_get_material(i)
			if not mat or mat.resource_name != "Material_0":
				continue
			if not _cache.has(id):
				var c := Cut.new(body, i)
				match id:
					"host":
						_host(c)
					"writer":
						_writer(c)
					"merchant":
						_merchant(c)
					"doctor":
						_doctor(c)
					"hunter":
						_hunter(c)
					"maid":
						_maid(c)
					"nurse":
						_nurse(c)
					"cook":
						_cook(c)
					"gardener":
						_gardener(c)
					"old_lady":
						_lady(c)
				var fitted := c.finish()
				if not fitted:
					return
				_cache[id] = fitted
			var trim := MeshInstance3D.new()
			trim.name = "Adornments"
			trim.mesh = _cache[id]
			trim.skin = body.skin
			trim.skeleton = body.skeleton
			trim.set_meta("role", id)
			trim.extra_cull_margin = body.extra_cull_margin
			body.get_parent().add_child(trim)
			return


# 庄园主人。宽缎青果领从前胸转到后领，拱形腰封分成三道横褶。
static func _host(c: Cut):
	for s in [-1, 1]:
		var lapel := c.panel(
			[
				[1125, 39 * s, 45 * s],
				[1195, 54 * s, 76 * s],
				[1280, 65 * s, 107 * s],
				[1350, 73 * s, 115 * s],
				[1410, 78 * s, 124 * s],
				[1460, 69 * s, 113 * s],
				[1486, 70 * s, 100 * s]
			],
			FRONT,
			WINE,
			8.,
			6.,
			CHERRY
		)
		Collar.wrap(c, "host", s, lapel[-1], WINE, CHERRY)
		c.seam(
			[[135 * s, 1438], [96 * s, 1260], [79 * s, 1124], [87 * s, 991], [115 * s, 874]],
			BACK,
			WINE,
			3.,
			1.6
		)
	c.panel(
		[[1012, -160, 42], [1065, -158, 43], [1104, -141, 43], [1126, -128, 43]],
		FRONT,
		WINE,
		6.,
		4.,
		Color.TRANSPARENT,
		1,
		22
	)
	for i in 3:
		var y := 1036 + i * 30
		c.seam([[-152 + i * 11, y + 3], [-68, y], [0, y - 3], [36, y]], FRONT, CHERRY, 11., 1.9)


# 作家的灯芯绒外袍用烟草色麂皮贴边。避让原有笔袋、领巾及夹书手。
static func _writer(c: Cut):
	var tobacco := Color("66342787")
	var russet := Color("84483550")
	var loden := Color("4e514756")
	c.panel(
		[
			[987, -41, 37],
			[1008, -56, 51],
			[1120, -58, 57],
			[1250, -62, 61],
			[1319, -70, 67],
			[1384, -74, 73],
			[1424, -76, 75],
			[1437, -66, 67]
		],
		FRONT,
		loden,
		5.,
		2.,
		tobacco,
		1,
		15
	)
	c.seam([[-2, 993], [-2, 1120], [-2, 1278]], FRONT, Color("38362e50"), 9., 2.)
	for y in [1033, 1088, 1143, 1198, 1253]:
		c.button(-9, y, FRONT, 12., 7., BRASS)
	for s in [-1, 1]:
		c.panel(
			[
				[1051, 51 * s, 58 * s],
				[1189, 63 * s, 81 * s],
				[1310, 66 * s, 102 * s],
				[1350, 70 * s, 94 * s],
				[1405, 78 * s, 136 * s],
				[1409, 79 * s, 97 * s],
				[1424, 75 * s, 135 * s],
				[1451, 74 * s, 108 * s],
				[1462, 77 * s, 93 * s]
			],
			FRONT,
			tobacco,
			6.,
			5.,
			russet
		)
		c.seam([[153 * s, 1389], [128 * s, 1190], [120 * s, 1074], [141 * s, 913]], BACK, tobacco, 4.)
	c.panel([[1041, -141, 141], [1062, -157, 157], [1083, -152, 152]], BACK, tobacco, 6., 2., russet, 1, 24)
	for s in [-1, 1]:
		c.button(121 * s, 1063, BACK, 11., 8., BRASS)
		c.seam(
			[[143 * s, 1079], [122 * s, 1079], [115 * s, 1063], [122 * s, 1048], [143 * s, 1048]],
			BACK,
			TWINE,
			10.,
			1.2
		)
	c.seam([[0, 1432], [0, 1254], [0, 1085]], BACK, tobacco, 3., 1.4)


# 商人的双尖驳头、胸袋折巾与套色嵌线。保留花针和表链各自的空间。
static func _merchant(c: Cut):
	var midnight := Color("2736531a")
	var facing := Color("5364801b")
	for s in [-1, 1]:
		var lapel := c.panel(
			[
				[1142, 15 * s, 22 * s],
				[1210, 36 * s, 75 * s],
				[1270, 55 * s, 106 * s],
				[1320, 68 * s, 127 * s],
				[1368, 69 * s, 157 * s],
				[1381, 70 * s, 118 * s],
				[1397, 73 * s, 141 * s],
				[1414, 76 * s, 111 * s]
			],
			FRONT,
			midnight,
			7.,
			5.,
			facing
		)
		Collar.wrap(c, "merchant", s, lapel[-1], midnight, facing)
		c.seam([[154 * s, 1326], [126 * s, 1170], [130 * s, 1022], [145 * s, 942]], BACK, midnight, 3., 1.5)
		c.panel(
			[[959, 110 * s, 171 * s], [972, 92 * s, 178 * s], [1001, 89 * s, 168 * s]],
			FRONT,
			midnight,
			5.,
			3.,
			facing
		)
	c.panel([[1307, 149, 208], [1340, 167, 184], [1351, 171, 175]], FRONT, LINEN, 9., 5.)
	c.panel([[1307, 170, 208], [1332, 191, 203], [1337, 197, 199]], FRONT, FLAX, 11., 4.)
	c.panel([[1297, 142, 212], [1314, 140, 210]], FRONT, midnight, 13., 3., facing)
	c.seam([[5, 1380], [5, 1191], [5, 955], [17, 812]], BACK, midnight, 3., 1.3)
	# 翻领内折线与黄铜锁眼。
	for s in [-1, 1]:
		c.seam([[44*s,1215], [64*s,1270], [76*s,1320], [79*s,1365]], FRONT, facing, 13., 1.4)
	var hole := c.at(-113, 1352, FRONT, 14.)
	for side in [-1, 1]:
		var delta: Vector3 = Vector3(-1, 2.5, 0) * side
		c.cord([hole.move(Vector3(-11,-4,0)+delta),hole.move(Vector3(11,4,0)+delta)], 1.25, BRASS)
		var tip: Vector3 = Vector3(11,4,0)*side
		c.cord([hole.move(tip-delta),hole.move(tip+delta)], 1.5, GOLD)


# 医生。浅灰蓝的硬衬领、深贴袋和白大褂后的双扣调节袢。
static func _doctor(c: Cut):
	var cool := Color("cbd7da50")
	var slate := Color("7d979f50")
	for s in [-1, 1]:
		var lapel := c.panel(
			[
				[1197, 63 * s, 68 * s],
				[1263, 64 * s, 101 * s],
				[1332, 66 * s, 111 * s],
				[1406, 71 * s, 142 * s],
				[1417, 71 * s, 111 * s],
				[1430, 71 * s, 137 * s],
				[1464, 74 * s, 111 * s],
				[1488, 71 * s, 94 * s]
			],
			FRONT,
			cool,
			6.,
			4.,
			LINEN
		)
		Collar.wrap(c, "doctor", s, lapel[-1], cool, LINEN)
		c.panel(
			[[747, 110 * s, 159 * s], [758, 88 * s, 173 * s], [790, 80 * s, 182 * s], [913, 79 * s, 174 * s]],
			FRONT,
			LINEN,
			5.,
			4.,
			cool,
			1,
			10
		)
		c.panel([[896, 77 * s, 178 * s], [919, 77 * s, 173 * s]], FRONT, cool, 9., 2., LINEN)
		c.seam(
			[[112 * s, 1442], [88 * s, 1290], [68 * s, 1123], [86 * s, 974], [119 * s, 747]], BACK, cool, 4., 2.
		)
		c.seam([[2 * s, 998], [2 * s, 754], [12 * s, 521]], BACK, cool, 4., 1.5)
	c.panel([[1001, -124, 124], [1022, -145, 145], [1046, -138, 138]], BACK, cool, 6., 2., LINEN, 1, 20)
	for s in [-1, 1]:
		c.button(111 * s, 1024, BACK, 12., 8., slate)
		c.button(111 * s, 1024, BACK, 15., 5., LINEN)
	c.seam([[-127, 1422], [0, 1384], [127, 1422]], BACK, cool, 4., 2.)
	_scope(c, false)


# 猎装。暖色皮革肩袢在背部连成一片，贴袋与望远镜皮带错开。
static func _hunter(c: Cut):
	var suede := Color("633c2588")
	var moss := Color("4d513750")
	for s in [-1, 1]:
		c.shoulder(s, Vector3(1397, 74, 188), Vector2(95, 219), Vector3(1405, 126, 199), suede, TWINE, 0., 6.)
		c.panel(
			[
				[1288, 177 * s, 193 * s],
				[1328, 162 * s, 213 * s],
				[1362, 143 * s, 218 * s],
				[1405, 126 * s, 199 * s]
			],
			FRONT,
			suede,
			6.,
			5.,
			TWINE
		)
		c.panel(
			[[1003, 132 * s, 151 * s], [1032, 104 * s, 169 * s], [1152, 112 * s, 167 * s]],
			FRONT,
			moss,
			7.,
			3.,
			suede
		)
		c.panel(
			[[1103, 133 * s, 149 * s], [1129, 107 * s, 175 * s], [1160, 108 * s, 169 * s]],
			FRONT,
			suede,
			12.,
			3.,
			TWINE
		)
		c.button(141 * s, 1126, FRONT, 18., 8., BRASS)
		c.seam([[142 * s, 1359], [110 * s, 1222], [109 * s, 1110], [134 * s, 946]], BACK, suede, 4., 2.)
	c.panel(
		[[1302, -4, 4], [1357, -199, 199], [1397, -188, 188], [1399, -77, 77], [1448, -66, 66]],
		BACK,
		suede,
		6.,
		5.,
		TWINE,
		1,
		32
	)
	c.seam([[-181, 1370], [-78, 1340], [0, 1316], [78, 1340], [181, 1370]], BACK, TWINE, 10., 1.5)
	for s in [-1, 1]:
		c.seam([[75 * s, 1398], [188 * s, 1397]], BACK, TWINE, 10., 1.6)
	c.button(0, 1335, BACK, 13., 8., BRASS)


static func _maid(c: Cut):
	var hem := Color("bfb69f50")
	c.sash(987., 52., 63., LINEN, hem)
	c.bow(986., 102., LINEN, FLAX)
	for s in [-1, 1]:
		c.panel(
			[[994, 57 * s, 103 * s], [1148, 78 * s, 120 * s], [1240, 85 * s, 126 * s], [1334, 76 * s, 120 * s]],
			BACK,
			LINEN,
			6.,
			3.,
			hem
		)
		c.shoulder(s, Vector3(1334, 76, 120), Vector2(84, 129), Vector3(1331, 72, 115), LINEN, hem, 15.)
		var bib := c.panel(
			[[1227, 45 * s, 93 * s], [1294, 67 * s, 111 * s], [1331, 72 * s, 115 * s]], 202., LINEN, 6., 4., hem
		)
		var overlap := []
		var tucked := []
		for p in bib[0]:
			overlap.append(p.move(Vector3(0, -32, 19)))
			tucked.append(p.move(Vector3(0, -67, 10)))
		c.fabric([tucked, overlap, bib[0]], LINEN)
	c.panel([[633, -171, 171], [669, -167, 167]], FRONT, LINEN, 6., 3., Color.TRANSPARENT, 1, 30)
	c.seam([[-169, 671], [169, 671]], FRONT, hem, 9., 2.)
	# 围帽由原有发箍向后包住发髻，帽底贴着发际收拢。纵向细褶在后脑汇到一起。
	var rings := []
	for section in [
		[29, 1553, 94, 101, 22], [15, 1557, 101, 103, 34], [-12, 1562, 103, 104, 44],
		[-43, 1571, 98, 97, 62], [-70, 1578, 90, 88, 69], [-91, 1585, 78, 75, 67],
		[-108, 1591, 62, 60, 56], [-119, 1596, 44, 42, 41], [-125, 1598, 27, 26, 26],
		[-128, 1598, 11, 11, 11], [-129, 1598, 2, 2, 2]
	]:
		var ring := []
		for i in 64:
			var t := i * TAU / 64.
			var fold := 1.65 * cos(16. * t) * smoothstep(2., 60., section[2])
			var x := -8. + (float(section[2]) + fold) * sin(t)
			var y := float(section[1]) + (float(section[3 if cos(t) > 0. else 4]) + fold) * cos(t)
			ring.append(c.head(Vector3(x, y, section[0])))
		rings.append(ring)
	c.fabric(rings, LINEN, true)
	c.cord(rings[1] + [rings[1][0]], 1.8, FLAX)
	c.stud(c.head(Vector3(-8, 1598, -129)), Vector3(9, 9, 4), LINEN)
	# 围裙下沿的小扇贝花边。
	var lace := []
	for i in 73:
		var x := -168. + i * 336. / 72.
		lace.append(c.at(x, 640. - 6. * cos(TAU * i / 6.), FRONT, 10.))
	c.cord(lace, 1.7, FLAX)


static func _nurse(c: Cut):
	var marine := Color("304c6417")
	c.sash(1022., 60., 58., LINEN, marine)
	c.stud(c.at(0, 1022, FRONT, 12.), Vector3(36, 25, 7), SILVER, 20)
	c.stud(c.at(0, 1022, FRONT, 18.), Vector3(29, 19, 6), marine, 20)
	c.button(0, 1022, FRONT, 24., 11., GOLD)
	# 珐琅扣面和双侧腰带包边。
	c.stud(c.at(0,1022,FRONT,29.), Vector3(7,7,2.5), marine)
	for s in [-1,1]:
		c.seam([[33*s,1001],[49*s,1022],[33*s,1043]], FRONT, marine, 12., 2.2)
	for s in [-1, 1]:
		c.shoulder(s, Vector3(1322, 65, 119), Vector2(77, 141), Vector3(1324, 44, 118), LINEN, marine, 15., 8.)
		c.panel(
			[
				[1260, 12 * s, 17 * s],
				[1279, 17 * s, 75 * s],
				[1298, 19 * s, 104 * s],
				[1311, 31 * s, 113 * s],
				[1324, 44 * s, 118 * s]
			],
			FRONT,
			LINEN,
			8.,
			2.,
			marine
		)
		c.panel(
			[[785, 82 * s, 123 * s], [808, 60 * s, 144 * s], [924, 58 * s, 138 * s]],
			FRONT,
			Color("9bc7cb50"),
			5.,
			3.
		)
		c.panel([[909, 57 * s, 142 * s], [932, 56 * s, 139 * s]], FRONT, LINEN, 9., 3., marine)
		c.seam([[100 * s, 1260], [67 * s, 1140], [67 * s, 1066]], BACK, Color("65969c50"), 4.)
	c.panel(
		[[1264, -94, 94], [1269, -103, 103], [1280, -113, 113], [1322, -119, 119], [1356, -69, 69]],
		BACK,
		LINEN,
		7.,
		3.,
		marine,
		1,
		20
	)
	c.seam([[-102, 1276], [102, 1276]], BACK, marine, 9., 2.)
	_scope(c, true)


static func _cook(c: Cut):
	var rouge := Color("983e3150")
	c.sash(976., 46., 42., LINEN, FLAX)
	c.bow(975., 85., LINEN, FLAX)
	c.panel(
		[[999, -84, 84], [1107, -86, 86], [1226, -87, 87], [1294, -75, 75]], FRONT, LINEN, 12., 3., INK, 1, 18
	)
	for s in [-1, 1]:
		for y in [1038, 1113, 1188, 1263]:
			c.button(60 * s, y, FRONT, 18., 9., INK)
			c.seam([[36*s,y],[48*s,y+3],[56*s,y]], FRONT, rouge, 17., 1.8)
			var button := c.at(60*s,y,FRONT,22.5)
			c.cord([button.move(Vector3(-3,0,0)),button.move(Vector3(3,0,0))],1.1,FLAX)
		c.seam([[121 * s, 1260], [101 * s, 1144], [92 * s, 1000]], BACK, FLAX, 3., 1.7)
	var towel := c.panel(
		[[577, -155, -99], [618, -158, -98], [754, -155, -97], [940, -152, -97], [978, -140, -96]],
		FRONT,
		LINEN,
		10.,
		6.,
		FLAX,
		3,
		15
	)
	for j in [2, 3, -6, -5]:
		var band := []
		for p in towel[j]:
			band.append(p.move(Vector3.BACK * 2.))
		c.cord(band, 2., rouge)
	var rings := c.crown(Vector3(6, 1528, 45), [[0, 105, 120], [6, 106, 121], [13, 105, 120]], INK)
	c.cord(rings[-1] + [rings[-1][0]], 1.8, rouge)


static func _gardener(c: Cut):
	var hide := Color("73452788")
	var canvas := Color("60523150")
	c.sash(1018., 47., 0., hide, TWINE)
	for s in [-1, 1]:
		c.shoulder(s, Vector3(1413, 88, 121), Vector2(111, 145), Vector3(1409, 81, 109), hide, TWINE)
		c.panel(
			[[1290, 75 * s, 103 * s], [1360, 75 * s, 104 * s], [1409, 81 * s, 109 * s]],
			FRONT,
			hide,
			7.,
			3.,
			TWINE
		)
		c.panel(
			[
				[1011, -148 * s, -111 * s],
				[1093, -113 * s, -74 * s],
				[1221, -19 * s, 18 * s],
				[1350, 55 * s, 93 * s],
				[1413, 88 * s, 121 * s]
			],
			BACK,
			hide,
			8. + 3. * s,
			3.,
			TWINE
		)
		c.button(124 * s, 1018, BACK, 16., 10., BRASS)
		c.button(89 * s, 1292, FRONT, 14., 8., BRASS)
		c.panel(
			[[1104, 49 * s, 90 * s], [1118, 40 * s, 103 * s], [1191, 42 * s, 100 * s]],
			FRONT,
			canvas,
			7.,
			3.,
			hide
		)
		c.seam([[42 * s, 1185], [102 * s, 1185]], FRONT, TWINE, 11., 1.6)
		c.seam([[78 * s, 990], [78 * s, 1047]], FRONT, OAK, 14., 4.)
	c.panel([[1179, -7, 7], [1220, -46, 46], [1266, -9, 9]], BACK, hide, 17., 4., TWINE)
	c.button(0, 1221, BACK, 23., 11., BRASS)
	c.panel([[984, -30, 30], [1016, -39, 39], [1047, -31, 31]], FRONT, BRASS, 13., 2.)
	c.panel([[997, -23, 23], [1035, -23, 23]], FRONT, hide, 18., 2.)
	# 腰带穿针和压革孔。
	c.stud(c.at(11,1016,FRONT,21.),Vector3(5,5,2),INK,8)
	c.seam([[-32,1016],[0,1016],[11,1016]],FRONT,BRASS,23.,3.)


static func _lady(c: Cut):
	var velvet := Color("43203d18")
	var damask := Color("77294718")
	var braid := Color("be8c6350")
	c.sash(1051., 46., -22., velvet, braid)
	c.bow(1049., 124., damask, braid)
	_fan_collar(c, velvet, braid)
	for s in [-1, 1]:
		c.panel(
			[
				[1075, 34 * s, 49 * s],
				[1144, 28 * s, 62 * s],
				[1225, 39 * s, 74 * s],
				[1266, 76 * s, 111 * s],
				[1305, 71 * s, 112 * s]
			],
			FRONT,
			velvet,
			6.,
			4.,
			damask
		)
		c.shoulder(s, Vector3(1310, 83, 134), Vector2(93, 178), Vector3(1305, 71, 112), velvet, damask, -39.)
		c.seam([[47 * s, 1034], [53 * s, 1124], [72 * s, 1222]], BACK, velvet, 4., 2.)
	c.panel(
		[
			[1125, -7, 7],
			[1180, -105, 105],
			[1234, -131, 131],
			[1310, -134, 134],
			[1324, -90, 90],
			[1340, -78, 78]
		],
		BACK,
		velvet,
		10.,
		8.,
		braid,
		5,
		35
	)
	c.seam([[-112, 1212], [-67, 1188], [0, 1152], [67, 1188], [112, 1212]], BACK, braid, 20., 2.)
	for i in 3:
		c.button(0, 1106 + i * 40, FRONT, 9., 6., GOLD)
	c.stud(c.at(0, 1051, FRONT, 12.), Vector3(28, 36, 10), GOLD, 20)
	c.stud(c.at(0, 1051, FRONT, 22.), Vector3(19, 26, 9), JADE, 20)
	# 金丝绕镶，爪与石共用底托骨权。
	var seat := c.at(0,1051,FRONT,20.)
	var bezel := []
	for i in 25:
		var t := i*TAU/24.
		bezel.append(seat.move(Vector3(21*cos(t),28*sin(t),0)))
		if i%4 == 2:
			c.stud(seat.move(Vector3(18*cos(t),25*sin(t),3)), Vector3(3.8,3.8,4), GOLD, 8)
	c.cord(bezel, 2., BRASS)


# 原白大褂和蓝制服的听诊器已有听头或底纹。沿原位置把听管、耳管和听头边缘做成立体。
static func _scope(c: Cut, nurse: bool):
	var rubber := Color("25465a80") if nurse else Color("34313680")
	var ear_x := 110. if nurse else 121.
	var top := 1352. if nurse else 1488.
	var low := 1238. if nurse else 1306.
	var bend := top - (46. if nurse else 83.)
	var pin := c.at(-ear_x, low, FRONT, 1.5 if nurse else 11.)
	var fork := c.at(ear_x, bend - 20., FRONT, 17.)
	for s in [-1, 1]:
		var x: float = ear_x * s
		var pins := []
		var start := c.at(x * .82, top, FRONT, 15.)
		var crest := 1378. if nurse else 1533.
		# 将听管绕到衣领后方。靠肩的弧段不跟随头颈转动。
		for i in 9:
			var t := i / 8.
			var h := lerpf(crest - 31., top, t) + sin(PI * t) * (26. if nurse else 36.)
			var z := lerpf(-57. if nurse else -71., start.p.z, t)
			pins.append(start.move(Vector3(0, h - start.p.y, z - start.p.z)))
		var bottom: float = low + 16. if s < 0 else bend - 20.
		for i in range(1, 13):
			var t := i / 12.
			var w := x * lerpf(.82, 1., sin(t * PI * .69))
			pins.append(c.at(w, lerpf(top, bottom, t), FRONT, 16.))
		pins.append(pin if s < 0 else fork)
		c.cord(pins, 5., rubber)
	# 听管沿后领绕到另一侧，两端共用肩头曲线的起点。
	var arch := []
	var base := c.at(0., 1347. if nurse else 1502., BACK)
	for i in 25:
		var a := i * PI / 24.
		var radius := 57. if nurse else 71.
		var pos := Vector3(-ear_x * .82 * cos(a), 1347. if nurse else 1502., -radius)
		pos.z -= (25. if nurse else 31.) * sin(a)
		pos.y += sin(a) * 4.
		arch.append(base.move(pos - base.p))
	c.cord(arch, 5., rubber)
	c.stud(pin, Vector3(21, 21, 8), SILVER, 18)
	c.stud(pin.move(Vector3.BACK * 6.), Vector3(15, 15, 7), rubber, 18)
	c.stud(pin.move(Vector3.BACK * 12.), Vector3(9, 9, 4), SILVER, 16)
	c.stud(fork, Vector3(7, 10, 7), rubber)
	# 以分叉处为支点，两支金属耳管保持形状，不逐点陷进衣服或腋下。
	for s in [-1, 1]:
		var reach := fork.p.y - (low - 38.)
		var depth := 187. if nurse else 196.
		var path := []
		for pt in [
			[0., 0.],
			[18., .06],
			[27., .17],
			[30., .32],
			[30., .51],
			[30., .68],
			[30., .81],
			[26., .91],
			[20., .98],
			[13., 1.]
		]:
			var v := fork.move(Vector3(pt[0] * s, -reach * pt[1], (depth - fork.p.z) * pt[1]))
			v.p.z = maxf(v.p.z, c.at(v.p.x, v.p.y, FRONT, 15.).p.z)
			path.append(v)
		c.cord(path, 3., SILVER)
		c.stud(path[-1], Vector3(8, 5, 6), rubber)


# 老妇人后颈用扇形高领，前端逐渐降低到原有珠边下方。
static func _fan_collar(c: Cut, velvet: Color, braid: Color):
	var base := c.at(0, 1290, BACK)
	var rows := []
	for i in 9:
		var t := i / 8.
		var row := []
		for k in 49:
			var angle := (k / 24. - 1.) * 1.99
			var flute := t * 3.7 * cos(k * PI * .5)
			var rise := 52. + 44. * cos(angle)
			var p := Vector3(
				(79. + 6. * t + flute) * sin(angle),
				1387. + t * rise,
				-22. - (92. + 12. * t + flute) * cos(angle)
			)
			row.append(base.move(p - base.p))
		rows.append(row)
	c.fabric(rows, velvet)
	c.cord(rows[-1], 2., braid)
	for i in range(4, 46, 4):
		c.stud(rows[-1][i], Vector3(4., 5., 4.), LINEN, 8)
