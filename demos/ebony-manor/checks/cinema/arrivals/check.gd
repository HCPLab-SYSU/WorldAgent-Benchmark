extends "../beats/check.gd"
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/arrivals/check.gd
## 从正片反查所有入场时刻。复用单人镜头和全景的逐帧脸部、遮挡、布景检查。
const Arrivals = preload("res://cinema/blocking/arrivals.gd")
var lead_ins := 0


func _lead_in(index: int, entry: Dictionary, mark: Vector3) -> Array:
	var cut: Dictionary = film.cuts[index]
	var id: String = entry.speaker
	if cut.scene != entry.scene or cut.shot.begins_with("view:") or cut.shot.begins_with("prop:"):
		return []
	lead_ins += 1
	var lens: Camera3D = rig.lens
	for f in int(cut.duration):
		if Beats.FRAMES.has(index):
			_measure(index, cut, f, Beats.FRAMES[index])
		else:
			_sample(index, cut, f)
		_check(not cast.nodes[id].visible, "提前出场", index, id, f, cut.start)
		# 即使人在该处，半径三十厘米的头肩范围也应在前镜视锥之外。
		var outside := false
		for plane in lens.get_frustum():
			if plane.distance_to(mark + Vector3.UP * 1.45) > .30:
				outside = true
				break
		_check(outside, "候场点入画", index, id, f, mark)
	return [lens.global_transform, lens.fov]


func _entry(index: int, cut: Dictionary):
	var scene: Dictionary = film.scenes[cut.scene]
	var id: String = cut.speaker
	var slot: int = scene.actors.find(id)
	var setup: Dictionary = Photography.Sets.SETS[scene.place]
	var mark: Vector3 = setup.marks[slot]
	var end: Vector3 = setup.slots[slot]
	if cut.id == "01_044":
		# 琴旁由北侧入画，和稍后问记忆时共用落点。
		mark = Vector3(-.89, 0., 1.89)
		end = Photography.Opening.PIANO[slot]
	var before := _lead_in(index - 1, cut, mark)
	_check(cut.start == scene.arrivals[id], "到场与入镜时间不符", index, id, 0, scene.arrivals)
	last_scene = -1
	streak.clear()
	var previous := mark
	var walked := 0.
	for f in int(cut.duration):
		_sample(index, cut, f)
		var actor: Node3D = cast.nodes[id]
		_check(actor.visible, "入场者缺席", index, id, f, actor.position)
		if f == 0:
			_check(actor.position.is_equal_approx(mark), "起步点错误", index, id, f, actor.position)
			if not before.is_empty():
				_check(rig.lens.fov > before[1] * 1.1 or rig.lens.global_position.distance_to(before[0].origin) > .5,
					"入场前后未换机位", index, id, f, before)
		_check(actor.position.distance_to(previous) < .08, "步道不连续", index, id, f, actor.position)
		walked += actor.position.distance_to(previous)
		previous = actor.position
	_check(absf(walked - mark.distance_to(end)) < .01, "入场绕行或倒退", index, id, cut.duration, walked)
	_check(previous.is_equal_approx(end), "未到交谈点", index, id, cut.duration, previous)


func _run():
	await _prepare()
	for index in Arrivals.FRAMES:
		_check(Beats.FRAMES.get(index) == Arrivals.FRAMES[index], "没有接入正片", index, "", 0, null)
	for index in film.cuts.size():
		var cut: Dictionary = film.cuts[index]
		if cut.shot == "enter":
			_entry(index, cut)
			cuts += 1
	for key in details:
		var stat: Dictionary = details[key]
		if stat.frames == 0 or stat.back > stat.frames * .5:
			issues[key + "/面向"] = [stat.back, stat.frames, stat.low, stat.high]
	for key in issues:
		print("FAIL ", key, " ", issues[key])
	print("EBONY_ARRIVALS entries=", cuts, " lead_ins=", lead_ins, " frames=", samples,
		" heads=", faces, " voice_frames=", voices, " failures=", issues.size())
	photo.acting.reset()
	quit(int(not issues.is_empty() or cuts != 14 or lead_ins != 5))
