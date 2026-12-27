extends SceneTree
## 在同一个空白测试目录下分别设 APPDATA 为 User、LOCALAPPDATA 为 Local。
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/lifetime/check.gd
## 每轮走完整入口、拖动实际进度条、逐句推进、退出、恢复观察和四次局部重演。
const Lang = preload("res://locale/language.gd")
const ROUNDS := 8
const FPS := 30.
# 每轮都经过这些切换；轮换退出时的最后一个镜头，让尚未正常退场的资源直接参与清理。
const ROUTE := [3, 7, 10, 14, 15, 21, 24, 25, 27, 28, 36, 40, 72, 77, 81, 94, 95, 96, 98, 111, 112,
	114, 120, 121, 143, 150, 151, 154, 155, 166, 184, 193, 213, 223, 224, 225, 226, 232, 233,
	234, 235, 236, 237, 244, 245, 246, 254, 256, 263, 265, 267, 319, 355, 378, 389, 392, 396,
	408, 409, 410, 411, 412, 413, 415, 416]
const DETAILS := {
	"matches":[7, 14, 40], "spill":[36], "wrapper":[111, 112], "lining":[224, 233, 235, 389],
	"paper":[193], "sleeve":[77, 81], "register":[114, 120], "byline":[412, 415]
}
const ENGINE := [94, 95, 143, 150, 151, 154, 155]
const Banquet = preload("res://cinema/episodes/dinner/banquet.gd")
const LEAVE := [319, 378, 410, 225, 355, 213, 193, 392, 120]
const REPLAYS := [378, 388, 392, 410]
const REPLAY_START := [372, 387, 391, 408]
const REPLAY_END := [386, 390, 398, 410]
var game
var film
var camera
var world: Dictionary
var observer: Dictionary
var meshes := {}
var dining: MeshInstance3D
var original_table: Mesh
var clocks := {}
var samples := {}
var bones := {}
var buses := []
var baseline := {}
var issues := {}
var cycle := 0
var route := []
var presses := 0
var reopened := 0


func _initialize():
	call_deferred("_run")


func _isolated() -> bool:
	var user := OS.get_user_data_dir().replace("\\", "/").to_lower()
	var app := OS.get_environment("APPDATA").replace("\\", "/").to_lower()
	var local := OS.get_environment("LOCALAPPDATA").replace("\\", "/").to_lower()
	return DisplayServer.get_name() == "headless" and AudioServer.get_driver_name() == "Dummy" \
		and app.ends_with("/user") and local == app.get_base_dir() + "/local" \
		and user.begins_with(app + "/") and not FileAccess.file_exists("user://reading.bin") \
		and not FileAccess.file_exists("user://screening-v1.cfg")


func _check(ok: bool, why: String):
	if ok or issues.has(why):
		return
	issues[why] = cycle
	if issues.size() <= 16:
		printerr("FAIL round %d " % cycle, why)


func _audio() -> Array:
	var result := []
	for i in AudioServer.bus_count:
		result.append(AudioServer.get_bus_name(i))
	return result


func _check_mix_buses():
	# 数量正常也可能留下未命名的总线。核对放映机实际持有的两条线路。
	var owned: Array = film.mix._buses
	_check(owned.size() == 2, "放映总线记录不完整")
	if owned.size() != 2:
		return
	var mix := AudioServer.get_bus_index(owned[0])
	var disc := AudioServer.get_bus_index(owned[1])
	var valid := mix == buses.size() and disc == mix + 1 and AudioServer.bus_count == disc + 1
	_check(valid, "放映总线名称或顺序异常")
	if not valid:
		return
	_check(AudioServer.get_bus_send(disc) == owned[0], "唱片未送入放映总线")
	_check(AudioServer.get_bus_effect_count(mix) == 1 and AudioServer.get_bus_effect(mix, 0) is AudioEffectHardLimiter,
		"放映限幅器未恢复")
	_check(AudioServer.get_bus_effect_count(disc) == 3 and AudioServer.get_bus_effect(disc, 0) is AudioEffectHighPassFilter
		and AudioServer.get_bus_effect(disc, 1) is AudioEffectLowPassFilter and AudioServer.get_bus_effect(disc, 2) is AudioEffectLowPassFilter,
		"唱片或门板滤波器未恢复")


