extends RefCounted

## Presentation geometry only. A mark is a standing point at rest. A through
## journey uses the aisle, not the actor's furniture-side standing point.
## Vectors are (X, Z), in metres; the recording still owns all travel times.
const ANCHORS := {
	"c0_0": Vector2(-22, -13), "c1_0": Vector2(-14.5, -13),
	"c2_0": Vector2(-8, -13), "c3_0": Vector2(0, -13),
	"c1_1": Vector2(-12, 0), "c2_1": Vector2(-8, 0), "c3_1": Vector2.ZERO,
	"c4_1": Vector2(8, 0), "c5_1": Vector2(11.3, 0), "c6_1": Vector2(18, 0),
	"c7_1": Vector2(21, 0), "c1_2": Vector2(-12, 4.5), "c2_2": Vector2(-8, 4.5),
	"c3_2": Vector2(0, 8), "c4_2": Vector2(8, 8), "c5_2": Vector2(10.65, 5.95),
	"c6_2": Vector2(18, 8), "c7_2": Vector2(21, 8), "c3_3": Vector2(0, 14.5),
	"c5_3": Vector2(11.3, 12), "c7_3": Vector2(21, 12),
	"c3_4": Vector2(0, 17.5), "c4_4": Vector2(8, 17.5),
	"c5_4": Vector2(11.3, 17.5), "c7_4": Vector2(21, 17.5),
	"c3_5": Vector2(0, 24.5), "c5_5": Vector2(11.3, 24.5), "c7_5": Vector2(21, 24.5),
	"c1_6": Vector2(-14.5, 21), "c3_6": Vector2(0, 32), "c4_6": Vector2(8, 32),
	"c5_6": Vector2(11.3, 32), "c6_6": Vector2(18, 32), "c7_6": Vector2(21, 32),
}

const MARKS := {
	"detective": {"c3_1": Vector2(-0.27, 0.62)},
	"butler": {"c3_1": Vector2(-2.26, -1.3), "c1_1": Vector2(-13.4, -1.28), "c1_2": Vector2(-14.6, 5.7)},
	"writer": {"c3_1": Vector2(1.26, -0.7), "c1_1": Vector2(-15.4, -0.35), "c7_6": Vector2(22.05, 31.9)},
	"hunter": {"c3_1": Vector2(3.62, 1.61), "c3_3": Vector2(1.25, 14.13)},
	"pianist": {"c3_1": Vector2(-3.98, 0.44), "c5_2": Vector2(11.43, 5.67)},
	"merchant": {"c5_2": Vector2(16.87, 4.18), "c3_1": Vector2(0.96, 2.8), "c7_6": Vector2(23.26, 32.28)},
	"old_lady": {"c5_2": Vector2(12.65, 4.2)},
	"cook": {"c5_1": Vector2(15.5, -1.18), "c5_2": Vector2(17.2, 6.37)},
	"nurse": {"c5_4": Vector2(14.35, 17.96), "c5_2": Vector2(12.42, 7.12)},
	"doctor": {"c5_4": Vector2(12.81, 16.9), "c3_1": Vector2(-1.9, 2.32)},
	"maid": {"c5_1": Vector2(12.24, -2.62), "c5_2": Vector2(15.51, 8.58),
		"c3_1": Vector2(2.9, 3.52), "c5_5": Vector2(13.25, 23.42)},
	"gardener": {"c3_0": Vector2(-1.25, -12.86), "c0_0": Vector2(-21.55, -12.53)},
	"host": {"c1_1": Vector2(-14.6, -2.2)},
}

# Direction around +Y when stationary and effective heel-to-heel stride
# in metres (both steps of one cycle, allowing for costume and height).
const GAIT := {
	"detective": Vector2(0.7, 1.12), "butler": Vector2(-0.6, 1.04 * 1.03),
	"writer": Vector2(-1.38, 1.12 * 0.99), "merchant": Vector2(-0.55, 0.98 * 0.967),
	"maid": Vector2(0.45, 0.82 * 0.913), "cook": Vector2(-0.4, 0.76 * 0.937),
	"doctor": Vector2(1.0, 1.12 * 1.007), "nurse": Vector2(2.6, 0.82 * 0.925),
	"pianist": Vector2(0.5, 0.70 * 0.961), "old_lady": Vector2(2.55, 0.65 * 0.9),
	"gardener": Vector2(0.94, 1.08 * 0.969), "hunter": Vector2(-2.46, 1.15 * 1.052),
	"host": Vector2(1.78, 1.02 * 0.99),
}

