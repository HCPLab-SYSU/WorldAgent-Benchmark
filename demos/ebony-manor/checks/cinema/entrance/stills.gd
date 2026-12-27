extends SceneTree
## Drive the actual launch scene, including the cold menu and the first selection.
## Use checks/cinema/runner.ps1 with CPU, Frames or Live. --full-stage continues
## through the costlier observation, story and return-to-menu transitions.
const WindowSetup = preload("../window.gd")
const StoryProgress = preload("res://cinema/progress.gd")
const Workshop = preload("res://cinema/evidence/workshop.gd")
var app
var failures := PackedStringArray()
var output := OS.get_environment("EBONY_WORK")
var graphics := DisplayServer.get_name() != "headless"


func _initialize():
	call_deferred("_run")


func verify(ok: bool, why: String):
	if not ok:
		failures.append(why)
		printerr("FAIL ", why)


func key(code: int):
	var event := InputEventKey.new()
	event.pressed = true
	event.keycode = code
	app._input(event)


func click(tag: String):
	for entry in app.panel.hits:
		if entry[1] != tag:
			continue
		var event := InputEventMouseButton.new()
		event.button_index = MOUSE_BUTTON_LEFT
		event.position = entry[0].get_center()
		for down in [true, false]:
			event.pressed = down
			app._input(event)
		return
	verify(false, "Missing button " + tag)


func shot(label: String):
	for i in 5:
		app._process(.1)
		await process_frame
	if graphics:
		RenderingServer.force_draw(true, 1. / 30.)
		verify(root.get_texture().get_image().save_png(output.path_join(label + ".png")) == OK, label)
	for hit in app.panel.hits:
		# The settings sheet covers a full-canvas click-outside-to-close backdrop.
		# Check an outside point for that backdrop, the centre for actual buttons.
		if hit[1] == "close" and hit[0] == Rect2(Vector2.ZERO, app.panel.size):
			verify(app.panel.action_at(Vector2(3, 3)) == "close", "Settings backdrop")
			continue
		verify(app.panel.action_at(hit[0].get_center()) == hit[1], "Hidden hit " + hit[1])
	print("ENTRY ", label, " ", app.screen, " rooms=", app.stage.sections.size(),
		" roles=", app.cast.nodes.size(), " textures_MiB=", RenderingServer.get_rendering_info(
			RenderingServer.RENDERING_INFO_TEXTURE_MEM_USED) / 1048576 if graphics else 0)


func ready():
	for i in 1000:
		if app.screen != "loading":
			return
		await process_frame
	verify(false, "Loading did not complete")


