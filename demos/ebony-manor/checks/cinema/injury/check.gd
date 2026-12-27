extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/injury/check.gd
const Cast = preload("res://actors/cast.gd")
const Photography = preload("res://cinema/photography.gd")
var cast := Cast.new()
var photo := Photography.new()
var search := preload("res://cinema/episodes/search_case.gd").new()
var film: Dictionary
var sk: Skeleton3D
var issues := {}
var samples := 0
var edge := 0.


func _initialize():
	_run.call_deferred()


func _check(ok: bool, reason: String):
	if not ok:
		issues[reason] = true


func _sample(i: int, frame: float) -> Array:
	var cut: Dictionary = film.cuts[i]
	photo._people(cast, film.scenes[cut.scene], cut, i, (cut.start + frame) / 30.,
		frame / 30., cut.duration / 30., frame / cut.duration)
	var seconds: float = (cut.start + frame) / 30.
	photo.carry.update(cast, film.scenes[cut.scene], cut, seconds)
	search.present(photo.rig, cast, film.scenes[cut.scene], cut, i, seconds)
	var result := []
	for bone in sk.get_bone_count():
		result.append(sk.get_bone_global_pose(bone))
	var eyes = cast.attention.detective
	result.append_array([eyes.gaze, eyes.closure, eyes.strength])
	samples += 1
	return result


func _run():
	film = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	root.add_child(cast)
	root.add_child(search)
	for id in ["detective", "butler", "maid", "doctor"]:
		cast.add_actor(id)
	sk = cast.gait._sk
	photo.rig = Photography.Operator.new(root, null)
	photo.acting = Photography.Acting.new(cast)
	var indices := {}
	var last := {}
	for i in film.cuts.size():
		var cut: Dictionary = film.cuts[i]
		indices[cut.id] = i
		if last.get("scene") == cut.scene:
			photo._previous[i] = last
		if not cut.vo and cut.speaker != "":
			last = cut
	_check(film.scenes[19].key == "watch" and film.scenes[19].actors == ["detective", "hunter", "pianist"], "卧室消息应在大厅复述")
	var report: Dictionary = film.cuts[indices["05_037"]]
	var request: Dictionary = film.cuts[indices["05_036"]]
	_check(request.speaker == "pianist" and "我让露西去" in request.text and report.speaker == "pianist"
		and "露西跑回来" in report.text and "费恩死了" in report.text, "应由艾琳转述露西在卧室的发现")
	for line in ["05_039", "05_040", "05_042"]:
		_check(film.cuts[indices[line]].speaker == "pianist", "哈特不应替露西描述卧室 " + line)
	_check(film.cuts[indices["05_033"]].speaker == "hunter" and "喘" in film.cuts[indices["05_033"]].text, "哈特只应说明大厅见闻")
	var head: int = cast.gait._head
	var pelvis: int = cast.gait._pelvis
	var first := _sample(indices["05_020"], 0.)
	var before := _sample(indices["05_018"], 12.)
	_check(before[head].origin.y - first[head].origin.y > .17, "呼喊前未明显俯身")
	_check(first[-2] > .8, "呼喊前未合眼")
	var previous := []
	var min_drop := INF
	var breath := 0.
	var nod := {}
	var martin = cast.drivers.butler
	for i in range(indices["05_020"], indices["05_030"] + 1):
		var row: Dictionary = film.cuts[i]
		var id: String = row.cue
		_check(row.speaker != "detective", "罗伊伤后不应有对白")
		if i in [233, 234, 235, 236]:
			_check(row.speaker == "" and row.voice == "" and row.text == "" and row.length == 0, "搜箱应无声 " + id)
		if i in [233, 235]:
			search.conceal()
			_check(Photography.detail(i, 0.) == "lining", "内衬特写未接管")
			continue
		var length := int(film.cuts[i].duration)
		for f in range(length + 1):
			var pose := _sample(i, f)
			_check(search.visible and not search._box.get_node("Shellac").is_visible_in_tree(), "实景箱未打开或露出夹层")
			if i == 236 and f in [76, 87, 105]:
				nod[f] = martin._sk.get_bone_pose_rotation(martin._head)
			if i == 237:
				var face = cast.faces.detective
				breath = maxf(breath, 1. - face._mix[6] / face._closed)
			var drop: float = before[pelvis].origin.y - pose[pelvis].origin.y
			min_drop = minf(min_drop, drop)
			if id in ["05_020", "05_021", "05_022"]:
				_check(drop > .082, id + " 过早站直")
			if id == "05_020" and f == length:
				_check(pose[-2] < .2 and first[head].basis.z.y + .24 < pose[head].basis.z.y, "未睁眼抬头")
			if i == 236 and f == length:
				_check(drop < .05, "抬头时还未恢复")
			for leg in [cast.gait._left, cast.gait._right]:
				var shoe: Vector3 = pose[leg._shoe].origin
				_check(absf(shoe.y - leg._ankle0.y) < .006, id + " 鞋离地")
			if f == 0 and not previous.is_empty() and i not in [234, 236]:
				for j in sk.get_bone_count():
					edge = maxf(edge, pose[j].origin.distance_to(previous[j].origin))
					edge = maxf(edge, pose[j].basis.z.distance_to(previous[j].basis.z))
			if f > 0:
				_check(absf(pose[pelvis].origin.y - previous[pelvis].origin.y) < .006, id + " 重心突跳")
				_check(pose[head].basis.z.angle_to(previous[head].basis.z) < .15, id + " 头部突跳")
			previous = pose
		var expected := _sample(i, .46 * length)
		_check(before == _sample(indices["05_018"], 12.), id + " 污染未遇袭场次")
		_check(expected == _sample(i, .46 * length), id + " 跳时不一致")
	_check(nod.size() == 3 and nod[76].angle_to(nod[87]) > .2 and nod[87].angle_to(nod[105]) > .2, "马丁摸到唱片后未点头")
	_check(breath > .4 and film.cuts[237].speaker == "maid", "露西问话时罗伊应张口却无声")
	_check(edge < .001, "换句突跳")
	_check(min_drop > .02, "恢复过早")
	print("伤后表演 %d 次采样，跨句最大差 %.6f，起始头部降低 %.3f 米，问题 " % [
		samples, edge, (before[head].origin.y - first[head].origin.y) * cast.gait.MODEL_SCALE], issues.keys())
	search.conceal()
	search.free()
	photo.carry.reset()
	photo.acting.reset()
	cast.free()
	quit(int(not issues.is_empty()))