func _run():
	if not _isolated():
		printerr("请使用 --headless --audio-driver Dummy 和空白测试目录下的 User、Local 用户目录。")
		quit(2)
		return
	var initial_buses := _audio()
	var initial_nodes := get_node_count()
	var initial_orphans := Performance.get_monitor(Performance.OBJECT_ORPHAN_NODE_COUNT)
	game = load("res://main/game.tscn").instantiate()
	root.add_child(game)
	for tick in 1200:
		if game.screen != "loading":
			break
		await process_frame
	if game.screen != "menu":
		printerr("加载主菜单失败")
		quit(1)
		return
	# 仅由测试推进游戏时间。让 Godot 照常处理 UI、音频回收及延迟释放。
	game.set_process(false)
	film = game.feature
	camera = game.rig.lens
	game.act("observe")
	game.act("room/all")
	game.seek(7200.)
	game._process(0.)
	buses = _audio()
	world = game.state.duplicate(true)
	observer = game.viewpoint().duplicate(true)
	_reference()
	# 原演出段号保持不变。把四十段独立空镜也并入进度条的往返路线。
	for i in ROUTE:
		route.append([i, film.data.cuts[i]])
	for space in film.data.spaces:
		route.append([-1, space])
	route.sort_custom(func(a, b): return a[1].start < b[1].start)
	_check(route.size() == ROUTE.size() + 40 and film.data.frames == 59181, "放映长度或独立空镜数")
	for n in ROUNDS + 1:
		cycle = n
		await _round()
		for tick in 3:
			await process_frame
		var actual := _counts()
		if n == 0:
			baseline = actual
			print("LIFETIME_WARM ", baseline)
		else:
			for field in baseline:
				_check(baseline[field] == actual[field], "%s 预热 %s 本轮 %s" % [field, baseline[field], actual[field]])
	_check(reopened == (ROUNDS + 1) * 5, "返回观察次数")
	_check(presses == (ROUNDS + 1) * route.size() * 2, "连续拖动覆盖不全")
	meshes.clear()
	game.queue_free()
	for tick in 4:
		await process_frame
	_check(_audio() == initial_buses, "释放主场景后总线未复位")
	_check(get_node_count() == initial_nodes, "主场景卸载后仍有挂载节点")
	_check(Performance.get_monitor(Performance.OBJECT_ORPHAN_NODE_COUNT) == initial_orphans, "主场景卸载遗留孤立节点")
	print("EBONY_LIFETIME ", "PASS" if issues.is_empty() else "FAIL", " ", {
		"rounds": cycle, "warmup": 1, "drag_samples": presses, "returns": reopened, "failures": issues.size()
	})
	quit(int(not issues.is_empty()))


func _reference():
	dining = Banquet.furniture(game.stage)
	original_table = dining.mesh
	for model in game.stage.find_children("*chimneypiece", "MeshInstance3D", true, false):
		clocks[model] = [model.mesh, model.get_child_count()]
	_check(clocks.size() == 2, "缺少壁炉钟原件")
	# 全馆剖面在同一观察时刻可同时取到十三人的状态。保存原网格引用和局部骨骼姿势。
	for id in game.cast.nodes:
		var actor: Node3D = game.cast.nodes[id]
		_check(actor.is_visible_in_tree(), "剖面缺少 " + id)
		for part in actor.find_children("*", "MeshInstance3D", true, false):
			if part.mesh:
				meshes[part] = part.mesh
		var sk: Skeleton3D = game.cast.attention[id]._sk
		var pose := []
		for bone in sk.get_bone_count():
			pose.append(sk.get_bone_pose(bone))
		bones[id] = [actor.transform, actor.get_child(0).transform, pose]


func _returned():
	_check(game.screen == "watch" and camera.current and not film.picture.rig.lens.current, "未归还观察镜头")
	game._process(0.)
	_check(game.viewpoint() == observer and game.state == world, "观察时刻、镜头或案件发生变化")
	for id in bones:
		var actor: Node3D = game.cast.nodes[id]
		var rest: Array = bones[id]
		_check(actor.is_visible_in_tree() and actor.transform.is_equal_approx(rest[0]) \
			and actor.get_child(0).transform.is_equal_approx(rest[1]), "观察站位未恢复 " + id)
		var sk: Skeleton3D = game.cast.attention[id]._sk
		for b in sk.get_bone_count():
			if not sk.get_bone_pose(b).is_equal_approx(rest[2][b]):
				_check(false, "骨骼未恢复 %s/%s" % [id, sk.get_bone_name(b)])
	reopened += 1


