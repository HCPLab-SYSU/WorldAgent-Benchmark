extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/block_sight/check.gd
## 常规对话逐帧验收。使用正式走位、表演和对话机位；转场、特写与动作专场另验。
const Timeline = preload("res://world/timeline.gd")
const Cast = preload("res://actors/cast.gd")
const Photography = preload("res://cinema/photography.gd")
const Beats = preload("res://cinema/blocking/beats.gd")
const SIZE := Vector2i(2560, 1440)
var parcel := preload("res://cinema/episodes/parcel.gd").new()
var search := preload("res://cinema/episodes/search_case.gd").new()
var reading := preload("res://cinema/episodes/reading.gd").new()
var stage := Photography.Operator.Level.new()
var film: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
var recording := Timeline.new()
var cast := Cast.new()
var photo := Photography.new()
var rig
var surfaces := {}
var geometry := []
var cameras := {}
var issues := {}
var crossed := {}
var streak := {}
var turned := {}
var samples := 0
var faces := 0
var voices := 0
var cuts := 0
var min_margin := 1.
var min_height := 1.
var last_scene := -1
var last_world := -1
var border := {}


func _initialize():
	call_deferred("_run")


func _check(ok: bool, label: String, index: int, id: String, f: int, value):
	if ok:
		return
	var tag := "%03d/%s/%s" % [index, id, label]
	if not issues.has(tag):
		issues[tag] = [f, value]


# 同一场内道具和门不动，摄影现场没有观察模式的路人。只缓存房间布景，演员单独逐帧采样。
func _scenery(index: int, scene: Dictionary, cut: Dictionary, view: Dictionary, seconds: float):
	view.inside = rig.room not in Photography.Views.EXTERIOR
	view.ambience = seconds
	view.daylight = Photography.Daylight.sample(scene, cut, index, seconds)
	stage.reveal(rig.lens, photo._world({"recording": recording}, scene, cut), view)
	geometry.clear()
	for m: MeshInstance3D in stage.find_children("*", "MeshInstance3D", true, false):
		if not m.is_visible_in_tree() or not m.mesh or stage.weather.is_ancestor_of(m):
			continue
		if m.mesh is QuadMesh or m.name == "WindowRecesses":
			continue
		if not surfaces.has(m.mesh):
			surfaces[m.mesh] = m.mesh.generate_triangle_mesh()
		if surfaces[m.mesh]:
			geometry.append([m.global_transform * m.get_aabb(), m.global_transform.affine_inverse(),
				surfaces[m.mesh], m.get_path()])


func _obstacle(eye: Vector3, point: Vector3) -> String:
	for shape in geometry:
		if shape[0].intersects_segment(eye, point) == null:
			continue
		if shape[2].intersect_segment(shape[1] * eye, shape[1] * point):
			return str(shape[3])
	return ""


func _poses(scene: Dictionary) -> Dictionary:
	var poses := {}
	for id in scene.actors:
		if not cast.nodes[id].visible:
			continue
		var attention = cast.attention[id]
		var sk: Skeleton3D = attention._sk
		var neck := sk.global_transform * sk.get_bone_global_pose(attention._neck)
		var spine := sk.global_transform * sk.get_bone_global_pose(attention._chest)
		var up := neck.basis.y.normalized()
		poses[id] = {
			"head": neck.origin + up * .143, "front": neck.basis.z.normalized(),
			"up": up, "neck": neck.origin, "chest": spine.origin
		}
	return poses


func _cover(poses: Dictionary, id: String, eye: Vector3, point: Vector3) -> String:
	# 头部球体、肩胸胶囊只检查视线前方，允许近处演员从听众面前短暂穿过。
	for other in poses:
		if other == id:
			continue
		var body: Dictionary = poses[other]
		var near := Geometry3D.get_closest_point_to_segment(body.head, eye, point)
		var pair := Geometry3D.get_closest_points_between_segments(eye, point, body.neck, body.chest)
		if near.distance_to(body.head) < .119 or pair[0].distance_to(pair[1]) < .172:
			return other
	return ""


# 同一场可能切换景别。同组机位复用精确的外参和焦距，借火回忆也要与原镜一致。
func _setup(index: int, scene_id: int) -> int:
	if index in [6, 8, 9, 37, 38, 39, 42]:
		return 106
	if index in [0, 21]:
		return 100 + index
	if index in [30, 31]:
		return 130
	if index >= 87 and index <= 93:
		return 187
	if index in [232, 234]:
		return 232
	if index in [236, 237]:
		return index
	return scene_id


