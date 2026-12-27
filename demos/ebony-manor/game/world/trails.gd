extends RefCounted
## 路段以公开移动记录为准。仅在已走过的时间区间采样画面坐标，
## 避免把场景中的站位调整或会客室试走也算作一段案件行程。
const STEP := 120.0


static func _point(pose: Dictionary) -> Vector2:
	return Vector2(pose.x, pose.z)


static func _at(recording, role: String, t: float) -> Vector2:
	return _point(recording.at(t).poses[role])


static func read(recording, role: String, seconds: float) -> Dictionary:
	var frame: Dictionary = recording.at(seconds)
	var now: float = frame.time
	var pose: Dictionary = frame.poses[role]
	var segments: Array[Dictionary] = []
	for row in recording.tracks[role]:
		var start: float = row[0]
		if start > now:
			break
		var end := minf(row[1], now)
		var path := PackedVector2Array()
		var t := start
		while t < end:
			path.append(_at(recording, role, t))
			t += STEP
		path.append(_point(pose) if end == now else _at(recording, role, end))
		segments.append({"start": start, "end": end, "complete": end == row[1], "path": path})
	return {
		"role": role, "time": now, "origin": _at(recording, role, 0.0),
		"point": _point(pose), "status": pose.status, "segments": segments
	}