func _clean():
	var pic = film.picture
	var e = pic.episodes
	_check(not film.playing and film.excerpt == Vector2.ZERO, "放映未退出")
	_check(game.stage.visible and not pic.table.visible and pic.table._active == "", "未收起摄影台")
	_check(e.current == "" and not is_finite(e.visitor._start), "专场时钟残留")
	_check(e.mantel._clocks.is_empty() and not is_finite(e.mantel._last), "壁炉钟绑定残留")
	for model in clocks:
		_check(model.mesh == clocks[model][0] and model.get_child_count() == clocks[model][1], "壁炉钟原件未归还")
	_props(-1)
	for item in [e.reading, e.discovery, e.blackout, e.trail, e.chase, e.piano, e.letter, e.parcel, e.search_case, e.overcoat, e.handover] + pic.inserts.values():
		_check(not item.visible, "专场残留 " + item.get_script().resource_path)
	_check(not e.retirement._packet.visible and not is_instance_valid(pic.hand_props._weight), "唱片封套或镇纸残留")
	_check(e.piano._keyboard.concert.visible == e.piano._keyboard._prior, "钢琴原件未复位")
	_check(pic.light._flags.is_empty() and pic.carry._costumes.is_empty(), "灯光层或服装缓存未清空")
	for lamp in pic.light._pool:
		_check(not lamp.visible, "专场补光残留")
	for part in meshes:
		if not is_instance_valid(part):
			_check(false, "原演员网格节点丢失")
		else:
			_check(part.mesh == meshes[part], "衣物或头部网格未还原 " + str(part.name))
	_check(game.cast.nodes.butler.find_child("Tray_Nickel", true, false).visible, "茶盘未复位")
	var mix = film.mix
	_check(_audio() == buses and mix._buses.is_empty(), "放映总线未回收")
	_check(mix.get_child_count() == 0 and mix._pending.is_empty() and mix._prop_tracks.is_empty(), "播放器或音效残留")
	_check(mix._library._beds.is_empty() and mix._library._lines.is_empty(), "放映音频缓存残留")


func _counts() -> Dictionary:
	var pic = film.picture
	return {
		"resources": int(Performance.get_monitor(Performance.OBJECT_RESOURCE_COUNT)),
		"nodes": get_node_count(), "orphans": int(Performance.get_monitor(Performance.OBJECT_ORPHAN_NODE_COUNT)),
		"film_nodes": film.find_children("*", "", true, false).size(),
		"buses": AudioServer.bus_count, "scenes": pic._scenes.size(), "props": pic.table._set.size(),
		"faces": film.titles.dialogue.portraits.size(), "poses": pic.acting._gestures.size(),
		"mouths": pic.acting._mouths.size(), "falls": pic.acting._falls.size(),
		"lights": pic.light._pool.size(), "prints": pic.episodes.chase.tracks.contacts.size()
	}


func _key(code: Key):
	var event := InputEventKey.new()
	event.keycode = code
	event.pressed = true
	game._input(event)


func _mouse(at: Vector2, pressed: bool):
	var click := InputEventMouseButton.new()
	click.position = at
	click.button_index = MOUSE_BUTTON_LEFT
	click.pressed = pressed
	game._input(click)


func _drag():
	var move := InputEventMouseMotion.new()
	move.position = Vector2(50, 50)
	game._input(move)
	game.panel.queue_redraw()
	await process_frame
	await process_frame
	var bar: Rect2 = film.titles.track
	_check(bar.has_area() and game.panel.action_at(bar.get_center()) == "story/timeline", "时间轴没有命中")
	_mouse(bar.get_center(), true)
	_check(film._drag and not film.playing, "未进入拖动状态")
	var destinations := route.duplicate()
	destinations.reverse()
	for stop in route + destinations:
		var i: int = stop[0]
		var c: Dictionary = stop[1]
		var pos: float = (c.start + c.duration * .5) / film.data.frames
		move.position = Vector2(bar.position.x + pos * bar.size.x, bar.get_center().y)
		game._input(move)
		_check(film.index == i and film.cut == c and not film.playing, "拖动时未暂停或跳段 " + c.cue)
		if i == -1:
			_check(not game.cast.visible and not film.picture.table.visible and film.picture.episodes.current == "",
				"空镜仍有演员、物证或专场 " + c.space)
			_check(game.stage.lights.outdoor_storm == (c.space != "release"), "风雪未还原 " + c.space)
		_active(i)
		presses += 1
	_mouse(move.position, false)
	_check(not film._drag and film.playing, "松手后未续播")