func _perform(index: int, cut: Dictionary, f: int):
	var scene: Dictionary = film.scenes[cut.scene]
	var seconds: float = (cut.start + f) / 30.
	if index not in [8, 9, 28, 29, 30, 31, 32, 34, 35]:
		Photography.Opening.reset(cast)
	if not (index >= 226 and index <= 237 and index not in [233, 235]):
		search.conceal()
	var local: float = seconds - cut.start / 30.
	var duration: float = cut.duration / 30.
	photo._people(cast, scene, cut, index, seconds, local, duration, clampf(local / duration, 0., 1.))
	photo.carry.update(cast, scene, cut, seconds)
	parcel.present(rig, cast, scene, cut, index, seconds)
	reading.present(rig, cast, scene, cut, index, seconds)
	search.present(rig, cast, scene, cut, index, seconds)


# 走进或走出时只允许穿过边缘一次。仍检查在画内的脸是否受挡。
func _framed(index: int, id: String, f: int, at: Vector2) -> bool:
	if index == 0 and id == "detective":
		# 第 90 帧从琴键切回大厅，罗伊还在画外。第 104 帧经过左边缘，随后停在艾琳左侧。
		if f == 104:
			_check(absf(at.x) < .04, "罗伊未按时经过左边缘", index, id, f, at)
		elif f >= 125:
			_check(at.x > .20 and at.x < .48, "罗伊未在琴边左侧停下", index, id, f, at)
	if index == 0 and id == "pianist":
		_check(at.x > .5, "艾琳越过琴边视轴", index, id, f, at)
	var outside := (index == 21 and id != "pianist") or (index == 237 and id != "detective")
	if index in [28, 29, 30, 31, 32, 34, 35]:
		var family := id in ["host", "pianist"]
		outside = family == (index in [30, 31])
	if outside:
		_check(at.x < -.035 or at.x > 1.035, "近景闯入旁人", index, id, f, at)
		return false
	var entering := (index == 0 and id == "detective") or (index == 6 and id == "writer")
	var leaving := index in [86, 236] and id == "maid"
	if not entering and not leaving:
		return true
	var x := 1. - at.x if index == 0 else at.x
	var inside := x <= .95
	if f == (90 if index == 0 else 0):
		_check(x > 1.05 if entering else inside, "过画起点", index, id, f, at)
		border[index] = false
	if entering == inside:
		border[index] = true
	_check(not border[index] or entering == inside, "重复穿过画边", index, id, f, at)
	var deadline: int = {0:111, 6:32, 86:63, 236:79}[index]
	if f >= deadline:
		_check(inside if entering else at.x > 1., "出入画超时", index, id, f, at)
	return x <= 1.


