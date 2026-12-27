extends "../block_sight/check.gd"
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/beats/check.gd
## 每帧量取实际表演后的头部投影、脸朝向、前景人物与布景。双人和远景逐人检查。
const GROUP := ["wide", "high", "pair"]
var details := {}


func _measure(index: int, cut: Dictionary, f: int, beat: Array):
	var scene: Dictionary = film.scenes[cut.scene]
	var seconds: float = (cut.start + f) / 30.
	_perform(index, cut, f)
	var view: Dictionary = rig.apply()
	var lens: Camera3D = rig.lens
	var eye := lens.global_position
	if f == 0:
		_scenery(index, scene, cut, view, seconds)
	samples += 1
	if beat[0] == "hands":
		return
	var poses := _poses(scene)
	var ids := [scene.actors[beat[1]]]
	if scene.key == "letter":
		_check(poses.keys() == ["detective", "pianist", "writer"], "宣读名单", index, "", f, poses.keys())
	if index == 91:
		_check(not poses.has("maid"), "露西离场后重现", index, "maid", f, poses.keys())
	if beat[0] in ["wide", "high"]:
		ids = scene.actors
	elif beat[0] == "pair":
		ids.append(scene.actors[beat[2]])
	for id in ids:
		var key := "%03d/%s/%s" % [index, beat[0], id]
		if not poses.has(id):
			_check(false, "未入场", index, id, f, scene.place)
			continue
		faces += 1
		var pose: Dictionary = poses[id]
		var head: Vector3 = pose.head
		var at := lens.unproject_position(head) / Vector2(SIZE)
		var crown := lens.unproject_position(head + pose.up * .165) / Vector2(SIZE)
		var chin := lens.unproject_position(head - pose.up * .13) / Vector2(SIZE)
		var facing: float = pose.front.dot(head.direction_to(eye))
		var cover := _cover(poses, id, eye, head)
		var obstacle := _obstacle(eye, head)
		var margin := minf(at.x, 1. - at.x)
		min_margin = minf(min_margin, margin)
		min_height = minf(min_height, chin.y - crown.y)
		_check(not lens.is_position_behind(head) and margin >= .05 and crown.y > .005 and chin.y < .77,
			"头部出画或贴边", index, id, f, [at, crown, chin])
		if beat[0] in ["wide", "high"]:
			# 群像远景要看清全身和脚下的走位，头部尺寸只记录。双人半身镜仍检查脸部尺寸。
			var foot := lens.unproject_position(cast.nodes[id].global_position) / Vector2(SIZE)
			_check(foot.x > .01 and foot.x < .99 and foot.y < .99, "群像脚下出画", index, id, f, foot)
		else:
			_check(chin.y - crown.y >= .05, "头部过小", index, id, f, chin.y - crown.y)
		_check(not cover, "人物遮挡", index, id, f, cover)
		_check(not obstacle, "布景遮挡", index, id, f, obstacle)
		for offset in [-.085, .085]:
			var side: Vector3 = head + lens.global_basis.x * offset
			obstacle = _obstacle(eye, side)
			_check(not obstacle, "脸侧遮挡", index, id, f, obstacle)

		# 说话人取发声期间，沉默和反应镜头取整段。将短暂回头与整句背向分开。
		if not details.has(key):
			details[key] = {"frames":0, "back":0, "low":1., "high":-1., "group":beat[0] in GROUP}
		var stat: Dictionary = details[key]
		if id == cut.speaker and not cut.vo and cut.length > 0:
			if f < cut.lead or f >= cut.lead + cut.length:
				continue
			voices += 1
		stat.frames += 1
		stat.low = minf(stat.low, facing)
		stat.high = maxf(stat.high, facing)
		stat.back += int(facing < 0.)


func _run():
	await _prepare()
	for i in film.cuts.size():
		var cut: Dictionary = film.cuts[i]
		if i not in Beats.FRAMES:
			continue
		cuts += 1
		for f in int(cut.duration):
			_measure(i, cut, f, Beats.FRAMES[i])
	for key in details:
		var stat: Dictionary = details[key]
		# 群像允许侧背对摄影机。单人特写至少一半时间应能看到正面或侧脸。
		var failed: bool = stat.frames == 0 or (not stat.group and stat.back > stat.frames * .5)
		if failed:
			issues[key + "/面向"] = [stat.back, stat.frames, stat.low, stat.high]
		if failed or "--detail" in OS.get_cmdline_user_args():
			print("%s 背向 %d/%d 朝向 %.2f～%.2f" % [key, stat.back, stat.frames, stat.low, stat.high])
	for key in issues:
		print("FAIL ", key, " ", issues[key])
	print("EBONY_BEATS cuts=", cuts, " frames=", samples, " heads=", faces, " voice_frames=", voices,
		" min_margin=", min_margin, " min_height=", min_height, " failures=", issues.size())
	photo.acting.reset()
	quit(int(not issues.is_empty() or cuts != Beats.FRAMES.size() or faces == 0))
