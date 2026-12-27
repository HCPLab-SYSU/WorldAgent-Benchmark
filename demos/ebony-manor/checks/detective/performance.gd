extends "../frame_times.gd"
## Run at a fixed window size, quality and 60 fps cap in an empty isolated
## profile. The same script can target the previous release's game/ directory.
const Pointer = preload("flow/pointer.gd")
const Setup = preload("../cinema/window.gd")
var pointer
var d


func settle() -> bool:
	for i in 600:
		await process_frame
		if i > 4 and not d.busy and not d._changed:
			return true
	return false


func fail(reason: String):
	printerr("FAIL ", reason)
	quit(1)


func run():
	if not report.is_absolute_path() or not OS.get_user_data_dir().replace("\\", "/").begins_with(report.replace("\\", "/") + "/") \
			or DisplayServer.get_name() == "headless" or AudioServer.get_driver_name() != "Dummy" \
			or not "--detective" in OS.get_cmdline_user_args() or not await Setup.prepare(self):
		quit(2)
		return
	RenderingServer.viewport_set_measure_render_time(root.get_viewport_rid(), true)
	pointer = Pointer.new(self)
	instance = load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	root.add_child(instance)
	while instance.screen == "loading":
		await process_frame
	d = instance.detective
	if not d or not await settle() or d.page != "home" or d.frame.get("api_ready", false):
		fail("Fresh offline profile required")
		return
	for button in ["home:new", "setup:campaign", "setup:offline", "setup:begin", "film_skip"]:
		if not await pointer.click(button) or not await settle():
			fail("Cannot open " + button)
			return
	if d.page != "field" or d.frame.mode != "offline":
		fail("Expected an offline scene")
		return
	await section("arrival", 120)
	var actor = d.director.block.tracks.detective
	var start: Vector2 = actor.point
	var goal := Vector3(2.7, .02, 1.48)
	if not d.director.walk_to(d.director.camera.unproject_position(goal)):
		fail("Hall destination refused")
		return
	await section("move", 100)
	if actor.point.distance_to(start) < 1.:
		fail("Actor did not travel")
		return
	# Reuse a spoken beat from the opening; no new action or invented testimony.
	var line: Dictionary
	for beat in d.frame.chronicle.beats:
		if beat.get("speaker", "") in ["detective", "pianist"] and not beat.get("exterior", false):
			line = beat
			break
	if line.is_empty():
		fail("No available opening line")
		return
	d.play_lines([line])
	if not await settle() or d.page != "film":
		fail("Cannot revisit the opening")
		return
	await section("statement", 105)
	d.back()
	await settle()
	if not await pointer.click("field:map") or not await settle():
		fail("No map")
		return
	await section("map-active", 90)
	# Idle pacing is based on monotonic time and can change the draw interval.
	var until := Time.get_ticks_msec() + 2200
	while Time.get_ticks_msec() < until:
		await process_frame
	print("Sampling idle map at cap ", Engine.max_fps)
	await section("map-idle", 50, true)
	if d.frame.revision != 0:
		fail("Viewing changed the case")
		return
	var file := FileAccess.open(report.path_join("investigation.json"), FileAccess.WRITE)
	file.store_string(JSON.stringify({"samples": records, "size":str(root.size), "quality":instance.quality}))
	file.close()
	print("DETECTIVE PROFILE PASS")
	await process_frame
	instance.finish()
