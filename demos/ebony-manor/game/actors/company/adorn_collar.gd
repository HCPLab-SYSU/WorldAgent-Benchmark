extends RefCounted
## 驳领从前襟连续翻过肩头，左右在后颈合拢。每组为里外沿的毫米坐标。
const Cut = preload("adorn_cut.gd")
const SECTIONS := {
	"host": [
		[74, 1507, 80, 107, 1503, 49],
		[78, 1530, 57, 113, 1516, 18],
		[84, 1544, 12, 116, 1520, -23],
		[74, 1544, -41, 114, 1513, -76],
		[55, 1539, -82, 94, 1498, -122],
		[29, 1536, -100, 51, 1490, -131],
		[0, 1536, -105, 0, 1488, -135],
	],
	"merchant": [
		[80, 1435, 82, 118, 1430, 64],
		[83, 1455, 60, 126, 1440, 26],
		[90, 1467, 19, 131, 1443, -12],
		[82, 1467, -31, 127, 1437, -67],
		[60, 1464, -66, 98, 1419, -111],
		[31, 1462, -79, 54, 1411, -120],
		[0, 1462, -83, 0, 1409, -124],
	],
	"doctor": [
		[76, 1506, 82, 103, 1495, 53],
		[81, 1524, 53, 109, 1503, 27],
		[85, 1530, 24, 111, 1507, -11],
		[78, 1530, -27, 108, 1501, -56],
		[54, 1526, -56, 86, 1489, -95],
		[29, 1524, -70, 46, 1478, -105],
		[0, 1524, -73, 0, 1476, -109],
	],
}


static func wrap(c: Cut, id: String, side: int, front: Array, tint: Color, edge: Color):
	var guide := [front]
	for section in SECTIONS[id]:
		var a := Vector3(section[0] * side, section[1], section[2])
		var b := Vector3(section[3] * side, section[4], section[5])
		var line := []
		for i in front.size():
			var u := float(i) / (front.size() - 1)
			var p: Cut.Pin = front[i]
			var pos := a.lerp(b, u) + Vector3.UP * (sin(u * PI) * 3.)
			line.append(p.move(pos - p.p))
		guide.append(line)
	# 中缝处延续另一侧切线，背面不留尖角或台阶。
	var reflection := []
	for p in guide[-2]:
		reflection.append(p.move(Vector3.LEFT * 2. * p.p.x))
	guide.append(reflection)
	var rows := [front]
	var inner := [front[0]]
	var outer := [front[-1]]
	for k in range(1, guide.size() - 1):
		for j in range(1, 5):
			var row := []
			for i in front.size():
				var p: Cut.Pin = guide[k - 1][i]
				var v := p.p.cubic_interpolate(
					guide[k][i].p, guide[maxi(k - 2, 0)][i].p, guide[k + 1][i].p, j / 4.
				)
				var along := (k - 1. + j / 4.) / (guide.size() - 2.)
				row.append(c.collar_pin(front[i], v, smoothstep(.2, .9, along)))
			rows.append(row)
			inner.append(row[0])
			outer.append(row[-1])
	c.fabric(rows, tint)
	c.cord(inner, 1.7, edge)
	c.cord(outer, 1.7, edge)
	for path in [inner, outer]:
		var hem := []
		for p in path:
			hem.append(p.move((Vector3(0, front[0].p.y - 20., 0) - p.p).normalized() * 14.))
		c.fabric([path, hem], tint)
