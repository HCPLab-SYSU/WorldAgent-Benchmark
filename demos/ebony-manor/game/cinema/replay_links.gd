extends RefCounted
## 世界时钟从案发后开始，正片按叙事顺序剪辑。两者只在这里对应。
const SCENES := [
	["study", "testimony", 0.],
	["hall", "attack", 80.],
	["merchant", "room", 89.],
	["gate", "escape", 152.],
]


static func interval(data: Dictionary, which: int) -> Vector2:
	if which < 0 or which >= SCENES.size():
		return Vector2.ZERO
	var target: Array = SCENES[which]
	var fps := float(data.get("fps", 0.))
	var scenes: Array = data.get("scenes", [])
	var cuts: Array = data.get("cuts", [])
	var first := -1
	var last := -1
	for i in scenes.size():
		var scene: Dictionary = scenes[i]
		if scene.place != target[0] or scene.get("key", "") != target[1]:
			continue
		# 只取这场的连续演出段。下一场前可有独立空镜，例如越门之后回望门灯。
		for n in range(int(scene.index), cuts.size()):
			var cut: Dictionary = cuts[n]
			if cut.scene != i:
				break
			if first < 0:
				first = int(cut.start)
			elif last != int(cut.start):
				return Vector2.ZERO
			last = int(cut.start + cut.duration)
		break
	if first < 0 or last <= first or fps <= 0.:
		return Vector2.ZERO
	# Vector2 以单精度保存。向场内收 0.1 毫秒，避免取整误入前后场的镜头。
	return Vector2(first / fps + .0001, last / fps - .0001)


static func nearest(world_seconds: float) -> int:
	var best := 0
	for i in range(1, SCENES.size()):
		if absf(world_seconds - SCENES[i][2] * 3600.) < absf(world_seconds - SCENES[best][2] * 3600.):
			best = i
	return best
