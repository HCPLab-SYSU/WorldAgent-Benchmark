extends SceneTree
## 用无声的独立配置验证首次装台。正常命令行进观察可保持按需加载。
const Prepare = preload("res://cinema/preparation.gd")
var failures := PackedStringArray()


func _initialize():
	call_deferred("_run")


func _check(value: bool, why: String):
	if not value:
		failures.append(why)
		printerr("FAIL " + why)


func _isolated() -> bool:
	var user := OS.get_user_data_dir().replace("\\", "/").to_lower()
	var app := OS.get_environment("APPDATA").replace("\\", "/").to_lower()
	var local := OS.get_environment("LOCALAPPDATA").replace("\\", "/").to_lower()
	return DisplayServer.get_name() == "headless" and AudioServer.get_driver_name() == "Dummy" \
		and app.ends_with("/user") and local == app.get_base_dir() + "/local" \
		and user.begins_with(app + "/") and not FileAccess.file_exists("user://screening-v1.cfg")


func _run():
	if not _isolated():
		quit(2)
		return
	var app = load("res://main/game.tscn").instantiate()
	root.add_child(app)
	for i in 1000:
		if app.screen != "loading":
			break
		await process_frame
	if app.screen != "menu":
		printerr("主菜单未就绪")
		quit(1)
		return
	app.set_process(false)
	var film = app.feature
	var view = film.picture
	var clock: float = app.reel.position
	var state: Dictionary = app.state
	var buses := AudioServer.bus_count
	var location: Vector3 = app.cast.position
	var body: MeshInstance3D = app.cast.nodes.writer.find_child("Tailoring", true, false)
	var dry := body.get_active_material(0)
	film.resume_time = 601.25
	app.screen = "loading"
	await Prepare.prepare(app)
	if not view.rig:
		printerr("摄影台未建好")
		quit(1)
		return
	var before := get_node_count()
	await Prepare.prepare(app)
	_check(get_node_count() == before, "重复装台创建节点")
	_check(app.screen == "loading" and app.rig.lens.current and not view.rig.lens.current, "主相机未归还")
	_check(app.stage.visible and app.cast.position == location and not app.cast.visible, "演员或舞台未归还")
	for actor in app.cast.nodes.values():
		_check(not actor.visible, "切入观察前残留演员 " + str(actor.name))
	_check(app.reel.position == clock and app.state == state, "观察时钟被改变")
	_check(not film.playing and film.resume_time == 601.25 and film.index == -1 and film.seconds == 0., "装台移动了剧情进度")
	_check(AudioServer.bus_count == buses and film.mix._buses.is_empty(), "加载页开启了放映音轨")
	_check(film.notebook.known(0.).is_empty() and not FileAccess.file_exists(film.SAVE), "提前记载线索或保存")
	_check(view.episodes.current == "" and not view.table.visible and not view.frost.visible, "装台后专场残留")
	_check(view.episodes.piano._keyboard.concert.visible == view.episodes.piano._keyboard._prior, "钢琴未归还")
	_check(view.table._set.size() == 8 and film.titles.dialogue.portraits.size() == 40, "物证或立绘未准备好")
	# 在普通托盘镜头里，两只杯子用的都是静止材质。预热必须真正用到波纹、毛巾和湿衣。
	var cups = view.table._props.cups
	for i in 2:
		_check(cups.liquids[i].material_override == cups.waves[i], "预热未采到杯面波纹 %d" % i)
	var coat = view.episodes.overcoat
	_check(is_instance_valid(coat._towel) and is_instance_valid(coat._pocket), "未预制毛巾和口袋")
	_check(coat._thaw._beads.size() == 4 and 253 in Prepare.PROPS and 254 in Prepare.PROPS, "缺少湿衣与水珠")
	_check(not coat.visible and body.get_active_material(0) == dry, "预热后仍穿着湿衣")
	for bead in coat._thaw._beads:
		_check(not bead.visible, "水珠残留")
	for key in view.inserts:
		var insert = view.inserts[key]
		_check(not insert.visible and insert.get_child_count() > 0, "道具未准备好或泄露 " + key)
	app.screen = "menu"
	app._menu_image(0.)
	film.clean = true
	app.act("story")
	_check(app.screen == "story" and film.cut.space == "track" and film.playing, "缺少片头雪路")
	film.seek(film.data.cuts[11].start / film.FPS)
	for liquid in cups.liquids:
		_check(liquid.material_override == cups.still_water, "门口的托盘误用了试杯波纹")
	for key in Prepare.PROPS:
		var cue: Dictionary = film.data.cuts[key]
		film.seek((cue.start + 1.) / film.FPS)
		_check(film.index == key and view.rig.lens.current, "首轮切入失败 %d" % key)
	film.leave()
	_check(app.screen == "menu" and app.rig.lens.current and film.resume_time == 601.25, "退出后还原异常")
	app.queue_free()
	for i in 5:
		await process_frame
	print("EBONY_PREPARE poses=%d errors=%d" % [Prepare.PROPS.size(), failures.size()])
	quit(int(not failures.is_empty()))
