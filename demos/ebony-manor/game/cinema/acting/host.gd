extends RefCounted
## 维克多的原案头部以闭眼为零位。只在晚宴和书房的生前表演中抬起眼睑。
## tools/face/host.py 从同一份 Rocketbox 头部采集三组位置和法线差值。
const FILE := "res://cinema/acting/host.bin"
const CHANNELS := ["open", "gazeX", "gazeY"]


static func _signature(uv: PackedVector2Array) -> int:
	var value := 0x811c9dc5
	for point in uv:
		for x in [point.x, point.y]:
			value = (0x1000193 * (value ^ int(x * 65535. + .5))) & 0xffffffff
	return value


static func poses(arrays: Array, base: PackedByteArray) -> PackedByteArray:
	var bytes := FileAccess.get_file_as_bytes(FILE).decompress_dynamic(256 * 1024, FileAccess.COMPRESSION_GZIP)
	var data = JSON.parse_string(bytes.get_string_from_utf8())
	var head: Dictionary = data.get("m012_head", {}) if data is Dictionary else {}
	var rest: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var normals: PackedVector3Array = arrays[Mesh.ARRAY_NORMAL]
	var uv: PackedVector2Array = arrays[Mesh.ARRAY_TEX_UV]
	var count := rest.size()
	# 原网格和形态均为 12 字节坐标，接交错的四字节八面体法线和四字节切线。
	if count != head.get("count", 0) or base.size() != count * 20 or _signature(uv) != head.get("uvCRC", -1):
		push_error("主人眼部形态与头部网格不匹配")
		return PackedByteArray()
	var result := PackedByteArray()
	for name in CHANNELS:
		var shape: Array = head.shapes[name]
		var offsets := Marshalls.base64_to_raw(shape[2])
		var points := rest.duplicate()
		var directions := base.slice(count * 12)
		for k in range(0, offsets.size(), 8):
			var i := offsets.decode_u16(k)
			points[i] += _delta(offsets, k + 2, shape[0])
			var normal := (normals[i] + _delta(offsets, k + 5, shape[1])).normalized().octahedron_encode()
			directions.encode_u16(8 * i, roundi(normal.x * 65535.))
			directions.encode_u16(8 * i + 2, roundi(normal.y * 65535.))
		result.append_array(points.to_byte_array())
		result.append_array(directions)
	return result


static func _delta(packet: PackedByteArray, at: int, scale: float) -> Vector3:
	return Vector3(packet.decode_s8(at), packet.decode_s8(at + 1), packet.decode_s8(at + 2)) * scale


static func pose(part: MeshInstance3D, first: int, face, eyes, seconds: float, dead: bool):
	# 与其他演员共用眨眼节拍和镜头目标。闭眼时收住视线，倒地时三项都回到零。
	var lid := 0. if dead else 1. - maxf(eyes.closure, face._blink(.96 * seconds + .83))
	part.set_blend_shape_value(first, lid)
	part.set_blend_shape_value(first + 1, lid * clampf(eyes.gaze.x + .15, -.42, .42))
	part.set_blend_shape_value(first + 2, lid * clampf(eyes.gaze.y - .09, -.38, .38))