func _active(index: int):
	var pic = film.picture
	var e = pic.episodes
	_props(index, film.cut.get("space", "") == "seat")
	# 先确认专场和换装确实触发，再检查下一段、恢复观察时是否已经归还。
	for id in ["hunter", "maid", "butler", "writer"]:
		var suit: MeshInstance3D = game.cast.nodes[id].find_child("Tailoring", true, false)
		if id == "hunter":
			_check(suit.mesh == meshes[suit], "哈特留在门内，猎装不应切换")
		elif id == "writer":
			_check((suit.mesh != meshes[suit]) == (index == 378), "镇纸手套切换")
		elif (id == "maid" and index == 225) or (id == "butler" and index in [98, 232, 234, 236, 254]):
			_check(suit.mesh != meshes[suit], "空手服装未应用 " + id)
	for key in pic.inserts:
		_check(pic.inserts[key].visible == (index in DETAILS.get(key, [])), "特写切换 %s/%d" % [key, index])
	_check(e.parcel.visible == (index in [96, 98]), "空套交接串场")
	_check(e.overcoat.visible == (index in [254, 256]), "湿衣串场")
	_check(e.handover.visible == (index in [411, 413, 416]), "递稿串场")
	_check(e.search_case.visible == (index in [226, 232, 234, 236, 237]), "搜箱串场")
	if index in [224, 233, 235, 389]:
		var angle: float = pic.inserts.lining._lining.rotation.x
		_check(angle < -1. if index == 235 else is_zero_approx(angle), "只有马丁揭开内衬")
	if index in [408, 409, 410, 245, 355]:
		var expected := ["merchant"] if index == 245 else ["writer"]
		if index == 355:
			expected = ["detective", "pianist", "writer"]
		elif index == 410:
			expected = []
		for role in game.cast.nodes:
			_check(game.cast.nodes[role].is_visible_in_tree() == (role in expected), "实景人物 %d/%s" % [index, role])
	_check(e.piano.visible == (index == 319) and e.chase.visible == (index in [408, 409, 410]), "琴键或雪印串场")
	_check(e.letter.visible == (index in [24, 25, 184]) and e.reading.visible == (index == 355), "邀请函或封套串场")
	_check(e.discovery.visible == (index in [15, 245]) and e.trail.visible == (index in [263, 265, 267]), "发现现场或雪道串场")
	_check(is_finite(e.visitor._start) == (index == 392), "后廊叫门时钟未复位")


func _props(index: int, seat := false):
	var e = film.picture.episodes
	var motor = e.dynamo
	# 空桌之后接同一桌的对话镜头，主人起身时桌首的椅子已拉开。
	_check(e.dinner.visible == (index == 27) and (dining.mesh != original_table) == (seat or index in [27, 28]), "十三席切换 %d" % index)
	if seat or index in [27, 28]:
		_check((dining.mesh == e.dinner._long) == (index == 27), "桌首椅子未按出场移位")
	_check(motor.visible == (index in ENGINE) and motor._belt.is_visible_in_tree() == (index in ENGINE), "皮带切换 %d" % index)
	if index not in ENGINE:
		_check(not motor._wheel and not motor._bounce.is_visible_in_tree(), "飞轮或检修灯残留")
		if motor._shade:
			_check(motor._shade.transform == motor._fixture and motor._shade.material_override == motor._original, "灯罩未归还")
	if index not in [27, 28] and index not in ENGINE:
		return
	var camera3d: Camera3D = film.picture.rig.lens
	var state := [camera3d.fov]
	_check(e.mantel._clocks.size() == 2, "壁炉钟未重新挂载")
	for clock in e.mantel._clocks:
		state.append_array([clock.minute.transform, clock.hour.transform])
	if index in ENGINE:
		_check(motor._shade != null, "检修灯未挂载")
		if motor._shade:
			state.append_array([game.stage.sections.generator._wheel.view.transform, motor._shade.transform,
				motor._bounce.light_energy, motor._bounce.visible, motor._belt.multimesh.get_instance_transform(6)])
	var key := Vector2i(index, floori(film.seconds * FPS + .00001))
	if samples.has(key):
		_check(camera3d.transform.is_equal_approx(samples[key][0]), "重看同帧机位不同 %s" % key)
		_check(samples[key][1] == state, "重看同帧视角、指针或机组状态不同 %s" % key)
	else:
		samples[key] = [camera3d.transform, state]


