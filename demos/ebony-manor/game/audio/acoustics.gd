extends RefCounted
## 演出空间的听觉分区。回放中的地点名不一定等于脚下的房间。
const PLAN := "res://art/estate/manor.json"
# 与建筑的 circulation、salon、landing 及各卧房的铺毯尺寸一致。
# 每项为中心 x、中心 z、宽、深，单位米。
const RUGS := {
	"hall": [Vector4(-3.825, -3.475, 3.75, 3.55)],
	"west": [Vector4(-8., 2., 1.83, 15.14)],
	"east": [Vector4(8., 15., 1.83, 41.14)],
	"rear": [Vector4(21., 11., 1.51, 33.14)],
	"vestibule": [Vector4(0., 8., 12.14, 1.68)],
	"corridor": [Vector4(14.5, 12., 9.14, 1.83)],
	"study": [Vector4(-14.539, -1.82, 5.567, 4.683)],
	"butler": [Vector4(-14.631, 6.103, 4.759, 3.735)],
	"dining": [Vector4(14.745, 5.08, 4.687, 4.08), Vector4(11.141, 4.71, 1.367, 4.68)],
	"doctor": [Vector4(14.97, 17.31, 5.33, 3.89), Vector4(11.203, 17.505, 1.3, 5.975)],
	"maid": [Vector4(14.826, 24.512, 5.704, 4.024), Vector4(11.206, 24.437, 1.271, 5.9)],
	"writer": [Vector4(14.112, 30.752, 4.341, 4.014), Vector4(16.234, 34.335, 4.173, 2.264)],
	"merchant": [Vector4(24.776, 32.586, 7.016, 4.912)],
	"landing": [
		Vector4(3.49, -2.64, 1.766, 3.), Vector4(3.466, -5.0075, 2.418, 1.471),
		Vector4(5.459, -3.36, 1.296, 4.99), Vector4(-2.106, -4.959, 8.744, 1.261),
		Vector4(-7.4855, -3.6365, 1.546, 4.14),
	],
}
const HARD := ["hall", "west", "east", "rear", "vestibule", "corridor", "glass",
		"shed", "generator", "kitchen"]


static func room(p: Vector3) -> String:
	var at := Vector2(p.x, p.z)
	if p.y > 3.77 and Rect2(-19.499, -5.9, 11., 9.).has_point(at):
		return "salon"
	if p.y > 3.77 and Rect2(-8.499, -5.9, 2.03, 4.5).has_point(at):
		return "landing"
	if Rect2(-25.5, -15.5, 7., 5.).has_point(at):
		return "shed"
	if p.z < -6. or p.z >= 36.:
		return "outside"
	if p.x >= -19.5 and p.x < -9.5:
		if p.z < 2.: return "study"
		if p.z < 10.: return "butler"
		if p.z < 17.: return "glass"
		if p.z < 25.: return "generator"
	elif p.x >= -9.5 and p.x < -6.5 and p.z < 10.:
		return "west"
	elif p.x >= -6.5 and p.x < 6.5 and p.z < 10.:
		return "hall" if p.z < 6. else "vestibule"
	elif p.x >= 6.5 and p.x < 9.5:
		return "east"
	elif p.x >= 9.5 and p.x < 19.5:
		if p.z < 2.: return "kitchen"
		if p.z < 10.: return "dining"
		if p.z < 14.: return "corridor"
		if p.z < 21.: return "doctor"
		if p.z < 28.: return "maid"
		return "writer"
	elif p.x >= 19.5 and p.x < 22.5 and p.z < 28.:
		return "rear"
	elif p.x >= 19.5 and p.x < 29.5 and p.z >= 28.:
		return "merchant"
	return "outside"


static func surface(p: Vector3, zone: String) -> String:
	if zone == "outside":
		return "drift"
	# 同一平面坐标下，桥上是铺毯木板，桥下是大厅大理石。
	if zone == "hall" and p.y > .055 and Rect2(-6.5, -5.89, 12.94, 5.05).has_point(Vector2(p.x, p.z)):
		zone = "landing"
	if zone in RUGS:
		for rug: Vector4 in RUGS[zone]:
			if absf(p.x - rug.x) <= rug.z * .5 and absf(p.z - rug.y) <= rug.w * .5:
				return "rug"
	return "stone" if zone in HARD else "oak"


# 复用离线窗光坐标，无须加载三维模型。只有音频测试的精简副本可能不带建筑。
static func windows() -> Dictionary:
	var result := {}
	if not FileAccess.file_exists(PLAN):
		return result
	var record: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(PLAN))
	for model in record.assets:
		var points := PackedVector3Array()
		for part in model.parts:
			for light in part.lights:
				if light.kind == "window":
					points.append(Vector3(light.p[0], light.p[1], light.p[2]))
		if not points.is_empty():
			result[model.id] = points
	return result


# 木质滑门的短摩擦。只合成一次，开合共用同一块单声道采样。
static func slide() -> AudioStreamWAV:
	const RATE := 16000
	var pcm := PackedByteArray()
	pcm.resize(2 * roundi(RATE * .43))
	var rng := RandomNumberGenerator.new()
	rng.seed = 3801
	var grain := 0.
	var body := 0.
	for i in (pcm.size() >> 1):
		var t := float(i) / RATE
		var envelope := smoothstep(0., .05, t) * (1. - smoothstep(.16, .43, t))
		grain = lerpf(grain, rng.randf_range(-1., 1.), .29)
		body = lerpf(body, grain, .08)
		var track := (.62 + .18 * cos(TAU * (16. - 8. * t) * t)) * body + .17 * grain
		pcm.encode_s16(i * 2, roundi(30000. * envelope * track))
	var stream := AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = RATE
	stream.data = pcm
	return stream