# Coordinates describe apertures and aisle bends, never logical connections.
# Every journey is compiled only from an existing recorded segment.
const VIA := {
	"c2_1>c1_1": [Vector2(-9.5, 0), Vector2(-10.55, 0)],
	"c2_1>c1_2": [Vector2(-8, 4.5), Vector2(-10.35, 4.5)],
	"c2_2>c1_2": [Vector2(-10.35, 4.5)],
	"c2_2>c3_1": [Vector2(-8, 0), Vector2(-6.5, 0), Vector2(-4.1, -0.35)],
	"c3_1>c2_1": [Vector2(-4.1, -0.35), Vector2(-6.5, 0)],
	"c3_1>c4_1": [Vector2(5.25, 0), Vector2(6.5, 0)],
	"c3_1>c3_2": [Vector2(0, 5.14), Vector2(0, 6.5)],
	"c3_2>c3_3": [Vector2(0, 10.65)],
	"c5_1>c5_2": [Vector2(11.3, 0.25), Vector2(11.3, 2.6), Vector2(10.65, 4.8)],
	"c5_2>c5_3": [Vector2(11.3, 8.4), Vector2(11.3, 10)],
	"c5_4>c5_3": [Vector2(11.3, 15.24), Vector2(11.3, 14)],
	"c5_4>c4_4": [Vector2(10.9, 17.5)],
	"c5_4>c5_5": [Vector2(11.3, 20.7), Vector2(11.3, 21.75)],
	"c7_5>c7_6": [Vector2(21, 28.55), Vector2(21, 31.6)],
	"c7_6>c6_6": [Vector2(20.5, 32)],
	"c0_0>c1_0": [Vector2(-19.75, -13), Vector2(-18.5, -13)],
}


static func standing(id: String, cell: String) -> Vector2:
	return MARKS[id].get(cell, ANCHORS[cell])


static func _outbound(id: String, cell: String, neighbor: String) -> Array:
	if cell == "c3_1":
		if neighbor == "c2_1" and id == "writer":
			return [Vector2(-0.08, -0.82), Vector2(-1.46, -0.82)]
		if neighbor == "c4_1":
			match id:
				"doctor": return [Vector2(-0.1, 1.65), Vector2(2.1, 0.57)]
				"pianist": return [Vector2(-1.51, -0.1), Vector2(0.25, -0.09), Vector2(1.42, 0.23)]
				"maid": return [Vector2(2.34, 1.62), Vector2(2.7, 0.43)]
				"merchant": return [Vector2(1.84, 1.1), Vector2(2.7, 0.33)]
		if neighbor == "c3_2":
			match id:
				"writer": return [Vector2(0.68, 0.65), Vector2(0.15, 2.6)]
				"hunter": return [Vector2(2.16, 2.9)]
				"pianist": return [Vector2(-2.5, 0.32), Vector2(-1.16, 1.11), Vector2(-0.6, 3.22)]
				"maid": return [Vector2(1.85, 4.22)]
	if cell == "c5_2":
		if id == "merchant" or id == "cook":
			if neighbor == "c6_2":
				return [Vector2(17.18, 8)]
			return [Vector2(17.18, 7.87), Vector2(11.43, 7.87)]
		if neighbor == "c4_2":
			return [Vector2(10.61 if id == "pianist" else 11.3, 8)]
	if cell == "c5_4" and id == "nurse" and neighbor == "c5_3":
		return [Vector2(11.41, 18.04)]
	return []


static func _aisle(id: String, edge: String) -> Array:
	# Offset footpaths where characters need to pass each other.
	match edge:
		"c2_1>c1_1":
			var z := 0.37 if id == "butler" else -0.37
			return [Vector2(-9.35, z), Vector2(-10.86, z)]
		"c5_1>c5_2":
			if id == "cook":
				return [Vector2(11.64, 0.1), Vector2(11.64, 2.8), Vector2(11.92, 4.2),
					Vector2(12.2, 5.67), Vector2(11.69, 7.1)]
			if id == "pianist":
				return [Vector2(10.92, 0.82), Vector2(10.92, 2.9), Vector2(10.7, 4.95)]
		"c5_2>c5_3":
			var x := 11.3
			if id == "nurse":
				x += 0.36
			elif id == "maid":
				x -= 0.36
			return [Vector2(x, 8.2), Vector2(x, 10.5)]
	return VIA.get(edge, [])


static func controls(id: String, source: String, target: String, depart: bool, arrive: bool,
		start: Vector2, end: Vector2) -> Array:
	var pts := [start]
	if depart:
		pts.append_array(_outbound(id, source, target))
	var forward := source + ">" + target
	if id == "butler" and forward == "c1_1>c2_1":
		# Outbound, the tray projects south. Keep the passing lane inside the
		# study, then bring the tray towards the doorway centre before the jamb.
		pts.append_array([Vector2(-10.86, 0.37), Vector2(-10.32, 0.37),
			Vector2(-9.82, 0.11), Vector2(-9.21, 0.11)])
	elif VIA.has(forward):
		pts.append_array(_aisle(id, forward))
	else:
		var reverse := _aisle(id, target + ">" + source).duplicate()
		reverse.reverse()
		pts.append_array(reverse)
	if arrive:
		var inward := _outbound(id, target, source)
		inward.reverse()
		pts.append_array(inward)
	pts.append(end)
	return pts

