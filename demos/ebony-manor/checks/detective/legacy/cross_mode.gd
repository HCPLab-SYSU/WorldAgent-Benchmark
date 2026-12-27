extends SceneTree
## Four processes share a disposable profile. Seed and verify may run on the
## original PCK. Native investigations must never replace first-stage progress.

const Pointer = preload("../flow/pointer.gd")
const Lang = preload("res://locale/language.gd")
const STORY := 37.25
const OBSERVATION := 4050.0
const STORY_FILE := "user://screening-v1.cfg"
const BOOK_FILE := "user://reading.bin"

var app
var pointer
var phase := ""
var work := ""
var errors := PackedStringArray()


func _initialize():
	call_deferred("_run")


func _isolated() -> bool:
	work = OS.get_environment("EBONY_WORK").replace("\\", "/").simplify_path()
	var user := OS.get_user_data_dir().replace("\\", "/").simplify_path()
	var local := OS.get_environment("LOCALAPPDATA").replace("\\", "/").simplify_path()
	var options := OS.get_cmdline_user_args()
	if options.size() != 2 or options[0] not in ["seed","play","reopen","verify"]:
		return false
	phase = options[0]
	return (
		DisplayServer.get_name() == "headless" and AudioServer.get_driver_name() == "Dummy"
		and work.is_absolute_path() and work.get_file().begins_with("cross-")
		and local == work.path_join("Local") and user.begins_with(work.path_join("User/"))
		and options[1] == "--detective-data=" + work.path_join("investigations")
	)


func _check(ok: bool, label: String) -> bool:
	if not ok:
		errors.append(label)
		printerr("FAIL ", phase, " ", label)
	return ok


func _settle():
	for i in 3:
		await process_frame


func _wait(predicate: Callable, label: String, limit := 40000) -> bool:
	var started := Time.get_ticks_msec()
	while not predicate.call():
		if Time.get_ticks_msec() - started > limit:
			return _check(false, "Timeout: " + label)
		OS.delay_msec(3)
		await process_frame
	await _settle()
	return true


func _enter_detective() -> bool:
	# The added title option must be present and reachable by pointer.
	await _settle()
	for hit in app.panel.hits:
		if hit[1] == "detective":
			var center: Vector2 = hit[0].get_center()
			if not _check(app.panel.action_at(center) == "detective", "covered detective option"):
				return false
			for down in [true, false]:
				var mouse := InputEventMouseButton.new()
				mouse.position = center
				mouse.button_index = MOUSE_BUTTON_LEFT
				mouse.pressed = down
				root.push_input(mouse, true)
			if not await _wait(func(): return app.screen == "detective" and app.detective != null and not app.detective.busy, "start detective"):
				return false
			return _check(app.detective.page == "home" and not app.detective.frame.get("api_ready"), "offline desk")
	return _check(false, "missing detective option")


func _buttons(tags: Array) -> bool:
	for tag in tags:
		if not await pointer.click(tag):
			return _check(false, pointer.error)
		if not await _wait(func(): return not app.detective.busy, str(tag)):
			return false
	return true


func _mark_files() -> Array:
	return [FileAccess.get_sha256(STORY_FILE), FileAccess.get_sha256(BOOK_FILE)]


func _first_stage() -> bool:
	if not _check(app.screen == "menu", "menu"):
		return false
	_check(app.feature.resume_time == STORY, "story timestamp")
	_check(not Lang.en and Lang.audio_mode == 1, "language preferences")
	_check(app.reading.marks.size() == 1 and app.reading.marks[0].time == OBSERVATION, "bookmark")
	_check(app.reading.latest.get("time", -1.) == OBSERVATION and app.reading.latest.rig.room == "study", "observation")
	return errors.is_empty()


func _seed():
	if not _check(not FileAccess.file_exists(STORY_FILE) and not FileAccess.file_exists(BOOK_FILE), "expected a fresh profile"):
		return
	app.options.choose(app, "ui_lang/0")
	app.options.choose(app, "voice_lang/1")
	app.act("story")
	app.feature.seek(STORY)
	app.act("menu")
	app.act("observe")
	app.seek(OBSERVATION)
	app.act("room/study")
	await _settle()
	app.act("bookmark")
	app.act("menu")
	_first_stage()


func _trial(resume_case: bool) -> bool:
	var before := _mark_files()
	if not await _enter_detective():
		return false
	var d = app.detective
	var child: int = d.bridge.process.pid
	var marker := work.path_join("case-id")
	if resume_case:
		var run_id := FileAccess.get_file_as_string(marker)
		if not _check(d.frame.run_id == run_id and run_id.length() == 32, "investigation save"):
			return false
		if not await _buttons(["home:continue"]):
			return false
	else:
		if not _check(d.frame.run_id == null, "expected no investigation save"):
			return false
		if not await _buttons(["home:new","setup:campaign","setup:offline","setup:begin","film_skip",
								"field:actions","action:visit:clock","confirm:go","film_skip"]):
			return false
		var out := FileAccess.open(marker, FileAccess.WRITE)
		out.store_string(d.frame.run_id)
		out.close()
	if not _check(d.page == "lab" and d.frame.revision == 1 and d.frame.chronicle.task.id == "c1:clock", "resume clock puzzle"):
		return false
	_check(d.frame.mode == "offline" and d.frame.stats.generated == 0 and d.frame.stats.fallback == 0, "offline actions")
	_check(d.director.camera.current, "detective camera")
	if not await _buttons(["lab:close","field:pause","pause:home","home:back"]):
		return false
	_check(not OS.is_process_running(child) and not d.active, "kernel closed")
	_check(not d.director.active and app.rig.lens.current, "observation camera reclaimed")
	_check(before == _mark_files(), "archive files changed during investigation")
	return _first_stage()


func _resume():
	# Reuse the actual story player and the actual previous observation rig.
	app.act("story_continue")
	_check(app.screen == "story" and app.feature.seconds == STORY, "continue story")
	app.act("menu")
	app.act("resume")
	await _settle()
	_check(app.screen == "watch" and app.rig.room == "study", "continue observation")
	_check(app.reel.position == OBSERVATION and not app.reel.running, "paused observation")
	app.act("menu")
	_first_stage()


func _run():
	if not _isolated():
		printerr("Refusing to access a non-test profile.")
		quit(2)
		return
	root.size = root.content_scale_size
	pointer = Pointer.new(self)
	app = load("res://main/game.tscn").instantiate()
	root.add_child(app)
	if await _wait(func(): return app.screen != "loading", "menu", 90000):
		if phase == "seed":
			await _seed()
		elif _first_stage():
			if phase == "play":
				if await _trial(false):
					await _resume()
			elif phase == "reopen":
				app.act("salon")
				await _settle()
				var placement: Transform3D = app.cast.transform
				app.act("menu")
				if await _trial(true):
					app.act("resume")
					await _settle()
					_check(app.screen == "walk" and app.cast._trial, "return to salon")
					_check(app.cast.transform == placement and app.cast.visible, "salon placement")
					app.act("menu")
			else:
				await _resume()
	print("EBONY_CROSS ", "PASS " if errors.is_empty() else "FAIL ", phase, " clicks=", pointer.pressed, " failures=", errors.size())
	app.notification(Node.NOTIFICATION_WM_CLOSE_REQUEST)