func _continue_prop():
	# 在长桌或仍在转动的飞轮上退出，原位置续看。观察归来另由 _returned 核对。
	var index: int = [27, 28, 150, 151][cycle % 4]
	var at: float = (film.data.cuts[index].start + 30.) / FPS
	film.seek(at)
	_props(index)
	var motor = film.picture.episodes.dynamo
	var wheel = motor._wheel
	var rest: Transform3D = motor._rest
	_check((wheel != null) == (index in ENGINE), "飞轮未接管")
	_key(KEY_ESCAPE)
	_clean()
	if wheel:
		_check(wheel.transform == rest, "退出放映未归还飞轮")
	game.act("story_continue")
	_check(game.screen == "story" and film.index == index and film.seconds == at, "续看位置不符")
	_check_mix_buses()
	_props(index)


func _manual():
	var c: Dictionary = film.data.cuts[3]
	film.seek((c.start + c.duration - 1.) / FPS)
	_key(KEY_P)
	game._process(.1)
	_check(film.manual and film.waiting and not film.playing and film.index == 3, "逐句未停住")
	_key(KEY_ENTER)
	_check(film.playing and not film.waiting and film.index == 4, "下一句跳过中间画面")
	_key(KEY_P)
	for step in 12:
		_key(KEY_DOWN)
		var line: Dictionary = film.cut
		var length: float = line.length_en if Lang.english_voice() else line.length
		film.seek((line.start + line.lead + .5 * length) / FPS)
		_check(film.mix._line == Lang.voice(line) and line.voice != "", "连续切换对白后配音不同步")
	_check(film.mix._library._lines.size() == film.mix._library.VOICE_CACHE, "语音缓存没有按容量淘汰")


func _round():
	game.act("menu")
	var reading := FileAccess.get_file_as_bytes(game.reading.FILE)
	_check(not reading.is_empty(), "未生成观察档")
	game.act("story")
	_check(game.screen == "story" and film.playing and not film.manual and film.index == -1 and film.cut.get("space") == "track", "重入剧情应从雪路开始")
	_check(AudioServer.bus_count == buses.size() + 2 and film.mix._buses.size() == 2, "放映音频总线数")
	_check_mix_buses()
	await _drag()
	_continue_prop()
	_manual()
	var last: Dictionary = film.data.cuts[LEAVE[cycle]]
	film.seek((last.start + .5 * last.duration) / FPS)
	_key(KEY_ESCAPE)
	_check(game.screen == "menu" and not game.cast.visible, "退出后未回菜单")
	_clean()
	var saved := FileAccess.get_file_as_bytes(film.SAVE)
	_check(not saved.is_empty(), "未生成剧情档")
	game.act("resume")
	_returned()
	for event in REPLAYS.size():
		_key(KEY_K)
		_key(KEY_1 + event)
		_check(game.screen == "story" and film.ui().linked, "观察重演入口 %d" % event)
		_check(film.index == REPLAY_START[event], "重演没有从原场首帧开始")
		var row: Dictionary = film.data.cuts[REPLAYS[event]]
		film.seek((row.start + row.duration * .5) / FPS)
		_check(film.index == REPLAYS[event], "重演场次错误")
		_check(AudioServer.bus_count == buses.size() + 2, "重演音频总线数")
		_check_mix_buses()
		# 直接拖到片尾也必须留在本场末帧，越门后不能进入门灯空镜。
		var tail: Dictionary = film.data.cuts[REPLAY_END[event]]
		film.seek(film.duration)
		_check(film.index == REPLAY_END[event] and floori(film.seconds * FPS + .00001) == tail.start + tail.duration - 1,
			"重演拖至末尾越界 %d" % event)
		if (cycle + event) % 2:
			_key(KEY_ESCAPE)
		else:
			film.seek(film.excerpt.y - .04)
			game._process(.1)
		_clean()
		_returned()
		_check(saved == FileAccess.get_file_as_bytes(film.SAVE), "重演覆盖正片续看")
	_check(reading == FileAccess.get_file_as_bytes(game.reading.FILE), "重演改写观察存档")
