extends RefCounted
## 逻辑地点只从公开投影读取。门洞和站位是庄园网格上的表演坐标，
## 不能从这张表推断当前有哪些合法移动、谁在另一边或何时抵达。
const ROOMS := {
	"H":"hall", "S":"study", "B":"butler", "R":"generator", "M":"merchant", "G":"gate",
	"K":"kitchen", "D":"dining", "Y":"courtyard", "W":"shed",
	"C":"corridor", "I":"doctor", "A":"maid", "T":"writer",
}

# X/Z 为米，最后一列为面向，按从 +Z 向 +X 的角度。
const START := {
	"H":Vector3(-.21, 1.38, -128), "S":Vector3(-13.64, -.52, -124),
	"B":Vector3(-12.57, 5.16, -69), "R":Vector3(-12.76, 22.83, -128),
	"M":Vector3(22.11, 32.81, 119), "G":Vector3(-.57, 15.39, 29),
	"K":Vector3(12.28, .09, 118), "D":Vector3(12.47, 7.94, -154),
	"Y":Vector3(-.36, -11.97, -116), "W":Vector3(-20.12, -12.72, -112),
	"C":Vector3(12.64, 12.42, 118), "I":Vector3(12.42, 17.9, 118),
	"A":Vector3(12.57, 23.72, 54), "T":Vector3(12.14, 32.08, 122),
}

const HEADS := {
	"H":{
		"pianist":Vector3(-2.27, 2.3, 110),
		"butler":Vector3(-2.31, -1.18, 43),
		"doctor":Vector3(1.53, -.34, -37),
		"writer":Vector3(2.69, 2.70, -112),
		"merchant":Vector3(3.62, 1.14, -70),
		"nurse":Vector3(-.32, -1.91, 35),
		"maid":Vector3(-2.92, .32, 71),
		"old_lady":Vector3(2.68, 3.94, -124),
		"cook":Vector3(-2.12, 4.68, 135),
	},
	"S":{"host":Vector3(-18.22, -1.94, 78), "doctor":Vector3(-14.82, -2.22, 35),
		"writer":Vector3(-12.21, -2.68, -28), "nurse":Vector3(-14.97, -.61, 79)},
	"B":{"butler":Vector3(-14.53, 5.93, 103), "writer":Vector3(-13.86, 4.29, 37)},
	"M":{"merchant":Vector3(23.62, 31.94, -56), "butler":Vector3(21.15, 31.81, 74),
		"doctor":Vector3(23.73, 33.61, -138)},
	"K":{"cook":Vector3(14.75, -1.1, -53), "maid":Vector3(12.16, -2.62, 52)},
	"D":{"pianist":Vector3(11.49, 5.61, 30), "cook":Vector3(16.96, 6.46, -55),
		"old_lady":Vector3(12.51, 4.18, -14), "maid":Vector3(15.69, 8.31, -88)},
	"Y":{"gardener":Vector3(-2.1, -13.52, 62), "hunter":Vector3(.79, -12.93, -31)},
	"W":{"hunter":Vector3(-22.07, -13.34, 66), "old_lady":Vector3(-23.35, -12.94, 99)},
	"I":{"doctor":Vector3(14.07, 16.52, -41), "nurse":Vector3(14.13, 18.11, -98)},
	"A":{"maid":Vector3(14.24, 24.76, -120), "nurse":Vector3(13.96, 23.07, -36)},
	"T":{"writer":Vector3(14.17, 31.34, -54), "doctor":Vector3(15.17, 32.71, -106)},
	"G":{"hunter":Vector3(1.48, 15.66, -73), "butler":Vector3(.47, 13.93, -13)},
	"R":{"butler":Vector3(-14.56, 22.59, 68), "gardener":Vector3(-11.74, 22.12, -64)},
	"C":{"maid":Vector3(14., 11.48, -27), "butler":Vector3(16.2, 12.16, -86)},
}

# Inward-facing start poses at thresholds. Multiple logical exits can share
# the same first stretch of hallway. Their labels use separate screen slots.
const EXITS := {
	"H":[Vector3(-6.5, 0., 90.), Vector3(6.5, 0., -90.), Vector3(0., 6., 180.)],
	"S":[Vector3(-9.5, 0., -90.)], "B":[Vector3(-9.5, 4.5, -90.)],
	"R":[Vector3(-14.5, 17., 0.)], "M":[Vector3(21., 28., 0.)],
	"G":[Vector3(0., 10.85, 0.), Vector3(-4.4, 17.28, 95.)],
	"K":[Vector3(9.5, 0., 90.), Vector3(11.3, 2., 180.)],
	"D":[Vector3(9.5, 8., 90.), Vector3(11.3, 2., 0.)],
	"Y":[Vector3(0., -8.2, 180.), Vector3(-6.45, -13., 90.)],
	"W":[Vector3(-18.5, -13., -90.)],
	"C":[Vector3(9.5, 12., 90.), Vector3(11.3, 14., 180.), Vector3(19.5, 12., -90.)],
	"I":[Vector3(11.3, 14., 0.)], "A":[Vector3(9.5, 24.5, 90.)],
	"T":[Vector3(9.5, 32., 90.)],
}
const FACING := {
	"H":{"D":1, "C":1, "M":1, "G":2},
	"C":{"I":1, "M":2},
	"G":{"W":1}, "K":{"D":1}, "D":{"K":1}, "Y":{"W":1},
}


static func door(room: String, other: String) -> Vector3:
	return EXITS[room][FACING.get(room, {}).get(other, 0)]


static func mark(room: String, id: String, frame: Dictionary) -> Vector3:
	if id == "detective":
		return START[room]
	if id == "host" and not frame.get("campaign", false):
		return Vector3(-14.66, -2.16, 102.)
	if id == "merchant" and frame.get("merchant_dead", false):
		return Vector3(23.63, 32.86, -112.)
	var activity = frame.get("busy", {}).get(id, "")
	if activity == "guard" and room == "M":
		return Vector3(21.08, 30.18, -125)
	if activity == "talk" and room == "H":
		return Vector3(1.78, -.71, 20.) if id == "doctor" else Vector3(2.34, .53, -142.)
	return HEADS.get(room, {}).get(id, Vector3.INF)


static func axis(yaw: float) -> Vector2:
	return Vector2(sin(yaw), cos(yaw))


static func azimuth(from: Vector2, to: Vector2) -> float:
	return atan2(to.x - from.x, to.y - from.y)


static func floor_point(m: Vector3) -> Vector2:
	return Vector2(m.x, m.y)