func _run():
	var path := OS.get_user_data_dir().replace("\\", "/").to_lower()
	if not output.is_absolute_path() or not path.begins_with(output.replace("\\", "/").to_lower() + "/") \
			or AudioServer.get_driver_name() != "Dummy" or FileAccess.file_exists(StoryProgress.FILE):
		quit(2)
		return
	if graphics and (not OS.get_environment("EBONY_VIEWPORT") or not await WindowSetup.prepare(self)):
		quit(2)
		return
	# Exercise migration from the actual old format, before chapter counts existed.
	var old := ConfigFile.new()
	old.set_value("film", "position", 489.25)
	verify(old.save(StoryProgress.FILE) == OK, "Could not prepare old profile")
	var original := FileAccess.get_file_as_bytes(StoryProgress.FILE)
	app = load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	root.add_child(app)
	app.set_process(false)
	await ready()
	var film = app.feature
	verify(app.title_first and app.screen == "menu" and not app.world_ready, "Expected staged entrance")
	verify(not app.stage.salon._furnished and not app.stage.sections.hall._hall, "Detailed furnishings at title")
	verify(app.cast.nodes.is_empty() and not film.picture.rig and film.titles.dialogue.portraits.is_empty(), "Cast or screening at title")
	verify(film.resume_time == 489.25 and film.chapters_seen == 2, "Legacy progress")
	var hall = app.stage.sections.hall
	await shot("title")
	if "--compact-check" in OS.get_cmdline_user_args():
		key(KEY_F1)
		app.act("options/1")
		await shot("renderer")
		click("compact_textures")
		verify(app.video.compact_textures, "Texture budget option")
		await shot("compact")
		key(KEY_F1)
		var stored := ConfigFile.new()
		verify(stored.load("user://display.ini") == OK and stored.get_value("picture", "compact_textures", false), "Preference not saved")
		await shot("light-title")
	click("gallery")
	await shot("chapters")
	key(KEY_4)
	verify(app.screen == "chapters" and app.gallery_index.confirming, "Unseen chapter leaked")
	await shot("warning")
	key(KEY_ESCAPE)
	verify(app.screen == "chapters" and not app.gallery_index.confirming, "Cancelled preview")
	await shot("cancelled")
	click("chapter/3")
	await shot("confirm")
	click("preview")
	verify(app.screen == "gallery" and film.atlas.unlocked == 3 and root.disable_3d, "Preview range")
	await shot("four")
	click("atlas/route/2")
	key(KEY_F1)
	verify(film.atlas._suspended, "Atlas not suspended in settings")
	key(KEY_F1)
	verify(not film.atlas._suspended, "Atlas still suspended")
	await shot("fuel")
	key(KEY_ESCAPE)
	verify(not root.disable_3d and app.screen == "menu" and app.rig.lens.current, "3D not restored")
	key(KEY_G)
	key(KEY_1)
	verify(app.screen == "gallery" and film.atlas.unlocked == 1, "Preview unlocked a chapter")
	key(KEY_G)
	verify(film.index == -1 and film.seconds == 0. and not film.picture.rig, "Preview loaded or sought film")
	verify(original == FileAccess.get_file_as_bytes(StoryProgress.FILE), "Preview changed user's place")
	verify(not FileAccess.file_exists(app.reading.FILE), "Preview wrote an observation bookmark")
	if "--full-stage" in OS.get_cmdline_user_args():
		app.act("observe")
		verify(app.screen == "loading", "Unexpected transition")
		key(KEY_D)
		await ready()
		verify(app.stage.sections.hall == hall and hall._hall != null, "Duplicate or unfurnished hall")
		verify(app.world_ready and app.screen == "watch" and app.stage.sections.size() == app.stage.record.assets.size(), "Scene not assembled")
		verify(app.cast.nodes.size() == 13 and app.stage.props.size() == 6, "Incomplete cast or room props")
		verify(app.stage.compact_textures == app.video.compact_textures, "Wrong scene budget")
		_check_atlases()
		await shot("first-view")
		app.act("room/estates")
		await shot("exterior")
		app.act("room/landing")
		await shot("upstairs")
		var salon = app.stage.salon
		verify(salon._furnished and salon.get_node_or_null("WinterPane") != null \
			and salon.atmosphere.fires.size() == 2 and salon._panorama != null, "Missing salon after outdoor sky")
		app.menu()
		app.act("story_continue")
		verify(app.screen == "story" and film.seconds == 489.25 and app.stage.salon._furnished, "Resume after gallery")
		for i in [0, 28, 55, 80, 115, 156, 180, 226, 253, 320, 379, 400, 25]:
			film.seek((film.data.cuts[i].start + 1.) / film.FPS)
			for pass_index in 4:
				film.advance(.04)
			verify(film.titles.dialogue.portraits.size() <= film.titles.dialogue.MAX_PORTRAITS, "Portrait budget")
		var wood = Workshop.new()
		var paper = Workshop.new()
		verify(wood._mats.walnut != paper._mats.walnut and wood._mats.walnut.albedo_texture != null \
			and wood._mats.walnut.albedo_texture == paper._mats.walnut.albedo_texture, "Shared grain / independent materials")
		film.seek(film.duration)
		film.leave()
		var saved = StoryProgress.load_user(film.duration)
		verify(saved.position == 0. and saved.chapters == 8 and film.titles.dialogue.portraits.is_empty(), "Completion or release")
		await shot("returned")
	app.queue_free()
	for i in 4:
		await process_frame
	print("ENTRY RESULT ", "PASS" if failures.is_empty() else failures)
	quit(int(not failures.is_empty()))


func _check_atlases():
	var wardrobe := 0
	var faces := 0
	for id in ["pianist", "butler", "detective"]:
		for part: MeshInstance3D in app.cast.nodes[id].find_children("*", "MeshInstance3D", true, false):
			for i in part.mesh.get_surface_count():
				var mat := part.mesh.surface_get_material(i) as StandardMaterial3D
				if not mat or not mat.albedo_texture:
					continue
				var width := mat.albedo_texture.get_width()
				if mat.resource_name == "Material_0":
					wardrobe += 1
					verify(width == (1024 if app.stage.compact_textures else 2048), "Wrong clothing texture " + id)
				if mat.resource_name.ends_with("_head"):
					faces += 1
					verify(width == 2048, "Lost portrait detail " + id)
	verify(wardrobe >= 3 and faces >= 3, "Wardrobe/face sample missing")
	print("ENTRY checked %d clothing and %d head surfaces" % [wardrobe, faces])
