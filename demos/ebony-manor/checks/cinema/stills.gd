extends SceneTree
## 独立拍摄少量真实游戏帧。启动需 --disable-render-loop --fixed-fps 30。
var app
var film
var path: String
var ids := {}
var spaces := {}
var shots := 0


func _initialize():
	call_deferred("_run")


func _run():
	if not await preload("window.gd").prepare(self):
		quit(2)
		return
	path = OS.get_environment("EBONY_WORK")
	if path.is_empty() or DirAccess.make_dir_recursive_absolute(path) != OK:
		push_error("请指定截图目录 EBONY_WORK")
		quit(1)
		return
	app = load("res://main/game.tscn").instantiate()
	root.add_child(app)
	app.set_process_input(false)
	while app.screen == "loading":
		await process_frame
	app.set_process(false)
	# 只供软件试排走位。保留 2K 画布与 UI，成片验收不设该变量。
	if OS.get_environment("EBONY_BLOCKING") == "1":
		root.msaa_3d = Viewport.MSAA_DISABLED
		root.scaling_3d_scale = .42
		root.positional_shadow_atlas_size = 1024
	film = app.feature
	film.clean = true
	film.silent = true
	for c in film.data.spaces:
		spaces[c.space] = c
	for i in film.data.cuts.size():
		var c: Dictionary = film.data.cuts[i]
		if c.id:
			ids[c.id] = i
	var list := OS.get_environment("EBONY_SAMPLE")
	if list.is_empty():
		list = "menu,opening,01_041,01_046,01_051,01_056,02_029,03_029,04_025,05_020,06_002,07_029,08_022,controls,notes"
	app.flash = 0.
	app.panel.cursor = Vector2(-99., -99.)
	if list.split(",").has("menu"):
		await _photo("menu")
	app.act("story")
	var success := true
	for item in list.split(",", false):
		if item == "menu":
			continue
		film.clean = OS.get_environment("EBONY_INTERACTIVE") != "1"
		film._controls = 0.
		film.waiting = false
		film.manual = false
		film.panel = false
		film.notes = false
		film.playing = true
		film.captions = true
		var pos := 0.
		var key: String = item.get_slice("+", 0)
		if key in ids or key.begins_with("shot"):
			var i: int = ids.get(key, key.trim_prefix("shot").to_int())
			var c: Dictionary = film.data.cuts[i]
			var ratio := .48 if item.get_slice_count("+") == 1 else float(item.get_slice("+", 1))
			pos = (c.start + c.duration * ratio) / 30.
		elif spaces.has(key):
			var c: Dictionary = spaces[key]
			var ratio := .5 if item.get_slice_count("+") == 1 else float(item.get_slice("+", 1))
			pos = (c.start + c.duration * ratio) / 30.
		elif key.is_valid_float():
			pos = key.to_float()
		elif key == "opening":
			pos = 3.
		elif key == "end":
			pos = film.duration
			film.clean = false
		elif key in ["controls", "chapters", "notes", "manual"]:
			film.clean = false
			film.playing = false
			film.panel = key == "chapters"
			film.notes = key == "notes"
			film.manual = key == "manual"
			pos = 809. if film.notes else (film.data.cuts[ids["01_041"]].start / 30. + 1.2)
		else:
			push_error("找不到段落 " + key)
			success = false
			continue
		film.seek(pos)
		film.waiting = film.manual
		await _photo(item)
	film.clean = true
	film.leave()
	print("STILLS shots=%d screen=%s ui=%s" % [shots, root.size, root.content_scale_size])
	app.queue_free()
	for i in 4:
		await process_frame
		OS.delay_msec(70)
	quit(0 if success else 1)


func _photo(label: String):
	app.panel.queue_redraw()
	await process_frame
	await process_frame
	RenderingServer.force_draw(true, 1. / 30.)
	if OS.get_environment("EBONY_BLOCKING") != "1" or not shots:
		OS.delay_msec(120)
		RenderingServer.force_draw(true, 1. / 30.)
	var frame := root.get_texture().get_image()
	var result := frame.save_png(path.path_join(label + ".png"))
	if result != OK:
		push_error("存档失败 " + label)
		quit(1)
		return
	print("Frame ", label)
	shots += 1
	OS.delay_msec(160)