func _sample(index: int, cut: Dictionary, f: int) -> bool:
	var scene: Dictionary = film.scenes[cut.scene]
	var seconds: float = (cut.start + f) / 30.
	_perform(index, cut, f)
	var view: Dictionary = rig.apply()
	var lens: Camera3D = rig.lens
	var eye := lens.global_position
	var number := _setup(index, int(cut.scene))
	var world := int(cut.get("world_time", scene.time))
	if last_scene != number or last_world != world:
		last_scene = number
		last_world = world
		_scenery(index, scene, cut, view, seconds)
	if index == 355:
		# 读信中间的封套插镜由 reading 检查四个纸角。这里同时排除前景演员挡住封套。
		var center: Vector3 = reading._packet.global_position
		_check(lens.is_position_in_frustum(center), "封套出画", index, "detective", f, lens.unproject_position(center) / Vector2(SIZE))
		_check(not _obstacle(eye, center) and not _cover(_poses(scene), "", eye, center),
			"封套被挡", index, "detective", f, center)
		samples += 1
		return false
	if not cameras.has(number):
		cameras[number] = [lens.global_transform, lens.fov]
	if index == 236:
		var previous: Array = cameras[number]
		_check(eye.distance_to(previous[0].origin) < .025 and absf(lens.fov - previous[1]) < .6,
			"验箱抬镜跳变", index, "", f, eye)
		cameras[number] = [lens.global_transform, lens.fov]
	else:
		_check(cameras[number] == [lens.global_transform, lens.fov], "机位跳动", index, "", f, eye)
	var poses := _poses(scene)
	if index == 0:
		_check(poses.keys() == ["detective", "pianist"], "琴边双人", index, "", f, poses.keys())
	if index == 86:
		_check(poses.has("maid") == (f < 91), "露西离场时机", index, "maid", f, poses.keys())
	elif index >= 87 and index <= 93:
		_check(not poses.has("maid"), "露西离场后重现", index, "maid", f, poses.keys())
	if scene.key == "letter":
		_check(poses.keys() == ["detective", "pianist", "writer"], "宣读名单", index, "", f, poses.keys())
	var speaking: bool = not cut.vo and cut.speaker != "" and f >= cut.lead and f < cut.lead + cut.length
	if speaking:
		voices += 1
		_check(poses.has(cut.speaker), "开口时未入场", index, cut.speaker, f, scene.place)
	var back := false
	for id in poses:
		var subject: Dictionary = poses[id]
		var point: Vector3 = subject.head
		var at := lens.unproject_position(point) / Vector2(SIZE)
		if not _framed(index, id, f, at):
			continue
		faces += 1
		var top := lens.unproject_position(point + subject.up * .165) / Vector2(SIZE)
		var bottom := lens.unproject_position(point - subject.up * .13) / Vector2(SIZE)
		var margin := minf(at.x, 1. - at.x)
		var crossing: bool = (index == 0 and id == "detective" and at.x < .05) or (
			((index == 6 and id == "writer") or (index in [86, 236] and id == "maid")) and at.x > .95)
		if not crossing:
			min_margin = minf(min_margin, margin)
		min_height = minf(min_height, bottom.y - top.y)
		# 俯身验箱时头朝下，以整张脸的投影范围检查，保留字幕区。
		var crouch: bool = id == "butler" and index in [232, 234, 236]
		var floor_y := .77 if crouch or index == 237 else .55
		_check(not lens.is_position_behind(point) and (crossing or margin >= .05) and top.y > .005 and bottom.y < floor_y,
			"头部出画或贴边", index, id, f, [at, top, bottom])
		_check(bottom.y - top.y > .05, "头部过小", index, id, f, bottom.y - top.y)
		var obstacle := _obstacle(eye, point)
		_check(not obstacle, "布景遮挡", index, id, f, obstacle)
		var cover := _cover(poses, id, eye, point)
		streak[id] = streak.get(id, 0) + 1 if cover else 0
		if cover:
			crossed[index] = crossed.get(index, 0) + 1
			_check(streak[id] <= 15, "听者被持续遮挡", index, id, f, cover)
		if not speaking or id != cut.speaker:
			continue
		_check(not cover, "说话人被挡", index, id, f, cover)
		back = subject.front.dot(point.direction_to(eye)) < -.5
		for offset in [-.085, .085]:
			var side: Vector3 = point + lens.global_basis.x * offset
			obstacle = _obstacle(eye, side)
			_check(not obstacle, "脸侧被布景挡住", index, id, f, obstacle)
	samples += 1
	return back


func _prepare():
	var viewport := SubViewport.new()
	viewport.size = SIZE
	root.add_child(viewport)
	viewport.add_child(cast)
	viewport.add_child(stage)
	for action in [parcel, search, reading]:
		viewport.add_child(action)
	stage.begin()
	for block in stage.record.assets:
		stage.install(block)
	await process_frame
	cast.cues(recording.events)
	for id in recording.order:
		cast.add_actor(id)
	rig = Photography.Operator.new(viewport, stage)
	photo.rig = rig
	photo.acting = Photography.Acting.new(cast)
	var last := {}
	for i in film.cuts.size():
		var cut: Dictionary = film.cuts[i]
		if last.get("scene") == cut.scene:
			photo._previous[i] = last
		if not cut.vo and cut.speaker != "":
			last = cut


func _run():
	await _prepare()
	for i in film.cuts.size():
		var cut: Dictionary = film.cuts[i]
		if (i != 0 and Photography.Episodes.part(i) != "") or i in Beats.FRAMES:
			continue
		if cut.shot not in ["talk", "enter", "hold"] or cut.action in ["strike", "shove", "flee"]:
			continue
		var start := samples
		streak.clear()
		var back := 0
		var before := voices
		for f in int(cut.duration):
			if i == 0 and not Photography.Opening._active(i, f / 30.):
				continue
			if not Photography.detail(i, f / 30.).is_empty():
				continue
			if _sample(i, cut, f):
				back += 1
		cuts += int(samples > start)
		# 入场时沿步道转身很常见。长时间背对镜头的台词单列，供导演决定是否要反打。
		if back > 0 and back > (voices - before) * .5:
			turned[i] = [cut.speaker, back, voices - before]
	print("EBONY_BLOCK_SIGHT cuts=", cuts, " frames=", samples, " heads=", faces, " voice_frames=", voices,
		" min_margin=", min_margin, " min_height=", min_height, " failures=", issues.size())
	print("听者交错帧数 ", crossed, " 发言过半背向镜头 ", turned)
	for key in issues.keys().slice(0, 24):
		print("FAIL ", key, " ", issues[key])
	photo.acting.reset()
	quit(int(not issues.is_empty() or voices == 0))
